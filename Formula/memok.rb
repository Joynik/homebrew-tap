class Memok < Formula
  desc "Search Obsidian vaults from MCP clients"
  homepage "https://github.com/Joynik/MemOk"
  version "0.4.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :big_sur
    depends_on arch: :arm64
    url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "cd9b3d294214d8e480e70c51310590cf559c784ee25db219981c7d9ae382272c"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b9803ef52e3b51ed1c50ef79d28cb965537ce6812d251023f2724cd76643553"
    end

    on_intel do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a4c915a7db59a09c0e9e08a2e80a55dc071a554e42439988fdb8ba911003179"
    end
  end

  def install
    bin.install "memok"
  end

  test do
    assert_match "memok #{version}", shell_output("#{bin}/memok --version")
  end
end
