"""Build and verify the deterministic MATRIX 5.6.0 HOTFIX distribution."""
import hashlib
from pathlib import Path
import sys
import zipfile


def digest(b):
    return hashlib.sha256(b).hexdigest()


def build(dest):
    root = Path(__file__).resolve().parents[1]
    script = "matrix-5.6.0-hotfix.pl"
    archive = "MATRIX-5.6.0-HOTFIX.zip"
    source = (root / script).read_bytes()
    checksum = f"{digest(source)}  {script}\n".encode()
    if digest(source) != "dd40aec6f7d3f200b2b89ddca5980720f1a10cc5f378173f463b1f1118a846b9":
        raise ValueError("Unexpected release script")
    if checksum not in (root / "SHA256SUMS").read_bytes().splitlines(True):
        raise ValueError("Missing or incorrect repository checksum")
    files = {script: source, "SHA256SUMS": checksum,
             "README.md": (root / "README.md").read_bytes().replace(
                 b"](website/", b"](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/website/"),
             "START.md": (root / "docs/quick-start.md").read_bytes(),
             "CHANGELOG.md": (root / "CHANGELOG.md").read_bytes(),
             "ROADMAP.md": (root / "ROADMAP.md").read_bytes(),
             "LICENSE": (root / "LICENSE").read_bytes()}
    for path in sorted((root / "docs").rglob("*")):
        if path.is_file() and path.suffix in {".md", ".gif", ".png", ".jpg"}:
            files[path.relative_to(root).as_posix()] = path.read_bytes()
    for suffix in ("", "-pl", "-it", "-de"):
        body = (root / f"docs/release-5.6.0-hotfix{suffix}.md").read_bytes()
        if digest(source).encode() not in body or b"5.6.0 HOTFIX" not in body:
            raise ValueError("Invalid release notes")
        files["RELEASE" + suffix.upper() + ".md"] = body
    if dest.resolve() == root:
        raise ValueError("Choose a separate output directory")
    dest.mkdir(parents=True, exist_ok=True)
    target = dest / archive
    with zipfile.ZipFile(target, "w") as out:
        for name, body in files.items():
            entry = zipfile.ZipInfo(name, (2026, 12, 29, 0, 0, 0))
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            out.writestr(entry, body, compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)
    with zipfile.ZipFile(target) as check:
        if check.testzip() or check.namelist() != list(files) or any(
                check.read(k) != v for k, v in files.items()):
            raise ValueError("Archive verification failed")
    (dest / script).write_bytes(source)
    (dest / "SHA256SUMS").write_bytes(checksum)
    print(digest(target.read_bytes()), archive)


if __name__ == "__main__":
    build(Path(sys.argv[1]) if len(sys.argv) > 1 else Path("build"))
