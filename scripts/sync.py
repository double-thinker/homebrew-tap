"""Update the cask from a verified public Teleopen release."""
import hashlib
import json
import re
import subprocess
from pathlib import Path

REPO = "double-thinker/teleopen"
CASK = Path("Casks/teleopen.rb")


def download(url):
    return subprocess.check_output([
        "curl", "--fail", "--silent", "--show-error", "--location",
        "--proto", "=https", "--retry", "3", "--max-time", "120", url,
    ])


def sync():
    release = json.loads(download(f"https://api.github.com/repos/{REPO}/releases/latest"))
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError("Expected a stable release")
    version = tag[1:]
    name = f"teleopen-{version}-macos-universal.zip"
    url = f"https://github.com/{REPO}/releases/download/{tag}/{name}"
    asset, = [a for a in release["assets"] if a["name"] == name]
    if asset["state"] != "uploaded" or asset["browser_download_url"] != url:
        raise ValueError("Unexpected release asset")
    digest = asset["digest"]
    if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
        raise ValueError("Missing SHA-256 digest")
    checksum = digest.split(":")[1]
    template = Path("scripts/teleopen.rb.in").read_text()
    content = template.replace("@VERSION@", version).replace("@URL@", url).replace("@SHA256@", checksum)
    if CASK.exists():
        current = CASK.read_text()
        if current == content:
            print(f"Teleopen {version} is current")
            return
        previous = re.search(r'^  version "([0-9.]+)"$', current, re.M)[1]
        if tuple(map(int, previous.split("."))) > tuple(map(int, version.split("."))):
            raise ValueError("Refusing to downgrade Teleopen")
        if previous == version and f'sha256 "{checksum}"' not in current:
            raise ValueError("Checksum changed for an existing version")
    if hashlib.sha256(download(url)).hexdigest() != checksum:
        raise ValueError("Archive checksum mismatch")
    CASK.write_text(content)
    print(f"Updated Teleopen to {version}")


if __name__ == "__main__":
    sync()
