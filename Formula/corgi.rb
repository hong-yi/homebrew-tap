# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.13/corgi-0.2.13-aarch64-apple-darwin.tar.gz"
  sha256 "cb3223c7e656e023d070affe349b854f1188ab63869401450de2b012c324ec0b"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.13/corgi-0.2.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "afbb1f7de0956d4819ac3c4064c2eea59b32fe20dd67489a3f728ae2cad76cda"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.13/corgi-0.2.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d30b063002687d89cc8fa42264619d26e6ab41d6e0c4e5e954b5255cec04b8f1"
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
