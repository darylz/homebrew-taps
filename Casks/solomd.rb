cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.8.0"
  sha256 arm:          "ba917d1555a1f95024c6106aed908f6f9b329a1dc9ad2ed102a1ce283d3924e7",
         intel:        "ba917d1555a1f95024c6106aed908f6f9b329a1dc9ad2ed102a1ce283d3924e7",
         arm64_linux:  "c69e7606042c965b0c8d11cad94dc241c13fe6c3866c7c2a477b165427e759bf",
         x86_64_linux: "fc37663b9678b9b651f862a618f5239c03164b66c3698b82bdfcb77cd6fd807d"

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
