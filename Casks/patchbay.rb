cask "patchbay" do
  version "0.6.0"
  sha256 "fcb3fc56c15e202611792f895d27e07fe52078ddc2f99441ef312486e3bf094b"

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
