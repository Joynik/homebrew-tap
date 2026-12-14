cask "mackeep" do
  version "0.28.0"
  sha256 "5b12a1f2a0c838ca4dbbfe7fbe50ad40e52bc01eddf6590aa58f57f3546a5efd"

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
end