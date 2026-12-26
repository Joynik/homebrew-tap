cask "burnish" do
  version "0.4.1"
  sha256 "c26bae0eeda0a92b4bc2f9f4cf47c689841238721e22fed7019225ca4232b64f"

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
