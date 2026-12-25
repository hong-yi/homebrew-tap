# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.7/corgi-0.2.7-aarch64-apple-darwin.tar.gz"
  sha256 "8f16b56bff09d1145d9597f152762c9e44970f9ce518fa052ce1c546819e6fa0"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.7/corgi-0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2a55b22d0113d2716a8ca63d7f5017ff8e006f9657bd726d25268f4f8137ef7"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.7/corgi-0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6568d2196b07fc0c0495a5ca14242fe30cb3ee1a08bbe17ae68ddbbc6bb28bba"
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
