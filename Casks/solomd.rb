cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.7.5"
  sha256 arm:          "5fb6a89e9a4b454cc4d6563ea4df7395ec78ad531573715f1d952d30d1d1d4c6",
         intel:        "5fb6a89e9a4b454cc4d6563ea4df7395ec78ad531573715f1d952d30d1d1d4c6",
         arm64_linux:  "3dc553b93141487dad18260c1fa7a34bdace3d124042c662e06b57a60cb172a1",
         x86_64_linux: "a64f4c1b5995e31f1648e83f8db138106cb1c87498730cf3a04029dc2f50b0dc"

  filename = "SoloMD_#{version}_#{os}"
  url "https://github.com/zhitongblog/solomd/releases/download/v#{version}/#{filename}"
  name "SoloMD"
  desc "Markdown editor and bridge to your LLM"
  homepage "https://solomd.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :big_sur

    app "SoloMD.app"

    zap trash: [
      "~/Library/Application Support/app.solomd",
      "~/Library/Caches/app.solomd",
      "~/Library/Caches/homebrew-solomd",
      "~/Library/Preferences/app.solomd.plist",
      "~/Library/Saved Application State/app.solomd.savedState",
      "~/Library/WebKit/app.solomd",
    ]
  end

  on_linux do
    app_image filename, target: "SoloMD.AppImage"

    zap trash: "~/.cache/homebrew-solomd"
  end
end
