class PoppyCli < Formula
  desc "Headless CLI for offline morphological analysis (12 languages)"
  homepage "https://github.com/m-sameer/poppy"
  url "https://github.com/m-sameer/poppy/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "187b5d45c3dbee74db4dd5fe4d8fe3815d7ff8efcf08f1af26ddd8fc07a1c1ae"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/morph-cli")
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/morph-cli --help 2>&1")
  end
end
