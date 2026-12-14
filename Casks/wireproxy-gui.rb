cask "wireproxy-gui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.4"
  sha256 arm:   "66beeb802bd3f2aeb5d489cadce67a16baf7d3b5bbca1a1b2a46431502d2360b",
         intel: "25f7f3d1101119a15a69add6f2334e409c4b6d74174163aa137b3f9c7f20ec9b"

  url "https://github.com/NRngnl/wireproxy-gui/releases/download/v#{version}/wireproxy-gui_#{version}_darwin_#{arch}.app.zip"
  name "Wireproxy GUI"
  desc "WireGuard- and Tailscale-backed SOCKS5 proxies from a tray app"
  homepage "https://github.com/NRngnl/wireproxy-gui"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Wireproxy GUI.app"

  # The app is ad-hoc signed, not notarized: clear the download quarantine so it opens.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wireproxy GUI.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/fyne/com.github.nrngnl.wireproxy-gui",
    "~/Library/Application Support/wireproxy-gui",
  ]
end
