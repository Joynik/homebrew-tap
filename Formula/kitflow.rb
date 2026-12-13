# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.23.0"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.23.0/kitflow-0.23.0-macos-arm64.tar.gz"
    sha256 "364f4f3b6073b9a4270e00ec53ebfae05981edc16996c336d43020c52fd7fd79"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.23.0/kitflow-0.23.0-linux-arm64.tar.gz"
      sha256 "fb8633356f8d987100d3fdfe2fe8bddd021a4a3ec6d74bc3cd1b33825d7e9040"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.23.0/kitflow-0.23.0-linux-x86_64.tar.gz"
      sha256 "c23d3c8019694ba506a7b27a0aad1642773e6a30899730b4320579e7ed607e35"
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
