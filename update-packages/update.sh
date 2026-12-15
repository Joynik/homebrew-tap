#!/usr/bin/env bash
set -Eeuo pipefail
trap 'echo "::error::Unexpected script failure at line ${LINENO} (${full_name:-initialization})"' ERR

: "${TAP_NAME:?Homebrew tap name is required}"
: "${HOMEBREW_GITHUB_API_TOKEN:?HOMEBREW_TAP_TOKEN secret is required}"
: "${GH_TOKEN:?GitHub CLI token is required}"

# GH_TOKEN authenticates gh, not Git; apply its helper to each network command.
git_with_auth() {
  GIT_TERMINAL_PROMPT=0 git -c credential.helper= \
    -c 'credential.helper=!gh auth git-credential' "$@"
}

failed=0
failed_packages=()
mark_failed() {
  failed=1
  failed_packages+=("$full_name")
}

case "${PACKAGE_KIND:-cask}" in
  cask) directory=Casks ;;
  formula) directory=Formula ;;
  *) echo "::error::PACKAGE_KIND must be cask or formula"; exit 1 ;;
esac
kind="${PACKAGE_KIND:-cask}"
shopt -s nullglob
package_files=("$directory"/*.rb)
# Bash 3.2 treats an empty array as unset under nounset.
if (( ${#package_files[@]} == 0 )); then
  echo "No $kind packages found in $directory."
  exit 0
fi

publish_update() (
  worktree=$(mktemp -d) || exit 1
  trap 'git worktree remove --force "$worktree" >/dev/null 2>&1 || rmdir "$worktree" 2>/dev/null || true' EXIT
  git worktree add --detach "$worktree" HEAD || exit 1
  python3 update-packages/formula.py "$worktree/$package_file" "$version" || exit 1
  ruby -c "$worktree/$package_file" || exit 1
  git -C "$worktree" add -- "$package_file" || exit 1
  git -C "$worktree" diff --cached --check || exit 1
  git -C "$worktree" -c user.name='github-actions[bot]' \
    -c user.email='41898282+github-actions[bot]@users.noreply.github.com' \
    commit -m "chore($package_name): update to $version" || exit 1

  # Reapply only this commit on the latest main. Never overwrite a changed recipe.
  for attempt in 1 2 3; do
    git_with_auth -C "$worktree" fetch origin main || exit 1
    if ! git -C "$worktree" diff --quiet HEAD^ FETCH_HEAD -- "$package_file"; then
      echo "::error::$package_file changed on main during the update."
      exit 1
    fi
    git -C "$worktree" -c user.name='github-actions[bot]' \
      -c user.email='41898282+github-actions[bot]@users.noreply.github.com' \
      rebase --onto FETCH_HEAD HEAD^ || exit 1
    git_with_auth -C "$worktree" push origin HEAD:main && exit 0
    echo "Push attempt $attempt failed for $package_name."
  done
  exit 1
)

for package_file in "${package_files[@]}"; do
  # Personal packages are managed outside the daily updater.
  case "$package_file" in
    Casks/diycat.rb|Casks/toolatlas.rb|Casks/macbeyond.rb|Casks/mackeep.rb|Casks/patchbay.rb) continue ;;
    Formula/gitsync.rb|Formula/kitflow.rb|Formula/mackeep-cli.rb|Formula/memok.rb) continue ;;
  esac
  package_name="${package_file##*/}"
  package_name="${package_name%.rb}"
  full_name="${TAP_NAME}/${package_name}"
  echo "::group::${full_name}"

  if ! result=$(brew livecheck "--$kind" --json "$full_name"); then
    printf '%s\n' "$result"
    echo "::error::Version check failed for ${full_name}"
    mark_failed
  elif ! jq -e 'type == "array" and length == 1 and .[0].version.latest != null and .[0].version.outdated != null' <<<"$result" >/dev/null; then
    echo "$result"
    echo "::error::No valid version result for ${full_name}"
    mark_failed
  elif jq -e '.[0].version.outdated == true' <<<"$result" >/dev/null; then
    version=$(jq -r '.[0].version.latest' <<<"$result")
    if [[ ! "$version" =~ ^[0-9][a-zA-Z0-9.,_+-]*$ ]]; then
      echo "::error::Unsafe or unsupported version: $version"
      mark_failed
      echo "::endgroup::"
      continue
    fi
    if ! publish_update; then
      echo "::error::Update failed for ${full_name}"
      mark_failed
    fi
  else
    echo "${full_name} is up to date."
  fi

  echo "::endgroup::"
done

if (( failed != 0 )); then
  echo "::error::Package updates failed: ${failed_packages[*]}"
else
  echo "All package updates completed successfully."
fi

exit "$failed"
