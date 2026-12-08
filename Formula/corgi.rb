# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.12/corgi-0.1.12-aarch64-apple-darwin.tar.gz"
  sha256 "d6d83ab0b38e58c4a2e325548a03bad64f5352cbbaed80af02edf1f25063e18c"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.12/corgi-0.1.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "947edef21ea78c3f2c51aa58ec59b22456eb0a3e040dd711ae515087dd81cf0f"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.12/corgi-0.1.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ae84e6e41f3cdb7b3c0ad49d68a6c665eafada4cc145940123b9e4c53b30ea3"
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
