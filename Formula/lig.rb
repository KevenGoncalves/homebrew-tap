# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.3/lig-1.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "ba8e71408f1f24fc3baf877e52b28a3099cd55f5e01c5cbd4c9ecb62fbc7f89b"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.3/lig-1.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "e81e5cb7872a6707b599a054e9eae79935e6b443a8a615c77513f8312ae84365"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.3/lig-1.4.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "78ad8533d27896a25542a4d244f94c34347c04ba7b1658ea925ae41ee441f048"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.3/lig-1.4.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "16ab48ddbdfc3129eb1a224e9036e483f11fbad03b7dbff1e3fc87119ece6807"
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
