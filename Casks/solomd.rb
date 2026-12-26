cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.7.4"
  sha256 arm:          "4b4f66a4668b78e84d9700ab403b2f5fcda02586d13444442c33a7c8121883f9",
         intel:        "4b4f66a4668b78e84d9700ab403b2f5fcda02586d13444442c33a7c8121883f9",
         arm64_linux:  "70f00873ae3ab93518347fd8d32a756d3b908fb7c7441550f7154f59845adabb",
         x86_64_linux: "09f7f65524e77de2b80bbda01197f80ecad84f96d1e8958f7285c377ab21bb93"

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
