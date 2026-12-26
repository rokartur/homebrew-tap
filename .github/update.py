"""Generate the formula from a complete, stable git-airfield release."""
import json
from pathlib import Path
import re
import sys

release = json.load(sys.stdin)
tag = release["tag_name"]
if release["draft"] or release["prerelease"] or not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
    sys.exit("Expected a stable vX.Y.Z release")
version = tag[1:]
formula = Path("Formula/git-airfield.rb")
if formula.exists():
    previous = re.search(r"/download/v([\d.]+)/", formula.read_text())[1]
    if tuple(map(int, previous.split("."))) >= tuple(map(int, version.split("."))):
        sys.exit(0)

assets = {a["name"]: a["digest"] for a in release["assets"] if a["state"] == "uploaded"}
text = f'''class GitAirfield < Formula
  desc "Copy-on-write Git worktrees and a merge queue for parallel coding agents"
  homepage "https://github.com/rokartur/git-airfield"
  license "MIT"
'''
for os, target in [("macos", "apple-darwin"), ("linux", "unknown-linux-musl")]:
    text += f"\n  on_{os} do\n"
    for arch, cpu in [("arm", "aarch64"), ("intel", "x86_64")]:
        name = f"git-airfield-{cpu}-{target}.tar.gz"
        digest = assets.get(name)
        if not digest or not re.fullmatch("sha256:[0-9a-f]{64}", digest):
            sys.exit(f"Missing SHA-256 for {name}")
        text += f'''    on_{arch} do
      url "https://github.com/rokartur/git-airfield/releases/download/v{version}/{name}"
      sha256 "{digest[7:]}"
    end
'''
        if arch == "arm":
            text += "\n"
    text += "  end\n"
text += '''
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
'''
formula.write_text(text)
