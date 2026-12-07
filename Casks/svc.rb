cask "svc" do
  on_arm do
    version "3.0.2"
    sha256 "8aa2465ac0b19c16f29b4481f4b1da3cf29c2a9e289a8e4c0708b801c215a7b0"

    url "https://github.com/mose-x/svc/releases/download/v#{version}/svc-#{version}-macos-arm64.dmg"
  end
  on_intel do
    version "3.0.2"
    sha256 "9f70afa30458774fba960639fcc1259cfbfbbe0794ae0cea3ab1ce62a9f0c65b"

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
  # svc is one binary with two shells: run it with no arguments and it launches
  # the app, run it with a command and it behaves like a CLI and exits. Only the
  # app stanza would leave the command-line half -- the reason v3.0.0 exists --
  # reachable solely by its full path inside the bundle.
  binary "#{appdir}/svc.app/Contents/MacOS/svc"

  uninstall quit: "com.wails.svc"

  zap trash: [
    "~/Library/Caches/com.wails.svc",
    "~/Library/HTTPStorages/com.wails.svc",
    "~/Library/Preferences/com.wails.svc.plist",
    "~/Library/Saved Application State/com.wails.svc.savedState",
    "~/Library/WebKit/com.wails.svc",
  ]

  caveats do
    <<~EOS
      The app is not code signed, so the first launch may be blocked by
      Gatekeeper: right-click svc in /Applications, choose Open, then confirm
      Open in the dialog.

      The `svc` command on your PATH is that same binary, so it is killed by
      Gatekeeper too -- exit 137 with no output -- until the one-time approval
      above has been done from Finder. Open the app once and the terminal
      command works from then on.

      svc keeps every managed SDK, its shims and its settings in ~/.svc, and
      `svc init` adds one `source ~/.svc.rc` line to your shell rc. None of
      that is removed by `brew uninstall`, and `brew uninstall --zap` only
      clears the app's own Library files. Delete ~/.svc, ~/.svc.rc and the
      source line yourself for a complete cleanup.
    EOS
  end
end
