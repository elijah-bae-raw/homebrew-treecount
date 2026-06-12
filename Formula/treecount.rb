class Treecount < Formula
  desc "Directory tree with lines of code"
  homepage "https://github.com/elijah-bae-raw/treecount"
  url "https://github.com/elijah-bae-raw/treecount/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0fc9ec7729ce346c2fe0438f37e3773426692f47f36eb097a4e322f6b99acb94"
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
