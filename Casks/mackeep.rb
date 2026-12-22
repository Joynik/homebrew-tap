cask "mackeep" do
  version "0.31.5"
  sha256 "61507d5d301a332ca6431cf2f809ec60ae730e7f089294250b51d9bb7c7f53b4"

  url "https://github.com/Joynik/Mackeep/releases/download/#{version}/Mackeep-#{version}-macos-arm64.dmg"
  name "Mackeep"
  desc "Backup and keep your application settings in sync"
  homepage "https://github.com/Joynik/Mackeep"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Mackeep.app"
  binary "#{appdir}/Mackeep.app/Contents/Resources/mackeep-cli/mackeep-cli"
end