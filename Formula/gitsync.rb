class Gitsync < Formula
  desc "Automatically synchronize Git repositories with file watching"
  homepage "https://github.com/Joynik/GitSync"
  version "0.14.2"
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
    sha256 "a9ea3d90839a40db566985dfa83194c065fffe9d0c333f82116b835ed71196e7"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13120dcab66e650d61e9c751fa3aa281d6c2d8bcef1b73afa72f2b6de918862a"
    end
    on_intel do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c3769afe3c131f4f0802353a84b8ba2ca4e597583f55ef86ae4dfea38242361"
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
