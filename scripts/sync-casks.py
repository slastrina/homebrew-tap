"""Update the tap's version and checksum from each app's published GitHub installer."""

import hashlib
import json
import os
from pathlib import Path
import re
from urllib.request import Request, urlopen


ROOT = Path(__file__).resolve().parents[1]
CASKS = ("caffeinatemenubar", "pakyard", "rattleboard", "slotload", "third-eye", "tokenrunway", "undernotch")
VERSION = r"(?:0|[1-9][0-9]*)(?:\.(?:0|[1-9][0-9]*)){2}"
CASK_VERSION = re.compile(r'^  version "(' + VERSION + r')"$', re.MULTILINE)
CASK_SHA = re.compile(r'^  sha256 "([0-9a-f]{64})"$', re.MULTILINE)
CASK_URL = re.compile(
    r'^  url "(https://github\.com/(slastrina/[A-Za-z0-9._-]+)/releases/download/'
    r'v#\{version\}/[^"/]+)"$',
    re.MULTILINE,
)


def version_key(version):
    return tuple(map(int, version.split(".")))


def latest_release(repository):
    headers = {"Accept": "application/vnd.github+json"}
    if token := os.environ.get("GH_TOKEN"):
        headers["Authorization"] = f"Bearer {token}"
    request = Request(f"https://api.github.com/repos/{repository}/releases/latest", headers=headers)
    with urlopen(request, timeout=30) as response:
        return json.load(response)


def asset_checksum(asset, download_url):
    digest = asset.get("digest")
    if digest:
        if re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
            return digest.removeprefix("sha256:")
        raise ValueError(f"Unexpected checksum format for {asset['name']}")
    sha256 = hashlib.sha256()
    with urlopen(download_url, timeout=60) as response:
        for chunk in iter(lambda: response.read(65536), b""):
            sha256.update(chunk)
    return sha256.hexdigest()


def update_cask(path):
    before = path.read_text()
    version = CASK_VERSION.search(before)
    checksum = CASK_SHA.search(before)
    url = CASK_URL.search(before)
    if not (version and checksum and url):
        raise ValueError(f"{path.name} needs a fixed version, a SHA-256 and a versioned GitHub URL")

    current = version[1]
    release = latest_release(url[2])
    tag = release["tag_name"]
    candidate = tag.removeprefix("v")
    if not re.fullmatch("v" + VERSION, tag) or release["draft"] or release["prerelease"]:
        print(f"{path.stem}: latest release has no stable version tag")
        return
    if version_key(candidate) <= version_key(current):
        print(f"{path.stem}: already at {current}")
        return

    download_url = url[1].replace("#{version}", candidate)
    asset = next(
        (
            asset
            for asset in release["assets"]
            if asset["state"] == "uploaded"
            and asset["size"] > 0
            and asset["browser_download_url"] == download_url
        ),
        None,
    )
    if asset is None:
        print(f"{path.stem}: waiting for {download_url.rsplit('/', 1)[-1]} in {tag}")
        return

    sha256 = asset_checksum(asset, download_url)
    updated = CASK_VERSION.sub(f'  version "{candidate}"', before, count=1)
    updated = CASK_SHA.sub(f'  sha256 "{sha256}"', updated, count=1)
    path.write_text(updated)
    print(f"{path.stem}: updated {current} → {candidate}")


if __name__ == "__main__":
    for cask in CASKS:
        update_cask(ROOT / "Casks" / f"{cask}.rb")
