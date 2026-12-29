cask "dustclean" do
  version "0.3.0"
  sha256 "3576543c3f76249a1b9dde9bacdf7df19e87c9e575bde8c928f7e45f508b0292"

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
