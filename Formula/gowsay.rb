class Gowsay < Formula
  desc "Cowsay in Go: CLI, HTTP API, Slack command, and web UI in a single binary"
  homepage "https://github.com/1mb-dev/gowsay"
  url "https://github.com/1mb-dev/gowsay/archive/refs/tags/v3.0.1.tar.gz"
  sha256 "f98b5ac5ae8047faa83c8b8debb99ab99c042bb5a3bae880e0a026cd8cd7e251"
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
