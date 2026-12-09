cask "devkin" do
  version "2.0.1"
  sha256 "1f6e9a25e1e83872a411b7ddd0ecf5b8a80934845685cf8bdd5121bc04ea6661"

  url "https://github.com/lsh2613/homebrew-devkin/releases/download/v#{version}/DevKin-#{version}-universal.dmg"
  name "DevKin"
  desc "Developer toolbox for JSON, Base64, JWT, SQL, regex, time, QR and more"
  homepage "https://github.com/lsh2613/homebrew-devkin"

  auto_updates false
  depends_on macos: :sonoma

  app "DevKin.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/DevKin.app"],
        writable_paths: ["{{appdir}}/DevKin.app"]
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
