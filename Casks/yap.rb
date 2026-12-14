cask "yap" do
  version "0.1.19"
  sha256 "b404953ac46266f7aeaf906bc63a2573de133e8c3a5ee970532100afbec7e777"

  url "https://releases.tofus.wtf/relay-matrix/macos/v#{version}/Yap-aarch64-darwin.zip"
  name "Yap"
  desc "Chat on Matrix"
  homepage "https://git.tofus.wtf/fa/relay-matrix"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Yap.app"
end
