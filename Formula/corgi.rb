# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.5/corgi-0.1.5-aarch64-apple-darwin.tar.gz"
  sha256 "2b13daa478eeddb0e8b435bba89a8008d4ebc296cc1276810299001325e6d3bc"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.5/corgi-0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9b64aceace9a7ab3dbb2f54ab772904e0bf49937179d4b076c289e3e1b78dc7"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.5/corgi-0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc9f14317cfde03ee954a13b5fb0bdbfa4a3b83504fc4cc381c01d224edca133"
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
