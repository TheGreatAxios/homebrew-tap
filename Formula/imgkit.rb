class Imgkit < Formula
  desc "Fast Rust image optimizer and web icon kit generator"
  homepage "https://github.com/TheGreatAxios/imgkit"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.1.0/imgkit-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "a56cb434e989dba898b0a339fd81c1cf6559adc327cd503ade0fc73ab2afab67"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.1.0/imgkit-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "d38c6bb42f99a07c1c71e646dd942d1604fc5b39bdd855bb689d583b7a113285"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/imgkit/releases/download/v0.1.0/imgkit-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31108251292203f3dfe79cdbcc83fb9125acddc90e652dc6aa6e36b32ea7abdb"
    end
  end

  def install
    bin.install "imgkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/imgkit --version")
  end
end
