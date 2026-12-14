cask "wireproxy-gui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.3"
  sha256 arm:   "71fe96b7cc05caa7f0855bbe096a99bede7429da360fb1e63baffa2278da4a2e",
         intel: "e97f458ad81263f087b085bef50105d640a141e551609ed5ae06c341eac5755b"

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
