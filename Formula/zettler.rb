class Zettler < Formula
  desc "CLI for journaling and Zettelkasten-style note-taking"
  homepage "https://github.com/gormanity/zettler"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gormanity/zettler/releases/download/v#{version}/zettler-darwin-arm64.tar.gz"
      sha256 "29afd83dbdfde615e6697926e1ac8cfe1f4e577455bab3fdfbc754c7893fc227"
    end
    on_intel do
      url "https://github.com/gormanity/zettler/releases/download/v#{version}/zettler-darwin-amd64.tar.gz"
      sha256 "1e880504f00e6d6dc53d825c50012867b1db18340af784b67dacde9ad2d9ee06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gormanity/zettler/releases/download/v#{version}/zettler-linux-arm64.tar.gz"
      sha256 "d059e7eafe25d7169390f3b8bc12f54c5401489fa96430db30d2b3373b3bbf74"
    end
    on_intel do
      url "https://github.com/gormanity/zettler/releases/download/v#{version}/zettler-linux-amd64.tar.gz"
      sha256 "f97a1472b3a1f352c580068f6aff3110f81a8066f9d0a8d5a7846ba783149996"
    end
  end

  head do
    url "https://github.com/gormanity/zettler.git", branch: "main"
    depends_on "go" => :build
  end

  def install
    if build.head?
      system "go", "build", *std_go_args, "."
    else
      bin.install "zettler"
    end
  end

  test do
    assert_match "zettler [command]", shell_output("#{bin}/zettler --help")
  end
end
