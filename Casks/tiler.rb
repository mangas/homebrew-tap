cask "tiler" do
  version "0.2.0"
  sha256 "0a3b307b92ecb97b89903e331c5a35fb1eb5b6f5fd16ae5b12e15df22684b0fd"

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
