cask "yap" do
  version "0.1.17"
  sha256 "872685850b3d79e45a4b72a4a0bdf18e9e8f985590d105238ac3121eea71a80d"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"
end
