"""Build the reproducible MATRIX 5.4.1-rc1 release archive using Python 3."""
import hashlib
from pathlib import Path
import sys
import zipfile


def build(dest):
    root = Path(__file__).resolve().parents[1]
    script = "matrix-5.4.1-rc1.pl"
    archive = "MATRIX-5.4.1-RC1.zip"
    checksum = (root / "website/assets" / (script + ".sha256")).read_bytes()
    source = (root / script).read_bytes()
    if checksum != f"{hashlib.sha256(source).hexdigest()}  {script}\n".encode():
        raise ValueError("Script and checksum differ")
    files = {
        script: source,
        "SHA256SUMS": checksum,
        "README.md": (root / "docs/quick-start.md").read_bytes(),
        "RELEASE.md": (root / "docs/release-5.4.1-rc1.md").read_bytes(),
        "LICENSE": (root / "LICENSE").read_bytes(),
    }
    dest.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(dest / archive, "w") as out:
        for name, body in files.items():
            entry = zipfile.ZipInfo(name, (2026, 12, 27, 0, 0, 0))
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            out.writestr(entry, body)
    with zipfile.ZipFile(dest / archive) as check:
        if check.testzip() or any(check.read(k) != v for k, v in files.items()):
            raise ValueError("Bad archive")
    print(hashlib.sha256((dest / archive).read_bytes()).hexdigest(), archive)


if __name__ == "__main__":
    build(Path(sys.argv[1]) if len(sys.argv) > 1 else Path("build"))

