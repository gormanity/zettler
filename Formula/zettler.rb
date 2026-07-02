class Zettler < Formula
  desc "CLI for journaling and Zettelkasten-style note-taking"
  homepage "https://github.com/gormanity/zettler"
  license "MIT"
  head "https://github.com/gormanity/zettler.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
  end

  test do
    assert_match "Zettler", shell_output("#{bin}/zettler --help")
  end
end
