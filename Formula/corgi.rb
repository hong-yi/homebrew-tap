# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.0/corgi-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "00ececd8d1717f2cc8b51835985a5d4dd809e812e4abea355b51e4a728e6a6bf"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.0/corgi-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5aa72b972ab89cfa8554c18fac5373940913078a041c199778a722826dccdefc"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.0/corgi-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49d695f8155ab5b96cfbb63788469e9f45f39a7b97ae688ddf57d5bd88b67019"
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
