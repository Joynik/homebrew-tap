# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.23.2"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.23.2/kitflow-0.23.2-macos-arm64.tar.gz"
    sha256 "05fb60c46f1649bae990cfc31392d9530bd7328ede4c834ad7ae9be10e4411ac"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.23.2/kitflow-0.23.2-linux-arm64.tar.gz"
      sha256 "8acd0ed2fb9a39badaa4eea40403980daa430494f317b5c395ecd223f1a57612"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.23.2/kitflow-0.23.2-linux-x86_64.tar.gz"
      sha256 "89ce95e23c91500ce01ae64ed1d26991a1d0865d1b4e0b805f802640aacb4961"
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
