# Written by the release of tmk, changes here are overwritten.
class Tmk < Formula
  desc "Every project in its own tmux session"
  homepage "https://github.com/Miklakapi/tmk"
  version "0.2.1"
  license "MIT"

  depends_on "fzf"
  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/Miklakapi/tmk/releases/download/v0.2.1/tmk_0.2.1_darwin_arm64.tar.gz"
    sha256 "2affc924360622af37e674af433d078ab78c78f67e71c54645e805758cc06e34"
  end

  on_intel do
    url "https://github.com/Miklakapi/tmk/releases/download/v0.2.1/tmk_0.2.1_darwin_amd64.tar.gz"
    sha256 "e8dec1dbbf2d09c477354c64c33a0f3d28e0755d9fb13314d1b901d3c9a6ec80"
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
