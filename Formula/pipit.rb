class Pipit < Formula
  desc "Starlark script engine"
  homepage "https://git.tofus.wtf/fa/pipit"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://releases.tofus.wtf/pipit/v#{version}/pipit-aarch64-darwin"
      sha256 "c3e83307fa8c7ec6869ec6f7af85f80c8e7bb7b639abc9074a47414e0b6fa8ee"
    end
  end

  on_linux do
    on_intel do
      url "https://releases.tofus.wtf/pipit/v#{version}/pipit-x86_64-linux"
      sha256 "dad2ad14f0305a9b592bbae38371316006c773b631ba8bb24a13768f23217a60"
    end
    on_arm do
      url "https://releases.tofus.wtf/pipit/v#{version}/pipit-aarch64-linux"
      sha256 "c6833901a1174e8b7f2bd5238aff0e3ab57b354f99f7ad8a313a82f42b0e8ab3"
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
