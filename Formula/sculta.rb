class Sculta < Formula
  desc "Headless 3D modeling engine and MCP server for AI agents"
  homepage "https://github.com/wrong-nebula/sculta"
  version "0.5.1"
  url "https://github.com/wrong-nebula/sculta/releases/download/v#{version}/sculta-macos-aarch64.tar.gz"
  sha256 "2b716db7aa8a5c8d9ea62dedef3061edc72f3fa901c6db7712acef8a886c61db"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    regex(/^v(\d+\.\d+\.\d+)$/)
    strategy :github_releases do |releases, regex|
      releases.filter_map do |release|
        next if release["draft"] || release["prerelease"]
        next unless release["assets"].any? { |asset| asset["name"] == "sculta-macos-aarch64.tar.gz" }

        release["tag_name"][regex, 1]
      end
    end
  end

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "sculta", "sculta-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sculta --version")
    assert_predicate bin/"sculta-mcp", :executable?
  end
end
