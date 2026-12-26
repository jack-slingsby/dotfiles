#!/usr/bin/env python3
"""Symlink everything in LINKS from this repo into the right place.

Safe to re-run: correct links are left alone, and anything else already in the
way is only replaced after asking. Replaced files are kept as backups.

This is a real sloppy script, but very useful
"""

import os
import sys
from datetime import datetime
from pathlib import Path
from typing import NamedTuple, Optional


class Link(NamedTuple):
    source: str  # file or directory, relative to this repo
    unix: Optional[str] = None  # where the link goes on macOS/Linux
    windows: Optional[str] = None  # where the link goes on Windows


# Add new dotfiles here. Leave out a platform to skip the link on it.
LINKS = [
    Link("nvim", unix="~/.config/nvim", windows="~/AppData/Local/nvim"),
    Link(".tmux.conf", unix="~/.tmux.conf"),
    Link(".lldbinit", unix="~/.lldbinit"),
    # Just the script, because lldb keeps its history files in ~/.lldb
    Link(".lldb/rbt.py", unix="~/.lldb/rbt.py"),
]


REPO = Path(__file__).resolve().parent

# Stick to emoji that are two columns wide everywhere, so the text lines up.
OK = "✅ already linked"
LINKED = "🔗 linked"
SKIPPED = "⏩ skipped"
FAILED = "❌ failed"
STATUS_WIDTH = max(map(len, (OK, LINKED, SKIPPED, FAILED)))
INDENT = "   "  # lines detail text up with the text after the emoji


def shorten(path: Path) -> str:
    try:
        return str(Path("~") / path.relative_to(Path.home()))
    except ValueError:
        return str(path)


def describe(path: Path) -> str:
    if path.is_symlink():
        return f"a symlink to {shorten(Path(os.readlink(path)))}"
    return "a directory" if path.is_dir() else "a file"


def confirm_override(dest: Path) -> bool:
    print(f"\n🤔 {shorten(dest)} is already {describe(dest)}")
    while True:
        answer = input(f"{INDENT}[s]kip, [o]verride or [q]uit? ").strip().lower()
        if answer in ("s", "skip"):
            print()
            return False
        if answer in ("o", "override"):
            return True
        if answer in ("q", "quit"):
            raise KeyboardInterrupt


def backup_path(dest: Path) -> Path:
    stamp = datetime.now().strftime("%Y%m%d-%H%M%S-%f")
    return dest.with_name(f"{dest.name}.backup-{stamp}")


def install(source: Path, dest: Path) -> str:
    """Link dest to source and return what happened."""
    if not source.exists():
        raise FileNotFoundError(f"{source} is not in the repo")

    # Resolving also catches dest living inside an already linked directory,
    # where replacing it would replace the file in the repo itself.
    if dest.exists() and dest.resolve() == source.resolve():
        return OK

    backup = None
    if os.path.lexists(dest):  # unlike exists(), true for broken symlinks
        if not confirm_override(dest):
            return SKIPPED
        backup = backup_path(dest)
        dest.rename(backup)

    try:
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.symlink_to(source, target_is_directory=source.is_dir())
    except OSError:
        if backup:
            backup.rename(dest)
        raise

    if backup:
        print(f"{INDENT}Old version moved to {shorten(backup)}\n")
    return LINKED


def main() -> int:
    # Windows may default to an encoding without emoji when output is piped.
    sys.stdout.reconfigure(encoding="utf-8")

    links = []
    for link in LINKS:
        target = link.windows if os.name == "nt" else link.unix
        if target is not None:
            links.append((link.source, Path(target).expanduser()))
    source_width = max((len(source) for source, _ in links), default=0)

    print("\n🏠 Installing dotfiles\n")
    failed = False
    for source, dest in links:
        error = None
        try:
            status = install(REPO / source, dest)
        except OSError as e:
            status, error, failed = FAILED, e, True
        print(f"{status:<{STATUS_WIDTH}}  {source:<{source_width}}  →  {shorten(dest)}")
        if error:
            print(f"{INDENT}{error}")

    print("\n💥 Finished with errors" if failed else "\n🎉 All done")
    return 1 if failed else 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (KeyboardInterrupt, EOFError):
        print("\n\n🛑 Stopped. Anything already linked stays linked.")
        sys.exit(130)
