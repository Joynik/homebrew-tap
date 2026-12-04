class Pi < Formula
  desc "Extensible AI coding agent for the terminal"
  homepage "https://github.com/earendil-works/pi"
  license "MIT"
  version "1.8.0"

  depends_on macos: :ventura

  on_arm do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-arm64.tar.gz"
    sha256 "d5e34f47eea56ec0aad6ef1a3bebb7256dc33392cae5b642f51a35a8443604c4"
  end
  on_intel do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-x64.tar.gz"
    sha256 "54f3bfabcac202c0787aa80e5948798e4d35afeed8e492dab8e11e1cad21eccb"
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
