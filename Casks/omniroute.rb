cask "omniroute" do
  version "3.8.56"
  sha256 "40e7491659dccec03cd1204d0b224151ea78be3c50275d08d60c76331748a574"

  url "https://github.com/cheaper-inference/OmniRoute/releases/download/v#{version}/OmniRoute-#{version}-arm64.dmg"
  name "OmniRoute"
  desc "The Free AI Gateway"
  homepage "https://github.com/cheaper-inference/OmniRoute"

  depends_on :macos

  livecheck do
    url :url
    strategy :github_latest
  end

  app "omniroute.app"
end