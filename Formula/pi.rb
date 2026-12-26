class Pi < Formula
  desc "Extensible AI coding agent for the terminal"
  homepage "https://github.com/earendil-works/pi"
  license "MIT"
  version "1.12.0"

  depends_on macos: :ventura

  on_arm do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-arm64.tar.gz"
    sha256 "fbf4a8baf545d3f020c75f69bc4a4222ccad5c30a526c17d54716d7c7069f208"
  end
  on_intel do
    url "https://github.com/earendil-works/pi/releases/download/v#{version}/pi-darwin-x64.tar.gz"
    sha256 "9f80ba641a765dbc97279397f41b635e0a2888094fca70031c132852756e6bcb"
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
