# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.11/corgi-0.1.11-aarch64-apple-darwin.tar.gz"
  sha256 "b31f752b7c8f3670d8fab388025f5c6ef6f7fe258a5660d4307b8a86dc118c7c"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.11/corgi-0.1.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59d6ba3c677e64f0d698aa88921f6157d1fb2851a4425896b6b7b2787ea5a8e7"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.11/corgi-0.1.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35dfbf4e6d04e18cd2e29941185878e815b611059369768ede2f9e5c10d9acb4"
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
