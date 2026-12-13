cask "macbeyond" do
  version "0.2.0"
  sha256 "1fb8dd655d51e3327271cb26787f41dd3972013fa95def5614a891689c6d0769"

  url "https://github.com/Joynik/MacBeyond/releases/download/#{version}/MacBeyond-#{version}-macos-arm64.dmg"
  name "MacBeyond"
  desc "Finder actions and macOS menu bar utilities"
  homepage "https://github.com/Joynik/MacBeyond"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "MacBeyond.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/MacBeyond.app"]
  end
end
