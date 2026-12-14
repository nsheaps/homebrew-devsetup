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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.408/claude-utils-darwin-arm64.tar.gz'
      sha256 'c41e5a649632ae3974f0d2f367fa3641b23a1b5438a61cec396179eeebbaf46d'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.408/claude-utils-darwin-amd64.tar.gz'
      sha256 '5141b0729b9f069e85945171c1ac5537d5ce33bee723360e303c17476d811ec8'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.408/claude-utils-linux-arm64.tar.gz'
      sha256 'f19257b08a7be651dd1a2bbacf84425da51b1d0a13773ba5850161250e783fc6'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.408/claude-utils-linux-amd64.tar.gz'
      sha256 '4ad7e5fa34b0a272c96234676593dfaee277881da8d52c96b2018c0849ed51c0'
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
