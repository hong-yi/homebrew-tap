# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.5/corgi-0.2.5-aarch64-apple-darwin.tar.gz"
  sha256 "26bd8871ecfc2e3788ea3eb73a33d6e4fa223e7ccd079673c0eecc84b17d96aa"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.5/corgi-0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf322d1a1a503bf160de81b3285100f11ee6eb37af5ec8a3ef8cf7592920848d"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.5/corgi-0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e81262d9b4f7e33ca8faab7a38367ed9149c9cc4e652008b2dc1d8de8e36f6c7"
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
