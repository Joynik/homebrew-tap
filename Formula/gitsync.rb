class Gitsync < Formula
  desc "Automatically synchronize Git repositories with file watching"
  homepage "https://github.com/Joynik/GitSync"
  version "0.14.0"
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
    sha256 "8175a905593940b5800cffad3c8b55c70343915e8d5810b55d8b3d74c539ca5f"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b261566946fa961ee304002d7d790c1614a933614bd1aa3098cd22d2fec93657"
    end
    on_intel do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c721f9b7db3d8f1f7beb8328ed7b0e3ca7d062faacaa671e5da1b3473acdc7c0"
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
