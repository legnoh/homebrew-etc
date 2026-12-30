cask "tsuzuri" do
  version "1.35"
  sha256 "4fb9a5d3ca014efc91330a375dddb01298a85bda42c3a012ac7659d611cf57db"

  url "https://github.com/legnoh/tsuzuri/releases/download/v#{version}/Tsuzuri-#{version}.zip"
  name "Tsuzuri"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/tsuzuri"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :tahoe

  app "Tsuzuri.app"
end
