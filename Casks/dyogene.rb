cask "dyogene" do
  version "0.1.0"
  sha256 "001f0228e274ac58af4a8ec5ed03e071ec1a8de44379420b1cd53981926ba7e5"

  url "https://github.com/0xRD/dyogene/releases/download/v#{version}/Dyogene-#{version}-macOS.zip"
  name "Dyogène"
  desc "See what takes space on your disk and what you forgot, then tidy up safely"
  homepage "https://github.com/0xRD/dyogene"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Dyogene.app"
  binary "#{appdir}/Dyogene.app/Contents/Helpers/dyogene"

  uninstall quit: "io.github.0xrd.dyogene"

  zap trash: [
    "~/Library/Preferences/io.github.0xrd.dyogene.plist",
    "~/Library/Saved Application State/io.github.0xrd.dyogene.savedState",
  ]

  caveats <<~EOS
    Dyogène is not notarized by Apple. On first launch macOS blocks it: open
    System Settings > Privacy & Security and click "Open Anyway" next to Dyogène.

    Full Disk Access is optional. Without it, folders macOS protects (Mail,
    Messages, other apps' data) are skipped and counted as not seen. Releases
    are signed with the same certificate, so the permission carries over to
    upgrades.

    The `dyogene` command (metadata only, it never deletes) is linked for the
    Claude skill. macOS stops it until the app has been allowed once.
  EOS
end
