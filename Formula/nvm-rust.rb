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
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.5.0/nvm-2.5.0-macos-arm64.tar.gz"
      sha256 "f3609c711b31aaf621523a7e9bad13844c7b55d1551f2360c0e5a40ac97f6a09"
    else
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.5.0/nvm-2.5.0-macos-x64.tar.gz"
      sha256 "63483166ee1daa8d28a8eaf7a3c878e99bb8cbe4d6db1834990dd5e010843e07"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.5.0/nvm-2.5.0-linux-arm64.tar.gz"
      sha256 "3fe9cc8f9a192b04f03c09b49184fc2331ae0f0ffa00a0702075404723481d9b"
    else
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.5.0/nvm-2.5.0-linux-x64.tar.gz"
      sha256 "f8c07a88240ad8bc4a9f8717e661f3641639431e2d1cb74d161affdb417b6282"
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
