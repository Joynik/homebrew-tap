class Memok < Formula
  desc "Search Obsidian vaults from MCP clients"
  homepage "https://github.com/Joynik/MemOk"
  version "0.6.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :big_sur
    depends_on arch: :arm64
    url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "b050e97ccfe18e87fba5f103b672270b295c6b8a0c5f527ab0349d78a7fb992e"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d892fd98c2e451d8d470f046ba50141062df9b965414523cc1e67079a8b7d19"
    end

    on_intel do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb3c5ad3453ae6d6c8d74302dc49e2fdf0a428732569715d2734032679c5ecef"
    end
  end

  def install
    bin.install "memok"
  end

  test do
    assert_match "memok #{version}", shell_output("#{bin}/memok --version")
  end
end
