cask "perch" do
  version "0.3.0"
  sha256 "73434886ff22553d34d9c164fff4c94a980d8e0080ddd74198f3a95311716949"

  url "https://github.com/dec0iiyy/perch/releases/download/v#{version}/perch-#{version}.zip"
  name "perch"
  desc "Tiny menu-bar system monitor with a bird that flaps with CPU load"
  homepage "https://github.com/dec0iiyy/perch"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "perch.app"

  # Ad-hoc signed, not notarized: Gatekeeper would refuse the quarantined app.
  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "perch.app"],
        chdir:          ".",
        writable_paths: ["perch.app"]
  end

  uninstall quit:       "io.github.dec0iiyy.perch",
            login_item: "perch"

  zap trash: "~/Library/Preferences/io.github.dec0iiyy.perch.plist"
end
