cask "dustclean" do
  version "0.3.2"
  sha256 "1c2272f4249e4395bd4066b995a46c56945aefb1428c8e6bb685d768c3842c88"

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
