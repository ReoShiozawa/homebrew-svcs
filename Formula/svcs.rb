class Svcs < Formula
  desc "Simple Version Control System - Educational Git-like VCS in C"
  homepage "https://github.com/ReoShiozawa/svcs"
  url "https://github.com/ReoShiozawa/svcs/archive/refs/tags/v1.0-alpha.tar.gz"
  sha256 "bb8ddea7c5d512af60c9963faab6e6336e304d947d68b16d3814abeece685675"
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
