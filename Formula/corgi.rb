# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v1.1.3/corgi-1.1.3-aarch64-apple-darwin.tar.gz"
  sha256 "b0b7f4bcf92c803bbb15bc2704786867ab09423cd8dbab4015897a97a9dbe54e"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v1.1.3/corgi-1.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e1dbb99a7e3cc374130ede5094e5a1ab6268477e2b259ae9508322b76649e3f"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v1.1.3/corgi-1.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71815e4c50e0a2a28fdc104839a86be43875c5986434b680576f75976032e61b"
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
