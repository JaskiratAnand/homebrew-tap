cask "cyberquack" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.3.0-alpha"
  sha256 arm:   "c59d6ce1ea2bca81bcb50a8bcf79e28aeafa5a54ab9e364c89bc3f19839f8052",
         intel: "7d26169876456deaccdbd160d3a7bff735986f4825fd62ed6cedb3d0fec59358"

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
