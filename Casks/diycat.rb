cask "diycat" do
  version "0.6.0"
  sha256 "8768d2e8a65edb89547b5c55ef20af40ca35a554a66f41758031823a9bcda9c4"

  url "https://github.com/Joynik/DIYCat/releases/download/#{version}/DIYCat-#{version}-macos-arm64.dmg"
  name "DIYCat"
  desc "Local catalog for electronic components and DIY projects"
  homepage "https://github.com/Joynik/DIYCat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "DIYCat.app"
  binary "#{appdir}/DIYCat.app/Contents/MacOS/diycat"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DIYCat.app"]
  end
end
