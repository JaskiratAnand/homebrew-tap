cask "cyberquack" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.4-alpha"
  sha256 arm:   "cb248c92938c76b2a46e16e9d654a41a7643f8fcc8b5c977f717fcbcc137dc78",
         intel: "a042b689a4fee8af9bd4e56fd6f48567d53982c9628309a019dbf7a88721ef95"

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
