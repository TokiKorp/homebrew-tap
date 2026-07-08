cask "tokidachi" do
  version "0.8.1"
  sha256 "ef5be4233f2705f0908d23b12922e7bb6e5b7b7a0d55f4b03d4c7da06c9a1f95"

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
