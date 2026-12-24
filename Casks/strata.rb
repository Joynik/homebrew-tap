cask "strata" do
  version "0.2.41"
  sha256 "98c4a8492cbd54f95bd490415d89012d5d960d297535682b49405eb224f71752"

  url "https://github.com/Niko1221/Strata/releases/download/v#{version}/Strata-#{version}-macos-arm64.dmg"
  name "Strata"
  desc "Big AI models on any consumer hardware: one-click install for Windows / Linux / Mac. Strata inference engine supports all Intel, AMD, Nvidia and Apple hardware."
  homepage "https://github.com/Niko1221/Strata"

  depends_on arch: :arm64
  depends_on :macos

  livecheck do
    url :url
    regex(/^v(\d+\.\d+\.\d+)$/i)
    strategy :github_releases do |releases, regex|
      # Strata can publish releases for other platforms without a macOS DMG.
      releases.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        version = release["tag_name"]&.[](regex, 1)
        next unless version

        version if release["assets"].any? { |asset| asset["name"] == "Strata-#{version}-macos-arm64.dmg" }
      end
    end
  end

  app "strata.app"
end
