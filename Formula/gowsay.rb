class Gowsay < Formula
  desc "Modern cowsay in Go: CLI, REST API, and web UI in a single binary"
  homepage "https://github.com/1mb-dev/gowsay"
  url "https://github.com/1mb-dev/gowsay/archive/refs/tags/v2.0.3.tar.gz"
  sha256 "7b38089a7a259f63a6319f44c3972e0c574af102176f848fd2aeb49cb8c76520"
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
