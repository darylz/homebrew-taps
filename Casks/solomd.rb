cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.8.3"
  sha256 arm:          "385edb14eb54783b34e532c2d383126a35c506a4d0b906d7df68c56f776e055a",
         intel:        "385edb14eb54783b34e532c2d383126a35c506a4d0b906d7df68c56f776e055a",
         arm64_linux:  "c871afcd9787d6bdf1d4b10acf1bab460b33353639668c0eb3e50143a99d8eb7",
         x86_64_linux: "1dd70a005edf8884d1a29ed97be0d2155dfd41fd4f0ff382012dd2fd7c8c986e"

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
