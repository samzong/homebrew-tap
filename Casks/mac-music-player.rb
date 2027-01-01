cask "mac-music-player" do
  version "0.6.2"

  sha256 "d09d00cc3ad5f21d3f6b5bd4c3a3bfa9d893a844aa72dbbc06b850baeae019c0"

  url "https://github.com/samzong/MacMusicPlayer/releases/download/v0.6.2/MacMusicPlayer-0.6.2-arm64.dmg"

  name "MacMusicPlayer"
  desc "Simple and elegant music player"
  homepage "https://github.com/samzong/MacMusicPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura
  depends_on formula: ["yt-dlp", "ffmpeg"]

  app "MacMusicPlayer.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/MacMusicPlayer.app"]
  end

  zap trash: [
    "/Library/Logs/DiagnosticReports/MacMusicPlayer*",
    "~/Library/Application Support/MacMusicPlayer",
    "~/Library/Caches/com.samzong.macmusicplayer",
    "~/Library/Caches/com.seimotech.MacMusicPlayer",
    "~/Library/Containers/com.samzong.macmusicplayer",
    "~/Library/Group Containers/group.com.samzong.macmusicplayer",
    "~/Library/HTTPStorages/com.samzong.macmusicplayer",
    "~/Library/HTTPStorages/com.seimotech.MacMusicPlayer",
    "~/Library/LaunchAgents/com.samzong.macmusicplayer.plist",
    "~/Library/Logs/MacMusicPlayer",
    "~/Library/Preferences/ByHost/com.samzong.macmusicplayer.*.plist",
    "~/Library/Preferences/ByHost/com.seimotech.MacMusicPlayer.*.plist",
    "~/Library/Preferences/com.samzong.macmusicplayer.plist",
    "~/Library/Preferences/com.seimotech.MacMusicPlayer.plist",
    "~/Library/Saved Application State/com.samzong.macmusicplayer.savedState",
    "~/Library/Saved Application State/com.seimotech.MacMusicPlayer.savedState",
    "~/Library/WebKit/com.samzong.macmusicplayer",
    "~/Library/WebKit/com.seimotech.MacMusicPlayer",
  ]
end
