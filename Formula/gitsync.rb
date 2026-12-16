class Gitsync < Formula
  desc "Automatically synchronize Git repositories with file watching"
  homepage "https://github.com/Joynik/GitSync"
  version "0.15.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "git"

  on_macos do
    depends_on macos: :big_sur
    depends_on arch: :arm64

    url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "8d32608b3fd3e3a197deccdd1c8d7d1ba3d53a119405d9cd24fa47c5d5d6b9da"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d84942ea0413ab0ce9a4e1be7397a0fe66431e9d619458aa4be15c193f31908f"
    end
    on_intel do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c86eed57c7a1aba2a3a88cc62679c7b383596e404558a58ddbb8f7ca82790bf8"
    end
  end

  def install
    bin.install "gitsync"
  end

  def caveats
    <<~EOS
      Run `gitsync init` and edit the configuration file it prints.
      Then start the service as your user with `brew services start gitsync`.
    EOS
  end

  service do
    run [opt_bin/"gitsync", "watch"]
    environment_variables PATH: std_service_path_env
    keep_alive successful_exit: false
    log_path var/"log/gitsync.log"
    error_log_path var/"log/gitsync.log"
  end

  test do
    assert_match "gitsync #{version} (git commit ", shell_output("#{bin}/gitsync version")
  end
end
