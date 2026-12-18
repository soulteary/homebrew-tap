class Grantseal < Formula
  desc "Offline licensing CLI with Ed25519 and opt-in post-quantum signatures"
  homepage "https://github.com/soulteary/grantseal"
  version "1.5.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v1.5.0/grantseal_1.5.0_darwin_arm64.tar.gz"
      sha256 "e40bb142e49ab898cdf879de14c2e3e3d236a496ef071b82d70d9e379a570992"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v1.5.0/grantseal_1.5.0_darwin_amd64.tar.gz"
      sha256 "7f0492f7432d636b38276eaf9eca72863fa3e0c14855e1a3d37bc46da92785b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v1.5.0/grantseal_1.5.0_linux_arm64.tar.gz"
      sha256 "7a1755ae1f5e63294bcc6397316ac1378d34b612465f303869409541dc9891ba"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v1.5.0/grantseal_1.5.0_linux_amd64.tar.gz"
      sha256 "7838ccbf693bfb3fea19cfe805451fa0cfe347d2e6c201756fbc3fe5d90cb16d"
    end
  end

  def install
    bin.install "license-tool"
  end

  test do
    assert_match "license-tool", shell_output("#{bin}/license-tool version 2>&1")
  end
end
