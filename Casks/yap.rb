cask "yap" do
  version "0.1.20"
  sha256 "3a5c92526881153e283b8e24c5fae28de7f5b005f07f3b50a12829ac6fd8e0ad"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"
end
