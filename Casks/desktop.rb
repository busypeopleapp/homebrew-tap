# scripts/update.sh changes the version and the checksum at each release.
cask "desktop" do
  version "0.1.0-beta.9"
  sha256 "6cb57a8b768877d132183e786b767fa11d09a960144f65b34a9613ddc3a4a517"

  url "https://github.com/busypeopleapp/desktop/releases/download/v#{version}/BusyPeople-#{version}.dmg"
  name "BusyPeople"
  desc "Projects, documents, chats, calls and calendars for your team"
  homepage "https://github.com/busypeopleapp/desktop"

  livecheck do
    skip "Updated by the tap's own workflow"
  end

  auto_updates true
  depends_on macos: :ventura

  app "BusyPeople.app"

  uninstall quit: "app.busypeople.desktop"

  zap trash: [
    "~/Library/Application Support/BusyPeople",
    "~/Library/Caches/app.busypeople.desktop",
    "~/Library/HTTPStorages/app.busypeople.desktop",
    "~/Library/Logs/BusyPeople",
    "~/Library/Preferences/app.busypeople.desktop.plist",
    "~/Library/Saved Application State/app.busypeople.desktop.savedState",
    "~/Library/WebKit/app.busypeople.desktop",
  ]

  caveats <<~EOS
    BusyPeople isn't notarized by Apple yet, so macOS blocks it. To open it,
    after this install and after each `brew upgrade` of it, run:

      xattr -dr com.apple.quarantine "#{appdir}/BusyPeople.app"

    This skips macOS's check of the app. Homebrew has already compared the
    download with the checksum in this cask.
  EOS
end
