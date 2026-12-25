cask "mackeep" do
  version "0.32.0"
  sha256 "89fdc72c76fa8d03c9514cae42c408f5add334a4a7820e42012eacea51c5abe8"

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