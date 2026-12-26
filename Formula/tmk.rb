# Written by the release of tmk, changes here are overwritten.
class Tmk < Formula
  desc "Every project in its own tmux session"
  homepage "https://github.com/Miklakapi/tmk"
  version "0.1.0"
  license "MIT"

  depends_on "fzf"
  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/Miklakapi/tmk/releases/download/v0.1.0/tmk_0.1.0_darwin_arm64.tar.gz"
    sha256 "57362c2852a6a57ed33c5b51e2f69aef4ac6c40310e46809752598ddf0b4b5ff"
  end

  on_intel do
    url "https://github.com/Miklakapi/tmk/releases/download/v0.1.0/tmk_0.1.0_darwin_amd64.tar.gz"
    sha256 "167691454c9d8b2e8ae2864062c9d5ba06ac9f434db42be7d86a50ca610c5a1d"
  end

  def install
    bin.install "tmk"
    bash_completion.install "tmk.bash" => "tmk"
    zsh_completion.install "_tmk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmk --version")
  end
end
