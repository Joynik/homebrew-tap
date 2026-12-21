class Codegraph < Formula
  desc "Trace code dependencies and change impact from the command line"
  homepage "https://github.com/Joynik/Codegraph"
  url "https://github.com/Joynik/Codegraph/releases/download/0.8.1/codegraph-0.8.1-macos-arm64.tar.gz"
  version "0.8.1"
  sha256 "8995c4ad5851493e3138423c789db480ae42ffb14e0e98b97e574becdf4051e9"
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
