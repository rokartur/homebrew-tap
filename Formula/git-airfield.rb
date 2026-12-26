class GitAirfield < Formula
  desc "Copy-on-write Git worktrees and a merge queue for parallel coding agents"
  homepage "https://github.com/rokartur/git-airfield"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rokartur/git-airfield/releases/download/v0.3.0/git-airfield-aarch64-apple-darwin.tar.gz"
      sha256 "5cb7443328b3124153223c4052f1d33afa9e5e79ab31f650a4fcbc2fb5fbedf2"
    end

    on_intel do
      url "https://github.com/rokartur/git-airfield/releases/download/v0.3.0/git-airfield-x86_64-apple-darwin.tar.gz"
      sha256 "9bc53677bc1dabf4a54d622219fe344a82f54b9116d12a4a4068194f2f2183c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rokartur/git-airfield/releases/download/v0.3.0/git-airfield-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ed7a2dc2efc97d32fd808892ffddc3224dfed5c711a44ca7e3beb4a624d4a45"
    end

    on_intel do
      url "https://github.com/rokartur/git-airfield/releases/download/v0.3.0/git-airfield-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2bee83c4ae9baba66c6023d3ca27450ac26f48340dfad01c75ecfc239bf53629"
    end
  end

  def install
    bin.install "git-airfield"
    # The name of the tool up to v0.2.0, for hooks and scripts that still use it.
    bin.install_symlink bin/"git-airfield" => "git-runway"
  end

  test do
    assert_equal "git-airfield #{version}", shell_output("#{bin}/git-runway --version").strip
    assert_match "git airfield submit", shell_output("#{bin}/git-airfield guide")
  end
end
