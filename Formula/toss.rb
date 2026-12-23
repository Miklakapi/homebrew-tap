# Written by the release of toss, changes here are overwritten.
class Toss < Formula
  desc "Toss your scripts at any server"
  homepage "https://github.com/Miklakapi/toss"
  version "0.1.1"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/Miklakapi/toss/releases/download/v0.1.1/toss_0.1.1_darwin_arm64.tar.gz"
    sha256 "933cd7a7d96ede84e03481603e06a44e88bc4bb2d5bd038a1874bce66b1e3535"
  end

  on_intel do
    url "https://github.com/Miklakapi/toss/releases/download/v0.1.1/toss_0.1.1_darwin_amd64.tar.gz"
    sha256 "4513051ed8014c911f1df195bc2730d513c6f1e674dce7c6c930af2312b0c629"
  end

  def install
    bin.install "toss"
    bash_completion.install "toss.bash" => "toss"
    zsh_completion.install "_toss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toss --version")
  end
end
