cask "mackeep" do
  version "0.30.0"
  sha256 "a55e4dc8bfa7d0a3c953a0926ce1a288375ce01d737b5fe190156de05c6fd0f4"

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