class Codegraph < Formula
  desc "Trace code dependencies and change impact from the command line"
  homepage "https://github.com/Joynik/Codegraph"
  url "https://github.com/Joynik/Codegraph/releases/download/0.12.0/codegraph-0.12.0-macos-arm64.tar.gz"
  version "0.12.0"
  sha256 "29a6e87edbf6e3348eb9536752ee8c3ddc05c2ed800f3a771cd0dd80e9984eae"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "codegraph"
    libexec.install "codegraph-native-rust", "codegraph-native-python", "codegraph-native-dart"
    prefix.install "LICENSE-ty", "LICENSE-dart"
    bin.install_symlink "codegraph" => "cg"
  end

  test do
    assert_match "codegraph #{version}", shell_output("#{bin}/codegraph -V")
    assert_match "codegraph #{version}", shell_output("#{bin}/cg -V")
  end
end
