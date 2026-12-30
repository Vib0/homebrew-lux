cask "lux-tty" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.4"
  sha256 arm:   "ba90c4292a82e31286bc7a27e3757072539550b9e9ef5da27a509935749f4311",
         intel: "3bbf0871b6c5211bd8f05fe5086edddc213947af5c3365b64d23834f673b1794"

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
