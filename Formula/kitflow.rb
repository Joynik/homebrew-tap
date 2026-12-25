# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.26.0"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.26.0/kitflow-0.26.0-macos-arm64.tar.gz"
    sha256 "04b3b1c6ddd81a6c50c8f8cff3e885ad358efa21cee1cb1f6448d125bd7bfea8"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.26.0/kitflow-0.26.0-linux-arm64.tar.gz"
      sha256 "c63d56b2a47387cdf942a49bd8feddeb13860ad198b7d45fe9582095b0599633"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.26.0/kitflow-0.26.0-linux-x86_64.tar.gz"
      sha256 "81ea82c1ffe396a5b4aeb01bffb9c29867da7dd4f4f594e1f161e7023cd6c0b5"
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
