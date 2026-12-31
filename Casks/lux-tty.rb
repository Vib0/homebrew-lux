cask "lux-tty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.5"
  sha256 arm:   "454dbb327c0eec098a43df08c8cbd655363e87661906cc377b9c2b22a7a57f71",
         intel: "d88d291a7c81b4bd2bf1dda7f7c87a32c55c475626473f8c3384af9f21d48c4f"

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
