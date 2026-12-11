class Pi < Formula
  desc "Extensible AI coding agent for the terminal"
  homepage "https://github.com/earendil-works/pi"
  license "MIT"
  version "1.9.1"

  depends_on macos: :ventura

  on_arm do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-arm64.tar.gz"
    sha256 "583b9dfb0c676e9737961d992ce5b16bf364d3650b7a313fca023d7cf0529339"
  end
  on_intel do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-x64.tar.gz"
    sha256 "4dd2b4211572806b786c0b556cb7a43effd62b007d7235394df1afcc335cc91f"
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
