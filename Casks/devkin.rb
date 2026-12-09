cask "devkin" do
  version "2.0.0"
  sha256 "ce02a2ee0dde932cfca377008249eb7a68076f1a13f4117a06303b44f20e7ccf"

  url "https://github.com/lsh2613/homebrew-devkin/releases/download/v#{version}/DevKin-#{version}-universal.dmg"
  name "DevKin"
  desc "Developer toolbox for JSON, Base64, JWT, SQL, regex, time, QR and more"
  homepage "https://github.com/lsh2613/homebrew-devkin"

  auto_updates false
  depends_on macos: :sonoma

  app "DevKin.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DevKin.app"]
  end

  zap trash: [
    "~/Library/Application Support/DevKin",
    "~/Library/Caches/com.devkin.app",
    "~/Library/HTTPStorages/com.devkin.app",
    "~/Library/Preferences/com.devkin.app.plist",
    "~/Library/Saved Application State/com.devkin.app.savedState",
    "~/Library/WebKit/com.devkin.app",
  ]
end
