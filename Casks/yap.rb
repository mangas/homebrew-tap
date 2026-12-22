cask "yap" do
  version "0.1.25"
  sha256 "872f1bd70ab66561fc6d54884ffae1886df458d0799b53746c99182d6a3e1b97"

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
