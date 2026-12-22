class Pi < Formula
  desc "Extensible AI coding agent for the terminal"
  homepage "https://github.com/earendil-works/pi"
  license "MIT"
  version "1.11.0"

  depends_on macos: :ventura

  on_arm do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-arm64.tar.gz"
    sha256 "44628583b354ea6ed3652befc8fbedffdea637086cd845d2e10e8347f2436621"
  end
  on_intel do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-x64.tar.gz"
    sha256 "7a3dd4a2cc6ff92cca33553004b7137ed085c014eb6df0e902f9d0fe046f72ef"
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
