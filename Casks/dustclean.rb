cask "dustclean" do
  version "0.3.1"
  sha256 "9487c3d1f975bf970744de54bfd6218b6605d6211df00a34b83d4bc6d7856a73"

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
