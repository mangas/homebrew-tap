cask "aerospace" do
  version "0.23.0-tabs.1"
  sha256 "d6ebecb5c093bafe174cf55b607fbe927fd188c92fd3e2c760e04a0a2cd54296"

  url "https://github.com/mangas/AeroSpace/releases/download/v#{version}/AeroSpace-v#{version}.zip"
  name "AeroSpace"
  desc "Tiling window manager, with a tabs layout"
  homepage "https://github.com/mangas/AeroSpace"

  depends_on macos: :ventura

  app "AeroSpace.app"
  binary "#{appdir}/AeroSpace.app/Contents/Helpers/aerospace"
end
