cask "scantoshelf" do
  version "1.25"
  sha256 "e1640363b635aab2abe14a8130cc945168022b1612f3b2743583441db0321f7c"

  url "https://github.com/legnoh/ScanToShelf/releases/download/v#{version}/ScanToShelf-#{version}.zip"
  name "ScanToShelf"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/ScanToShelf"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: ">= :ventura"

  app "ScanToShelf.app"
end
