class Memok < Formula
  desc "Search Obsidian vaults from MCP clients"
  homepage "https://github.com/Joynik/MemOk"
  version "0.5.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :big_sur
    depends_on arch: :arm64
    url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "9ad955a2c122c15f37a34607eb7ef9d65213874f89713f5485a1bca2142fcba5"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecb5ad622c2c4666c1873f12b12750b3a699001d175791e7babee335b7ead574"
    end

    on_intel do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e902950876312ca92a47339e5f933996554e0229e168ec9363aab49223a9da1"
    end
  end

  def install
    bin.install "memok"
  end

  test do
    assert_match "memok #{version}", shell_output("#{bin}/memok --version")
  end
end
