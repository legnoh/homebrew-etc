cask "tsuzuri" do
  version "1.28"
  sha256 "d82adeb1fed870775181a704cbbf4055fcd68cd97f1d083f574525132d614e0f"

  url "https://github.com/legnoh/tsuzuri/releases/download/v#{version}/Tsuzuri-#{version}.zip"
  name "Tsuzuri"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/tsuzuri"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :ventura

  app "Tsuzuri.app"
end
