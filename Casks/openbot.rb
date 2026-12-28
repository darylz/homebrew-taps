cask "openbot" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "0.96.9"
  sha256 arm:          "c7a96cb09ddbd4b80795ea212a58b2cc6129a889298b8132b45b9df8f4fd7c19",
         intel:        "f5b2c1363293ec0ecf816c789dfcc2dce7304a1a7ba15466352762be6ee19266",
         arm64_linux:  "fce8883eed901e45aafd449b3228fdae77f14133806da4f2672cfe1856130ab3",
         x86_64_linux: "e3d97a2d3cef79a6b73ebbac0f8485f74265279ebaee59229bd0c93e069fde61"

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
