# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.2/lig-1.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "942f901d99b6d4e5f6619f9ffd6f61db9f3c0c1f6b388eb8d073a83289a95e20"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.2/lig-1.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "c20edbcd4eec660a44f1aacdebb3587e29ab6e066f2248c4357396a67a55ab45"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.2/lig-1.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4a89d5c33257279e9614ef6743a4dd9f58f45ac0b5daf401e3ea9b1b751b8a70"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.2/lig-1.4.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b69e8ee7500372595448134d1e5127a385bb0a016a8a32937788b03eaea38c26"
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
