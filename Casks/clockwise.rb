cask "clockwise" do
  version "0.1.0"
  sha256 "feb2de910ed920222768c7e2a85018cd87913614b07f0a7ac60a55d3b939313f"

  url "https://github.com/verrchu/clockwise/releases/download/v#{version}/Clockwise-#{version}-arm64.zip"
  name "Clockwise"
  desc "Local time tracker with a floating timer and calendar"
  homepage "https://github.com/verrchu/clockwise/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Clockwise.app"
end
