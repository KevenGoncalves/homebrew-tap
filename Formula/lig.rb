# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash and fish)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.0/lig-1.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "f9bc1f1dc68c96f9e69c4a6294cb34016d71b3516fd2c9ff0445555d949777a6"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.0/lig-1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "1b4874031cc41deea5113aef7f0ebdda484238b62eb7472f20d7777bfcd0979c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.0/lig-1.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "99e2f2b3a8b39d766a016f15bfa94525c674aa019e44ec0b7161e5fdc0176243"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.0/lig-1.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b9fab126070908daad1cfa56d95fd4e7b0ae5c851e28a6fda1db7cbfa5496014"
    end
  end

  def install
    bin.install "lig"
  end

  def caveats
    <<~EOS
      Run `lig install` to turn on the popup in your shell (zsh, bash or fish).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lig --version")
  end
end
