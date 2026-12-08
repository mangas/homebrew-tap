cask "yap" do
  version "0.1.18"
  sha256 "61358296738ffdf5d5d400c1fc36f7c499ef4e1a55c8677d774251b2b3f63c00"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"
end
