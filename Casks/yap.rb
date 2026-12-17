cask "yap" do
  version "0.1.22"
  sha256 "5895176ad90c10af81ab774f2db7b1f10762daa4b2d26fbc5d4c5995321be198"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"
end
