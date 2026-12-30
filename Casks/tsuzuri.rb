cask "tsuzuri" do
  version "1.32"
  sha256 "f534bc049d5e32ed5969ddbfc2c009ceae70f4e6f7edb526597bc373eb43725a"

  url "https://github.com/legnoh/tsuzuri/releases/download/v#{version}/Tsuzuri-#{version}.zip"
  name "Tsuzuri"
  desc "ScanSnap iX110 document scanner with OCR and filing suggestions"
  homepage "https://github.com/legnoh/tsuzuri"

  depends_on arch: :arm64
  depends_on formula: "sane-backends"
  depends_on macos: :tahoe

  app "Tsuzuri.app"
end
