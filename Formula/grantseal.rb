class Grantseal < Formula
  desc "Zero-dependency offline licensing protocol and CLI built on Ed25519"
  homepage "https://github.com/soulteary/grantseal"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v1.3.0/grantseal_1.3.0_darwin_arm64.tar.gz"
      sha256 "0c7c04b1c1c752a134a0ae01b2aa4dd4ad800acdf1f05464a9d8e5ca75022e47"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v1.3.0/grantseal_1.3.0_darwin_amd64.tar.gz"
      sha256 "8bffb894c6b4d3163386ca01f417a96056afade48214844f92b7f13df6714cae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v1.3.0/grantseal_1.3.0_linux_arm64.tar.gz"
      sha256 "308e5fdd63dfab40784570bfcf7cfbcfab4f40143a438a6798be7af3e0e884fa"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v1.3.0/grantseal_1.3.0_linux_amd64.tar.gz"
      sha256 "54efb2ff3b98530cf76f6ca1def17c48c1c829fa6939b761813a678ab194a137"
    end
  end

  def install
    bin.install "license-tool"
  end

  test do
    assert_match "license-tool", shell_output("#{bin}/license-tool version 2>&1")
  end
end
