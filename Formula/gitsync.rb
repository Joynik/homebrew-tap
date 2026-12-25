class Gitsync < Formula
  desc "Automatically synchronize Git repositories with file watching"
  homepage "https://github.com/Joynik/GitSync"
  version "0.16.0"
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
    sha256 "9e61ed671f50756514bc30eeb9efb4f7f3a328906dccf8ea74084c66f7292306"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "870174f889d1a8b64f7c8b29a1645cb68ffb922dc21c1cdd06ccabf474e1c8ab"
    end
    on_intel do
      url "https://github.com/Joynik/GitSync/releases/download/#{version}/gitsync-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "53264b7b0ba107882b5723dfc89300f9f9d47515fdd408f9674a1a11df147751"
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
