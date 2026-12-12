class CadcraftCli < Formula
  desc "CADCraft: computer-aided design and drafting — an open-source, clean-room CAD application in pure Rust"
  homepage "https://github.com/storytold/cadcraft/"
  version "0.21.0"

  on_macos do
    url "https://github.com/storytold/cadcraft/releases/download/v#{version}/cadcraft-cli-#{version}-macos-universal.zip"
    sha256 "18419d96cc384c04c1939c35e3e73fd1958f195440a36d67004469122ff4b202"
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
