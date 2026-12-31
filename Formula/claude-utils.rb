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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.419/claude-utils-darwin-arm64.tar.gz'
      sha256 '1bee0976ed6ea8027adffd061d6edd96a0bae69a84f8488e3d106540bf8f5c85'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.419/claude-utils-darwin-amd64.tar.gz'
      sha256 '8cbe8b59a578dc5fdda621b71766ab3e71d7a65494592098159d4e9fe1a9683e'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.419/claude-utils-linux-arm64.tar.gz'
      sha256 'eb8f7582c3452a45e005a87a8046b65ef0d76596803a30829622156451679e08'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.419/claude-utils-linux-amd64.tar.gz'
      sha256 'e334c19142426d319ad017d4c3a641a101ee99b8b025cf469883e0aa048a58eb'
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
