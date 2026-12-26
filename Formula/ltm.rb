class Ltm < Formula
  desc "Org-level memory for coding agents: query a Bank, hydrate Proposals, and promote decisions"
  homepage "https://github.com/kendrick/long-term-memory-kit"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kendrick/long-term-memory-kit/releases/download/v0.5.0/ltm-darwin-arm64"
      sha256 "914f5aaee1658d9d8616401b7443beeed15556c883302ac51eaaa7da9a0ee447"
    end
    on_intel do
      url "https://github.com/kendrick/long-term-memory-kit/releases/download/v0.5.0/ltm-darwin-x64"
      sha256 "1e80d728031db1d3e53800dd891437d7193a62fc811106f7a8e2be085fd525b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kendrick/long-term-memory-kit/releases/download/v0.5.0/ltm-linux-arm64"
      sha256 "b1b329daf2a38f5201f1d0c42eacb073319ee817e72b31fd35054f4ecb5e48fd"
    end
    on_intel do
      url "https://github.com/kendrick/long-term-memory-kit/releases/download/v0.5.0/ltm-linux-x64"
      sha256 "0531aa5739a5d415bb2675f60bb0b9ffb11131fccfc95b3407554fc13f172931"
    end
  end

  def install
    bin.install Dir["ltm-*"].first => "ltm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ltm --version")
  end
end
