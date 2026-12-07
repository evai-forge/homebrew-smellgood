cask "smellgood" do
  # 這兩個值由 scripts/release.sh 填好，產生在 build/release/tap/Casks/smellgood.rb。
  version "0.0.3"
  sha256 "446f1023f359cdd5dba2974afdbe66a4ec9d4657affac7bbef2cd11b361934a6"

  url "https://github.com/evai-forge/homebrew-smellgood/releases/download/v#{version}/SmellGood-#{version}.dmg"
  name "SmellGood"
  desc "Viewer for the Go code smell scanner go-smell: metrics, duplicates, layering, hotspots, lint"
  homepage "https://github.com/evai-forge/homebrew-smellgood"

  # Lint 畫面靠 golangci-lint（Homebrew 的 formula 自己依賴 go），所以裝 App 時一併裝好。
  # 不內附進 App：它的授權是 GPL-3.0，由 Homebrew 另外安裝。
  depends_on formula: "golangci-lint"
  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "SmellGood.app"
  # go-smell 命令列工具內附在 App 裡，所以會跟著 App 一起更新。
  binary "#{appdir}/SmellGood.app/Contents/MacOS/go-smell"

  zap trash: [
    "~/Library/Preferences/com.evai.smellgood.plist",
    "~/Library/Saved Application State/com.evai.smellgood.savedState",
  ]
end
