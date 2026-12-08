# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.9/lig-1.4.9-x86_64-apple-darwin.tar.gz"
      sha256 "f51d46773fd5e88dc83c29f9723e01baee870ece5b9ab584f26504c41fb9b821"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.9/lig-1.4.9-aarch64-apple-darwin.tar.gz"
      sha256 "ef1a6ce3821bf73d153b4a1b65a8f588aeec777cc3013461d54660d487dc1462"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.9/lig-1.4.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6ffc6378c2c35bc26cc0ebe043c3db8904419f79ae1efec818ebcddc04ce4f9"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.9/lig-1.4.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "34857006fab86548d2d251da2c04cf427b2ce949e2387a887a9eb6426e0529e6"
    end
  end

  def install
    bin.install "lig"
  end

  def caveats
    <<~EOS
      Run `lig install` to turn on the popup in your shell (zsh, bash, fish or nushell).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lig --version")
  end
end
