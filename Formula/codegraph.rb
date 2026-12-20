class Codegraph < Formula
  desc "Trace code dependencies and change impact from the command line"
  homepage "https://github.com/Joynik/Codegraph"
  url "https://github.com/Joynik/Codegraph/releases/download/0.6.1/codegraph-0.6.1-macos-arm64.tar.gz"
  version "0.6.1"
  sha256 "3b9e6b644a79b15ad6ce66e738b53f9aa69f29ba4480be5c37df2d1850cdb020"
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
