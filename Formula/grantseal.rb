class Grantseal < Formula
  desc "Offline licensing CLI with Ed25519 and opt-in post-quantum signatures"
  homepage "https://github.com/soulteary/grantseal"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v1.4.0/grantseal_1.4.0_darwin_arm64.tar.gz"
      sha256 "d4d60296992b3fadcf360c8e6967cba603f989fb9c6e97246acfab0ac2ca1c3f"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v1.4.0/grantseal_1.4.0_darwin_amd64.tar.gz"
      sha256 "cf640a6c66c086fb51e350688fe3123075519497e4ed7e1898b952861b54b0eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v1.4.0/grantseal_1.4.0_linux_arm64.tar.gz"
      sha256 "0ba4a7f01a915197cc0f3b7fa00476b3c094c8210d6c9c4b517495acaeb8b4fe"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v1.4.0/grantseal_1.4.0_linux_amd64.tar.gz"
      sha256 "a722632d9ca21142b096bd2682de381f9cf2da90374ef22685b7674209515b44"
    end
  end

  def install
    bin.install "license-tool"
  end

  test do
    assert_match "license-tool", shell_output("#{bin}/license-tool version 2>&1")
  end
end
