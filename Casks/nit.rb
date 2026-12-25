cask "nit" do
  version "0.1.45"
  sha256 "ef2d36fba584a51d7d89421c197a6e0336639ec6f6ed2b557982bd83baa7b7d3"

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
