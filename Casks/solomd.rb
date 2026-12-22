cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.6.7"
  sha256 arm:          "c5f2493864e87fcf66cc5c9617da4faa9d7ae9239e24dbc8407fec0cad94755a",
         intel:        "c5f2493864e87fcf66cc5c9617da4faa9d7ae9239e24dbc8407fec0cad94755a",
         arm64_linux:  "f49fc13ef07391c9aafb0368582ed13b8cece2ab78fc104e441563782d73719b",
         x86_64_linux: "4d701571dd6fdfe531ea65ac86483bae6ded7acb908cb499f2f042f7c6431d50"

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
