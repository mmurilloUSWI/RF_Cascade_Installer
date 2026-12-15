"""Set the program version and/or the GitHub repository in version.py.
   python tools/configure.py --version 1.0.1 --repo my-org/RFCascade"""
import argparse
import os
import re

p = argparse.ArgumentParser()
p.add_argument("--version")
p.add_argument("--repo")
p.add_argument("--repo-url", help="e.g. https://github.com/OWNER/RFCascade.git  (owner/name is extracted)")
a = p.parse_args()
if a.repo_url:
    m = re.search(r"github\.com[:/]+([^/\s]+)/([^/\s]+?)(?:\.git)?/?\s*$", a.repo_url)
    if not m:
        raise SystemExit("Could not read owner/name from that URL.")
    a.repo = f"{m.group(1)}/{m.group(2)}"
path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "version.py")
s = open(path, encoding="utf-8").read()
if a.version:
    s = re.sub(r'__version__\s*=\s*"[^"]*"', f'__version__ = "{a.version}"', s)
if a.repo is not None:
    s = re.sub(r'GITHUB_REPO\s*=\s*"[^"]*"', f'GITHUB_REPO = "{a.repo}"', s)
open(path, "w", encoding="utf-8").write(s)
print(open(path, encoding="utf-8").read())
