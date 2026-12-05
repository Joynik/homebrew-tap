cask "strata" do
  version "0.2.28"
  sha256 "a784fc7a2e9233c951d279f0e80669046e268ee072d88a85dec246814da9548b"

  url "https://github.com/Niko1221/Strata/releases/download/v#{version}/Strata-#{version}-macos-arm64.dmg"
  name "Strata"
  desc "Big AI models on any consumer hardware: one-click install for Windows / Linux / Mac. Strata inference engine supports all Intel, AMD, Nvidia and Apple hardware."
  homepage "https://github.com/Niko1221/Strata"

  depends_on :macos

  livecheck do
    url :url
    strategy :github_latest
  end

  app "strata.app"
end