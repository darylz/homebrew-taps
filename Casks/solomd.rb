cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.6.6"
  sha256 arm:          "e05447d7e46c6408c2ea82c1ca3ae2eeb2243f700b02cec6f460b6dd2f65df91",
         intel:        "e05447d7e46c6408c2ea82c1ca3ae2eeb2243f700b02cec6f460b6dd2f65df91",
         arm64_linux:  "3b4135035133493852e4e493e67598d17538123fa013dcf5655f4c09e22d2d76",
         x86_64_linux: "bddf90f1a20eaad8de4af02bab58fdf17097dbd8169c3b2253d0bdc4aeefb721"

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
