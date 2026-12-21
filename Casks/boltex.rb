cask "boltex" do
  version "1.0.6"
  sha256 arm:   "05ad96c0a2fdfff6b70f61c13e0d62a2c5ff82b4e8595fc1e6539d301791f5fc",
         intel: "dc6fde830033dca2c5999d23449ec2f1624fc4cfc82720e9f78138b20b9d37ee"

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
