cask "idblink" do
  version "0.1.0"
  sha256 "09501b3d31aa482b7a146e51964743f58baa112bd55216f43d7ae76b466aa405"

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
