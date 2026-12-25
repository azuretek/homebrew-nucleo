# Written by azuretek/nucleoctl's ci/homebrew-formula.sh for v0.1.0-dev.51.
# A change made here is overwritten by the next release.
class NucleoctlDev < Formula
  desc "Install, update, back up and roll back a Núcleo gateway"
  homepage "https://nucleo.azuretek.com"
  version "0.1.0-dev.51"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.51/nucleoctl-aarch64-apple-darwin"
      sha256 "375c7f07162bfa446b5dbcdf8bb28aacee7a37e7aef99a6dea601aa0da1fcfc7"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.51/nucleoctl-x86_64-apple-darwin"
      sha256 "89ba300907bd277eb6dcaffd815b16cad06ea385fa57e4bd56a1b078a57f1146"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.51/nucleoctl-aarch64-unknown-linux-musl"
      sha256 "6d000c028759db416da2d16ed20c295b9e0d6ba355785b49cd8090233f6105bf"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.51/nucleoctl-x86_64-unknown-linux-musl"
      sha256 "3574e25d38d7e437e5fe39057e23f444cd77a85d5c1316833ec9791ad9b428d0"
    end
  end

  def install
    bin.install Dir["nucleoctl-*"].first => "nucleoctl"
  end

  test do
    assert_equal "nucleoctl 0.1.0-dev.51", shell_output("#{bin}/nucleoctl --version").strip
  end
end
