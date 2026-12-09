cask "openbot" do
  version "0.87.0"
  sha256 "ab8925fb20c442c746efbe48b13fc4371f29802d46ce88b9e922a702c3ce22eb"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-arm64.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI agents"
  homepage "https://github.com/nightly-labs/openbot"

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
