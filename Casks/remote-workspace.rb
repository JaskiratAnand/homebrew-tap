cask "remote-workspace" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.0-alpha"
  sha256 arm:   "15fbf8d2782410c232c6e1505e37f3ac69e589776ccce103496d4b95a1baced2",
         intel: "9c539660314dbb0937ab780a12912b1966d9afd5f6ccb57e57455a7c400bc12d"

  url "https://github.com/JaskiratAnand/homebrew-tap/releases/download/remote-workspace-v#{version}/Remote-Workspace-#{version}-macos-#{arch}.dmg"
  name "Remote Workspace"
  desc "Edit files on remote servers over SFTP with verified uploads"
  homepage "https://github.com/JaskiratAnand/homebrew-tap"

  depends_on macos: :ventura

  app "Remote Workspace.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-cr", "{{appdir}}/Remote Workspace.app"],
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
