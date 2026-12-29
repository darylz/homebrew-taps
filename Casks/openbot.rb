cask "openbot" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "0.97.0"
  sha256 arm:          "b92a2dbdb78b44073db1de4c0339242d775a3f1c0aad5b63ef9daded5dc5fbec",
         intel:        "2136127b17734b4266e05cb78fa249181cb52c0bac6e4e20050b94b5be721975",
         arm64_linux:  "4d1e8e45ce39b8fff70f02dc57067ef84184132893fe14f866a80683342c256d",
         x86_64_linux: "75f657ed64533549fa8fd6e173531097342db86cebaa7acc1393aadab986aaf1"

  filename = "OpenBot-#{version}-#{arch}.#{os}"
  url "https://github.com/openbot-hub/openbot/releases/download/v#{version}/#{filename}"
  name "OpenBot"
  desc "Desktop AI assistant with screen context and computer control"
  homepage "https://github.com/openbot-hub/openbot/"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    app "OpenBot.app"
  end

  on_linux do
    app_image filename, target: "OpenBot.AppImage"
  end
end
