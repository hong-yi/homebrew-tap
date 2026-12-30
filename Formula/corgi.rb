# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.2.14/corgi-0.2.14-aarch64-apple-darwin.tar.gz"
  sha256 "b14f8f194dbff4dd192e67be1ef35ea266b683cb59f0e451cbaceb383b9f8826"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.14/corgi-0.2.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e13975ebb85d11e10a90157eb603f0411afded32ea29c8e8ba3f25d07b1d25e2"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.2.14/corgi-0.2.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6654923cf7597d058cf968fb44f20d64ae00a52471762a72bea9cf3579990575"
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
