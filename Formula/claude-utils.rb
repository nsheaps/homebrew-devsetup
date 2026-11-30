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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.396/claude-utils-darwin-arm64.tar.gz'
      sha256 '58f195f25502d323c02e7eaed1c49105a739417f2474946e0622990966622275'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.396/claude-utils-darwin-amd64.tar.gz'
      sha256 '74ae760e39fb81e1914c6386afe903fb9dfbf36b920f236b07cc2c25954182ec'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.396/claude-utils-linux-arm64.tar.gz'
      sha256 '4a9eaa52493c3e9050888d499dadb3e87ef4b970a5e7f22b35d8ed9efe12ff3c'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.396/claude-utils-linux-amd64.tar.gz'
      sha256 '4774e3f9a985c9c9fa97146ac532342e11e217ffc76605e3bed672e1c6b209bb'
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
