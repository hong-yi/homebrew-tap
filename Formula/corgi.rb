# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.3/corgi-0.2.3-aarch64-apple-darwin.tar.gz"
  sha256 "f8670f956feae2e8762dfaf4a087ec7b5865f895cc8a9946d470fbc4d7959331"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.3/corgi-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f77e1f7bc24629ab0e6c3875c96ec67ad9ddf4afe8af3eae63f58a7dfa8b5216"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.3/corgi-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5210bcf4c166c64682e6ba2e1b4d3b7706c1e83ecc2fa634d1282d19062a880"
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
