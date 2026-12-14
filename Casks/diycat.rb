cask "diycat" do
  version "0.3.0"
  sha256 "ed2eed34fadbaa85c3c8fe41d52d7132aa2c41fb1e40b9401a440d25fd91ebec"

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
