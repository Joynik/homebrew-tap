cask "dustclean" do
  version "0.1.0"
  sha256 "1c87fa9b7f4b116133d4d6353faa388e2daac4bdbaff891d41bf2af21ec769f5"

  url "https://github.com/Joynik/DustClean/releases/download/#{version}/DustClean-#{version}-macos-arm64.dmg"
  name "DustClean"
  desc "Preview and clean selected files, folders and developer caches"
  homepage "https://github.com/Joynik/DustClean"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "DustClean.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DustClean.app"]
  end
end
