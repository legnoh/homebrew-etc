cask "tsuzuri" do
  version "1.27"
  sha256 "c9685329120b6d5c2f081dacf7f8c69026d484e61ee89f74a0a4177b12f2430b"

  url "https://github.com/legnoh/tsuzuri/releases/download/v#{version}/Tsuzuri-#{version}.zip"
  name "Tsuzuri"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/tsuzuri"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :ventura

  app "Tsuzuri.app"
end
