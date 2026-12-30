cask "tsuzuri" do
  version "1.39"
  sha256 "907a5d6307c6feeb26df03a80241766a5c7645675885ca8d0eacfaf01e0c98f5"

  url "https://github.com/legnoh/tsuzuri/releases/download/v#{version}/Tsuzuri-#{version}.zip"
  name "Tsuzuri"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/tsuzuri"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :tahoe

  app "Tsuzuri.app"
end
