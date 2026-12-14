cask "wireproxy-gui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.5"
  sha256 arm:   "f4379b24a87de658be11d6d626ed516bec3a67f484b796f7e4800b4937b7e60b",
         intel: "730500be6ac043842afeb403992dbe49e2e304c7e6f68b7a1d0c44e16cf911e6"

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
