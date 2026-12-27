cask "lux-tty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.1"
  sha256 arm:   "d3b4ce6da889c8937acf6c473b8279634bb807349c78d4b3493d2ac1d9ad843e",
         intel: "62261009f1723d28df09e824d69762ec09ce58c25a86349510e12440eef43ceb"

  url "https://github.com/Vib0/lux-tty/releases/download/v#{version}/Lux-mac-#{arch}.dmg"
  name "Lux"
  desc "SSH terminal with SFTP and VNC"
  homepage "https://lux.vibo.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Lux.app"

  uninstall quit: "io.github.vib0.lux"

  caveats <<~EOS
    macOS blocks Lux at the first start. Open System Settings, Privacy & Security,
    and press "Open Anyway".
  EOS
end
