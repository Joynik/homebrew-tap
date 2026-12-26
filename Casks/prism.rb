cask "prism" do
  version "1.4.4"
  sha256 "d2839a468ca235c09054c619a18e4895b42d23acb8947040821d971839d3890b"

  url "hhttps://github.com/FortoGraphy/prism-download-manager/releases/download/v#{version}/Prism_#{version}_aarch64.dmg"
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
