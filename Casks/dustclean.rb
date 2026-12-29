cask "dustclean" do
  version "0.2.0"
  sha256 "d280d176f79cd5fc8c7f7b4973749353df016ed060d68d74bf627a8bc29b7fd6"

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
