cask "pastesheet" do
  version "0.6.10"
  sha256 "d9bd0cb4932b5b2e1775b8eeda3d7897c24752d9b7afd07af44430f69f882dad"

  url "https://github.com/newfull5/PasteSheet/releases/download/v#{version}/PasteSheet_#{version}_universal.dmg"
  name "PasteSheet"
  desc "Smart Clipboard Manager with Folder Organization"
  homepage "https://github.com/newfull5/PasteSheet"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "PasteSheet.app"

  zap trash: [
    "~/Library/Application Support/com.pastesheet.app",
    "~/Library/Preferences/com.pastesheet.app.plist",
  ]
end
