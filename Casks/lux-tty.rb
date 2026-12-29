cask "lux-tty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.3"
  sha256 arm:   "c558dc9f7231411691550f40d9fd63e77c87686afbe0395ce7d2489cfc4ba86f",
         intel: "4896508f756f81e46d8c7c7b6e6e2f67ec0ed820bb8e679c1bc3d438798344a4"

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
