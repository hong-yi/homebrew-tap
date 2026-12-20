# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.4/corgi-0.2.4-aarch64-apple-darwin.tar.gz"
  sha256 "5c1d8a306a6550e6eb18d52183364bbfc86021ce5940cc3888b83aa81b95f4e9"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.4/corgi-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c2f306e6e4aafa1b1ca85ac5ec2193c5997a6a8ce493c76ce9583202ba5b6be"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.4/corgi-0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67d64be4d28fcbf607e1af3b25507d6ba6e479534b082229c473510780ebf73c"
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
