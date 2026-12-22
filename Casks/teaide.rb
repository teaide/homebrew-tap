cask "teaide" do
  version "0.1.3"
  sha256 "251c43a577c234e3f83906cbd72d4a26d6dc8b19deedd96fa6f1a23a47bbabe5"

  url "https://teaide.dev/download/#{version}/TeaIDE-#{version}.dmg"
  name "TeaIDE"
  desc "IDE where people review and agents write"
  homepage "https://teaide.dev/"

  livecheck do
    url "https://teaide.dev/download/latest/SHA256SUMS"
    regex(/TeaIDE[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TeaIDE.app"
  binary "#{appdir}/TeaIDE.app/Contents/Helpers/teaide"

  uninstall quit: "dev.teaide.TeaIDE"

  zap trash: [
    "~/.config/teaide",
    "~/.teaide",
    "~/Library/Caches/dev.teaide.TeaIDE",
    "~/Library/HTTPStorages/dev.teaide.TeaIDE",
    "~/Library/Preferences/dev.teaide.TeaIDE.plist",
    "~/Library/Saved Application State/dev.teaide.TeaIDE.savedState",
    "~/Library/WebKit/dev.teaide.TeaIDE",
  ]

  caveats <<~EOS
    TeaIDE is not notarised yet, so macOS blocks its first launch. Either open it once,
    then System Settings, Privacy & Security, Open Anyway; or run:
      xattr -dr com.apple.quarantine #{appdir}/TeaIDE.app
  EOS
end
