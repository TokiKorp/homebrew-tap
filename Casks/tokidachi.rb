cask "tokidachi" do
  version "0.7.3"
  sha256 "b47c1f54642643a6971e82bd8a7fabaeb96cc1aed7a3653044f00eb11eccac39"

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
