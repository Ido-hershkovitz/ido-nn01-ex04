"""qa-typeset helper: parse a LuaLaTeX .log and report typesetting issues.

Usage:  python tools/check_log.py src/main.log
Exit code is non-zero if any *blocking* issue (error / undefined reference) is
found. Cosmetic warnings (overfull boxes, bookmark missing-chars) are reported
but do not fail the build, matching the QA policy in the README.
"""

from __future__ import annotations

import re
import sys
from collections import Counter


def analyze(log_text: str) -> dict:
    return {
        "errors": re.findall(r"^! (.+)$", log_text, flags=re.M),
        "overfull": re.findall(r"Overfull \\hbox \(([\d.]+)pt too wide\)", log_text),
        "underfull": len(re.findall(r"Underfull \\[hv]box", log_text)),
        "missing_char": len(re.findall(r"Missing character", log_text)),
        "undefined_ref": re.findall(r"Reference `([^']+)' on page", log_text),
        "rerun": bool(re.search(r"Rerun to get|Label\(s\) may have changed", log_text)),
    }


def main(argv: list[str]) -> int:
    if len(argv) < 2:
        print("usage: python tools/check_log.py <main.log>", file=sys.stderr)
        return 2
    with open(argv[1], encoding="utf-8", errors="replace") as fh:
        report = analyze(fh.read())

    print("=== qa-typeset report ===")
    print(f"errors:              {len(report['errors'])}")
    print(f"overfull hboxes:     {len(report['overfull'])}"
          + (f" (max {max(map(float, report['overfull'])):.1f}pt)" if report['overfull'] else ""))
    print(f"underfull boxes:     {report['underfull']}")
    print(f"missing characters:  {report['missing_char']}  (cosmetic: PDF bookmarks)")
    print(f"undefined refs:      {len(report['undefined_ref'])}")
    print(f"needs rerun:         {report['rerun']}")

    blocking = len(report["errors"]) + len(report["undefined_ref"])
    if report["errors"]:
        print("\nERRORS:")
        for e in report["errors"][:10]:
            print("  ! " + e)
    print("\nVERDICT:", "BLOCKING ISSUES" if blocking else "clean (warnings are cosmetic)")
    return 1 if blocking else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
