class PoppyCli < Formula
  desc "Headless CLI for Poppy offline morphological analysis (DE, EN, AR, FA, UR)"
  homepage "https://github.com/m-sameer/poppy"
  url "https://github.com/m-sameer/poppy/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a9f775237daf763bb790e29e99bcca008920b5f24c919dcbf1cbc7f069a537fd"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/morph-cli")
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/morph-cli --help 2>&1")
  end
end
