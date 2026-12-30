# Written by azuretek/nucleoctl's ci/homebrew-formula.sh for v0.1.0-dev.65.
# A change made here is overwritten by the next release.
class NucleoctlDev < Formula
  desc "Install, update, back up and roll back a Núcleo gateway"
  homepage "https://nucleo.azuretek.com"
  version "0.1.0-dev.65"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.65/nucleoctl-aarch64-apple-darwin"
      sha256 "2064b292327232b4e859d06bb33788ad7b7c0e0466b7a62cbb25325e4a7d8bf1"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.65/nucleoctl-x86_64-apple-darwin"
      sha256 "7c913d7c2f0524b72ccae97e6f8c11659648940ee1f84ea23d0bf7468fe2454f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.65/nucleoctl-aarch64-unknown-linux-musl"
      sha256 "b5095d36390d36313d0fd4549bd1f18d87eb980260bccf462a519f39c30a5d1c"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.65/nucleoctl-x86_64-unknown-linux-musl"
      sha256 "4855db51e8de5c2a05e814bdfe86d41104d7d5a909d59b2f9bdf4f5b14242009"
    end
  end

  def install
    bin.install Dir["nucleoctl-*"].first => "nucleoctl"
  end

  test do
    assert_equal "nucleoctl 0.1.0-dev.65", shell_output("#{bin}/nucleoctl --version").strip
  end
end
