class CadcraftCli < Formula
  desc "CADCraft: computer-aided design and drafting — an open-source, clean-room CAD application in pure Rust"
  homepage "https://github.com/storytold/cadcraft/"
  version "0.22.1"

  on_macos do
    url "https://github.com/storytold/cadcraft/releases/download/v#{version}/cadcraft-cli-#{version}-macos-universal.zip"
    sha256 "30d12d48a84a1551c99e2b67d4ab0bcd45c612ffc29da9e4e70206cdf4cdba29"
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "cadcraft-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cadcraft-cli --version")
  end
end
