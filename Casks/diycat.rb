cask "diycat" do
  version "0.7.0"
  sha256 "75330de6e7a55c2dca5e5916c6fd69e5636c3b330a5826ecd8523790f937cdba"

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
