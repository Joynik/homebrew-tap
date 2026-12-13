cask "virustotal" do
  version "1.5.4"
  sha256 "be6a482415ba5194bd4e91f6de3b7e74e85b5a78dfd4489c00bb344163eb048d"

  url "https://github.com/Jerry23011/VirusTotal-macOS/releases/download/#{version}/VirusTotal.dmg"
  name "virustotal"
  desc "An elegant VirusTotal client built with Swift and SwiftUI"
  homepage "https://github.com/Jerry23011/VirusTotal-macOS/"

  depends_on :macos

  livecheck do
    url :url
    strategy :github_latest
  end

  app "virustotal.app"

  zap trash: [
    "~/Library/Application Scripts/org.eu.moyuapp.VirusTotal",
    "~/Library/Application Support/org.eu.moyuapp.VirusTotal",
    "~/Library/Caches/org.eu.moyuapp.VirusTotal",
    "~/Library/HTTPStorages/org.eu.moyuapp.VirusTotal",
    "~/Library/Preferences/org.eu.moyuapp.VirusTotal.plist",
    "~/Library/Saved Application State/org.eu.moyuapp.VirusTotal.savedState",
  ]
end