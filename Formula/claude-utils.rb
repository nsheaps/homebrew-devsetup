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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.398/claude-utils-darwin-arm64.tar.gz'
      sha256 '0975e30c07a45060edf911d9698e124561f81df46dccdfc33d1b837265154ba0'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.398/claude-utils-darwin-amd64.tar.gz'
      sha256 'b457266b8e621bb1255db179038fbf8763fbf1a2a0f4054ca94d6d856fd00f15'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.398/claude-utils-linux-arm64.tar.gz'
      sha256 '4648f7433cb6298b60701ceb2d60e6d4f0d58120aba27584c702517b21bf4ceb'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.398/claude-utils-linux-amd64.tar.gz'
      sha256 '65c032d17f98f619b1d4829250759111b73907689a932435f1041fbc8b021fb2'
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
