cask "poppy" do
  version "0.1.0"
  sha256 "4a7abe70061e285ee9f90a4595d975fa01c506718835a4f269037b6c7f25e1b8"

  url "https://github.com/m-sameer/poppy/releases/download/v#{version}/Poppy-macos-universal.zip"
  name "Poppy"
  desc "Offline-first morphological popup dictionary (DE, EN, AR, FA, UR)"
  homepage "https://github.com/m-sameer/poppy"

  depends_on macos: ">= :ventura"

  app "Poppy.app"

  caveats <<~EOS
    Poppy is currently distributed unsigned. On first launch, if macOS Gatekeeper
    blocks the app, run:
      xattr -cr /Applications/Poppy.app

    Download offline language packs (*.poppypack.zip) from:
      https://github.com/m-sameer/poppy/releases/tag/v#{version}
    and unzip them into:
      ~/Library/Application Support/Poppy/packs/
  EOS
end
