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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.413/claude-utils-darwin-arm64.tar.gz'
      sha256 '3d57bfe1dc72aa44a4fead75926023d8cf6689cdc990962c67fcd25dfa800e61'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.413/claude-utils-darwin-amd64.tar.gz'
      sha256 'cf7c7ae113ce088aeedf4103ece99982a58c2af56a5d05942a359d6c0025d7d9'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.413/claude-utils-linux-arm64.tar.gz'
      sha256 '01551ce71ea55f662de9685bd9db8a1e860a820d4889810a8b0825761fdbb487'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.413/claude-utils-linux-amd64.tar.gz'
      sha256 '319a5a478e94b34b212c8df40e56a932ed4008f8df38b522a1d11df555ed9b85'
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
