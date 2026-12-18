class Grantseal < Formula
  desc "Offline licensing CLI with ML-DSA-65 signatures by default"
  homepage "https://github.com/soulteary/grantseal"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v2.0.0/grantseal_2.0.0_darwin_arm64.tar.gz"
      sha256 "92dfd1db86c294ba83363259ef493b5282eb2296d736bfaa3d8309ca51a600f1"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v2.0.0/grantseal_2.0.0_darwin_amd64.tar.gz"
      sha256 "264f72b9ba8e0e667439c07813ccf3b179b8d11c401b418f2696be72cbd15308"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulteary/grantseal/releases/download/v2.0.0/grantseal_2.0.0_linux_arm64.tar.gz"
      sha256 "b15aa85f80a0f0f054bdf1e6813b244e1bd33d91ce8f3a9312de273b5085f4ec"
    end

    on_intel do
      url "https://github.com/soulteary/grantseal/releases/download/v2.0.0/grantseal_2.0.0_linux_amd64.tar.gz"
      sha256 "b45dd61bb4d9c73299486292944d1bce406c2b317dffddd61f4c51abaaba3a79"
    end
  end

  def install
    bin.install "license-tool"
  end

  test do
    assert_match "license-tool", shell_output("#{bin}/license-tool version 2>&1")
  end
end
