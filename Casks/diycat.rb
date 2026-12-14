cask "diycat" do
  version "0.4.0"
  sha256 "d6b4d6f4f0d566581774d342017f47e76e21d83d9b26a3acaea870f033fbb574"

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
