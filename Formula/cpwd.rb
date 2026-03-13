class Cpwd < Formula
  desc "Print and copy the current physical working directory on macOS"
  homepage "https://github.com/Whiteknight07/cpwd"
  url "https://github.com/Whiteknight07/cpwd/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "40b8a66d8f3c55dcd8f4bfea02a201117f1d7895f399f300231c8b154f2f0fcb"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"cpwd", ldflags: "-s -w"), "."
  end

  test do
    output = shell_output("#{bin}/cpwd")
    assert_match "Copied to clipboard", output
    assert_match testpath.realpath.to_s, output
  end
end
