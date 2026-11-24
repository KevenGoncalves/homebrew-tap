# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.2/lig-1.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "c52763687cfb81ea3e06a857ac86b1159ad8373912cf0a67d778a6bef97cff1f"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.2/lig-1.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "152c07148d643cf7845a561833b80bca0570d5622fe7174094196dcb77814be2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.2/lig-1.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5572d16d89bff69e78d3423c184c83f93c77511a2ae6f77487fdcdeb8afdcfbf"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.2/lig-1.4.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b11e8f974d73f165a9f3840c9d4a9214329738663a26b1887b9e890bd5289063"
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
