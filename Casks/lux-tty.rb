cask "lux-tty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.2"
  sha256 arm:   "cf25b8b2164942149fde25c87330db78501ac1fcbcc6d8f0ad2bfa1dd5d69519",
         intel: "d22d4422e4d0b71aacf8e24b26b1a90faba8d283cbc678846ab3ab3dd21a0d5d"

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
