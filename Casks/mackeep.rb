cask "mackeep" do
  version "0.31.3"
  sha256 "471c30d3b2832a0ecc78c9064d0141df707853c800745e3b53e8951696232492"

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