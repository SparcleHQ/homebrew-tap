cask "boltex" do
  version "1.0.1"
  sha256 arm:   "bd88a8f9fac8e4829abd7cc153a0ee98a18153eb8f0e5c9485b693f7b4a827a0",
         intel: "c0ecdbfbc2f2b7ee459fe74155e8ebce83e3525b0d182ad5a003a03dbf156834"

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
