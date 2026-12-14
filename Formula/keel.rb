class Keel < Formula
  desc "Stop your agent fleet from overloading your machines"
  homepage "https://github.com/davidtandoh/keel"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.1/keel-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "18a235557178309030b4be016d8b94f1d2c55ff6682d3a60003bbb4ba80b62a9"
    end
    on_intel do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.1/keel-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "4ac97607614d1f2f2d7fff0a825f0d1ef3dbdb2ebe0397a3b64753f9d878fed5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.1/keel-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2316732ec68a6caff97c42f91bc231ceee57e1bb2b61b5b95773d4b71410887"
    end
    on_intel do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.1/keel-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87adfcf5a5f6b0e88cdad2509de626f831d7bb64b4aedf56681e688c3d459b2d"
    end
  end

  def install
    bin.install "keel"
  end

  test do
    system bin/"keel", "--version"
    system bin/"keel", "schema"
  end
end
