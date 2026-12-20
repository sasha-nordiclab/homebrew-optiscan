cask "optiscan-135" do
  version "0.1.3"
  sha256 "95b1bab35f3f1b5a34c511edd423eafcf2f254c2cb11961cc3ca370f4d504523"

  url "https://github.com/sasha-nordiclab/optiscan135/releases/download/v#{version}/OptiScan-135-#{version}-arm64.dmg"
  name "NordicLab OptiScan 135"
  desc "Open driver and film editor for the Plustek OpticFilm 135 scanner"
  homepage "https://github.com/sasha-nordiclab/optiscan135"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "OptiScan 135.app"

  # The application is signed ad hoc, not with an Apple Developer ID, so Gatekeeper would refuse a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/OptiScan 135.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/OptiScan 135",
    "~/Library/Application Support/OptiScan",
    "~/Library/Logs/OptiScan 135",
  ]

  caveats <<~EOS
    Quit Plustek QuickScan Plus before you connect: only one program can talk to the scanner.
    Your scans are kept in ~/Documents/OptiScan and are not removed with the application.
  EOS
end
