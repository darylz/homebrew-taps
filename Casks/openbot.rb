cask "openbot" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "0.98.0"
  sha256 arm:          "38f91a4d6ba5bfa562b91a3cd336f226d666b672b3b705e29a2f951646f0deeb",
         intel:        "5e4857aa0a4cf99826c4be999aab2d0593de1cc5d1478bd646c3393713df9cc2",
         arm64_linux:  "8fc9b9af8dda6ed87358539a882985516793b646e10e2473516296f171ba40dc",
         x86_64_linux: "e04d33d080ab6ed7722d41ab78fb90528d9eb913b09cb9c37eafaed291632272"

  filename = "OpenBot-#{version}-#{arch}.#{os}"
  url "https://github.com/openbot-hub/openbot/releases/download/v#{version}/#{filename}"
  name "OpenBot"
  desc "Desktop AI assistant with screen context and computer control"
  homepage "https://github.com/openbot-hub/openbot/"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    app "OpenBot.app"
  end

  on_linux do
    app_image filename, target: "OpenBot.AppImage"
  end
end
