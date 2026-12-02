class Gowsay < Formula
  desc "Cowsay in Go: CLI, HTTP API, Slack command, and web UI in a single binary"
  homepage "https://github.com/1mb-dev/gowsay"
  url "https://github.com/1mb-dev/gowsay/archive/refs/tags/v3.0.3.tar.gz"
  sha256 "c5cc8e862cff873fab22f8b7d7460c2a2aadc06ac60ac05c5fa390d3769afb1d"
  license "MIT"
  head "https://github.com/1mb-dev/gowsay.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"gowsay"), "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gowsay -v")
  end
end
