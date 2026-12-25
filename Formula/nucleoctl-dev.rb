# Written by azuretek/nucleoctl's ci/homebrew-formula.sh for v0.1.0-dev.56.
# A change made here is overwritten by the next release.
class NucleoctlDev < Formula
  desc "Install, update, back up and roll back a Núcleo gateway"
  homepage "https://nucleo.azuretek.com"
  version "0.1.0-dev.56"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.56/nucleoctl-aarch64-apple-darwin"
      sha256 "f6470b1b4221b4e3b4a911f5ce31ad6315098fe6dd69543916d2499e732809bf"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.56/nucleoctl-x86_64-apple-darwin"
      sha256 "24156d494bd6e4d028b467e9c26af57d3b7b7b107054446bc16c477dc557f44f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.56/nucleoctl-aarch64-unknown-linux-musl"
      sha256 "6471fa28bc6e39f5429cab392bb0b84004c1596ac6e67691a791823946958109"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.56/nucleoctl-x86_64-unknown-linux-musl"
      sha256 "9278028659c1f0011a1b5917bff937199f106e727ba622ff52dd5302d2bcd061"
    end
  end

  def install
    bin.install Dir["nucleoctl-*"].first => "nucleoctl"
  end

  test do
    assert_equal "nucleoctl 0.1.0-dev.56", shell_output("#{bin}/nucleoctl --version").strip
  end
end
