# typed: false
# frozen_string_literal: true

class ClaudeRc < Formula
  desc 'Keep Claude Code remote-control sessions running for your repos'
  homepage 'https://github.com/nsheaps/homebrew-devsetup'
  version '0.2.0'
  license :cannot_represent

  # Keep the download addresses built from this constant. Renovate reads only
  # literal address strings, and would replace a release download in this
  # repository with a source archive of the tap.
  RELEASE = 'https://github.com/nsheaps/homebrew-devsetup/releases/download/claude-rc-v0.2.0'

  on_macos do
    on_arm do
      url "#{RELEASE}/claude-rc-0.2.0-darwin-arm64.tar.gz"
      sha256 '74a30852f9361bad12e0e78545511fedd3af05263d02fed4bfb4472e49d3e0b6'
    end
    on_intel do
      url "#{RELEASE}/claude-rc-0.2.0-darwin-x64.tar.gz"
      sha256 '1b5d23045acf5a4a0860f5953a99aca2bba212102903744856c36eeba0e245a8'
    end
  end

  on_linux do
    on_arm do
      url "#{RELEASE}/claude-rc-0.2.0-linux-arm64.tar.gz"
      sha256 'bde5482d2fb0d2083fcfc7fe3f2cad77e60eaf76ce6b59e7c707a84f40997294'
    end
    on_intel do
      url "#{RELEASE}/claude-rc-0.2.0-linux-x64.tar.gz"
      sha256 '447706d13418a843ed0ae198befaffac23839cc5244cfd8aa0ba8a70077e3de7'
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
