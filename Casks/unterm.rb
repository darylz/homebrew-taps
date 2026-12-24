cask "unterm" do
  version "0.76.4"
  sha256 "4342bf0391fe356b59fe60a3a324db1703146b09e274da298203f15c0e7dee3f"

  url "https://github.com/zhitongblog/unterm/releases/download/v#{version}/Unterm-macos-v#{version}.dmg"
  name "Unterm"
  desc "GPU-accelerated terminal for AI coding agents"
  homepage "https://unterm.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Unterm.app"
  binary "#{appdir}/Unterm.app/Contents/MacOS/unterm-cli"

  postflight_steps do
    # Homebrew sandboxes this hook. Limit access to Unterm and supported AI clients.
    run "Unterm.app/Contents/MacOS/unterm-cli",
        base:           :appdir,
        args:           ["setup-ai"],
        env:            { "HOME" => Dir.home },
        writable_base:  :home,
        writable_paths: %w[
          .claude
          .claude.json
          .claude.json.unterm-bak
          .claude.json.unterm-tmp
          .codeium/windsurf
          .codex
          .config/opencode
          .cursor
          .gemini
          .kimi
          .qwen
          .unterm
        ]
  end

  # Homebrew saves these directives at install time and replays them on
  # upgrades and reinstalls too. Only clean user data on an explicit uninstall.
  leftovers = [
    "~/.config/unterm",
    "~/.unterm",
    "~/.unterm.lua",
    "~/Library/Application Scripts/ai.unzoo.unterm.finder-sync",
    "~/Library/Application Support/Unterm",
    "~/Library/Caches/ai.unzoo.unterm",
    "~/Library/Caches/Unterm",
    "~/Library/Caches/homebrew-unterm",
    "~/Library/Containers/ai.unzoo.unterm.finder-sync",
    "~/Library/HTTPStorages/ai.unzoo.unterm",
    "~/Library/HTTPStorages/ai.unzoo.unterm.binarycookies",
    "~/Library/Logs/Unterm",
    "~/Library/Preferences/ai.unzoo.unterm.finder-sync.plist",
    "~/Library/Preferences/ai.unzoo.unterm.plist",
    "~/Library/Saved Application State/ai.unzoo.unterm.savedState",
    "~/Library/WebKit/ai.unzoo.unterm",
  ]
  cleanup = <<~'SH'
    set -eu
    parent=$(/bin/ps -ww -p "$PPID" -o command=)
    case "$parent" in
      *"/brew.rb uninstall "*|*"/brew.rb remove "*|*"/brew.rb rm "*|*"/brew.rb uninstal "*) ;;
      *) exit 0 ;;
    esac

    cli=$1
    shift
    "$cli" quit --this-install
    "$cli" setup-ai --remove

    # With --zap, Homebrew processes the native trash list below.
    case " $parent " in *" --zap "*) exit 0 ;; esac
    for relative in "$@"; do
      path="$HOME/$relative"
      [ -e "$path" ] || [ -L "$path" ] || continue
      if [ -x /usr/bin/trash ]; then
        /usr/bin/trash "$path"
      else
        /usr/bin/osascript -l JavaScript - "$path" <<'JXA'
    ObjC.import("Foundation")
    function run(argv) {
      const url = $.NSURL.fileURLWithPath(argv[0])
      if (!$.NSFileManager.defaultManager.trashItemAtURLResultingItemURLError(url, null, null))
        throw Error("Could not trash " + argv[0])
    }
    JXA
      fi
    done
  SH
  cli = "#{appdir}/Unterm.app/Contents/MacOS/unterm-cli"
  uninstall script: {
    executable: "/bin/sh",
    args:       ["-c", cleanup, "unterm-cleanup", cli, *leftovers.map { |path| path.delete_prefix("~/") }],
  }

  zap trash: leftovers

  caveats <<~EOS
    Restart your AI clients to load the Unterm integration.
    Uninstalling also moves Unterm settings, profiles and session data to the Trash.
    Back up any data you want to keep first.
  EOS
end
