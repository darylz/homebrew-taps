cask "try-omarchy" do
  version "1.5.0"
  sha256 "f448f0ac7339f3c4f48b20015779d77cfc717877a8437ced47e2d4dbe55185d2"

  url "https://github.com/omacom/try-omarchy/releases/download/v#{version}/TryOmarchy.dmg"
  name "Try Omarchy"
  desc "Run Omarchy in a virtual machine on Apple Silicon"
  homepage "https://github.com/omacom/try-omarchy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Try Omarchy.app"

  zap trash: [
    "~/Library/Application Support/Try Omarchy",
    "~/Library/Caches/dev.tryomarchy.native",
    "~/Library/HTTPStorages/dev.tryomarchy.native",
    "~/Library/Preferences/dev.tryomarchy.native.plist",
    "~/Library/Saved Application State/dev.tryomarchy.native.savedState",
  ]

  caveats <<~EOS
    Shut down the VM and quit Try Omarchy before upgrading or uninstalling.
    Uninstalling with --zap also trashes the default VM and its files.
  EOS
end
