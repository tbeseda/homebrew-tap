cask "hn-reader" do
  version "1.0.0"
  sha256 "b1b051afdd6776ab80a3f1527562e99af6f9a50d88772d7b6ca529fd8ee5d640"

  url "https://github.com/tbeseda/hnr-swiftui/releases/download/v#{version}/HNReader.zip"
  name "HN Reader"
  desc "Hacker News story reader with unread tracking"
  homepage "https://github.com/tbeseda/hnr-swiftui"

  depends_on macos: :golden_gate

  app "HNReader.app"

  # The app is unsigned; clear Gatekeeper's quarantine so it opens
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/HNReader.app"], must_succeed: false
    run "/usr/bin/xattr", args: ["-dr", "com.apple.provenance", "{{appdir}}/HNReader.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/HNReader",
    "~/Library/Caches/com.tbeseda.HNReader",
    "~/Library/HTTPStorages/com.tbeseda.HNReader",
    "~/Library/Preferences/com.tbeseda.HNReader.plist",
  ]
end
