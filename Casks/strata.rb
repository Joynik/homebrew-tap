cask "strata" do
  version "0.2.42"
  sha256 "b674b0d3c53e7d295e5efcbc4d4218ec0f920dc4aed8b50806530c3485ccc957"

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
