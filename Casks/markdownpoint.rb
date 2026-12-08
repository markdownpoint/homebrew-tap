cask "markdownpoint" do
  version "1.0.2"
  sha256 "dd80d931d829e73e5969b32429a834f787d64eb947bdbe0a6e8a2f2820fd08ea"

  url "https://markdownpoint.com/download/MarkdownPoint-#{version}.dmg"
  name "MarkdownPoint"
  desc "Markdown presentation app"
  homepage "https://markdownpoint.com/"

  livecheck do
    url "https://markdownpoint.com/download/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MarkdownPoint.app"

  zap trash: [
    "~/Library/Application Support/CrashReporter/MarkdownPoint*_*.plist",
    "~/Library/Application Support/CrashReporter/mdpoint_*.plist",
    "~/Library/Application Support/MarkdownPoint",
    "~/Library/Caches/com.markdownpoint.app",
    "~/Library/Caches/com.markdownpoint.app.ShipIt",
    "~/Library/Caches/MarkdownPoint",
    "~/Library/Caches/markdownpoint-updater",
    "~/Library/HTTPStorages/com.markdownpoint.app",
    "~/Library/HTTPStorages/com.markdownpoint.app.binarycookies",
    "~/Library/Logs/MarkdownPoint",
    "~/Library/Preferences/ByHost/com.markdownpoint.app.ShipIt.*.plist",
    "~/Library/Preferences/com.markdownpoint.app.plist",
    "~/Library/Saved Application State/com.markdownpoint.app.savedState",
  ]
end
