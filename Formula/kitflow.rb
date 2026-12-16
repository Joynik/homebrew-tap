# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.25.0"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.25.0/kitflow-0.25.0-macos-arm64.tar.gz"
    sha256 "93148866af9fca89027e9cd87b23d743b57839a3c3b56c729cdf60e7245e6290"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.25.0/kitflow-0.25.0-linux-arm64.tar.gz"
      sha256 "4f3ada78b27adead2c025d3dc1aba90f3f5ba040d2c82db7d789d807cc19b707"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.25.0/kitflow-0.25.0-linux-x86_64.tar.gz"
      sha256 "858c58d983413c1ddde3b608f5fcccbc016b6b7fe0a4ddf4f775aa8f53f2e1c1"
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
