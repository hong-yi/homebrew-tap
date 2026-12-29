# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.12/corgi-0.2.12-aarch64-apple-darwin.tar.gz"
  sha256 "68fa543ca65eb67eff36721cb69c9e870efe66873cd870ba5b579ec36fc61f20"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.12/corgi-0.2.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7da9745de1d1abd1e7b58ea4ee8fd233c1bd13bc340aed04d6387df7522c0032"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.12/corgi-0.2.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "749fb03d6d4284b6ec3a3ec7fc7718155abe82155038c9412fc088e004cc1b94"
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
