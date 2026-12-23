class Pipit < Formula
  desc "Starlark script engine"
  homepage "https://git.tofus.wtf/fa/pipit"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.tofus.wtf/pipit/v#{version}/pipit-aarch64-darwin"
      sha256 "983982979da6b8d77c5c845338b6bd396c282404cd8c45d52194f252e8506e18"
    end
  end

  on_linux do
    on_intel do
      url "https://releases.tofus.wtf/pipit/v#{version}/pipit-x86_64-linux"
      sha256 "5587bf65c6a251af9855a2b69b7a23b992e8151ffc8faf75faa2aa73fbe8fd92"
    end
    on_arm do
      url "https://releases.tofus.wtf/pipit/v#{version}/pipit-aarch64-linux"
      sha256 "d536396d34dbdd8523fc3742a1a47a3fe8ba5e9ffcc4901b9c86fc5f49ea8a53"
    end
  end

  def install
    binary = Dir["pipit-*"].first || "pipit"
    bin.install binary => "pipit"
  end

  test do
    assert_match "pipit #{version}", shell_output("#{bin}/pipit --version")
  end
end
