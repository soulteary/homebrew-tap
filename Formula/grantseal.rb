class Grantseal < Formula
  desc "Offline licensing CLI with Ed25519 and opt-in post-quantum signatures"
  homepage "https://github.com/soulteary/grantseal"
  version "1.4.1"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v1.4.1/grantseal_1.4.1_darwin_arm64.tar.gz"
      sha256 "bd5d6d9b7cd062f1fde6073fab0623557ddcb900cb829968c97a99b518596c3c"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v1.4.1/grantseal_1.4.1_darwin_amd64.tar.gz"
      sha256 "69550e80c8499739a7dc582c7e48e59e1c50760122295798baa0d1e5be109302"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v1.4.1/grantseal_1.4.1_linux_arm64.tar.gz"
      sha256 "a126bf78fde7b4dedc16aead5a703363aed6b1e90ed2ab947b123c7d61877695"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v1.4.1/grantseal_1.4.1_linux_amd64.tar.gz"
      sha256 "1363f42579837c9e2d3365bfc468c556e657babfa3a3766b8485225743665184"
    end
  end

  def install
    bin.install "license-tool"
  end

  test do
    assert_match "license-tool", shell_output("#{bin}/license-tool version 2>&1")
  end
end
