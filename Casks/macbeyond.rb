cask "macbeyond" do
  version "0.1.1"
  sha256 "8fb043a69d6cec6fa67b367d62fa55979a66df126c67b26d596716dcce4e1c62"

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
