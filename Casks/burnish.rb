cask "burnish" do
  version "0.1.0"
  sha256 "913ea445fe0de225388ec84acb01b932c1af84354551ddac4844dd750f729f13"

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
