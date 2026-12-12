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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.406/claude-utils-darwin-arm64.tar.gz'
      sha256 '30d104034490819baae3de9b6b39c2d3365ee480f628ede7d5ceecc0764236a1'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.406/claude-utils-darwin-amd64.tar.gz'
      sha256 '4f1b25abd67af55c5a0f692ab61240103384a92df27ae85735111893a55257e6'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.406/claude-utils-linux-arm64.tar.gz'
      sha256 '9ddb815756cf51b0f53c363bfcbf7561e93fa8339abccc0891a0706618fc925a'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.406/claude-utils-linux-amd64.tar.gz'
      sha256 '4ebe4e26c6e51b542531bc15c9caaec2d61f5a5aa420acfb72d0b36f04cc46ef'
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
