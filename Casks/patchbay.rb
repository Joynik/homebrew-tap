cask "patchbay" do
  version "0.5.0"
  sha256 "68575a3137a7a9a66cb27e2a680add60357b3d06327f7e3fdae60cbefae4e8e6"

  url "https://github.com/Joynik/Patchbay/releases/download/#{version}/Patchbay-#{version}-macos-arm64.zip"
  name "Patchbay"
  desc "Manage MCP server configurations across AI agents"
  homepage "https://github.com/Joynik/Patchbay"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Patchbay.app"
end
