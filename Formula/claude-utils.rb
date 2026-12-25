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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.416/claude-utils-darwin-arm64.tar.gz'
      sha256 '560ffc9ded4d8b3ebafc67e40d3c7c6b76b01150571e75fafd3582f9cb0798fe'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.416/claude-utils-darwin-amd64.tar.gz'
      sha256 'b574918e54e834b5c3b194fd6ec08a2705e2fc427e15293a962059dce06a6d0d'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.416/claude-utils-linux-arm64.tar.gz'
      sha256 'ca02f985bbfffcac6dc05d4c2bd2a89295a73077c9888400f4b46c3a65d8fa6e'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.416/claude-utils-linux-amd64.tar.gz'
      sha256 '04c70d15b6c557377e4056bcc400f3d7cfd0561b145595e7c299db317922aaf4'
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
