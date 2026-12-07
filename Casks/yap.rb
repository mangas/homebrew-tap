cask "yap" do
  version "0.1.15"
  sha256 "fa8735b1dce190017d690099dda3333567f5217697cfd07c13f8fbc5faa308a0"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"

  # Yap.app is signed ad hoc, not notarized: Gatekeeper refuses it while it
  # carries the quarantine flag the download sets, so the staged copy loses
  # it before it is moved into place.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "Yap.app"], chdir: "."
  end
end
