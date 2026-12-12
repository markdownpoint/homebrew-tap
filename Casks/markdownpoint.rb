cask "markdownpoint" do
  url_end = on_system_conditional macos: ".dmg", linux: "-linux-x86_64.AppImage"
  pointer = on_system_conditional macos: "latest-mac.yml", linux: "latest-linux.yml"

  version "1.1.1"
  sha256 arm:          "c00d5e5922820e0306970d5894b5a352358461a1f392fbc905c880fc3d110edd",
         x86_64_linux: "ec3cca73e4af4fabf189dd41b706f18ecb57e18de920bb8db2d147546fd22a95"

  on_macos do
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
  on_linux do
    depends_on arch: :x86_64

    app_image "MarkdownPoint-#{version}-linux-x86_64.AppImage", target: "MarkdownPoint.AppImage"

    zap trash: [
      "~/.cache/MarkdownPoint",
      "~/.cache/markdownpoint-updater",
      "~/.local/state/markdownpoint",
    ]
  end

  url "https://markdownpoint.com/download/MarkdownPoint-#{version}#{url_end}"
  name "MarkdownPoint"
  desc "Markdown presentation app"
  homepage "https://markdownpoint.com/"

  livecheck do
    url "https://markdownpoint.com/download/#{pointer}"
    strategy :electron_builder
  end

  auto_updates true
end
