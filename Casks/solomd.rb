cask "solomd" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "5.7.3"
  sha256 arm:          "9f92cc8e6eae6b07b093fb4294a9a8a4f90362c3a2ee523cb38ccb68538332ac",
         intel:        "9f92cc8e6eae6b07b093fb4294a9a8a4f90362c3a2ee523cb38ccb68538332ac",
         arm64_linux:  "724721f2fad375ad2ab70db0948ce87256eba2eadc2ed038250e2a091746a93f",
         x86_64_linux: "c946f3e852f7159e19ab4faed17cc5138f4774e86058f958b10e2cd9552de146"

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
