# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.7/corgi-0.1.7-aarch64-apple-darwin.tar.gz"
  sha256 "fecd00814b0dddc4fb5e3af3f61a99dec10b2d5c09a51ec175848389006beaa5"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.7/corgi-0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15f2af15afc50a9a43d55a54454a225b657a26b20cc41220b346958403d2e8e6"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.7/corgi-0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9aa3ad86109c5dfa07d2f50e768db028c1483dac33b33c23780003935f48c5e"
    end
  end

  def install
    bin.install "corgi"
  end

  def caveats
    <<~EOS
      corgi runs on herdr-core (`hc`). If `hc` isn't installed yet:
        curl -fsSL https://releases.herdr.dev/core/install.sh | sh
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corgi --version")
  end
end
