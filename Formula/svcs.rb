class Svcs < Formula
  desc "Simple Version Control System - Educational Git-like VCS in C"
  homepage "https://github.com/ReoShiozawa/svcs"
  url "https://github.com/ReoShiozawa/svcs/archive/refs/tags/v1.0-alpha.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5" 
  license "MIT"
  head "https://github.com/ReoShiozawa/svcs.git", branch: "main"

  depends_on "make" => :build

  def install
    system "make"
    bin.install "bin/svcs"
  end

  test do
    system "#{bin}/svcs", "init"
    assert_predicate testpath/".svcs", :exist?
  end
end
