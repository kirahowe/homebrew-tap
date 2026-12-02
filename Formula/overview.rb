class Overview < Formula
  desc "Terminal view of the Claude Code sessions under one config directory"
  homepage "https://github.com/kirahowe/overview"
  url "https://github.com/kirahowe/overview/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2303c355220d03a7f8b8556d69f62d9220a751c49c1059103ab5299e8e5dd9a9"
  license "MIT"
  head "https://github.com/kirahowe/overview.git", branch: "main"

  depends_on "go" => :build
  depends_on "tmux"

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "."
    # Each keeps the digest orchestrator running: launchd on macOS,
    # a systemd user timer on Linux.
    pkgshare.install "scripts/launchd", "scripts/systemd"
  end

  def caveats
    <<~EOS
      overview needs Claude Code, which Homebrew does not install.
      Add its hook to the config directory's settings.json with the full
      path #{opt_bin}/overview; the README's Install section has the JSON.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/overview version")
  end
end
