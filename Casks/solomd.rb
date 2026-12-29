cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.8.2"
  sha256 arm:          "7a32dd291759d6ea6ca92af9da7f5c23a651278b9520872904f8b48ccf3ef912",
         intel:        "7a32dd291759d6ea6ca92af9da7f5c23a651278b9520872904f8b48ccf3ef912",
         arm64_linux:  "17a3885e72444b309f11ccd8c835daa23c7c2d114195f8e62ffe08cc6487ef18",
         x86_64_linux: "786dabe9983fa0a50b0b33407f43aba9109496113d1fad4c610a014d2c91c7cf"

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
