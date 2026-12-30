cask "tsuzuri" do
  version "1.33"
  sha256 "8da59d7c65dc440662c4b9dff08763de27731dae96ffd44285df0e8f6ad8dffe"

  url "https://github.com/legnoh/tsuzuri/releases/download/v#{version}/Tsuzuri-#{version}.zip"
  name "Tsuzuri"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/tsuzuri"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :tahoe

  app "Tsuzuri.app"
end
