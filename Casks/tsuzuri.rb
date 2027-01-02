cask "tsuzuri" do
  version "1.42"
  sha256 "693ccb4c6d041a15a5d72c13cb97d59d80548e61fec3b1bb21ca23921955d3f2"

  url "https://github.com/legnoh/tsuzuri/releases/download/v#{version}/Tsuzuri-#{version}.zip"
  name "Tsuzuri"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/tsuzuri"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :tahoe

  app "Tsuzuri.app"
end
