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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.395/claude-utils-darwin-arm64.tar.gz'
      sha256 '0beb26dcf2d6442e05db8d35abca17be212c9ddf37897f0049f1198be7a55cdd'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.395/claude-utils-darwin-amd64.tar.gz'
      sha256 '5997faca0f3735566fccaf10f30bf9ec388fe6ba76ffc5ea153c2cc8e549e429'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.395/claude-utils-linux-arm64.tar.gz'
      sha256 '7f6d382f1a33d414ae5ac2304efab754cc74078a642b45e4b60b05ff04b74994'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.395/claude-utils-linux-amd64.tar.gz'
      sha256 '25de869f4d6936e0db1eec6a56343775f1185091d9aa29c9503e7fe2f15fd9fc'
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
