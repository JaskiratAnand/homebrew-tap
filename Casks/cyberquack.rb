cask "cyberquack" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.0"
  sha256 arm:   "7f21515127f45e968e12881223b25500611290a2507c7f5b7386878780479827",
         intel: "f040deb09e50aeaea511ac24cf53f5ac307b77d62cbdf668bcd25e92a4572fd2"

  url "https://github.com/JaskiratAnand/homebrew-tap/releases/download/remote-workspace-v#{version}/Remote-Workspace-#{version}-macos-#{arch}.dmg"
  name "CyberQuack"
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
