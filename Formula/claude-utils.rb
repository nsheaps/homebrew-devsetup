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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.420/claude-utils-darwin-arm64.tar.gz'
      sha256 '5cec595a5899137608f73dfaa8edf86d4054a30a786bd66615d4bbb0c80a0ee4'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.420/claude-utils-darwin-amd64.tar.gz'
      sha256 '353a10f46047f56b55ebe50643bd156177042fbf175fdb67afbfd5da5e5a192e'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.420/claude-utils-linux-arm64.tar.gz'
      sha256 'fc3f3bd2e831a2aae174bb98e94dc1a2c7f8ca9e46e9566d0145dc9d8952222e'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.420/claude-utils-linux-amd64.tar.gz'
      sha256 '7a87450b764b577b78a565412aba32c5f36c088bd2d6e6f426abfaa116989bb2'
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
