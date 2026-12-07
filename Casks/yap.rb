cask "yap" do
  version "0.1.16"
  sha256 "9234b2d83b4f34b01984d8079e017fbf2db4568b4315853fb76e909abdbc36e1"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"
end
