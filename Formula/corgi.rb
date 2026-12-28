# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.8/corgi-0.2.8-aarch64-apple-darwin.tar.gz"
  sha256 "edc96dd11932d7def7e6ed6fc350d5a30be53e87628356cb769c8b9e7c5810e7"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.8/corgi-0.2.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8987d41d6e46dcbfb6233a4ee062d08ca372f39a3ddf7d43c379865f9f62ca2"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.8/corgi-0.2.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4cd9831411a0031c08e832af693f9577e3d3f565be5159ee0fd65e8d0816b9c1"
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
