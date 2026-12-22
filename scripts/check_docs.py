#!/usr/bin/env python3
"""Offline documentation checker for the Yang-Mills Swarm Assault showcase.

Checks required policy files, relative Markdown links, and heading anchors.
No network requests are made.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parent.parent

REQUIRED_FILES = [
    "README.md",
    "STATUS.md",
    "RESULTS.md",
    "OPEN_PROBLEMS.md",
    "ERRATA.md",
    "LICENSE",
    "CITATION.cff",
    "CHANGELOG.md",
    "SECURITY.md",
    "CONTRIBUTING.md",
    "SUPPORT.md",
    "GOVERNANCE.md",
    "CODE_OF_CONDUCT.md",
    "docs/README.md",
    "docs/ATTACK_MAP.md",
    "docs/ARCHITECTURE.md",
    "docs/READING_PATHS.md",
    "docs/EVIDENCE_POLICY.md",
    "docs/FORMALIZATION.md",
    "docs/GLOSSARY.md",
    "research/INDEX.md",
    "ledger/README.md",
    "lean/README.md",
    "reviews/CONSOLIDATED_REVIEW.md",
    ".github/CODEOWNERS",
    ".github/workflows/docs.yml",
    "scripts/check_docs.py",
]

LINK_RE = re.compile(r"!?\[[^\]]*\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)")
HEADING_RE = re.compile(r"^(#{1,6})\s+(.*?)\s*#*\s*$")
FENCE_RE = re.compile(r"^\s*(```|~~~)")
SCHEME_RE = re.compile(r"^[A-Za-z][A-Za-z0-9+.-]*:")


def slugify(text: str) -> str:
    text = re.sub(r"<[^>]+>", "", text)
    text = text.strip().lower()
    out = []
    for ch in text:
        if ch.isalnum() or ch in ("-", "_", " "):
            out.append(ch)
    slug = "".join(out).replace(" ", "-")
    slug = re.sub(r"-+", "-", slug).strip("-")
    return slug


def without_inline_code(line: str) -> str:
    line = re.sub(r"`[^`]*`", "", line)
    return line


def parse_markdown(path: Path):
    """Return (links, anchors) for a Markdown file."""
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()
    anchors = {}
    links = []
    in_fence = False
    fence_marker = ""
    for number, line in enumerate(lines, 1):
        fence = FENCE_RE.match(line)
        if fence:
            marker = fence.group(1)
            if not in_fence:
                in_fence = True
                fence_marker = marker
            elif marker == fence_marker:
                in_fence = False
            continue
        if in_fence:
            continue
        heading = HEADING_RE.match(line)
        if heading:
            base = slugify(heading.group(2))
            count = anchors.get(base, 0)
            anchor = base if count == 0 else f"{base}-{count}"
            anchors[anchor] = number
            anchors[base] = anchors.get(base, number)
            anchors[base + f"-{count}"] = number
            # Record exact GFM duplicate suffix mapping.
            anchors.setdefault(base, number)
        for match in LINK_RE.finditer(without_inline_code(line)):
            target = match.group(1).strip()
            if target.startswith("<") and target.endswith(">"):
                target = target[1:-1]
            links.append((number, target))
    return links, anchors


def heading_anchors(path: Path):
    text = path.read_text(encoding="utf-8")
    anchors = set()
    counts = {}
    in_fence = False
    fence_marker = ""
    for line in text.splitlines():
        fence = FENCE_RE.match(line)
        if fence:
            marker = fence.group(1)
            if not in_fence:
                in_fence = True
                fence_marker = marker
            elif marker == fence_marker:
                in_fence = False
            continue
        if in_fence:
            continue
        heading = HEADING_RE.match(line)
        if not heading:
            continue
        base = slugify(heading.group(2))
        if base not in counts:
            counts[base] = 0
            anchors.add(base)
        else:
            counts[base] += 1
            anchors.add(f"{base}-{counts[base]}")
    return anchors


def main() -> int:
    findings = []
    for rel in REQUIRED_FILES:
        if not (ROOT / rel).is_file():
            findings.append(f"missing required file: {rel}")

    md_files = sorted(
        p for p in ROOT.rglob("*.md")
        if ".git" not in p.parts and ".lake" not in p.parts
    )
    anchor_cache = {}
    link_count = 0
    for path in md_files:
        rel = path.relative_to(ROOT).as_posix()
        links, _ = parse_markdown(path)
        for line_no, target in links:
            if not target or target.startswith("#") is False and SCHEME_RE.match(target):
                continue
            if target.startswith("//"):
                continue
            parts = urlsplit(target)
            if parts.scheme:
                continue
            raw_path = unquote(parts.path)
            fragment = unquote(parts.fragment)
            if raw_path:
                candidate = (path.parent / raw_path).resolve()
                try:
                    candidate.relative_to(ROOT.resolve())
                except ValueError:
                    findings.append(f"{rel}:{line_no}: link leaves repository: {target}")
                    continue
                if not candidate.exists():
                    findings.append(f"{rel}:{line_no}: missing link target: {target}")
                    continue
                link_count += 1
            else:
                candidate = path
            if fragment and candidate.is_file() and candidate.suffix.lower() == ".md":
                key = candidate.resolve()
                if key not in anchor_cache:
                    anchor_cache[key] = heading_anchors(key)
                if fragment not in anchor_cache[key]:
                    findings.append(f"{rel}:{line_no}: missing anchor #{fragment} in {candidate.relative_to(ROOT)}")
            elif raw_path:
                link_count += 1

    for required_term in ("PROVED", "PROVED-CONDITIONAL", "OPEN", "COUNTEREXAMPLE"):
        policy = (ROOT / "docs" / "EVIDENCE_POLICY.md").read_text(encoding="utf-8")
        if required_term not in policy:
            findings.append(f"docs/EVIDENCE_POLICY.md: missing label {required_term}")

    if findings:
        print(f"DOCS CHECK FAIL: {len(findings)} finding(s)")
        for item in findings:
            print(f"  {item}")
        return 1
    print(f"DOCS CHECK PASS: {len(md_files)} Markdown files, {link_count} relative links, {len(REQUIRED_FILES)} required files")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
