class Codegraph < Formula
  desc "Trace code dependencies and change impact from the command line"
  homepage "https://github.com/Joynik/Codegraph"
  url "https://github.com/Joynik/Codegraph/releases/download/0.9.0/codegraph-0.9.0-macos-arm64.tar.gz"
  version "0.9.0"
  sha256 "c50ae34d5c6912fa85d9525aeffb8ff9f0c32f6ca49ae1aca5eccfcc7fe42b6e"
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
