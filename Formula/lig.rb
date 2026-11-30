# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.5/lig-1.4.5-x86_64-apple-darwin.tar.gz"
      sha256 "94ca537381fa26da4c8154d395c450e94eb92a0dd2fbd800c9603cf75f6e5e02"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.5/lig-1.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "0ea53a71ea5b9b4ce708ff3fec0a57fa06cacc9e991a811de96238b1a1fc2a1d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.5/lig-1.4.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ea0fb408a3e7d37f8c174101aecb28e42dca13504bbcc5fbd49a7aa62103fef2"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.5/lig-1.4.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "50e01c17999a2087b71f02ce763db4b5836f4944e27ff5e784f50819f03d4fa4"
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
