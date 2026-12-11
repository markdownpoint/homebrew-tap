cask "markdownpoint" do
  url_end = on_system_conditional macos: ".dmg", linux: "-linux-x86_64.AppImage"
  pointer = on_system_conditional macos: "latest-mac.yml", linux: "latest-linux.yml"

  version "1.1.0"
  sha256 arm:          "369df26db79299d0531d4ea74c9184cd3efe34e614efefa6eb38ae1e5ab9c11b",
         x86_64_linux: "92d45eb177c939f358c7f2f2cd83ad93495829672272f180a5b08772d968053c"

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
