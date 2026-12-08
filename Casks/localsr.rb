cask "localsr" do
  version "0.7.1-beta"
  sha256 "54ff38138f65a08b8eafab527b39884f19f6a7e28280217adc1a600be2384dbf"

  url "https://github.com/HerRei/local-upscale/releases/download/v#{version}/LocalSR-v#{version}-macOS-arm64.dmg"
  name "LocalSR"
  desc "Upscale, denoise and restore photos and video on your own computer"
  homepage "https://localsr.com/"

  # The app's own update feed: every LocalSR release is a GitHub pre-release,
  # which the GitHub strategies skip.
  livecheck do
    url "https://localsr.com/updates/beta.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LocalSR.app"

  zap trash: [
    "~/Library/Application Support/LocalSR",
    "~/Library/Caches/com.localsr.desktop.next",
    "~/Library/Caches/LocalSR",
    "~/Library/Caches/localsr-next",
    "~/Library/Caches/localsr-worker",
    "~/Library/HTTPStorages/localsr-worker",
    "~/Library/Preferences/com.localsr.desktop.next.plist",
    "~/Library/Preferences/com.localsr.desktop.plist",
    "~/Library/Preferences/com.localsr.LocalSR.plist",
    "~/Library/Saved Application State/com.localsr.desktop.next.savedState",
    "~/Library/Services/Enhance with LocalSR Next Preview.workflow",
    "~/Library/Services/Enhance with LocalSR.workflow",
    "~/Library/WebKit/com.localsr.desktop.next",
    "~/Library/WebKit/localsr-next",
  ]
end
