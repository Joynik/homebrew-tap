cask "diycat" do
  version "0.5.0"
  sha256 "330b8c25d21709ac6c6ba9b4506453316bb83b0d283e18135305fb7de2f6f5cb"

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
