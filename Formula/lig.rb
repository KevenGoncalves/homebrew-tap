# Written by the release workflow of KevenGoncalves/lig (packaging/homebrew); edits here are replaced.
class Lig < Formula
  desc "IDE-style autocomplete for your terminal (zsh, bash, fish and nushell)"
  homepage "https://github.com/KevenGoncalves/lig"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.11/lig-1.4.11-x86_64-apple-darwin.tar.gz"
      sha256 "bbc2a2c96ee8811a7ae8814e301cea57fec8cb8adda06c1e2e76077bedcbf0bf"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.11/lig-1.4.11-aarch64-apple-darwin.tar.gz"
      sha256 "79840c47605a4794d4776cfa20681076a7500cf42d360024eb0c32bd9464c372"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.11/lig-1.4.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8094d03e1f1b11a65f3e4e7193912edcdf12de5e03fd5cf0a24ac016703f8f8b"
    end
    on_arm do
      url "https://github.com/KevenGoncalves/lig/releases/download/v1.4.11/lig-1.4.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "87f5d64ba0825a72a04c906732e20265d00683307fa08e5968432cc811345693"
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
