class Lobster < Formula
  desc "Intelligent web stress testing CLI with auto URL discovery"
  homepage "https://github.com/1mb-dev/lobster"
  url "https://github.com/1mb-dev/lobster/archive/refs/tags/v2.1.1.tar.gz"
  sha256 "67b7aec68223a7bc1bbfce26680f7f436f2bd4ab71897587d631bf82c7f3f808"
  license "MIT"
  head "https://github.com/1mb-dev/lobster.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"lobster"),
           "./cmd/lobster"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lobster -version")
  end
end
