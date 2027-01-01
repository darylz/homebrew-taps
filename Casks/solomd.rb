cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.8.4"
  sha256 arm:          "971b29b7e978a7c74f64bc3b71446921056bb0534716b9aebf4a2a2f2d44e293",
         intel:        "971b29b7e978a7c74f64bc3b71446921056bb0534716b9aebf4a2a2f2d44e293",
         arm64_linux:  "bfa2f55ba700f1e3c79e966e2f7ae09b10199f163e76afb24c3d057400274f3c",
         x86_64_linux: "2a5e10bf9e515c5381fbd1b763cab2c830540ea67ee72f5ea8ed9d1bf05185b9"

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
