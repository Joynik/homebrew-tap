# typed: strict
# frozen_string_literal: true

# Homebrew formula for Mackeep, the terminal version of the backup tool.
# It installs the standalone binary, no Python is needed.
class MackeepCli < Formula
  desc "Backup and keep your application settings in sync"
  homepage "https://github.com/Joynik/Mackeep"
  version "0.31.5"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Joynik/Mackeep/releases/download/0.31.5/mackeep-cli-0.31.5-macos-arm64.tar.gz"
    sha256 "859440995d304ba88db1282a48e9bf5d59b7cc210778a8276d583454c51dbcbc"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/Mackeep/releases/download/0.31.5/mackeep-cli-0.31.5-linux-arm64.tar.gz"
      sha256 "1a4cc744b09730e71ad07151b761812e52e5a5e5d25e9eea6a2236f2ff4af917"
    else
      url "https://github.com/Joynik/Mackeep/releases/download/0.31.5/mackeep-cli-0.31.5-linux-x86_64.tar.gz"
      sha256 "b719a50de95a53a58ea32b886305dae298dc716f96dae38ade1cd1fd92562c79"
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
