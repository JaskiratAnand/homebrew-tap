cask "cyberquack" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.3.1-alpha"
  sha256 arm:   "cb2f42617c58ec43328285fa06362c84f708cca1e27a0553f87e0eda7be4b646",
         intel: "7717fa642c08793d766f52c8c1b7dc571d3bb7e285c557cdf4b35efed1281a0d"

  url "https://github.com/JaskiratAnand/cyberquack/releases/download/v#{version}/CyberQuack-#{version}-macos-#{arch}.dmg"
  name "CyberQuack"
  desc "Edit files on remote servers over SFTP with verified uploads"
  homepage "https://github.com/JaskiratAnand/cyberquack"

  depends_on macos: :ventura

  app "CyberQuack.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-cr", "{{appdir}}/CyberQuack.app"],
        sudo: false
  end

  # Drafts and copies of deleted files stay in
  # ~/Library/Application Support/remote-workspace.
  zap trash: [
    "~/Library/Caches/dev.local.remote-workspace",
    "~/Library/Preferences/dev.local.remote-workspace.plist",
    "~/Library/Saved Application State/dev.local.remote-workspace.savedState",
    "~/Library/WebKit/dev.local.remote-workspace",
  ]
end
