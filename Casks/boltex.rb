cask "boltex" do
  version "1.0.3"
  sha256 arm:   "779165c20b570c1f037b8de6905988da28ea6fc666248e526a19a455bc37a8df",
         intel: "d464d0c119b2cf87c23aa23da8c74d03d348d642678b0aa4a4b99aeaa0799493"

  url "https://github.com/SparcleHQ/sparcle.app/releases/download/v#{version}/Bolt-Enterprise-#{version}-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}-apple-darwin.dmg"
  name "Boltex by Sparcle"
  desc "Local-first desktop workspace by Sparcle with on-device masking"
  homepage "https://sparcle.app/boltex/"

  # Boltex ships a Tauri updater and updates itself in place. Without this, Homebrew treats a
  # self-updated app as drift and `brew upgrade` reinstalls over it (two updaters fighting
  # over the same bundle, which is how a working install ends up half-replaced).
  auto_updates true

  app "Boltex.app"

  # The bundles used to be called "Bolt.app" and "Bolt Enterprise.app". Homebrew only knows how
  # to remove the artifact the INSTALLED cask declared, so on the upgrade that crosses a rename
  # the old bundle can be left in /Applications. Naming them here removes them safely via Trash.
  uninstall trash: [
    "/Applications/Bolt.app",
    "/Applications/Bolt Enterprise.app",
  ]

  zap trash: [
    "/Applications/Bolt.app",
    "/Applications/Bolt Enterprise.app",
    "~/Library/Application Support/app.sparcle.bolt.enterprise",
    "~/Library/Caches/app.sparcle.bolt.enterprise",
  ]
end
