class Treecount < Formula
  desc "Directory tree with lines of code"
  homepage "https://github.com/elijah-bae-raw/treecount"
  url "https://github.com/elijah-bae-raw/treecount/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "20643262b5e0932bce34eed25642f0be695d7da8bc63fe8aadc99961f4b5e329"
  license "MIT"
  head "https://github.com/elijah-bae-raw/treecount.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    (testpath/"hello.rs").write("fn main() { println!(\"hi\"); }\n")
    output = shell_output("#{bin}/treecount #{testpath}")
    assert_match "hello.rs", output
  end
end
