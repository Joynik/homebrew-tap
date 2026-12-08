cask "voicestudio" do
  version "0.5.10"
  sha256 "518f95d17f6a6373d6829b0cfe22cc964c5350cd41793ff056d74acaf22863e2"

  url "https://github.com/VoiceStudio-Labs/VoiceStudio/releases/download/v#{version}/VoiceStudio-#{version}-mac-arm64.dmg"
  name "VoiceStudio"
  desc "Local AI voice studio for cloning, speech, dubbing, and transcription"
  homepage "https://voicestudio.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura
  depends_on arch: :arm64

  app "VoiceStudio.app"

  caveats <<~EOS
    Requires macOS 13.3 or newer.
    Local voice engines require Apple Silicon.
  EOS
end
