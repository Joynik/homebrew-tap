cask "burnish" do
  version "0.2.0"
  sha256 "03ae96262b9d9938a1c8dfa6f7464dd23e3aa0d068fd669b55dc52e84e39269e"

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
