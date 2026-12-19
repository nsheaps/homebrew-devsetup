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
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.411/claude-utils-darwin-arm64.tar.gz'
      sha256 '352beb500eb709cc709d1213ecfac0bcf43a30a628bb367df0a33d9a95d31ff6'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.411/claude-utils-darwin-amd64.tar.gz'
      sha256 '4226557d63751c56abe968c7334f83f9f9bd2f10ac387e7991ed20aeb3e893ad'
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.411/claude-utils-linux-arm64.tar.gz'
      sha256 '684550c6f25cf76d12e0d2936fb200d1ec78360b97fa12363e827327b45cf4b3'
    else
      url 'https://github.com/nsheaps/claude-utils/releases/download/v0.12.411/claude-utils-linux-amd64.tar.gz'
      sha256 'b4a67a788da13465741eb6a1f7b39706a0309cf82964fbea3de8c7a53cc14915'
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
