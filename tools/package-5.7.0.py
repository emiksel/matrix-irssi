"""Build the two verified release archives from the MATRIX v5.7.0 checkout."""
import hashlib
import re
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = "matrix-5.7.0.pl"
EXPECTED = "29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def archive(target, files):
    with zipfile.ZipFile(target, "w") as out:
        for name, data in sorted(files.items()):
            entry = zipfile.ZipInfo(name, (2026, 12, 30, 0, 0, 0))
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            out.writestr(entry, data, compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)
    with zipfile.ZipFile(target) as check:
        if (check.testzip() or check.namelist() != sorted(files)
                or any(check.read(k) != v for k, v in files.items())):
            raise ValueError("Archive verification failed")
    print(digest(target.read_bytes()), target.name)


def build(dest):
    dest = dest.resolve()
    if dest == ROOT or any(p in dest.parents or p == dest for p in (ROOT / "website", ROOT / "docs")):
        raise ValueError("Choose a separate output directory")
    source = (ROOT / SCRIPT).read_bytes()
    checksum = f"{EXPECTED}  {SCRIPT}\n".encode()
    if digest(source) != EXPECTED or checksum not in (ROOT / "SHA256SUMS").read_bytes().splitlines(True):
        raise ValueError("Unexpected release script or repository checksum")
    files = {SCRIPT: source, "SHA256SUMS": checksum}
    for name in ("README.md", "LICENSE", "ROADMAP.md", "CHANGELOG.md",
                 "website/assets/DMMono-LICENSE.txt", "website/assets/Inter-LICENSE.txt"):
        files[name] = (ROOT / name).read_bytes()
    for path in (ROOT / "docs").rglob("*"):
        if path.is_file() and path.suffix in {".md", ".gif", ".png", ".jpg"}:
            files[path.relative_to(ROOT).as_posix()] = path.read_bytes()
    files["START.md"] = files["docs/quick-start.md"]
    for suffix in ("", "-pl", "-it", "-de"):
        notes = files[f"docs/release-5.7.0{suffix}.md"]
        if EXPECTED.encode() not in notes or b"5.7.0 FINAL" not in notes:
            raise ValueError("Invalid release notes")
        # Resolve links from the archive root as well as from the docs folder.
        files["RELEASE" + suffix.upper() + ".md"] = re.sub(
            rb'\]\((?=[\w.-]+\.md(?:#|\)))', b'](docs/', notes)
    if EXPECTED.encode() not in files["docs/testing-5.7.0.md"]:
        raise ValueError("Test report for the release is missing")
    site = ROOT / "website"
    pages = ["README.md", "matrix.css", "rain.js", "styles.css", "docs.css", "site.js",
             "index.html", "pl.html", "it.html", "de.html"]
    pages.extend(f"{doc}{suffix}.html" for doc in ("user-guide", "commands", "menu-map")
                 for suffix in ("", "-pl", "-it", "-de"))
    pages.extend("assets/" + name for name in (
        "Inter-LICENSE.txt", "DMMono-LICENSE.txt", "GPL-2.0.txt",
        "Inter_400Regular.woff", "Inter_700Bold.woff", "DMMono_400Regular.woff",
        "favicon.svg", "mark.svg", "social.jpg", "matrix-5.6.0.pl.sha256",
        "matrix-5.6.0-hotfix.pl.sha256", SCRIPT + ".sha256"))
    web = {name: (site / name).read_bytes() for name in pages}
    if web["assets/" + SCRIPT + ".sha256"] != checksum:
        raise ValueError("Incorrect website checksum")
    dest.mkdir(parents=True, exist_ok=True)
    archive(dest / "MATRIX-5.7.0-FINAL.zip", files)
    archive(dest / "MATRIX-5.7.0-Website.zip", web)
    (dest / SCRIPT).write_bytes(source)
    (dest / "SHA256SUMS").write_bytes(checksum)


if __name__ == "__main__":
    build(Path(sys.argv[1]) if len(sys.argv) > 1 else Path("build"))
