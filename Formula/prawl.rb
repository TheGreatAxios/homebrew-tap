class Prawl < Formula
  desc "Browser automation CLI for AI agents"
  homepage "https://github.com/thegreataxios/prawl"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thegreataxios/prawl/releases/download/v0.1.0/prawl-macos-arm64"
      sha256 :no_check
    else
      url "https://github.com/thegreataxios/prawl/releases/download/v0.1.0/prawl-macos-x64"
      sha256 :no_check
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thegreataxios/prawl/releases/download/v0.1.0/prawl-linux-arm64"
      sha256 :no_check
    else
      url "https://github.com/thegreataxios/prawl/releases/download/v0.1.0/prawl-linux-x64"
      sha256 :no_check
    end
  end

  def install
    bin.install "prawl"
  end

  test do
    system "#{bin}/prawl", "--help"
  end
end
