cask "claude-usage-monitor" do
  version "2.4.3"
  sha256 "18d958cbbaeecb4b25968b1cfb2a0e2fc840eba90ae6b3a220110f1542f2e74b"

  url "https://github.com/theDanButuc/Claude-Usage-Monitor/releases/download/v#{version}/ClaudeUsageMonitor-v#{version}.dmg"
  name "Claude Usage Monitor"
  desc "Native macOS menu bar app that tracks your Claude.ai usage at a glance"
  homepage "https://github.com/theDanButuc/Claude-Usage-Monitor"

  depends_on macos: ">= :ventura"

  app "ClaudeUsageMonitor.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/ClaudeUsageMonitor.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Caches/com.yourname.ClaudeUsageMonitor",
    "~/Library/HTTPStorages/com.yourname.ClaudeUsageMonitor",
    "~/Library/HTTPStorages/com.yourname.ClaudeUsageMonitor.binarycookies",
    "~/Library/Preferences/com.yourname.ClaudeUsageMonitor.plist",
    "~/Library/WebKit/com.yourname.ClaudeUsageMonitor",
  ]
end
