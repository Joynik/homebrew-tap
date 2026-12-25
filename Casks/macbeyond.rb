cask "macbeyond" do
  version "0.3.0"
  sha256 "33c9b343d92bd5a637671a80e1ee5181df2937a52e241402884ea43485e6b96f"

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
end
