# Written by the release of tmk, changes here are overwritten.
class Tmk < Formula
  desc "Every project in its own tmux session"
  homepage "https://github.com/Miklakapi/tmk"
  version "0.2.0"
  license "MIT"

  depends_on "fzf"
  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/Miklakapi/tmk/releases/download/v0.2.0/tmk_0.2.0_darwin_arm64.tar.gz"
    sha256 "9fd1762d3ae18a7b33ac062dc2e373958a272b23a0fd796a55f456a1e54ab6d7"
  end

  on_intel do
    url "https://github.com/Miklakapi/tmk/releases/download/v0.2.0/tmk_0.2.0_darwin_amd64.tar.gz"
    sha256 "5580ae311cf09b04fccaf7c55c18ecccb3d955a49b1cc299ddabe9ed99f15e23"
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
