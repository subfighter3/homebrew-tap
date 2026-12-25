class Concierge < Formula
  desc "Claude Code accounts, their limits and a one-click switch in tmux"
  homepage "https://github.com/subfighter3/concierge"
  url "https://github.com/subfighter3/concierge/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2536a762a44b8f263d518ba8ce8bac389f9ee69eb476c93ecd799fb6df241fdd"
  license "GPL-3.0-only"

  depends_on "tmux"

  def install
    pkgshare.install "concierge", "tmux.conf"
    bin.install_symlink pkgshare/"concierge"
  end

  def caveats
    <<~EOS
      Add this line to ~/.tmux.conf:
        source-file #{opt_pkgshare}/tmux.conf
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/concierge --version").strip
    system bin/"concierge", "--check"
  end
end
