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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.402/claude-utils-darwin-arm64.tar.gz'
      sha256 '4cd17c04a2648d2072e8478122cb273adfa7483202e5fa82e1979b3a7f946c2d'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.402/claude-utils-darwin-amd64.tar.gz'
      sha256 'bc6cf75ad6a610a6f3dde67c571af102364c485d16bdd585b757860ea463f583'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.402/claude-utils-linux-arm64.tar.gz'
      sha256 'f7585918fc35388455c9432bfeaf38eb1d82b76d549c0ee61dbe5f226ef6e6c6'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.402/claude-utils-linux-amd64.tar.gz'
      sha256 'd3f86f80d1f74e4fb982ac66fc60cf51a7d7c8272bb5515cd5f24247b8ade3cd'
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
