# Written by the release of toss, changes here are overwritten.
class Toss < Formula
  desc "Toss your scripts at any server"
  homepage "https://github.com/Miklakapi/toss"
  version "1.0.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/Miklakapi/toss/releases/download/v1.0.0/toss_1.0.0_darwin_arm64.tar.gz"
    sha256 "c1f44d063300599b76d733fc2f040f68699db8cb17b5c83aa3db0edc4ed9c287"
  end

  on_intel do
    url "https://github.com/Miklakapi/toss/releases/download/v1.0.0/toss_1.0.0_darwin_amd64.tar.gz"
    sha256 "aac97ea20872a2110d1c591a749094b26bf7f6ea3be62da153e8d5c7d339ca69"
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
