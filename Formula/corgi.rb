# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.1/corgi-0.2.1-aarch64-apple-darwin.tar.gz"
  sha256 "193318f847e4db6808e04895ab9c77390004e0225b42da807fa2874229944e69"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.1/corgi-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0667f371fc2e890923fb2339f43cfc83bb81ab2278edabbdd980c05c36f99d17"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.1/corgi-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92d16b220929cfa80c873552b1512c9b386a4de258de8289335e73ac168d7f7d"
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
