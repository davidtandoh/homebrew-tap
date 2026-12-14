class Keel < Formula
  desc "Read-only diagnostics for a Personal Software Factory"
  homepage "https://github.com/davidtandoh/keel"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.0/keel-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "4c24316b7fe1124bf78fa797de8d89315714d4ddbedef83f8ea60de3c85a0d87"
    end
    on_intel do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.0/keel-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "66feb3b5c3bbe022cbde97642f7b3ac8d848b67a6294ae443fbd223dd1a54e68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.0/keel-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b1d3987e7bfd03c20e2ba4c00dc1e7c9323667ee21aec4ddc593639c0121e5a3"
    end
    on_intel do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.0/keel-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "245b70b52f75f7a31ce6627f0eea73269eef456385e7e7b6d1cb434457961446"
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
