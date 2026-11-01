class Rippy < Formula
  desc "Shell command safety hook for AI coding tools (Claude Code, Cursor, Gemini CLI)"
  homepage "https://github.com/mpecan/rippy"
  version "0.2.6"
  license "MIT"

  conflicts_with "rippy-jev", because: "both install a `rippy` binary"

  on_macos do
    on_arm do
      url "https://github.com/mpecan/rippy/releases/download/rippy-cli-v0.2.6/rippy-v0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "a93a3827dbbd484cf99c08b2a43efb5c1d00a265e751993328f8f2634f4c657e"
    end
    on_intel do
      url "https://github.com/mpecan/rippy/releases/download/rippy-cli-v0.2.6/rippy-v0.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "a72ab8bffe12680ad5ff61aed470e83ef44baf41f015e1654a1fca382c953e5d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mpecan/rippy/releases/download/rippy-cli-v0.2.6/rippy-v0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "328f2075b962222a3dc6b583d0150b9ca615b9ad335209766dfb02a234067604"
    end
  end

  def install
    bin.install "rippy"
  end

  test do
    assert_match "rippy", shell_output("#{bin}/rippy --version")
  end
end
