cask "disktree" do
  version "1.6.0"
  sha256 "97ad7bdf11d7a34ab2fe2b2be19d5bd75c553326390b3c2a92a653170624c6d1"

  url "https://github.com/tobi/disktree/releases/download/v#{version}/disktree-#{version}-aarch64-macos.zip"
  name "disktree"
  desc "A treemap for finding and removing what fills your disk, for Omarchy. Rust + GPUI."
  homepage "https://github.com/tobi/disktree"

  depends_on arch: :arm64
  depends_on :macos

  livecheck do
    url :url
    strategy :github_latest
  end

  app "disktree.app"
end