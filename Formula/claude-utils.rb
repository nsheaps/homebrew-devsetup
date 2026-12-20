# typed: false
# frozen_string_literal: true

class ClaudeUtils < Formula
  desc 'CLI utilities for Claude Code workflow management'
  homepage 'https://github.com/nsheaps/claude-utils'
  license 'MIT'

  # agent-plugin and agent-hook are native, self-contained binaries produced by
  # `bun build --compile` and shipped per-platform in the release tarballs. Everything
  # else in bin/ is platform-independent bash. No node/bun is needed at runtime.
  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.412/claude-utils-darwin-arm64.tar.gz'
      sha256 '3cd9c4667eef56874a8300ab43fe467658afc70cfe234c6c573cfc95696ec0c1'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.412/claude-utils-darwin-amd64.tar.gz'
      sha256 'c53af1fcee8ad5bf5ec36d60b58febd3e6a8b61a54f99f097aac36922beecb04'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.412/claude-utils-linux-arm64.tar.gz'
      sha256 'b43bb70fdd6ea63701e6e53442bdd0d2cf365f82bb0957145a4ec865964b0004'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.412/claude-utils-linux-amd64.tar.gz'
      sha256 '651f5b6ba5f6a1f819000475483dd112b62c61eaef00bfd3900e6e7b01ef88b6'
    end
  end

  depends_on 'fzf'
  depends_on 'gum'

  def install
    # The release tarball wraps its payload in a single top-level dist/ directory. Homebrew strips
    # that lone leading directory and chdir's into it, so by the time this runs the working
    # directory is dist/. Install only dist/bin/ into #{bin} (lib/ lands at #{bin}/lib, where the
    # bash CLIs source it via $SCRIPT_DIR). Wrapping in dist/ means future non-bin payloads can be
    # shipped under dist/ (e.g. dist/share, dist/man) without being swept into #{bin}.
    bin.install Dir['bin/*']
  end

  test do
    assert_match 'ccresume', shell_output("#{bin}/ccresume --help 2>&1", 1)
    assert_match 'Usage: agent-plugin', shell_output("#{bin}/agent-plugin --help")
    assert_match 'Usage: agent-hook', shell_output("#{bin}/agent-hook --help")
  end
end
