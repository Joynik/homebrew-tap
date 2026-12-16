# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.24.0"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.24.0/kitflow-0.24.0-macos-arm64.tar.gz"
    sha256 "4b94ffd7b5dfeac056a38db59dcffaaf20c6f18c0c8c37de3acaa4f3cfb395d4"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.24.0/kitflow-0.24.0-linux-arm64.tar.gz"
      sha256 "6c661c240441ed7fe1b651a1aa54123639e32552627f6f8ba176baa9d3fe9ca9"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.24.0/kitflow-0.24.0-linux-x86_64.tar.gz"
      sha256 "acc87c36302c30cd135d97d207c5e50191fee4767a3aab702833900748d0ab4e"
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
