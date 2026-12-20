class Codegraph < Formula
  desc "Trace code dependencies and change impact from the command line"
  homepage "https://github.com/Joynik/Codegraph"
  url "https://github.com/Joynik/Codegraph/releases/download/0.6.0/codegraph-0.6.0-macos-arm64.tar.gz"
  version "0.6.0"
  sha256 "a14d123b87e4a4a39dd3df74937a84ab750ae674d5e99cc3a30d953f00b856d5"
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
