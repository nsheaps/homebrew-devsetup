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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.422/claude-utils-darwin-arm64.tar.gz'
      sha256 '188ee67fa5e2a9f7caea9fec17d251a8bc33913acd546c91a727b28e7baef4dc'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.422/claude-utils-darwin-amd64.tar.gz'
      sha256 'da63681a6d8fa895317cfd1b5f8e02887ee4760f57a898ed51c11e621bf24c71'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.422/claude-utils-linux-arm64.tar.gz'
      sha256 'b4f09d2ff4b9fb0e00d70184fc0cd1799bc6304243df46542de501e736bcb66d'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.422/claude-utils-linux-amd64.tar.gz'
      sha256 'a94b838f9fb93d01bcba7984c652491bdedf2727b4cb6590149ea4ce99eb02ea'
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
