class Gitsync < Formula
  desc "Automatically synchronize Git repositories with file watching"
  homepage "https://github.com/Joynik/GitSync"
  version "0.10.0"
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
    sha256 "5b2fdc3137173c6dfff8005777b8822c922329fec2bd15aa2df1c44ba0dafafd"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "afbf6eab83870e7e15f82e6903d823ae24b456433ff88698a7faf1fbf51d58a9"
    end
    on_intel do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b1db9c5ac4060e927d815c896257f50765c2cabcb2e4cdfacfb66540e9859cb"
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
