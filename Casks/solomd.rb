cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.6.8"
  sha256 arm:          "68f72bbd9ffb91f08f7b3293f96f7fa76b9c1fb86064578e847d1a9fa91e9f11",
         intel:        "68f72bbd9ffb91f08f7b3293f96f7fa76b9c1fb86064578e847d1a9fa91e9f11",
         arm64_linux:  "1d55f6132387ea41c07bc302e1218be7cc17e9344aefcc0d0346555a0adc5775",
         x86_64_linux: "742447be169dfae9e05098503194e25f218a359d113089152635a00e06e8b9ff"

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
