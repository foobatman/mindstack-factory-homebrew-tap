class FactoryRunnerLatest < Formula
  desc "Runs Claude Code tasks in disposable microVMs on your Mac"
  homepage "https://github.com/foobatman/mindstack-factory-runner"
  url "https://github.com/foobatman/mindstack-factory-runner/releases/download/v0.1.3/factory-v0.1.3-darwin-arm64.tar.gz"
  version "0.1.3"
  sha256 "a2723c1c74674c9672605086c63ce128a93d42f726179bbd904de9e6d02ca490"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos
  # The "factory" command is a package of its own, because the parts of the
  # factory come from different repositories and all need it.
  depends_on "foobatman/mindstack-factory/factory"

  # Homebrew checks only the formula being installed, so each names the other.
  # A full name is ignored quietly while that formula is not in the tap yet.
  conflicts_with "foobatman/mindstack-factory/factory-runner", because: "both install factory-runner"

  def install
    bin.install "factory-runner"
  end

  # Runs as you, from login, never as root.
  service do
    run [opt_bin/"factory-runner", "start", "--wait"]
    keep_alive true
    # Time to shut microVMs down cleanly; killing them loses uncommitted work.
    stop_timeout 90
    process_type :interactive
    # The runner keeps its own capped log; this one only catches crashes.
    error_log_path var/"log/factory-runner-latest.log"
  end

  def caveats
    <<~TEXT
      Set up once, in a terminal:
        factory runner setup
      After an upgrade, restart the background runner:
        brew services restart factory-runner-latest
    TEXT
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/factory-runner version").strip
  end
end
