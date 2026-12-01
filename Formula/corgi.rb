# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.6/corgi-0.1.6-aarch64-apple-darwin.tar.gz"
  sha256 "1a13a95fb97108213e73a35c0df5d8a360ac04a55534712668c9be69ea098028"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.6/corgi-0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c131919b9ffd7fae27f11f66c8cb247d49517f5317a2c041c4602e4ecb1e5b3"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.6/corgi-0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d79e96380de2aa334760987e1a86447e632ac262fd56f7bb57d36cf892df4fbb"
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
