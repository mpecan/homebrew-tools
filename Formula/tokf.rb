class Tokf < Formula
  desc "Config-driven CLI that compresses command output before it reaches an LLM context"
  homepage "https://tokf.net"
  version "0.2.55"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mpecan/tokf/releases/download/tokf-v0.2.55/tokf-v0.2.55-aarch64-apple-darwin.tar.gz"
      sha256 "a4dbacd01da42bf2a430c15324689524f52d874ee1fac7041fe0300f2c0f71c9"
    end
    on_intel do
      url "https://github.com/mpecan/tokf/releases/download/tokf-v0.2.55/tokf-v0.2.55-x86_64-apple-darwin.tar.gz"
      sha256 "8f818f95226281ba62f170768d97004e3e8b2aeb5c22c91a57fc39280bef07b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mpecan/tokf/releases/download/tokf-v0.2.55/tokf-v0.2.55-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c96c85f2448c06e0210853c45b43736b376ecc73e38b74ace7cbd5a731904276"
    end
  end

  def install
    bin.install "tokf"
  end

  test do
    assert_match "tokf", shell_output("#{bin}/tokf --version")
  end
end
