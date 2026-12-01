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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.397/claude-utils-darwin-arm64.tar.gz'
      sha256 '57ac56c560f20a901876a1e2ee463b986da3a2359e66e1d4608b71b33376f403'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.397/claude-utils-darwin-amd64.tar.gz'
      sha256 'd339829e6351e804c7e0150cc992247dd91e65cddd9c763b3dd93dac381118f8'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.397/claude-utils-linux-arm64.tar.gz'
      sha256 'd6ee07f19d47ee39cb0a7a8c46c266a40104f1c60f20007aa646019ca1a39492'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.397/claude-utils-linux-amd64.tar.gz'
      sha256 '83f0b1595b4f8989bfeb41b8e25c8f4f37ed6381c67872bec689f46408bc8ed8'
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
