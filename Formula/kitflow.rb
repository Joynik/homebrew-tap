# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.28.0"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.28.0/kitflow-0.28.0-macos-arm64.tar.gz"
    sha256 "02a22560c8f0fcc917372b6162e391835cc0190ddd6d4f22b3827bf7f05d2f2e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.28.0/kitflow-0.28.0-linux-arm64.tar.gz"
      sha256 "e6722ba8a536005bf7f7b36396d513c3e307f362c99379a46d78ede66b7fe35b"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.28.0/kitflow-0.28.0-linux-x86_64.tar.gz"
      sha256 "0e6d960e0fe9d93ae343002a4c8e6f3f32f3cc55a3b6e526496a1e4665478656"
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
