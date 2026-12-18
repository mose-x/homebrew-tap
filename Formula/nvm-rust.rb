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
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.4.1/nvm-2.4.1-macos-arm64.tar.gz"
      sha256 "fb486c57bd7efbedf61782ee2a45432a88e4a29e4e709852ff1d58338fad25ad"
    else
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.4.1/nvm-2.4.1-macos-x64.tar.gz"
      sha256 "f53a48b03a4512116a5ef60b0578583b76285795f5ddeb06b3b93802e43ff036"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.4.1/nvm-2.4.1-linux-arm64.tar.gz"
      sha256 "9cd774e044318bdf995902e04f48d53ca028184f0e2e3d63d18d9b7a43694b1f"
    else
      url "https://github.com/mose-x/nvm-rust/releases/download/v2.4.1/nvm-2.4.1-linux-x64.tar.gz"
      sha256 "81d2f6cf2b81ae7a94d972bc021c66b99fd9e89a9019d5d1d2b58e25f7e80a67"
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
