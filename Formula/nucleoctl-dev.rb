# Written by azuretek/nucleoctl's ci/homebrew-formula.sh for v0.1.0-dev.67.
# A change made here is overwritten by the next release.
class NucleoctlDev < Formula
  desc "Install, update, back up and roll back a Núcleo gateway"
  homepage "https://nucleo.azuretek.com"
  version "0.1.0-dev.67"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.67/nucleoctl-aarch64-apple-darwin"
      sha256 "e0490fd59dd63ccb54c6069bd416a18d9ddb788cb9e9d9071a35f7b326729b2a"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.67/nucleoctl-x86_64-apple-darwin"
      sha256 "8276ebba5bfed772b228fcc02b5be80085b14af235697d58751b303f84bcaf38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.67/nucleoctl-aarch64-unknown-linux-musl"
      sha256 "444595e8c82332346599acd69c47d607a69747fc06581cba3620474c7a08acd2"
    end
    on_intel do
      url "https://github.com/azuretek/nucleoctl/releases/download/v0.1.0-dev.67/nucleoctl-x86_64-unknown-linux-musl"
      sha256 "91ba00a18e41bf0bda372c9601d3be85121c75e5373f9e3a23ff0ba9498dcfea"
    end
  end

  def install
    bin.install Dir["nucleoctl-*"].first => "nucleoctl"
  end

  test do
    assert_equal "nucleoctl 0.1.0-dev.67", shell_output("#{bin}/nucleoctl --version").strip
  end
end
