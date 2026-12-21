cask "poppy" do
  version "0.2.0"
  sha256 "a4a5b19cab6a23a6c5f63ba1a1dfa9237e2a0343ec6f4b445b56342a7ef2eab5"

  url "https://github.com/m-sameer/poppy/releases/download/v#{version}/poppy-#{version}-macos-arm64.zip"
  name "Poppy"
  desc "Offline-first morphological popup dictionary (12 languages)"
  homepage "https://github.com/m-sameer/poppy"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Poppy.app"

  caveats <<~EOS
    Poppy ships with an ad-hoc signature (no Developer ID certificate). If macOS
    Gatekeeper blocks the app on first launch, run:
      xattr -cr /Applications/Poppy.app

    All 12 offline language packs are bundled with the app. To point Poppy at a
    custom packs directory (e.g. to refresh packs), use the packs panel in
    Poppy's settings. Official packs are published at:
      https://github.com/m-sameer/poppy/releases/tag/v#{version}
  EOS
end
