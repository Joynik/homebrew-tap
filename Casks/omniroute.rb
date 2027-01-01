cask "omniroute" do
  version "3.8.57"
  sha256 "842f8152f5e163dbb34f33f19f5b958bc2f99a7ab0965c155505388f434ebcd2"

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