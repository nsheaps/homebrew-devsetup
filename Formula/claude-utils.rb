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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.417/claude-utils-darwin-arm64.tar.gz'
      sha256 '42e1a8f060e5eeff17a634e792df7a633cf92c338508aabd6fff090518e829dd'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.417/claude-utils-darwin-amd64.tar.gz'
      sha256 '21d665af552bd85889a210c577ca433ea52a8a9d64796cd563e13fb8f35c49f8'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.417/claude-utils-linux-arm64.tar.gz'
      sha256 '18674a7e64ea611f52b2643bce16b858898bb8902f9aa81ed1197303d5c6bd23'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.417/claude-utils-linux-amd64.tar.gz'
      sha256 'b4a374cc2ca55348e67265e1fac192607420fdf83fbf61da69764692c7a6f781'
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
