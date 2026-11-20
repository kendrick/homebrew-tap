class Ltm < Formula
  desc "Org-level memory for coding agents: query a Bank, hydrate Proposals, and promote decisions"
  homepage "https://github.com/kendrick/long-term-memory-kit"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kendrick/long-term-memory-kit/releases/download/v0.4.0/ltm-darwin-arm64"
      sha256 "16ad845fedfa85b901860ba96e5cc1cdd4b931a4c192f174b04805cac769f257"
    end
    on_intel do
      url "https://github.com/kendrick/long-term-memory-kit/releases/download/v0.4.0/ltm-darwin-x64"
      sha256 "ce9be4ce761bde17b80cfd04b63eef892952b1eda132fb990b3a120815253f31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kendrick/long-term-memory-kit/releases/download/v0.4.0/ltm-linux-arm64"
      sha256 "0046742ee69cfd18f5587c8f9aadbd8512f5ed8e92286a9a9ff7646c9dcfac34"
    end
    on_intel do
      url "https://github.com/kendrick/long-term-memory-kit/releases/download/v0.4.0/ltm-linux-x64"
      sha256 "4f2f3f79552ba3e6c8c4d585f9533fed3deb76db7489e6afe3715d2532c52ab7"
    end
  end

  def install
    bin.install Dir["ltm-*"].first => "ltm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ltm --version")
  end
end
