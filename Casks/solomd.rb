cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.7.0"
  sha256 arm:          "f4bd86c73ff6df382e71e7526c03c31c9fac4f60ab8f8104bc6ee09b326e2b9b",
         intel:        "f4bd86c73ff6df382e71e7526c03c31c9fac4f60ab8f8104bc6ee09b326e2b9b",
         arm64_linux:  "5e5768d03eacedc0af615bac4d0e45de7ebda2865b082c30f90487f02787f22b",
         x86_64_linux: "a77b0442ae684acd94d4fee8c8ca1c33c95539e79f0c763b91e43e1dec224b27"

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
