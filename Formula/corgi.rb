# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.9/corgi-0.2.9-aarch64-apple-darwin.tar.gz"
  sha256 "f1e29a0e0ca2f4feb614b76da02480ab6e8a582659f86fdd6c1d2a839249f034"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.9/corgi-0.2.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7bf6ee99999738555135c537fb74539d9709ecd735944a9552e90328387b057a"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.9/corgi-0.2.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b55baeee144fd75178a84e07878cde9666f47d0cde42da91b5bac74f332c3085"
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
