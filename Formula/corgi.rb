# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.10/corgi-0.2.10-aarch64-apple-darwin.tar.gz"
  sha256 "acc0cfa5f533e3a98a88be4bb1fb9eac62db520e21d3602af3982db5c49fae53"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.10/corgi-0.2.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d37db1d2a51b58a136f851cb3933440c2388b1e381b7adc72849ca4f8122ddec"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.10/corgi-0.2.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6bbf4dccafc45e23e48792123a290c483b6508bb5aff08a1f7d56b1abc4a3340"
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
