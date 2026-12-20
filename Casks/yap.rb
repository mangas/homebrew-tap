cask "yap" do
  version "0.1.24"
  sha256 "999017129c93f1dc821ed51db82e56c34a24cf0e1156cb0be89e052e695b531f"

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
