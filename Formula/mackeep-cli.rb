# typed: strict
# frozen_string_literal: true

# Homebrew formula for Mackeep, the terminal version of the backup tool.
# It installs the standalone binary, no Python is needed.
class MackeepCli < Formula
  desc "Backup and keep your application settings in sync"
  homepage "https://github.com/Joynik/Mackeep"
  version "0.30.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Joynik/Mackeep/releases/download/0.30.0/mackeep-cli-0.30.0-macos-arm64.tar.gz"
    sha256 "5ca4c811a349859bf5f30af0af8fd865588fb0adcc7a2c7da308f1325cea15b6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/Mackeep/releases/download/0.30.0/mackeep-cli-0.30.0-linux-arm64.tar.gz"
      sha256 "712b7a30b303c2b8739b3d949ce5a8c9494d7e2a7a1363876353b512b8aa9364"
    else
      url "https://github.com/Joynik/Mackeep/releases/download/0.30.0/mackeep-cli-0.30.0-linux-x86_64.tar.gz"
      sha256 "ec363b98e0f83f355fbbfb9252a2ff24bf91126463365e3607f19a7d3ee3288b"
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
