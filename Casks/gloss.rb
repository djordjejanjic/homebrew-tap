cask "gloss" do
  version "0.1.7"
  sha256 "15c6ee31a389200ed708668c160c385ee6d48d934ddb0147a72700053bfa472d"

  url "https://github.com/djordjejanjic/gloss/releases/download/v#{version}/Gloss.zip"
  name "Gloss"
  desc "Translates the words you select while you read"
  homepage "https://github.com/djordjejanjic/gloss"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Gloss.app"

  uninstall quit: "com.sysi.gloss"

  zap trash: [
    "~/Library/Caches/com.sysi.gloss",
    "~/Library/HTTPStorages/com.sysi.gloss",
    "~/Library/Preferences/com.sysi.gloss.plist",
  ]

  caveats <<~EOS
    To translate on your Mac, Gloss uses the free app Ollama:
      brew install --cask ollama-app
  EOS
end
