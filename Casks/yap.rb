cask "yap" do
  version "0.1.23"
  sha256 "f67d3a3b6f9270cfbd6a63700d8fc9462c57432a1233e4a74d6e3b58ffe004b2"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"

  # A running Yap that outlives an upgrade loads the new libraries beside
  # the old ones it has mapped, and can crash (seen in libmpv).
  uninstall quit: "wtf.tofus.Yap"
end
