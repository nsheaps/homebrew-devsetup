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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.404/claude-utils-darwin-arm64.tar.gz'
      sha256 'bcbccd0ac7f11e5624c69fb3c1c68b7c7d4b063032f87baa2e8d0a8b1ea40fd3'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.404/claude-utils-darwin-amd64.tar.gz'
      sha256 '9d1f742b4bfac4568cfbdd38318bd15e44d9b9829cec08287badd1922857199b'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.404/claude-utils-linux-arm64.tar.gz'
      sha256 '6c18049be6cc082c1a60807e6dc8edba4d6897313c350a058c70e4f1f2f17536'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.404/claude-utils-linux-amd64.tar.gz'
      sha256 '5c8c8ae62f8dd87fa4bfaa497896988231fb2c3c833e05b0ce3e1315f21bf13e'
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
