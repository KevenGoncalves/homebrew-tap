# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.8/lig-1.4.8-x86_64-apple-darwin.tar.gz"
      sha256 "304431784e3b86abc2eb292c7c59aef53ece730ce8a85b8f8d0d682205676d91"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.8/lig-1.4.8-aarch64-apple-darwin.tar.gz"
      sha256 "1e5ddc6467e94e3d5b5e45b9b9e0c92085583a9d59fd59ac07fb4ed13341fdcd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.8/lig-1.4.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee435df54890cb8e364e7c3e8d8b49285ae47d8a753c22735274e7ad3e63f383"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.8/lig-1.4.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1351de67c8666b92c0d97dabab2d99974c126bf8799524f74089b8a230956f76"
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
