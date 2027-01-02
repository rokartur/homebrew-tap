class GitAirfield < Formula
  desc "Copy-on-write Git worktrees and a merge queue for parallel coding agents"
  homepage "https://github.com/rokartur/git-airfield"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rokartur/git-airfield/releases/download/v0.3.1/git-airfield-aarch64-apple-darwin.tar.gz"
      sha256 "cb044661199b633a0309cc3b3f8c82c0151f326c9cfd484ce636bac66830d0ae"
    end

    on_intel do
      url "https://github.com/rokartur/git-airfield/releases/download/v0.3.1/git-airfield-x86_64-apple-darwin.tar.gz"
      sha256 "05a47641c534e9578bb87e6ec85af402c71e3fb86e5a3fd54b9ef87f0dbb1112"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rokartur/git-airfield/releases/download/v0.3.1/git-airfield-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1211a4966815bd04d2b5d5259c64c2bb085b3ea362aa98de235a97cda503c138"
    end

    on_intel do
      url "https://github.com/rokartur/git-airfield/releases/download/v0.3.1/git-airfield-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9338cb024a221deb796c99c4d8370be11b94ab9d6409cc1a6f9dc559be6868c"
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
