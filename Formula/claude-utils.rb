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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.423/claude-utils-darwin-arm64.tar.gz'
      sha256 '80eeab526bd9474b506b5206404cede580ab4148c9bd71640b10e59a42af1230'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.423/claude-utils-darwin-amd64.tar.gz'
      sha256 '6ab23157376941b61f53698f4be8cb97639a2bcefeabda8925e000ad10e5b733'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.423/claude-utils-linux-arm64.tar.gz'
      sha256 '53d0c7d2bc890d40c3d1ac31da46e4bd5c9cb285e81f9f2fb2ab9af68e81496f'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.423/claude-utils-linux-amd64.tar.gz'
      sha256 'b18e550d4c4f01cad2fff06b4812005e29a8863cff17a09869ac57231edae5a0'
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
