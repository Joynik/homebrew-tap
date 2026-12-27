cask "disktree" do
  version "0.11.0"
  sha256 "942f2508fbbbd6901f796494492b16250d52227155b0ab59f6a5a446b033600b"

  url "https://github.com/tobi/disktree/releases/download/v#{version}/disktree-#{version}-aarch64-macos.zip"
  name "disktree"
  desc "A treemap for finding and removing what fills your disk, for Omarchy. Rust + GPUI."
  homepage "https://github.com/tobi/disktree"

  depends_on arch: :arm64
  depends_on :macos

  livecheck do
    url :url
    strategy :github_latest
  end

  app "disktree.app"
end