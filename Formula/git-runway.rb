class GitRunway < Formula
  desc "Local Git merge queue for parallel coding agents"
  homepage "https://github.com/rokartur/git-runway"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rokartur/git-runway/releases/download/v#{version}/git-runway-aarch64-apple-darwin.tar.gz"
      sha256 "308a79e46f39048336a395e270cbd9c7a4d9ebed2e314ce732057eb73b1701a3"
    end

    on_intel do
      url "https://github.com/rokartur/git-runway/releases/download/v#{version}/git-runway-x86_64-apple-darwin.tar.gz"
      sha256 "49dda0d9a2485fc6354d4d7c1ce35d5dd92072dc92df9f2fe9b2b5e1b2b5dae9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rokartur/git-runway/releases/download/v#{version}/git-runway-aarch64-unknown-linux-musl.tar.gz"
      sha256 "615c5299df5d38dd5cf788f2fc2bbb84c3e81b25e70c5307e48b3f64bbc0eadb"
    end

    on_intel do
      url "https://github.com/rokartur/git-runway/releases/download/v#{version}/git-runway-x86_64-unknown-linux-musl.tar.gz"
      sha256 "248c7a9dc39f6838694b416d146b6a8effd20c296401cf3005892e0b166a6670"
    end
  end

  def install
    bin.install "git-runway"
  end

  test do
    assert_equal "git-runway #{version}", shell_output("#{bin}/git-runway --version").strip
    assert_match "git runway submit", shell_output("#{bin}/git-runway guide")
  end
end
