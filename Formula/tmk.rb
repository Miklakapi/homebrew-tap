# Written by the release of tmk, changes here are overwritten.
class Tmk < Formula
  desc "Every project in its own tmux session"
  homepage "https://github.com/Miklakapi/tmk"
  version "1.0.0"
  license "MIT"

  depends_on "fzf"
  depends_on :macos
  depends_on "tmux"

  on_arm do
    url "https://github.com/Miklakapi/tmk/releases/download/v1.0.0/tmk_1.0.0_darwin_arm64.tar.gz"
    sha256 "c0eeb912e26dc60675dde19bd0e0f2c7a1786ef247c7a322c801e84b3cfc9d67"
  end

  on_intel do
    url "https://github.com/Miklakapi/tmk/releases/download/v1.0.0/tmk_1.0.0_darwin_amd64.tar.gz"
    sha256 "d6c0e279434ccb268750ac44cd574552eae2a4edf6646896187ff1ee8c23c076"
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
