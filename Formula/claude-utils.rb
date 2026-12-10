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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.405/claude-utils-darwin-arm64.tar.gz'
      sha256 '773923206b4b3d7eb8f66ffcea4ca870345422b832a2860ac38a49a36567d05a'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.405/claude-utils-darwin-amd64.tar.gz'
      sha256 '64c11262194eba60c16713397795a80734b752a9737e381019d504001b87b68d'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.405/claude-utils-linux-arm64.tar.gz'
      sha256 'f44b1804f14f81dfe9c8e6d9d812c487df7674b2a958daaeefdd74cf5eb442f8'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.405/claude-utils-linux-amd64.tar.gz'
      sha256 '23804142d7178d8f8a9097b57f0fd8d9a65cfdb894e02e16d58403bf6f257cc4'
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
