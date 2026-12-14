class Keel < Formula
  desc "Read-only diagnostics for a Personal Software Factory"
  homepage "https://github.com/davidtandoh/keel"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.0/keel-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "f34a85b5bdbb3c514591f0574dde24f6e58f17b3f53c8482ddf8d7301f79f557"
    end
    on_intel do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.0/keel-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "6dda474d2402c42160476bedbdb4970875838d0422e927937f97e0a4dff18142"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.0/keel-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "86e2997d74889c2d66257a9f5355913a06d6db61d4569da2d2705c5379ca0fc4"
    end
    on_intel do
      url "https://github.com/davidtandoh/keel/releases/download/v0.1.0/keel-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0be0f0547c30684e94f2c3f0446ff709cbacecdb399709e266f39feaaff22c46"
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
