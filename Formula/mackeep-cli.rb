# typed: strict
# frozen_string_literal: true

# Homebrew formula for Mackeep, the terminal version of the backup tool.
# It installs the standalone binary, no Python is needed.
class MackeepCli < Formula
  desc "Backup and keep your application settings in sync"
  homepage "https://github.com/Joynik/Mackeep"
  version "0.34.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Joynik/Mackeep/releases/download/0.34.0/mackeep-cli-0.34.0-macos-arm64.tar.gz"
    sha256 "659d27fea9e95e768ea010cdab9bfabbe3571b2d6f8f69d1e421226faa998328"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/Mackeep/releases/download/0.34.0/mackeep-cli-0.34.0-linux-arm64.tar.gz"
      sha256 "619751d6695ee06f43341443c0d8c26ceb8721030351026b731ce9c7b2e39444"
    else
      url "https://github.com/Joynik/Mackeep/releases/download/0.34.0/mackeep-cli-0.34.0-linux-x86_64.tar.gz"
      sha256 "6aaa11e39f839df1d774d7747801aeb0766e39decd31a2f3453a10dff9a79b75"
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
