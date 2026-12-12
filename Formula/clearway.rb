class Clearway < Formula
  desc "Fast, browser-agnostic, pure-Rust accessibility engine for HTML5 and DOM IR snapshots"
  homepage "https://github.com/TheGreatAxios/clearway"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.3.0/clearway-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "72fb203c3371f6ab981aef290459a5a3a1b4df3acb03359cb2199e75d8627822"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.3.0/clearway-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "6cbfceb529f0b00ca3a4bed2f5f541133735b50d203d1711070a77917bc808e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.3.0/clearway-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efd5a4f59d6b9611dea5741f133a65dd2d4e16b4e8da06de848e3885641afc2b"
    end
  end

  def install
    bin.install "clearway"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clearway --version")
  end
end
