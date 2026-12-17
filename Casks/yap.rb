cask "yap" do
  version "0.1.21"
  sha256 "f02ef613d4d56c27555c726e5f2b85a569ce52a29e9e749b119a4c858914f97d"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"
end
