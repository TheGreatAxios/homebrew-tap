class Clearway < Formula
  desc "Fast, browser-agnostic, pure-Rust accessibility engine for HTML5 and DOM IR snapshots"
  homepage "https://github.com/TheGreatAxios/clearway"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.3.1/clearway-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "30dc819e8cf0fcd7d7f88e6905c4c3cc68782d0c34ee0269afc298003fdd6be1"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.3.1/clearway-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "7c2bb2c60398139dd9cf8c1e8d8fc891793e5cfab8e345c8bf12f9fa04a68718"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/clearway/releases/download/v0.3.1/clearway-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "994c8afb3c210fdeb233d3e64075e5f7b7216532c397cfcdf392d173f68eb197"
    end
  end

  def install
    bin.install "clearway"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clearway --version")
  end
end
