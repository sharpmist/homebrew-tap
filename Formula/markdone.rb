class Markdone < Formula
  desc "Personal todo lists kept as Markdown files"
  homepage "https://github.com/sharpmist/markdone"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sharpmist/markdone/releases/download/v0.5.0/t-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c8562bd4d90d64b7bc73d944b6cf6ec14796521b04e9000802bf7c26496c5e0"
    end
    on_intel do
      url "https://github.com/sharpmist/markdone/releases/download/v0.5.0/t-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "7e30762aa0d9703b078c18cf42155568d5dbd18b8a4b849fa33c15b30092cbf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sharpmist/markdone/releases/download/v0.5.0/t-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "393849cac12334dd2fd97097b6271cb401de91c39f72b5034da8b3ccdc4f1785"
    end
    on_intel do
      url "https://github.com/sharpmist/markdone/releases/download/v0.5.0/t-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dc541eff1e794ed085b7a3c5aa20ed3e7c8be7dbbb5cd7e6a31e181b6d4822cf"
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
