cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.7.2"
  sha256 arm:          "92453b200c900a6a3b2cafa68d0437487c7e1fbaa80a614826e79cc5ea3bc064",
         intel:        "92453b200c900a6a3b2cafa68d0437487c7e1fbaa80a614826e79cc5ea3bc064",
         arm64_linux:  "d049bbb2f2098198ba832b449b2055077713341501e348b01254f3305d07c89b",
         x86_64_linux: "f7fb2ef474baa9d8c705aa8736b91c317e4d26c80a21a531bb4fe418e378e620"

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
