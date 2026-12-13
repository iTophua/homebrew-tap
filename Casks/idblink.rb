cask "idblink" do
  version "0.1.3"
  sha256 "c9a02090c2c0e9b2956b48d612548c5e6a866f50d45609f95de7f45181eda13f"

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
