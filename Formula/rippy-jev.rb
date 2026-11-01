class RippyJev < Formula
  desc "rippy with optional Jev review of uncertain commands (network access)"
  homepage "https://github.com/mpecan/rippy"
  version "0.2.6"
  license "MIT"

  conflicts_with "rippy", because: "both install a `rippy` binary"

  on_macos do
    on_arm do
      url "https://github.com/mpecan/rippy/releases/download/rippy-cli-v0.2.6/rippy-jev-v0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "33e653a18c65ccb51352335d7afc943067094b988a6ddee3b7ff06411ca7d1e7"
    end
    on_intel do
      url "https://github.com/mpecan/rippy/releases/download/rippy-cli-v0.2.6/rippy-jev-v0.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "cadca909c48eb52cf9adeec1e60bf1107c348427d534afbe405475d786951537"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mpecan/rippy/releases/download/rippy-cli-v0.2.6/rippy-jev-v0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "699dd614b9a01e49ca1345fbba0793c2e1d433100f7f003d5e3fe0c2f62e9825"
    end
  end

  def install
    bin.install "rippy"
  end

  test do
    assert_match "rippy", shell_output("#{bin}/rippy --version")
  end
end
