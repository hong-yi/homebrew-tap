# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.8/corgi-0.1.8-aarch64-apple-darwin.tar.gz"
  sha256 "7446659848e541c54668e69a1695747262928c3c91a466290b3f356165b0fc8f"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.8/corgi-0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee82ce855317ea86077546f628848b0c804e4d019f5f979fb02f3aa6e9f275f6"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.8/corgi-0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0011051073c69c73d6b0840fbe0ede334843ce846688c50335ae1dc9e7222161"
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
