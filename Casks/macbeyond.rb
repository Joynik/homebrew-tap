cask "macbeyond" do
  version "0.1.2"
  sha256 "b7a461d223d5f38fe8e3dd4660c2f77b730a4fd417d2bd6656d5433436f9621d"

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
