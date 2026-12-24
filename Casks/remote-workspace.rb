cask "remote-workspace" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.2-alpha"
  sha256 arm:   "6ed091c83473d7e6d8529f69781f283a694b35f548b94f7ca55752da988faf0a",
         intel: "9aee0b9883c24344e3adc18cbd78b1085569656b81ca34501183cbfc6341939b"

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
