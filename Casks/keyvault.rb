cask "keyvault" do
    version "0.1.0"
    sha256 :no_check # Or provide the SHA256 checksum of your release .dmg

    url "https://github.com/JaskiratAnand/keyvault/releases/download/desktop-v#{version}/KeyVault_#{version}_x64.dmg"
    name "KeyVault"
    desc "Zero-knowledge, local-first password manager workspace"
    homepage "https://github.com/JaskiratAnand/keyvault"

    app "KeyVault.app"

    zap trash: [
    "~/Library/Application Support/com.keyvault.app",
    "~/Library/Caches/com.keyvault.app",
    "~/Library/Preferences/com.keyvault.app.plist",
    "~/Library/Saved Application State/com.keyvault.app.savedState",
    ]
end