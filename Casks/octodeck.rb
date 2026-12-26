cask "octodeck" do
  version "0.3.0"
  sha256 "8fdac8c11be0e2911e16e50b9c45fed6cfe802a595c310838c2e3c2d8776c87a"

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
