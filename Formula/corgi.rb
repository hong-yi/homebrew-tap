# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v1.1.1/corgi-1.1.1-aarch64-apple-darwin.tar.gz"
  sha256 "2e297d68deaad8fdb1667f220fcbb53767cc65a40247592872dc89033a4087d4"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v1.1.1/corgi-1.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac603cc11339325e9571f2f4173cfd7b98ada0005aa138b1f8344cd425670131"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v1.1.1/corgi-1.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "103fba6e71ff8a41751dd6d1b55af8391539573eaa94b21c98caef94acd67000"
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
