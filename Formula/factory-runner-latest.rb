class FactoryRunnerLatest < Formula
  desc "Runs Claude Code tasks in disposable microVMs on your Mac"
  homepage "https://github.com/foobatman/mindstack-factory-runner"
  url "https://github.com/foobatman/mindstack-factory-runner/releases/download/v0.1.1/factory-v0.1.1-darwin-arm64.tar.gz"
  version "0.1.1"
  sha256 "488ea28e8d26a370397b6166180fc081bebe9165b9d3337ae9b824ef571fe6b0"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  # Homebrew checks only the formula being installed, so each names the other.
  # A full name is ignored quietly while that formula is not in the tap yet.
  conflicts_with "foobatman/mindstack-factory/factory-runner", because: "both install the factory command"

  def install
    bin.install "factory"
  end

  # Runs as you, from login, never as root.
  service do
    run [opt_bin/"factory", "run", "--wait"]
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
        factory setup
      After an upgrade, restart the background runner:
        brew services restart factory-runner-latest
    TEXT
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/factory version").strip
  end
end
