# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.22.0"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.22.0/kitflow-0.22.0-macos-arm64.tar.gz"
    sha256 "ef7551f2dbf26a3107f8ed657aa81f7d631a676d3e3c74ef7c707a125d4d6a0c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.22.0/kitflow-0.22.0-linux-arm64.tar.gz"
      sha256 "179d7432b4cf810facd2f7b75cc01fce7349b0be6dc03c34283c91cda4867216"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.22.0/kitflow-0.22.0-linux-x86_64.tar.gz"
      sha256 "3a3a05f9b41625f115d43fc7b36768c721d458c1a3569df0f34bca69bbdce7c2"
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
