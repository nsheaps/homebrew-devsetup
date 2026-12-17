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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.409/claude-utils-darwin-arm64.tar.gz'
      sha256 'b0c0be5871f2a04170c401ad7eef91582ca0890767a713afc40cc712586533f4'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.409/claude-utils-darwin-amd64.tar.gz'
      sha256 'ff524aed58c0d2f20c7eff19285bb7decbf0ab0d435aeeeacf1c661f22c15bc0'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.409/claude-utils-linux-arm64.tar.gz'
      sha256 '26e0ca96d955d44084bd0f324e6f2ce7ea67186b465676bddf8ecd0bcec0c89d'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.409/claude-utils-linux-amd64.tar.gz'
      sha256 '84e105464b86989cc727e31452a102bd7f26e1e9f73cfebf7f6527c6039d38eb'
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
