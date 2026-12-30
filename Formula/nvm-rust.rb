class NvmRust < Formula
  desc "Blazing-fast Node.js version manager written in Rust"
  homepage "https://github.com/mose-x/nvm-rust"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.6.0/nvm-2.6.0-macos-arm64.tar.gz"
      sha256 "cefaec0f447eb7bae9c5a8e7f954c2d9ac4e100336593c55bab9679e842b60e1"
    else
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.6.0/nvm-2.6.0-macos-x64.tar.gz"
      sha256 "618a53dcf1fb05e063cb51a3bf03f63482a1c3cd0acb04e2e106746722f3f88d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.6.0/nvm-2.6.0-linux-arm64.tar.gz"
      sha256 "8e1da06148b95f16183c801a879d887bd41297609a70f15565e578774c1bf41a"
    else
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.6.0/nvm-2.6.0-linux-x64.tar.gz"
      sha256 "20fb86fc4452b0a7689c5d9789067d14d6b912c4e30a0d0bec7537cd50bfc64e"
    end
  end

  def install
    bin.install "nvm"
    libexec.install "shell" if File.directory?("shell")
  end

  def caveats
    <<~EOS
      Run `nvm init` once to create the shims, completions and shell config
      (it appends a few lines to ~/.zshrc or ~/.bashrc).

      nvm keeps its state and every installed Node.js version in ~/.nvm.rust.

      Before `brew uninstall nvm-rust`, run:
        nvm uninstall --self
      to clean up the shell configuration it added.
    EOS
  end

  test do
    assert_match "nvm", shell_output("#{bin}/nvm --version")
  end
end
