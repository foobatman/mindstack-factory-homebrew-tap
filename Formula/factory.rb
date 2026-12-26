class Factory < Formula
  desc "The factory command, which runs whichever parts of the factory are installed"
  homepage "https://github.com/foobatman/mindstack-factory-runner"
  url "https://github.com/foobatman/mindstack-factory-runner/releases/download/v0.1.2/factory"
  version "0.1.2"
  sha256 "0369383590ae1568e3a1c9db95cf86634b5c19b72ce1e67196177932c60b4413"
  license "Apache-2.0"

  def install
    bin.install "factory"
  end

  test do
    assert_match "Installed parts", shell_output("#{bin}/factory help")
  end
end
