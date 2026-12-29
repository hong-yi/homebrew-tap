# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.11/corgi-0.2.11-aarch64-apple-darwin.tar.gz"
  sha256 "ae910ca65fc375bab9bab91b7f6839b05b2ce9f281a2992141fec89762b20c13"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.11/corgi-0.2.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb3e851672ac8defbb6f540f73e3e17721d7ad3f61a9a6110fc6e6ad15d359e7"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.11/corgi-0.2.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f16f0fb195ed47d93bba5fba16dc4d7c2b32bb58683de166aa633deed3b78610"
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
