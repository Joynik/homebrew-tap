# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.27.0"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.27.0/kitflow-0.27.0-macos-arm64.tar.gz"
    sha256 "956c47253ea26e135a5cdb2d7587bf8435faa9131880dcc507a7c9ef82dcfafd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.27.0/kitflow-0.27.0-linux-arm64.tar.gz"
      sha256 "a894abee5cac4d671c38e6937e9d4da9604d158a118eb12aea68af83458df808"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.27.0/kitflow-0.27.0-linux-x86_64.tar.gz"
      sha256 "6d8a5364dc2267d3f0b9b7c62281cb0d9b8f98b42c09f6ec5df63344806149e5"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    libexec.install Dir["*"]
    (libexec/".kitflow-homebrew").write version.to_s
    bin.install_symlink libexec/"kitflow"
  end

  test do
    assert_match "KitFlow #{version}", shell_output("#{bin}/kitflow --version")
  end
end
