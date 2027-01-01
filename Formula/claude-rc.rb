# typed: false
# frozen_string_literal: true

class ClaudeRc < Formula
  desc 'Keep Claude Code remote-control sessions running for your repos'
  homepage 'https://github.com/nsheaps/homebrew-devsetup'
  version '0.2.1'
  license :cannot_represent

  # Keep the download addresses built from this constant. Renovate reads only
  # literal address strings, and would replace a release download in this
  # repository with a source archive of the tap.
  RELEASE = 'https://github.com/nsheaps/homebrew-devsetup/releases/download/claude-rc-v0.2.1'

  on_macos do
    on_arm do
      url "#{RELEASE}/claude-rc-0.2.1-darwin-arm64.tar.gz"
      sha256 '7c382daba0850d6ee5bb3811e6cd60f9486291b77fed7f20946f6c149ad03e12'
    end
    on_intel do
      url "#{RELEASE}/claude-rc-0.2.1-darwin-x64.tar.gz"
      sha256 '7dea024cf0daf66e037bcf68fc66c6be06de9ce84be7b188ee9c148f960bd2fb'
    end
  end

  on_linux do
    on_arm do
      url "#{RELEASE}/claude-rc-0.2.1-linux-arm64.tar.gz"
      sha256 '6ff05ed813b8dfb76028440173e1720c249c654e867c0ecb32e930187120ca1f'
    end
    on_intel do
      url "#{RELEASE}/claude-rc-0.2.1-linux-x64.tar.gz"
      sha256 '0257b56d9aee7b2af8e8002df3c99621878c054976b21343f239a78a2a3a56c4'
    end
  end

  # Each repo's `claude rc` runs in a private tmux session you can attach to.
  depends_on 'tmux'

  def install
    bin.install 'claude-rc'
    bin.install 'claude-rc-daemon'
    # Homebrew keeps LICENSE.md by itself, but not this file.
    prefix.install 'THIRD_PARTY_NOTICES'
  end

  # `brew services start claude-rc` runs the daemon at login/boot. The daemon
  # supervises one `claude rc` service per repo in ~/.claude/daemon/rc.json.
  service do
    run [opt_bin/'claude-rc-daemon']
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/'log/claude-rc-daemon.log'
    error_log_path var/'log/claude-rc-daemon.log'
  end

  def caveats
    <<~EOS
      Create ~/.claude/daemon/rc.json, e.g.:

        {"repos":[{"name":"my-repo","path":"/abs/path/to/my-repo"}],"spawn":"worktree"}

      then start the daemon:

        brew services start claude-rc
        claude-rc status

      Open the settings/monitor page (with an in-browser terminal) with:  claude-rc ui
      Connect to a running session in your terminal with:  claude-rc attach <repo>
        (detach with Ctrl-b d; it keeps running)

      `claude` (Claude Code) must be installed and on your PATH.
      Linux desktop notifications need notify-send (libnotify).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-rc --version")
    assert_match version.to_s, shell_output("#{bin}/claude-rc-daemon --version")
  end
end
