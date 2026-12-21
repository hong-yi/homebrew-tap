# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.6/corgi-0.2.6-aarch64-apple-darwin.tar.gz"
  sha256 "a07c872a761cf78f542387bd9b72d7fd58e9f348f9484c75abdf449837f93ed3"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.6/corgi-0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e8a8bafe90c0a18b8b7ebe591ca4fd039f2bc73f033cc5e2bc217db8b6a6153"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.6/corgi-0.2.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a75e2c39821bf46fdf2476234f356734469ba766f2877d987be26c7d4cee5c0"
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
