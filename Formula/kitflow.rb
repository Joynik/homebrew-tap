# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.21.5"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.21.5/kitflow-0.21.5-macos-arm64.tar.gz"
    sha256 "00eb1cb6d26738f8334e9209333197402f105be3208fdfe6ec489f374d952ae7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.21.5/kitflow-0.21.5-linux-arm64.tar.gz"
      sha256 "896bcf3ecdc380c7a74edfd181555f371f213ae7347cf72728892671d5ddda55"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.21.5/kitflow-0.21.5-linux-x86_64.tar.gz"
      sha256 "c589d5ab9713ec1adf9e9c8c00f82f22fa6049a9203066de43d2a520f076b9a8"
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
