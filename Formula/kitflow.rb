# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.21.7"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.21.7/kitflow-0.21.7-macos-arm64.tar.gz"
    sha256 "af11cca6b8000c4b32351d7351f45d2b14b1c9f70be1dd1580448971c5f5c06e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.21.7/kitflow-0.21.7-linux-arm64.tar.gz"
      sha256 "7f9afb38514071551967a28f75f04e3556c76a1897e26b608891d721d5323946"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.21.7/kitflow-0.21.7-linux-x86_64.tar.gz"
      sha256 "1551b9e2d50c9546f379196fd643bf15eb4751473089757fe75399eefefe9e35"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"kitflow"
  end

  test do
    assert_match "KitFlow #{version}", shell_output("#{bin}/kitflow --version")
  end
end
