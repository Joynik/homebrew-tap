# typed: strict
# frozen_string_literal: true

# Homebrew formula for Mackeep, the terminal version of the backup tool.
# It installs the standalone binary, no Python is needed.
class MackeepCli < Formula
  desc "Backup and keep your application settings in sync"
  homepage "https://github.com/Joynik/Mackeep"
  version "0.29.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Joynik/Mackeep/releases/download/0.29.0/mackeep-cli-0.29.0-macos-arm64.tar.gz"
    sha256 "f575a0fcbfe1f60e21f17eba06ffa48377561871e4180fc57e5d3521a40faf10"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/Mackeep/releases/download/0.29.0/mackeep-cli-0.29.0-linux-arm64.tar.gz"
      sha256 "660f22f9ee9327cc404b98cad4ba89aceaaab43af809496d73fbe5058a09c209"
    else
      url "https://github.com/Joynik/Mackeep/releases/download/0.29.0/mackeep-cli-0.29.0-linux-x86_64.tar.gz"
      sha256 "7948118af17ad3d8230c59972316d874af55e5a82ba96d75af285d11e59e0bc9"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    # The package is a folder: the binary needs the runtime next to it.
    # Homebrew unpacks the folder of the package, so its content is here.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"mackeep-cli" => "mackeep-cli"
    # The alias, kept until the desktop version takes the name
    bin.install_symlink libexec/"mackeep-cli" => "mackeep"
  end

  test do
    assert_match "Mackeep", shell_output("#{bin}/mackeep-cli --version")
  end
end
