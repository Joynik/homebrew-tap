cask "burnish" do
  version "0.3.0"
  sha256 "d2839a468ca235c09054c619a18e4895b42d23acb8947040821d971839d3890b"

  url "https://github.com/Joynik/Burnish/releases/download/#{version}/Burnish-#{version}-macos-arm64.dmg"
  name "Burnish"
  desc "Run offline code checks and compare diagnostics across projects"
  homepage "https://github.com/Joynik/Burnish"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Burnish.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Burnish.app"]
  end
end
