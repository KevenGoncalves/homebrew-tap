# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.7/lig-1.4.7-x86_64-apple-darwin.tar.gz"
      sha256 "ba1f156d0c3a4d1fde5c4be4e153e09387cb80febc759e9a5dfe26756e2ed6b0"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.7/lig-1.4.7-aarch64-apple-darwin.tar.gz"
      sha256 "27328d1319086ef15bd00dda20f16756b2975bb333d977843b45260d74821e58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.7/lig-1.4.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a0e05d8dc61b88f30a06f018d0b3b0af0059b1ea8dd5ee3f7291b00566a81ee8"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.7/lig-1.4.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "170fa261801cf535b419b85ced409772cebe9ceecfdc69b9bcf819ac9d7d8617"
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
