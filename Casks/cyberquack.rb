cask "cyberquack" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.2.2-alpha"
  sha256 arm:   "cb8133724732fe9f51a94c397e552069026bf068751201c11c37235e1df8d588",
         intel: "b671a6df865c91716455484b7f2a528fdebad87e336164c1a0543f5561cfd5d3"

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
