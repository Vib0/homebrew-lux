cask "lux-tty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.6"
  sha256 arm:   "fa2170c9ac080ff67f1393a694dc9c86192552c7975bf511c78debd6bc0e02a7",
         intel: "ccb1e91f1b47347613bb3002f4342ba07fe59616868361a51eca3656873c21cf"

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
