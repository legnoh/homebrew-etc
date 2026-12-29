cask "tsuzuri" do
  version "1.29"
  sha256 "3d1dc8ba3abaf9b2ebbc516d07df6de170eabd4cfc298dfefd0abae00a85c14c"

  url "https://github.com/legnoh/tsuzuri/releases/download/v#{version}/Tsuzuri-#{version}.zip"
  name "Tsuzuri"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/tsuzuri"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :ventura

  app "Tsuzuri.app"
end
