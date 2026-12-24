cask "teaide" do
  version "0.1.13"
  sha256 "a994844c00df8cd53ec9137e33b03cc5f88150f9d914bfd4b6b26d351b94ca82"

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
