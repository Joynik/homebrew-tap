class Memok < Formula
  desc "Search Obsidian vaults from MCP clients"
  homepage "https://github.com/Joynik/MemOk"
  version "0.2.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :big_sur
    depends_on arch: :arm64
    url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "efd6d5ba6edbbee8d20bb3be09db7ce1631c69e9980194b9bf426fce36975345"
  end

  on_linux do
    on_arm do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "caa72e93e7e669c99e979231a8c301ca4bed1789c1668f58f0d7457e4ba2ba33"
    end

    on_intel do
      url "https://github.com/Joynik/MemOk/releases/download/#{version}/memok-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2139d2ac0a86513d20bce082beeb7d8b828ed7fab8c08216943a58449294e2a9"
    end
  end

  def install
    bin.install "memok"
  end

  test do
    assert_match "memok #{version}", shell_output("#{bin}/memok --version")
  end
end
