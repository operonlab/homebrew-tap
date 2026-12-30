cask "runon" do
  version "0.2.1"
  sha256 "b6abc362fc208a6d8f8a53334251b45ff0ee46a6c6699e8ba5fde33114da9f5f"

  url "https://github.com/operonlab/runon/releases/download/v#{version}/Runon-#{version}.dmg"
  name "Runon"
  desc "Dictation that stays on and types where the cursor is"
  homepage "https://github.com/operonlab/runon"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Runon.app"

  # Signed with Runon's own certificate but not notarized: without this, Gatekeeper refuses to open the
  # downloaded app. The signature stays, and it is what keeps the privacy grants across updates.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Runon.app"]
  end

  uninstall quit: "com.operonlab.runon"

  # The dictionary and the journal of what was dictated go too.
  zap trash: [
    "~/Library/Application Support/Runon",
    "~/Library/Logs/Runon",
    "~/Library/Preferences/com.operonlab.runon.plist",
  ]

  caveats <<~EOS
    Open Runon and press Option-Z. It asks for the microphone and shows how to
    allow Accessibility. Updates keep these grants.
  EOS
end
