class GitSyncRs < Formula
  desc "Automatically synchronize Git repositories with file watching"
  homepage "https://github.com/colonelpanic8/git-sync-rs"
  version "0.9.2"
  revision 1
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "git"

  on_macos do
    depends_on macos: :sonoma
    depends_on arch: :arm64

    url "https://github.com/Joynik/git-sync-rs/releases/download/v#{version}/git-sync-rs-macos-arm64.tar.gz"
    sha256 "7cd275c142fdd078e0515568e68712264081fabb173f8c66e472811b04325bdf"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/git-sync-rs/releases/download/v#{version}/git-sync-rs-linux-arm64.tar.gz"
      sha256 "bc8439334ecd9e4f4fa08c8d2c152701c36ba46573686b029d091ebe3bd6b511"
    end
    on_intel do
      url "https://github.com/Joynik/git-sync-rs/releases/download/v#{version}/git-sync-rs-linux-x86_64.tar.gz"
      sha256 "09b74d12537a372e6404cf2b05cc6af89542e04418e9cba86f692a23adf66920"
    end
  end

  def install
    bin.install "git-sync-rs"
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
