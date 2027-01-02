# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v1.0.0/corgi-1.0.0-aarch64-apple-darwin.tar.gz"
  sha256 "9d7a4227d6adec64e5e59853d0ae9e950b7bdfc776ecead2467e13f9126be8aa"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v1.0.0/corgi-1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd528cdfe6262c6cffdda66d976aad1a4cd1984706a31909197604a1d649c4ae"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v1.0.0/corgi-1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f397cf8ba0ef997fd387916bb7d3fccac0f86cdb0b32589cea8b7a321bfed48d"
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
