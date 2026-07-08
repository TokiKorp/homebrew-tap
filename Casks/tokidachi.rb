cask "tokidachi" do
  version "0.8.0"
  sha256 "6fd4198c3cde541421ee42c2e1aaecf1ed6c97ad7c28be7a8cad1c491020e92d"

  url "https://github.com/TokiKorp/tokidashi/releases/download/v#{version}/Tokidachi_0.1.0_universal.dmg"
  name "Tokidachi"
  desc "Desktop companion idle + care"
  homepage "https://github.com/TokiKorp/tokidashi"

  app "Tokidachi.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Tokidachi.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/fr.guillaume.tokidachi",
    "~/Library/Preferences/fr.guillaume.tokidachi.plist",
    "~/Library/Saved Application State/fr.guillaume.tokidachi.savedState",
  ]
end
