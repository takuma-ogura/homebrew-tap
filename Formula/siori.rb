class Siori < Formula
  desc "A simple Git TUI for vibe coders"
  homepage "https://github.com/takuma-ogura/siori"
  version "0.1.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/takuma-ogura/siori/releases/download/v0.1.21/siori-aarch64-apple-darwin.tar.gz"
      sha256 "99974d5e65157281fb53fa61d4140eb21455b77dd4328353b40011fc60377966"
    end
    on_intel do
      url "https://github.com/takuma-ogura/siori/releases/download/v0.1.21/siori-x86_64-apple-darwin.tar.gz"
      sha256 "9ec7b11ba877408fb9ff6ffbc587da4064134a8dcbbd3a82564f7e8b82d63fc9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/takuma-ogura/siori/releases/download/v0.1.21/siori-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4d194fe37fec35c28b7fd50fe2b57ddb3e9a30dc02459694e48587e043b90ed"
    end
  end

  def install
    bin.install "siori"
  end

  test do
    assert_match "siori", shell_output("#{bin}/siori --help")
  end
end
