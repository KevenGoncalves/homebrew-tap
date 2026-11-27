# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.4/lig-1.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "399bf3e7050c7ca14bf18ce4e6b8c3771431229dbf6cfbb446bd280a4d637eee"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.4/lig-1.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "32b51ae85ba3df48a2ffd5c278b893b8b50b7643353058828af0c109d7b971c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.4/lig-1.4.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebc052991acddfc2e38c3a8a0e1680cdf32061240f667ad153740b290c4d6585"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.4/lig-1.4.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67cdcc0e3822f3d921cedde691fc96a8337d5013aa318f5f91955268eb4df965"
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
