# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.9/corgi-0.1.9-aarch64-apple-darwin.tar.gz"
  sha256 "a6e68151ce05364c65d4b871158988c37570ee332f4561ef9c3ac7cf80d6c967"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.9/corgi-0.1.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a8f70e1b56466696cd68f82bdd30b7e7135e3d2cbeb9979c48533a48b8c3b86"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.9/corgi-0.1.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a19e85e8a2b8ef8228553464dced6ff986e2fd3730a313aca5212bba51d4a6c"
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
