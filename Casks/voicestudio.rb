cask "voicestudio" do
  version "0.5.9"
  sha256 "bd3341231dc5be8f180e8c88e48d7d8402567a3432766d9a7027c0e465cd9d85"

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
