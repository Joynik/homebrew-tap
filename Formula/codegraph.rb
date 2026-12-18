class Codegraph < Formula
  desc "Trace code dependencies and change impact from the command line"
  homepage "https://github.com/Joynik/Codegraph"
  url "https://github.com/Joynik/Codegraph/releases/download/0.2.0/codegraph-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "4398c8c97fb9b79469d2b08f9ecb64b4df485ee8f213d4d621e7e3d959cce83e"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "codegraph"
    bin.install_symlink "codegraph" => "cg"
  end

  test do
    assert_match "codegraph #{version}", shell_output("#{bin}/codegraph -V")
    assert_match "codegraph #{version}", shell_output("#{bin}/cg -V")
  end
end
