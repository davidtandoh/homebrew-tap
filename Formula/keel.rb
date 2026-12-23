class Keel < Formula
  desc "Stop your agent fleet from overloading your machines"
  homepage "https://github.com/davidtandoh/keel"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/davidtandoh/keel/releases/download/v0.2.0/keel-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "5e5ea0c2a820f7ca25cd2b5ecb23571421bae262d5eb13da032ed84725b86d20"
    end
    on_intel do
      url "https://github.com/davidtandoh/keel/releases/download/v0.2.0/keel-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec0bb630cfdf9f46b1d4bfb9efee4d46fe7e2c94ff98a01d62616438fdcd2314"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/davidtandoh/keel/releases/download/v0.2.0/keel-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a761f42f538b735ac37dde081bd95641403c44abd13f141479d555425d996032"
    end
    on_intel do
      url "https://github.com/davidtandoh/keel/releases/download/v0.2.0/keel-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd4f11942228fd3ecdfadbe77e94a48f53651bc6fb3107382004051cb890b665"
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
