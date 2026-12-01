class GitSyncRsRustRequirement < Requirement
  fatal true

  satisfy(build_env: false) { %w[cargo rustc].all? { |tool| which(tool) } }

  env do
    ENV.prepend_path "PATH", which("cargo").dirname
    ENV["RUSTC"] = which("rustc").to_s
    # Homebrew can set HOME to a temporary directory during the build.
    ENV["RUSTUP_HOME"] ||= File.join(Dir.home(ENV.fetch("USER")), ".rustup")
  end

  def message
    "Git Sync RS needs cargo and rustc on your PATH to build from source."
  end
end

class GitSyncRs < Formula
  desc "Automatically synchronize Git repositories with file watching"
  homepage "https://github.com/colonelpanic8/git-sync-rs"
  url "https://github.com/colonelpanic8/git-sync-rs/archive/refs/tags/v0.9.2.tar.gz"
  version "0.9.2"
  sha256 "0444c9c6bf55e0aed984e29e04b25ebd5b36442b151101d2173e9fdb3101646b"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "pkgconf" => :build
  depends_on GitSyncRsRustRequirement => :build
  depends_on "git"
  depends_on "openssl@3"

  on_macos do
    depends_on arch: :arm64
  end

  def install
    ENV["CARGO_HOME"] = buildpath/".cargo-home"
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Run `git-sync-rs init` and edit the configuration file it prints.
      Then start the service as your user with `brew services start git-sync-rs`.
    EOS
  end

  service do
    run [opt_bin/"git-sync-rs", "watch"]
    environment_variables PATH: std_service_path_env
    keep_alive successful_exit: false
    log_path var/"log/git-sync-rs.log"
    error_log_path var/"log/git-sync-rs.log"
  end

  test do
    assert_match "git-sync-rs #{version} (git commit ", shell_output("#{bin}/git-sync-rs version")
  end
end
