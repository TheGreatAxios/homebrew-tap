class Twenty < Formula
  desc "CLI publisher and local workerd dev runner for twenty"
  homepage "https://twenty.sh"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.4.1/twenty-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "679e76cef1d0fed853fe53a8bbbcfa50a131041386359e9d4f224fe1cb226576"
    end

    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.4.1/twenty-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "2dc349152c3019f53d3f809f99fb7bc900a200f7a832338a6adbec6323e75803"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/TheGreatAxios/twenty/releases/download/v0.4.1/twenty-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5df8cf64dc220b13955c9904fbeb7ac663468320e4e96dcf04866f2941b36358"
    end
  end

  def install
    bin.install "twenty"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twenty --version")
  end
end
