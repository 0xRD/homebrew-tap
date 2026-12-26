cask "gustave" do
  version "0.1.9"
  sha256 "781b1cfb641b5e23219781b94985c920edb62e14599cd34eeafbcbece0df767d"

  url "https://github.com/0xRD/gustave/releases/download/v#{version}/Gustave-#{version}-macOS.zip"
  name "Gustave"
  desc "Dock window list, Option+Tab switcher, per-device scroll inversion, plain paste"
  homepage "https://github.com/0xRD/gustave"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Gustave.app"

  uninstall quit: "io.github.0xrd.gustave"

  zap trash: "~/Library/Preferences/io.github.0xrd.gustave.plist"

  caveats <<~EOS
    Gustave is not notarized by Apple. On first launch macOS blocks it: open
    System Settings > Privacy & Security and click "Open Anyway" next to Gustave.

    Then allow the apps Gustave may control (macOS 27.3 and later), or grant
    Accessibility (before). Releases are signed with the same certificate, so
    the permission carries over to upgrades.

    If "Open at login" is on, turn it off in Gustave before uninstalling.
  EOS
end
