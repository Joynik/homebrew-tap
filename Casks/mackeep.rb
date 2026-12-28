cask "mackeep" do
  version "0.34.0"
  sha256 "80fdcaf7c0ebc858e305cf31295c3bd06ea596d30b68631699492fc541a7c251"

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