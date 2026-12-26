cask "octodeck" do
  version "0.4.0"
  sha256 "d717cfff71d7890b683c741caeceb2a275bce73755ba0b580ef767827df90618"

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
