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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.400/claude-utils-darwin-arm64.tar.gz'
      sha256 '53f9bf6c87eaa505705b59c3283d09148d5dd98e7069259dbff24e83e33c6cda'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.400/claude-utils-darwin-amd64.tar.gz'
      sha256 'ec9be31b9da53408d355ff1b0c6729da9d2eba07607c308d6560a27c2840f1e8'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.400/claude-utils-linux-arm64.tar.gz'
      sha256 'e6b67a4af3520ce46fec013dd44e849a7dc9c42570c163a586ae6f98773ee116'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.400/claude-utils-linux-amd64.tar.gz'
      sha256 'a6139198904272782def81f314128306bf533588d78d46b4d26ff18539c0e3d4'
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
