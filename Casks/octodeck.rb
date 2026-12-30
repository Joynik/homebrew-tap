cask "octodeck" do
  version "0.5.0"
  sha256 "265fd4752011e6ecbf953ca2c2036d57822f8885473286bf1890d7bd9a12f050"

  url "https://github.com/Joynik/OctoDeck/releases/download/#{version}/OctoDeck-#{version}-macos-arm64.dmg"
  name "OctoDeck"
  desc "Manage Homebrew packages, global tools and developer utilities"
  homepage "https://github.com/Joynik/OctoDeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "OctoDeck.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OctoDeck.app"]
  end
end
