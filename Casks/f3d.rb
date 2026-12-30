cask "f3d" do
  version "4.0.1"
  sha256 "4350a31b5e196d99758d95e9dc785be3bf6ba91509aadba80c50c93b16413097"

  url "https://github.com/f3d-app/f3d/releases/download/v#{version}/F3D-#{version}-macOS-arm64.dmg"
  name "F3D"
  desc "Fast and minimalist 3D viewer"
  homepage "https://github.com/f3d-app/f3d"

  depends_on arch: :arm64
  depends_on :macos

  livecheck do
    url :url
    strategy :github_latest
  end

  app "F3D.app"
end