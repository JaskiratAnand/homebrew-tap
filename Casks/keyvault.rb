cask "keyvault" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 :no_check

  url "https://github.com/JaskiratAnand/keyvault/releases/download/desktop-v#{version}/KeyVault_#{version}_#{arch}.dmg"
  name "KeyVault"
  desc "Zero-knowledge, local-first password manager workspace"
  homepage "https://github.com/JaskiratAnand/keyvault"

  app "KeyVault.app"

  postflight do
    system_command "xattr",
                   args: ["-cr", "#{appdir}/KeyVault.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.keyvault.app",
    "~/Library/Caches/com.keyvault.app",
    "~/Library/Preferences/com.keyvault.app.plist",
    "~/Library/Saved Application State/com.keyvault.app.savedState",
  ]
end
