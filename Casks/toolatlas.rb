cask "toolatlas" do
  version "0.1.0"
  sha256 "0a1b372c32464b6b7ef1876a396f69ad39c4ccc5a7f7342174fcd5f7a4d6304b"

  url "https://github.com/Joynik/ToolAtlas/releases/download/#{version}/ToolAtlas-#{version}-macos-arm64.dmg"
  name "ToolAtlas"
  desc "Manage Homebrew packages, global tools and developer utilities"
  homepage "https://github.com/Joynik/ToolAtlas"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "ToolAtlas.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ToolAtlas.app"]
  end
end
