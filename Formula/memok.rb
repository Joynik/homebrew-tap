class Memok < Formula
  desc "Search Obsidian vaults from MCP clients"
  homepage "https://github.com/Joynik/MemOk"
  version "0.3.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :big_sur
    depends_on arch: :arm64
    url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "6f9dcd501e220be197de6c173f52638fed57c851a14e260cd17650a5f40a0b9e"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "738a8b1d7952341af9b8dceb0bbc14a87f643db9bdb1aa48df517241ca53be76"
    end

    on_intel do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e880975c175b5f58215906765d84819aa0856bc9cb10b507654712855d864222"
    end
  end

  def install
    bin.install "memok"
  end

  test do
    assert_match "memok #{version}", shell_output("#{bin}/memok --version")
  end
end
