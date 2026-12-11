# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.21.4"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.21.4/kitflow-0.21.4-macos-arm64.tar.gz"
    sha256 "2c15d032d852abf93f843f7828d0084497cf24ac84b2715e6507bc5ebdf7dd7d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.21.4/kitflow-0.21.4-linux-arm64.tar.gz"
      sha256 "cb3d2851c570b102d2890b1f2638b70c4c513f5e8ce0f19fee01bea60df13360"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.21.4/kitflow-0.21.4-linux-x86_64.tar.gz"
      sha256 "2356fdcdf2c17f470e46757b9ad0f8f5935deff27d7b836f257a2e0a9e28d73d"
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
