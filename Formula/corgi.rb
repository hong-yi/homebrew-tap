# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.4/corgi-0.1.4-aarch64-apple-darwin.tar.gz"
  sha256 "2b12dc806cd0865ec9b0c628e4406416f8c8dba24d8715c68940a58819385493"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.4/corgi-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b45be8856ca359266b54ad069e37e49dcce43cf0db443b26284cdd8edac66e2"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.4/corgi-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55d0be1ac1e86b6ce276d635006e6d7da654f3359b185c3a2f454f0deaf6c7ad"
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
