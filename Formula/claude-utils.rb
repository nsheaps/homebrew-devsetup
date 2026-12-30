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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.418/claude-utils-darwin-arm64.tar.gz'
      sha256 '388855637b968d2d7354ec9b9da6b377891ede16d2a5195348078b5de5e80ed9'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.418/claude-utils-darwin-amd64.tar.gz'
      sha256 '46de779b5f45de18630ec66986522453b0e40266626cf74750e7c9a6947e5b34'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.418/claude-utils-linux-arm64.tar.gz'
      sha256 'c5ff7396405f3032d46c09b41a27c5b9380eec651e719a93c5710590ca370b35'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.418/claude-utils-linux-amd64.tar.gz'
      sha256 '11660a91e904ff21d5ce4799e8ad3350211103091b6d274ae9b610ec1150136c'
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
