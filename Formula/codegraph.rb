class Codegraph < Formula
  desc "Trace code dependencies and change impact from the command line"
  homepage "https://github.com/Joynik/Codegraph"
  url "https://github.com/Joynik/Codegraph/releases/download/0.8.0/codegraph-0.8.0-macos-arm64.tar.gz"
  version "0.8.0"
  sha256 "1d338eef0390c9a1a0a8810c48003998fa56c889d4b8df0a6a69ec5a907de813"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "codegraph"
    libexec.install "codegraph-native-rust", "codegraph-native-python"
    prefix.install "LICENSE-ty"
    bin.install_symlink "codegraph" => "cg"
  end

  test do
    assert_match "codegraph #{version}", shell_output("#{bin}/codegraph -V")
    assert_match "codegraph #{version}", shell_output("#{bin}/cg -V")
  end
end
