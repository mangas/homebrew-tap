cask "tiler" do
  version "0.1.0"
  sha256 "56a634ac345e8ebeffb9985c93b5b9d47afe3cd995289bf195b35d929d1e8b9d"

  url "https://releases.tofus.wtf/tiler/v#{version}/tiler-aarch64-darwin.zip"
  name "tiler"
  desc "Tiling window manager, with columns of tabs"
  homepage "https://git.tofus.wtf/oss/tiler"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "tiler.app"

  uninstall quit: "wtf.tofus.tiler"

  zap trash: "~/Library/Application Support/tiler"

  caveats <<~EOS
    tiler needs macOS 27.3. Quit any other tiling window manager before starting it.
  EOS
end
