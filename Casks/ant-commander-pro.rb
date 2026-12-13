cask "ant-commander-pro" do
  version "6.1"
  sha256 "6a0521c6f9f22f457e401a5e70344ecbecff2e0bd4d6dfed0cd2ec40a1c6d8b9"

  url "https://www.antcommander.com/versions/AntCommanderPro-#{version}.dmg"
  name "Ant Commander Pro"
  desc "Professional file manager"
  homepage "https://www.antcommander.com/"

  livecheck do
    url "https://www.antcommander.com/version.txt"
    regex(/^([0-9a-z.-]+)$/i)
  end

  depends_on :macos

  app "Ant Commander Pro.app"

  uninstall quit: "com.japplis.antcommander.AntCommanderPro"

  zap trash: [
    "~/Library/Application Support/Japplis/AntCommanderPro",
    "~/Library/Preferences/com.japplis.antcommander.plist",
  ]
end
