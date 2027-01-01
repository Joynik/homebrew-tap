cask "openbot" do
  version "0.99.0"
  sha256 "54e5d944e02bc5a4e8e25a9039627351d0735f209dd9946f7eaa35fb82e741e3"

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
