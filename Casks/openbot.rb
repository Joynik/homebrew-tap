cask "openbot" do
  version "0.96.7"
  sha256 "379e98f7b0e14495527fc4880ae2a2a841e0fa4ee8f5a46552a820d968b38ea1"

  url "https://github.com/openbot-hub/openbot/releases/download/v#{version}/OpenBot-#{version}-arm64.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI agents"
  homepage "https://github.com/openbot-hub/openbot/"

  livecheck do
    url :homepage
    regex(/^v(\d+\.\d+\.\d+)$/i)
    strategy :github_releases do |releases, regex|
      releases.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        version = release["tag_name"]&.[](regex, 1)
        next unless version

        version if release["assets"].any? { |asset| asset["name"] == "OpenBot-#{version}-arm64.dmg" }
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "OpenBot.app"
end
