# Written by azuretek/nucleoctl's ci/homebrew-formula.sh for v0.1.0-dev.74.
# A change made here is overwritten by the next release.
class NucleoctlDev < Formula
  desc "Install, update, back up and roll back a Núcleo gateway"
  homepage "https://nucleo.azuretek.com"
  version "0.1.0-dev.74"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.74/nucleoctl-aarch64-apple-darwin"
      sha256 "dcfd74ac2e52ed6ed340e5d363afff6f6f3992f33fccebae3cf00c710e89375f"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.74/nucleoctl-x86_64-apple-darwin"
      sha256 "89bf74d73db6283d6dcca84e9fb0b3c04ead917471ce8ab53f74cce5ec55139b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.74/nucleoctl-aarch64-unknown-linux-musl"
      sha256 "4a84760e01ae8b161ef3b83e4581d0f41788def7cd817ecb6fa9107b5cb0f329"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.74/nucleoctl-x86_64-unknown-linux-musl"
      sha256 "f656424856bda7c2454ee559a3d90b1f360761b467af7e380d3fb33748b3f809"
    end
  end

  def install
    bin.install Dir["nucleoctl-*"].first => "nucleoctl"
  end

  test do
    assert_equal "nucleoctl 0.1.0-dev.74", shell_output("#{bin}/nucleoctl --version").strip
  end
end
