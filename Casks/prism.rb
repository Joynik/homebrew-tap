cask "prism" do
  version "1.4.5"
  sha256 "3c1782cdb003a1e09925911b6e327c2472df74346f4db7d80bd382c057bbb346"

  url "https://github.com/FortoGraphy/prism-download-manager/releases/download/v#{version}/Prism_#{version}_aarch64.dmg"
  name "Prism"
  desc "Free, open-source IDM alternative for Windows, macOS and Linux — up to 32 connections, browser integration, video & MP3 downloads, torrents, crash-safe resume."
  homepage "https://github.com/FortoGraphy/prism-download-manager"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Prism.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Prism.app"]
  end
end
