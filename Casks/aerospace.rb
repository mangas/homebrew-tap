cask "aerospace" do
  version "0.23.0-tabs.2"
  sha256 "7bd2036b85deba834864d3d69a4f8b4c7897f9f32111652ecdc73c67fe272bb7"

  url "https://github.com/mangas/AeroSpace/releases/download/v#{version}/AeroSpace-v#{version}.zip"
  name "AeroSpace"
  desc "Tiling window manager, with a tabs layout"
  homepage "https://github.com/mangas/AeroSpace"

  depends_on macos: :ventura

  app "AeroSpace.app"
  binary "#{appdir}/AeroSpace.app/Contents/Helpers/aerospace"
end
