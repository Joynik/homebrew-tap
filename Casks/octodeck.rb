cask "octodeck" do
  version "0.2.0"
  sha256 "937eb6db15f94efc3171e7b9e097d161e71f397e263b0783c18560ab78dc1532"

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
