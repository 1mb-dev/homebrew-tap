class Gowsay < Formula
  desc "Modern cowsay in Go: CLI, REST API, and web UI in a single binary"
  homepage "https://github.com/1mb-dev/gowsay"
  url "https://github.com/1mb-dev/gowsay/archive/refs/tags/v3.0.0.tar.gz"
  sha256 "198a3cb7dfa5e9b65ed2014b57ae9c9041b0c64f63fc388f19e33eb047a8981a"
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
