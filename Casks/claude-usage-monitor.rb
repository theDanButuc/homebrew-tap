cask "claude-usage-monitor" do
  version "2.4.2"
  sha256 "12c48af5aacacbccf9e26229e22378491bf82aede76bc004d4f9d3c1ba71c1c5"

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
