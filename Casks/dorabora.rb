cask "dorabora" do
  arch arm: "arm64", intel: "x64"

  version "0.9.7"
  sha256 arm:   "c3cb43540fe0b56be8af106044d31607e7364820934b192f3e9d562bcc17ccc2",
         intel: "b10ca520810b893ac46a312d9fa35ba3f0bee99faeec899b92987c802548c9ca"

  url "https://github.com/lakonguina/dorabora/releases/download/v50/Dorabora_#{version}_macos_#{arch}.dmg",
      verified: "github.com/lakonguina/dorabora/"
  name "Dorabora"
  desc "Open-source distraction blocker with enforced unlock wait timers"
  homepage "https://dorabora.cc/"

  app "Dorabora.app"

  caveats <<~EOS
    For OS-level anti-uninstall protection (LaunchDaemon + Chromium Enterprise policy),
    run the official terminal installer:
      curl -fsSL https://dorabora.cc/install.sh | bash
  EOS
end
