cask "openbot" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "0.99.0"
  sha256 arm:          "54e5d944e02bc5a4e8e25a9039627351d0735f209dd9946f7eaa35fb82e741e3",
         intel:        "78d9cada86cd460e4844991998eedc051642d00311b3506616797d64017e0b68",
         arm64_linux:  "dea91e7f3d440ea09f1101897ea1fedc49bc7003bce53e74a9c7234fb058354c",
         x86_64_linux: "7f982ba27fe35c38edede50e931a141126c2423482fedbd15bf6502ecc27d559"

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
