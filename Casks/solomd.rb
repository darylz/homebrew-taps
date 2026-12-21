cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.6.5"
  sha256 arm:          "dbb1dcee665d6a47d4c40147c94d88d94f7a350d288ab2a37d0b311f3dc6bf1e",
         intel:        "dbb1dcee665d6a47d4c40147c94d88d94f7a350d288ab2a37d0b311f3dc6bf1e",
         arm64_linux:  "9427cbab443a124d80e75f1df879790b955530aa50aab4a08e5b55a7803978a6",
         x86_64_linux: "aab0a9d6168ecf79a0f216fabd73492410c3ad3caf6ff60718d574f2555eb713"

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
