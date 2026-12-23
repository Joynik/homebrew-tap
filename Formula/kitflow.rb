# frozen_string_literal: true

class Kitflow < Formula
  desc "Start projects and maintain configuration standards"
  homepage "https://github.com/Joynik/KitFlow"
  version "0.25.1"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/Joynik/KitFlow/releases/download/0.25.1/kitflow-0.25.1-macos-arm64.tar.gz"
    sha256 "68827340888ec419a9a9af094bc7b69e52f3d58aeba6cc8b802d82bd52d78864"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/KitFlow/releases/download/0.25.1/kitflow-0.25.1-linux-arm64.tar.gz"
      sha256 "1d089716cc1ed9136e1732448706d4ae8e3fea512cb4d823b841bf13f883b7ca"
    else
      url "https://github.com/Joynik/KitFlow/releases/download/0.25.1/kitflow-0.25.1-linux-x86_64.tar.gz"
      sha256 "cb756db22f36f175646586cd5f6abbdb9b940d5134f71b40c0b7dcef935eaa3d"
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
