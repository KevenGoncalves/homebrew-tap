# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.1/lig-1.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "a6ebcba75197ce9175047e53572e95fbb1d93ef29e3304978565d882843ff8ad"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.1/lig-1.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "a261867c6be55bf7771b0126de42df7c86f5d0b68ff635de6887c5af9a6b0912"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.1/lig-1.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34d673214fb7d5d8a7c397d2a30aa15ed906174d22054d225a467046f95a990a"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.1/lig-1.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1b04244f829c430e028752f02badf69ce0ee6da078d7a36b9231baf22dd8b9b2"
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
