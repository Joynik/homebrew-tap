# typed: strict
# frozen_string_literal: true

# Homebrew formula for Mackeep, the terminal version of the backup tool.
# It installs the standalone binary, no Python is needed.
class MackeepCli < Formula
  desc "Backup and keep your application settings in sync"
  homepage "https://github.com/Joynik/Mackeep"
  version "0.28.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Joynik/Mackeep/releases/download/0.28.0/mackeep-cli-0.28.0-macos-arm64.tar.gz"
    sha256 "b41bd7eda7c06571b58f36d8f3da3462a3961e39587eb3064285258da8cf97b3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Joynik/Mackeep/releases/download/0.28.0/mackeep-cli-0.28.0-linux-arm64.tar.gz"
      sha256 "d14e3dce0439eadf2576c886b99b21152b0ea6dd69a3fce713173c9badab43bb"
    else
      url "https://github.com/Joynik/Mackeep/releases/download/0.28.0/mackeep-cli-0.28.0-linux-x86_64.tar.gz"
      sha256 "09b18da1dc2f55fa5d852e1419e5dc2e093c8ad897b39541789acbf6d7fbbe24"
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
