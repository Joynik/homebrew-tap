# typed: strict
# frozen_string_literal: true

# Homebrew formula for Mackeep, the terminal version of the backup tool.
# It installs the standalone binary, no Python is needed.
class MackeepCli < Formula
  desc "Backup and keep your application settings in sync"
  homepage "https://github.com/Joynik/Mackeep"
  version "0.31.3"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Joynik/Mackeep/releases/download/0.31.3/mackeep-cli-0.31.3-macos-arm64.tar.gz"
    sha256 "3fe05bd072afef3f055ee10a979efc35834db480a876ab60850bebb6bb5d2426"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/Mackeep/releases/download/0.31.3/mackeep-cli-0.31.3-linux-arm64.tar.gz"
      sha256 "6433af0f2234af0d11f6979146e0cb641cf025a12a938ce76cb3e0dfb715d024"
    else
      url "https://github.com/Joynik/Mackeep/releases/download/0.31.3/mackeep-cli-0.31.3-linux-x86_64.tar.gz"
      sha256 "c35f27ced89bb595adf5e0538599e263b782fe3c3c76343181f2189cafe814a6"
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
