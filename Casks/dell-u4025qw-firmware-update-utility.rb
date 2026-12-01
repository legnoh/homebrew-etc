cask "dell-u4025qw-firmware-update-utility" do
    version "M3T106"
    sha256 "2dd945650ce9dc31a32ff9029971fd9494cd3d40bee59723cd6e91ee3ab8c816"
  
    url "https://dl.dell.com/FOLDER13750555M/1/Dell_U4025QW_FWUpdate_#{version}_Mac.pkg"
    name "Firmware Update Package for U4025QW monitor."
    desc "Firmware Update Package for U4025QW monitor."
    homepage "https://www.dell.com/support/home/en-us/drivers/driversdetails?driverid=r7c3k&oscode=mac1&productcode=u4025qw-monitor"
  
    pkg "Dell_U4025QW_FWUpdate_#{version}_Mac.pkg"
  
    uninstall pkgutil: "com.dell.firmware.u4025qw"
  end
