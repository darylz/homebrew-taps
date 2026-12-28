cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.8.1"
  sha256 arm:          "87a2866ab111c7693e59f4b0cd9f28f073e7eb431d9f41606eeb62d4a5fef52a",
         intel:        "87a2866ab111c7693e59f4b0cd9f28f073e7eb431d9f41606eeb62d4a5fef52a",
         arm64_linux:  "c60efc54d418bbc77da9bb5b2852a35b3bd8d8f060427efab88d6477f8ce41d5",
         x86_64_linux: "d125cf78eed26786926dd15456223678df8cdfaf66f64b52cbf79efd5bce547d"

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
