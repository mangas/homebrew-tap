cask "nit" do
  version "0.1.44"
  sha256 "4a1c9ef581d2a78552fb38a38bc21ea5321601bacfec2a2d0b787bc846464457"

  url "https://releases.tofus.wtf/nit/macos/v#{version}/nit-aarch64-darwin.zip"
  name "nit"
  desc "Pull request review app for GitHub and Forgejo"
  homepage "https://git.tofus.wtf/mintedlabs/nit"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "nit.app"

  caveats <<~EOS
    nit reads its sources from ~/.config/nit/env, e.g.
      NIT_GITHUB_CLIENT_ID=<OAuth App client id>
      NIT_FORGEJO_URL=https://git.example.com
  EOS
end
