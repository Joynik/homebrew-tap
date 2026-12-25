# typed: strict
# frozen_string_literal: true

# Homebrew formula for Mackeep, the terminal version of the backup tool.
# It installs the standalone binary, no Python is needed.
class MackeepCli < Formula
  desc "Backup and keep your application settings in sync"
  homepage "https://github.com/Joynik/Mackeep"
  version "0.32.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Joynik/Mackeep/releases/download/0.32.0/mackeep-cli-0.32.0-macos-arm64.tar.gz"
    sha256 "6aa1d79e929c3cc370a9292662ba7d03bdd116925e4e5bdc2c87d1b3fe22e53a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/Mackeep/releases/download/0.32.0/mackeep-cli-0.32.0-linux-arm64.tar.gz"
      sha256 "b2518306ac5521770fd36d08bfdb1c2f71cf4e041a341406c909f41a357a98bd"
    else
      url "https://github.com/Joynik/Mackeep/releases/download/0.32.0/mackeep-cli-0.32.0-linux-x86_64.tar.gz"
      sha256 "86d890b6f983e8d18fe42a40eca246c89fd182d05c8f6fe1ad0fc32f0557e21a"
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
