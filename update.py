"""Verify each upstream independently before changing its cask."""
import hashlib
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

# Keys match the Homebrew sha256 stanza. The universal DMG is shared.
MAC = "SoloMD_{}_universal.dmg"
RELEASES = {
    "openbot": ("openbot-hub/openbot", {
        "arm": "OpenBot-{}-arm64.dmg",
        "intel": "OpenBot-{}-x64.dmg",
        "arm64_linux": "OpenBot-{}-arm64.AppImage",
        "x86_64_linux": "OpenBot-{}-x86_64.AppImage",
    }),
    "solomd": ("zhitongblog/solomd", {
        "arm": MAC, "intel": MAC,
        "arm64_linux": "SoloMD_{}_aarch64.AppImage",
        "x86_64_linux": "SoloMD_{}_amd64.AppImage",
    }),
    "unterm": ("zhitongblog/unterm", {"": "Unterm-macos-v{}.dmg"}),
    "try-omarchy": ("omacom/try-omarchy", {"": "TryOmarchy.dmg"}),
}
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"
SHA = r"[a-f0-9]{64}"


def verify(url, expected):
    with tempfile.NamedTemporaryFile() as artifact:
        subprocess.run(["curl", "--proto", "=https", "-fsSL", "--retry", "3",
                        "-o", artifact.name, url], check=True)
        digest = hashlib.sha256()
        for block in iter(lambda: artifact.read(1024 * 1024), b""):
            digest.update(block)
        if digest.hexdigest() != expected:
            raise ValueError(f"Checksum mismatch for {url}")


def render(token, source, release):
    repo, templates = RELEASES[token]
    tag = release["tag_name"]
    if (release["draft"] is not False or release["prerelease"] is not False
            or not re.fullmatch("v" + VERSION, tag)):
        raise ValueError("Expected a stable vX.Y.Z release")
    version = tag[1:]
    current, = re.findall(rf'^  version "({VERSION})"$', source, re.M)
    old = tuple(map(int, current.split(".")))
    new = tuple(map(int, version.split(".")))
    if new < old or (new == old and current != version):
        raise ValueError(f"Refusing {current} -> {version}")

    result = source.replace(f'  version "{current}"', f'  version "{version}"')
    downloads = {}
    for key, template in templates.items():
        name = template.format(version)
        asset, = [a for a in release["assets"] if a["name"] == name]
        digest = asset["digest"]
        if not re.fullmatch("sha256:" + SHA, digest or ""):
            raise ValueError(f"Invalid digest for {name}")
        downloads[name] = sha = digest[7:]
        prefix = rf"(?:  sha256 | +){key}: +" if key else "  sha256 "
        pattern = rf'^({prefix})"{SHA}"(,?)$'
        result, count = re.subn(pattern, rf'\g<1>"{sha}"\2', result, flags=re.M)
        if count != 1:
            raise ValueError(f"Unexpected checksum stanza for {name}")
    if version == current and result != source:
        raise ValueError(f"Digest changed for existing release {tag}")
    for name, sha in downloads.items():
        verify(f"https://github.com/{repo}/releases/download/{tag}/{name}", sha)
    return result


def main():
    failed = False
    for token, (repo, _) in RELEASES.items():
        try:
            path = Path("Casks", token + ".rb")
            release = json.loads(subprocess.check_output(
                ["gh", "api", f"repos/{repo}/releases/latest"]))
            source = path.read_text()
            updated = render(token, source, release)
            if updated != source:
                path.write_text(updated)
            print(token, release["tag_name"], "verified")
        except (OSError, ValueError, KeyError, TypeError, subprocess.CalledProcessError) as error:
            print(f"{token}: {error}", file=sys.stderr)
            failed = True
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
