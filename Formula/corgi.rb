# typed: strict
# frozen_string_literal: true

# Written by corgi's release workflow (scripts/brew-formula.sh in hong-yi/corgi): edits here are replaced
# by the next release.
class Corgi < Formula
  desc "Tmux-style terminal UI for herdr-core"
  homepage "https://github.com/hong-yi/corgi"
  # The Apple Silicon build by default (brew reads the version from its name); Linux overrides it
  # below. Every OS and CPU must have a URL, even the Intel Mac that depends_on then refuses.
  url "https://github.com/hong-yi/corgi/releases/download/v0.1.10/corgi-0.1.10-aarch64-apple-darwin.tar.gz"
  sha256 "c77532661f2d551e138efad6ada6eca06e57c4aeb42f304c94d32bb36c3e27a4"
  license "MIT"

  on_macos do
    # Apple Silicon only: there's no Intel Mac build.
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.10/corgi-0.1.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44ce1e4c53aa12f08660942f8ba6785b0d3275d4256f182afd33447de15383d5"
    end
    on_arm do
      url "https://github.com/hong-yi/corgi/releases/download/v0.1.10/corgi-0.1.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a2598ddcdf3afa38f5e9e1f450d641a0d982bf74a89f3d0d9d4adf708d0348e"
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
