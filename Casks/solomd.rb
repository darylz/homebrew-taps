cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.7.1"
  sha256 arm:          "c77fed6a28df54da362c1b2ed0fe20892e16f17998ce861df0788ccbd4336074",
         intel:        "c77fed6a28df54da362c1b2ed0fe20892e16f17998ce861df0788ccbd4336074",
         arm64_linux:  "c7055e55f177fc54354e3f8465d3ca982cdce679a4c945f6b8f6de9e12f08240",
         x86_64_linux: "dafa2d69a0828d6139b49ed7051168abb90175293801ea4604510385e54ddd78"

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
