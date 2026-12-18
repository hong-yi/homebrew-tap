# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.2/corgi-0.2.2-aarch64-apple-darwin.tar.gz"
  sha256 "75a22f5eda3dfdf4d6456d0fc342f80e82d56a61bfdb6fe0013d4639c6ecec1f"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.2/corgi-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9093e87d54b12163ec36d2dfa56b7f885f2f0503206d8648bfe4c58f76ae42cc"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.2/corgi-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe5b44012dddfbcd30430b489ecdc90a591053aeaf15b568de0bfcef0e2f3b7e"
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
