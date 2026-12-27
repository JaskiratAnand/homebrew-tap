cask "cyberquack" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.1-alpha"
  sha256 arm:   "2b3909bff70b540863b8c0055dc549e66dc051cf6d9190b607e470c4820eb75f",
         intel: "b6c3edc58ae8c82dcd59464618c2692d2dbf196ad29038aea2541fba4892d090"

  url "https://github.com/JaskiratAnand/homebrew-tap/releases/download/cyberquack-v#{version}/CyberQuack-#{version}-macos-#{arch}.dmg"
  name "CyberQuack"
  desc "Edit files on remote servers over SFTP with verified uploads"
  homepage "https://github.com/JaskiratAnand/homebrew-tap"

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
