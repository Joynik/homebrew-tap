class Pi < Formula
  desc "Extensible AI coding agent for the terminal"
  homepage "https://github.com/earendil-works/pi"
  license "MIT"
  version "1.10.0"

  depends_on macos: :ventura

  on_arm do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-arm64.tar.gz"
    sha256 "f62b267c3f5a47b5cf2c560f883b599f530be1729e5a33b4df4769e9b32b1f8f"
  end
  on_intel do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-x64.tar.gz"
    sha256 "ef00212bb6347f81c9c0ab1fde4d07ba958ffb26078e07e6c6202ab1907fe4e6"
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"pi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pi --version").strip
  end
end
