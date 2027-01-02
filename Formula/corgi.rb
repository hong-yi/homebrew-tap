# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v1.1.2/corgi-1.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "ebea2a143eb3b9f8cc9c88d1dc16c9d44129d9a6d7cc2d45543bbf1adf715b9f"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v1.1.2/corgi-1.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9535003887428d9df5c5afb3412c330126926c3e66472b0116955085c12562ce"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v1.1.2/corgi-1.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68d52a21bffd46e0e93564d1aa6d0b145859d540ac81c78943d6e2faf2e09a28"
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
