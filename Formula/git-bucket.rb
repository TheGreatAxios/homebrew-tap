class GitBucket < Formula
  desc "Combine parallel branches and PRs into one tree without stacking them (experimental)"
  homepage "https://github.com/TheGreatAxios/gh-bucket-experimental"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/gh-bucket-experimental/releases/download/v0.1.1/git-bucket-darwin-arm64.tar.gz"
      sha256 "62f5f9dd91e0bf29caf775b3b0d74f3f178a5a5f4022e0e9dbf0c85dc4674bc8"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/gh-bucket-experimental/releases/download/v0.1.1/git-bucket-darwin-amd64.tar.gz"
      sha256 "5f3c5803ed46955970b7f2c7355a9eb99db674bd01c912fbfba372d5c3389f77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TheGreatAxios/gh-bucket-experimental/releases/download/v0.1.1/git-bucket-linux-arm64.tar.gz"
      sha256 "73914d49e33acd5a9831b4960c1d80bd17f8d43667f0887f7e8dc57dfe561b5f"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/gh-bucket-experimental/releases/download/v0.1.1/git-bucket-linux-amd64.tar.gz"
      sha256 "a02c5c1e207a832a0d3c8fd6c7f604ff53b43b9a9ec2f6e895a136351cc2efa9"
    end
  end

  def install
    bin.install "git-bucket"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-bucket --version")
  end
end
