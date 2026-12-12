cask "idblink" do
  version "0.1.1"
  sha256 "9992695dedcdcf519404acb9dd0b1c79ed50dbad3a9adeaf8fea5743e0651602"

  url "https://github.com/iTophua/i-dblink/releases/download/v#{version}/iDBLink-macos-arm64.dmg"
  name "iDBLink"
  desc "Modern lightweight cross-platform database client with AI assistant and native MCP server"
  homepage "https://github.com/iTophua/i-dblink"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "iDBLink.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/iDBLink.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/iDBLink",
    "~/Library/Caches/com.idblink.iDBLink",
    "~/Library/Preferences/com.idblink.iDBLink.plist",
    "~/Library/Saved Application State/com.idblink.iDBLink.savedState",
  ]
end
