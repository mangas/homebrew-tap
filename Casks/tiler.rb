cask "tiler" do
  version "0.2.1"
  sha256 "f27f180367ce3fe8243c0f6b275c06afa5de894f47edba671dc9277fd74d92c0"

  url "https://releases.tofus.wtf/tiler/v#{version}/tiler-aarch64-darwin.zip"
  name "tiler"
  desc "Tiling window manager, with columns of tabs"
  homepage "https://git.tofus.wtf/oss/tiler"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "tiler.app"

  uninstall quit: "wtf.tofus.tiler"

  zap trash: [
    "~/Library/Application Support/tiler",
    "~/Library/Preferences/wtf.tofus.tiler.plist",
  ]

  caveats <<~EOS
    tiler needs macOS 27.3. Quit any other tiling window manager before starting it.
  EOS
end
