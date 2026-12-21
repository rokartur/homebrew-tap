"""Generate the formula from a complete, stable git-runway release."""
import json
from pathlib import Path
import re
import sys

release = json.load(sys.stdin)
tag = release["tag_name"]
if release["draft"] or release["prerelease"] or not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
    sys.exit("Expected a stable vX.Y.Z release")
version = tag[1:]
formula = Path("Formula/git-runway.rb")
if formula.exists():
    previous = re.search(r'^  version "([\d.]+)"', formula.read_text(), re.M)[1]
    if tuple(map(int, previous.split("."))) >= tuple(map(int, version.split("."))):
        sys.exit(0)

assets = {a["name"]: a["digest"] for a in release["assets"] if a["state"] == "uploaded"}
text = f'''class GitRunway < Formula
  desc "Local Git merge queue for parallel coding agents"
  homepage "https://github.com/rokartur/git-runway"
  version "{version}"
  license "MIT"
'''
for os, target in [("macos", "apple-darwin"), ("linux", "unknown-linux-musl")]:
    text += f"\n  on_{os} do\n"
    for arch, cpu in [("arm", "aarch64"), ("intel", "x86_64")]:
        name = f"git-runway-{cpu}-{target}.tar.gz"
        digest = assets.get(name)
        if not digest or not re.fullmatch("sha256:[0-9a-f]{64}", digest):
            sys.exit(f"Missing SHA-256 for {name}")
        text += f'''    on_{arch} do
      url "https://github.com/rokartur/git-runway/releases/download/v#{{version}}/{name}"
      sha256 "{digest[7:]}"
    end
'''
        if arch == "arm":
            text += "\n"
    text += "  end\n"
text += '''
  def install
    bin.install "git-runway"
  end

  test do
    assert_equal "git-runway #{version}", shell_output("#{bin}/git-runway --version").strip
    assert_match "git runway submit", shell_output("#{bin}/git-runway guide")
  end
end
'''
formula.write_text(text)
