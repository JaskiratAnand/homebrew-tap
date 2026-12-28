cask "cyberquack" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.3-alpha"
  sha256 arm:   "1e954a138e6285d515251c0bdee3559194afaf07e9f517677a2733439f814197",
         intel: "ff2733d866ac44d32873ea5f59e8688e79cac7cf4bb0cc91e46d860a84f535dd"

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
