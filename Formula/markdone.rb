class Markdone < Formula
  desc "Personal todo lists kept as Markdown files"
  homepage "https://github.com/sharpmist/markdone"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sharpmist/markdone/releases/download/v0.5.1/t-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "847590d82ff2f0f17748eaad10ad5f63600e2661f45b797b8fa5c6c6b64ba895"
    end
    on_intel do
      url "https://github.com/sharpmist/markdone/releases/download/v0.5.1/t-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "cc3cd2b5252c7f6cb96b39afa7ab4f8e5f78e25cc98d006b5fbb9aba8bf74bf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sharpmist/markdone/releases/download/v0.5.1/t-0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1bb259f988b92c17a88e182de9e5d5c24b0f36205740bb70a506594b992109fc"
    end
    on_intel do
      url "https://github.com/sharpmist/markdone/releases/download/v0.5.1/t-0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "572dca8eeb5d92792054737cd2bf9868a6bb6d744b369e5dd77b7365225b9583"
    end
  end

  def install
    bin.install "t"
    pkgshare.install "shell/t.zsh"
  end

  def caveats
    <<~EOS
      Tab completion for t needs zsh and fzf. To turn it on, add to ~/.zshrc,
      after fzf's key bindings (source <(fzf --zsh)):
        source #{opt_pkgshare}/t.zsh
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/t version")
    (testpath/"Todo.md").write "## Today\n\n## Later\n\n## Done\n"
    ENV["TODO_FILE"] = testpath/"Todo.md"
    ENV["XDG_CONFIG_HOME"] = testpath/".config"
    system bin/"t", "add", "Try markdone"
    assert_match "Try markdone", shell_output("#{bin}/t list")
  end
end
