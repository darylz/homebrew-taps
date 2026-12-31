cask "openbot" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "0.98.1"
  sha256 arm:          "aade97a87f5499b1e5e51c0bb71a0419fcb270d9b26e735bcb7cc2b46772d260",
         intel:        "b822d6a27cd87c431035e5cef63c210bedb93f81817f3624284395e2bb44ec4a",
         arm64_linux:  "826bdb2e4ef66b5bc74c86e60befe40db96ce3ddc51a244f2b474f418be8a9af",
         x86_64_linux: "0033464caeceb546ed0712f79052eba279d1d04f6cadc4e689b66b846507ee00"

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
