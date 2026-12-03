# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.6/lig-1.4.6-x86_64-apple-darwin.tar.gz"
      sha256 "1b45b59193da7bc127af290a31142c6f8d586b38e037a12b1cd313dd4c5a8d03"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.6/lig-1.4.6-aarch64-apple-darwin.tar.gz"
      sha256 "7995083b859d6c44ab488d9252f9a9b2d2b211194555fd276b59d814c983f59d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.6/lig-1.4.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "770c6c64745eead075ddde510b512c413c8fb1858055450e0bc9ed6434cd8951"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.6/lig-1.4.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0868331e309937cfa0f76267f2b9fa43578d9ec9027c46a7f115cf92fa3dec66"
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
