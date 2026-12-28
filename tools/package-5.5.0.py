"""Build and verify the deterministic MATRIX 5.5.0 FINAL distribution."""
import hashlib
from pathlib import Path
import sys
import zipfile


def digest(b):
    return hashlib.sha256(b).hexdigest()


def build(dest):
    root = Path(__file__).resolve().parents[1]
    script = "matrix-5.5.0.pl"
    archive = "MATRIX-5.5.0-FINAL.zip"
    source = (root / script).read_bytes()
    checksum = f"{digest(source)}  {script}\n".encode()
    if (root / "website/assets" / (script + ".sha256")).read_bytes() != checksum:
        raise ValueError("Script and website checksum differ")
    if checksum not in (root / "SHA256SUMS").read_bytes().splitlines(True):
        raise ValueError("Missing or incorrect repository checksum")
    files = {script: source, "SHA256SUMS": checksum,
             "README.md": (root / "docs/quick-start.md").read_bytes(),
             "LICENSE": (root / "LICENSE").read_bytes(),
             "TESTING.md": (root / "docs/testing-5.5.0.md").read_bytes()}
    for suffix in ("", "-pl", "-it", "-de"):
        body = (root / f"docs/release-5.5.0{suffix}.md").read_bytes()
        if digest(source).encode() not in body or b"5.5.0 FINAL" not in body:
            raise ValueError("Invalid release notes")
        files["RELEASE" + suffix.upper() + ".md"] = body
    dest.mkdir(parents=True, exist_ok=True)
    target = dest / archive
    with zipfile.ZipFile(target, "w") as out:
        for name, body in files.items():
            entry = zipfile.ZipInfo(name, (2026, 12, 28, 0, 0, 0))
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            out.writestr(entry, body)
    with zipfile.ZipFile(target) as check:
        if check.testzip() or check.namelist() != list(files) or any(
                check.read(k) != v for k, v in files.items()):
            raise ValueError("Archive verification failed")
    (dest / "SHA256SUMS").write_bytes(checksum)
    print(digest(target.read_bytes()), archive)


if __name__ == "__main__":
    build(Path(sys.argv[1]) if len(sys.argv) > 1 else Path("build"))

