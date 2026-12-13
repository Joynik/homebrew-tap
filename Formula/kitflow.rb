# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.23.1"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.23.1/kitflow-0.23.1-macos-arm64.tar.gz"
    sha256 "3dec75f28c120379b0c118ed81c487d442d71128835bb0864705925935fe6145"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.23.1/kitflow-0.23.1-linux-arm64.tar.gz"
      sha256 "778b0acb44fbf3c6465dff80186fc238732c18de98cd44b984a123ef19ca1e44"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.23.1/kitflow-0.23.1-linux-x86_64.tar.gz"
      sha256 "16ca6f42fe01a82624aa931f522606e6da7d5ddfb824c2361553b4882ac0c96f"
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
