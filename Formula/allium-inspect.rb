class AlliumInspect < Formula
  desc "Explore an Allium specification in a browser, and walk journeys against it"
  homepage "https://github.com/mpecan/allium-inspect"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mpecan/allium-inspect/releases/download/allium-inspect-v0.1.5/allium-inspect-v0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "251d5a39ccc4db9da223dee2d929062a9905ce3e3839688b2b69bc83e44881ba"
    end
    on_intel do
      url "https://github.com/mpecan/allium-inspect/releases/download/allium-inspect-v0.1.5/allium-inspect-v0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "6d4ec8fcc0b447877109f925153785213d6d58a2978686d9d93e4499859608f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpecan/allium-inspect/releases/download/allium-inspect-v0.1.5/allium-inspect-v0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f2c73975fbb0d835294f17b41f6c9884e2952311138c3215906c509b3d62a1c"
    end
    on_intel do
      url "https://github.com/mpecan/allium-inspect/releases/download/allium-inspect-v0.1.5/allium-inspect-v0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68b1f27184249cca2f17db2e4925194d4ed03ebca2d37f2422948f7b1d60b399"
    end
  end

  def install
    bin.install "allium-inspect", "allium-journey"
  end

  def caveats
    <<~EOS
      allium-inspect reads a spec set through the allium CLI, which it
      expects on PATH:
        brew install juxt/allium/allium
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/allium-journey --version")
    assert_match version.to_s, shell_output("#{bin}/allium-inspect --version")
  end
end
