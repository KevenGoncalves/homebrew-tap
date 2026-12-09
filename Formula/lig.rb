# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.10/lig-1.4.10-x86_64-apple-darwin.tar.gz"
      sha256 "9ef8d46217f6e3db92772792a18d56ff3429f3386e5f8e31be074f1b3cc66abc"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.10/lig-1.4.10-aarch64-apple-darwin.tar.gz"
      sha256 "2f781b3bb92aa03e98a64036790a31d50ce55792672a989efa65248020ea15f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.10/lig-1.4.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "288de9082149f8222423718ff39b594ed7b3db2b17404ea884204b5c862166dd"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.10/lig-1.4.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0a49845fbc678fa090257c7800e5316570d132851e0b15ba3098cc1a1280c773"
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
