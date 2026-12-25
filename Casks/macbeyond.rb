cask "macbeyond" do
  version "0.3.2"
  sha256 "bc3a39002dd528d3e68c335adac6cf26bee27b8e8cbc12c23a7e3bfcbb23ec21"

  url "https://github.com/Joynik/MacBeyond/releases/download/#{version}/MacBeyond-#{version}-macos-arm64.dmg"
  name "MacBeyond"
  desc "Finder actions and macOS menu bar utilities"
  homepage "https://github.com/Joynik/MacBeyond"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "MacBeyond.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/MacBeyond.app"]
  end

  uninstall quit: "local.macbeyond.app"
end
