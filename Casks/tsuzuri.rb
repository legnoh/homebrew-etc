cask "tsuzuri" do
  version "1.26"
  sha256 "7ba3a7cb7d5c1a004c1399b79ee8062d731fda80e8f728dee8f34afc7b5da6ab"

  url "https://github.com/legnoh/ScanToShelf/releases/download/v#{version}/ScanToShelf-#{version}.zip"
  name "綴"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/ScanToShelf"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :ventura

  app "綴.app"
end
