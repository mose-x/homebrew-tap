cask "svc" do
  on_arm do
    version "3.1.0"
    sha256 "01a01d87e64e2d530d39b6a50924b56d68bb0dad0811603f3e126623a2721092"

    url "https://github.com/mose-x/svc/releases/download/v#{version}/svc-#{version}-macos-arm64.dmg"
  end
  on_intel do
    version "3.1.0"
    sha256 "4e805cdc4326e650e76acc438e11619c504f1600ba12fdf562a3eae6a43149e9"

    url "https://github.com/mose-x/svc/releases/download/v#{version}/svc-#{version}-macos-x64.dmg"
  end

  name "svc"
  desc "Manage multiple SDK versions (Node.js, JDK, Go, Python, Rust) in one app"
  homepage "https://github.com/mose-x/svc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "svc.app"
  # svc is one binary with two shells: the desktop entry opens the app, and in
  # a terminal bare `svc` prints help while `svc <command>` behaves like a CLI
  # and exits. Only the app stanza would leave the command-line half -- the
  # reason v3.0.0 exists -- reachable solely by its full path inside the bundle.
  # The app also self-heals a per-user CLI link at ~/.local/bin/svc on launch.
  binary "#{appdir}/svc.app/Contents/MacOS/svc"

  uninstall quit: "com.wails.svc"

  zap trash: [
    "~/Library/Caches/com.wails.svc",
    "~/Library/HTTPStorages/com.wails.svc",
    "~/Library/Preferences/com.wails.svc.plist",
    "~/Library/Saved Application State/com.wails.svc.savedState",
    "~/Library/WebKit/com.wails.svc",
  ]

  # The Gatekeeper story is architecture-specific and the two halves
  # contradict each other, so one shared paragraph cannot tell it: Intel ships
  # unsigned and keeps the right-click -> Open bypass, while arm64 ships ad-hoc
  # signed and a signed quarantined app has no bypass at all -- Gatekeeper
  # reports "damaged" and offers nothing to click, so the quarantine attribute
  # has to go. Telling an Apple Silicon user to right-click would walk them
  # straight into that dialog. Plain Ruby rather than on_arch_conditional: a
  # bare call of it is not a stanza the audit's order check accepts, and
  # Hardware::CPU.arm? ignores SimulateSystem, which is how both arches
  # get read back in tests.
  gatekeeper_note = if OnSystem.arch_condition_met?(:arm)
    <<~EOS
      The app is ad-hoc signed, and Homebrew stamps the quarantine attribute
      on what it downloads: ad-hoc plus quarantine is exactly the combination
      Gatekeeper reports as "damaged" with no Open button to click. Clear the
      attribute once and both the window and the `svc` command work from then
      on:

        xattr -dr com.apple.quarantine #{appdir}/svc.app

      Downloading the dmg with curl instead of a browser skips the step, since
      curl stamps no quarantine; the README's Apple Silicon section shows how.
    EOS
  else
    <<~EOS
      The app is not code signed, so the first launch may be blocked by
      Gatekeeper: right-click svc in /Applications, choose Open, then confirm
      Open in the dialog.

      The `svc` command on your PATH is that same binary, so it is killed by
      Gatekeeper too -- exit 137 with no output -- until the one-time approval
      above has been done from Finder. Open the app once and the terminal
      command works from then on.
    EOS
  end

  caveats do
    <<~EOS
      #{gatekeeper_note}
      svc keeps every managed SDK, its shims and its settings in ~/.svc, and
      `svc init` adds one `source ~/.svc.rc` line to your shell rc. None of
      that is removed by `brew uninstall`, and `brew uninstall --zap` only
      clears the app's own Library files. Delete ~/.svc, ~/.svc.rc and the
      source line yourself for a complete cleanup.
    EOS
  end
end
