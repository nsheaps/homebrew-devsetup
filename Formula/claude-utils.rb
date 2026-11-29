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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.394/claude-utils-darwin-arm64.tar.gz'
      sha256 'c77c03a04213be1a8214ba21d58dd369a029a2a7cbeae35009f71f5f6a2259f7'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.394/claude-utils-darwin-amd64.tar.gz'
      sha256 '2c7c2e9e701b502a774c95ca71ff0284e46ee3274cec1703271da6e81309749b'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.394/claude-utils-linux-arm64.tar.gz'
      sha256 '9fb42d1527005e063dc4fa97d47a0014b92c9c14f70853baf8027919766dce32'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.394/claude-utils-linux-amd64.tar.gz'
      sha256 'bade5e57d4a75de9e046eda033d6dd98a0b637f0b2a7faa3a1e19546a92a3747'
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
