cask "boltex" do
  version "1.0.7"
  sha256 arm:   "09795b302b0432d60876bd5905cb7e79727eb35c4f1de6973214c3fb50369ec4",
         intel: "dc82be1ba1f50d29a348728ef02cc6dcefd81e956509176ba862b6a64947df49"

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
