# Repository architecture

This repository is a read-only research showcase for work on the Yang-Mills existence and
mass gap problem. It records reductions, conditional theorems, counterexamples, no-go
results, audits, corrections, and Lean 4 formalizations. No solution is claimed.

For the mathematical decomposition, see [Attack map](ATTACK_MAP.md). For labels and
precedence, see [Evidence policy](EVIDENCE_POLICY.md). For a role-based route through the
archive, see [Reading paths](READING_PATHS.md).

## Top-level layout

| Path | Role |
| --- | --- |
| [`README.md`](../README.md) | Purpose, status, attack diagram, scale, and navigation |
| [`STATUS.md`](../STATUS.md) | Snapshot of open fronts and verified results |
| [`RESULTS.md`](../RESULTS.md) | Summary of verified results, obstructions, and Lean scope |
| [`OPEN_PROBLEMS.md`](../OPEN_PROBLEMS.md) | Minimal open statements that still block a solution |
| [`ERRATA.md`](../ERRATA.md) | Corrected constants and withdrawn claims |
| [`LICENSE`](../LICENSE) | MITNC-1.0 license terms |
| [`CITATION.cff`](../CITATION.cff) | Citation metadata |
| [`CHANGELOG.md`](../CHANGELOG.md) | Version history of the showcase documentation |
| [`docs/`](README.md) | Attack map, architecture, reading paths, evidence policy, formalization, glossary |
| [`research/`](../research/INDEX.md) | Curated reports and `INDEX.md` |
| [`reviews/`](../reviews/CONSOLIDATED_REVIEW.md) | Consolidated review note |
| [`ledger/`](../ledger/README.md) | Claim ledger and source manifest |
| [`lean/`](../lean/README.md) | Lean 4 modules and pinned build metadata |
| [`scripts/`](../scripts/check_docs.py) | Offline documentation link and anchor checker |
| [`.github/`](../.github/workflows/docs.yml) | Documentation workflow and ownership metadata |
| [`GOVERNANCE.md`](../GOVERNANCE.md) | Ownership, review, and release rules |
| [`CONTRIBUTING.md`](../CONTRIBUTING.md) | Read-only archive policy and correction model |
| [`SECURITY.md`](../SECURITY.md) | Security scope and private reporting |
| [`SUPPORT.md`](../SUPPORT.md) | Support boundaries |
| [`CODE_OF_CONDUCT.md`](../CODE_OF_CONDUCT.md) | Standards for project spaces and attribution |

## Evidence flow

1. [`ledger/CLAIMS.md`](../ledger/CLAIMS.md) and
   [`ledger/MANIFEST-sources.md`](../ledger/MANIFEST-sources.md) record external claims and
   their provenance. Raw source files are not redistributed.
2. [`research/`](../research/INDEX.md) contains working reports with definitions,
   hypotheses, proofs, counterexamples, numerical checks, and audits.
   [`research/INDEX.md`](../research/INDEX.md) lists the curated set by theme.
3. [`STATUS.md`](../STATUS.md), [`RESULTS.md`](../RESULTS.md),
   [`OPEN_PROBLEMS.md`](../OPEN_PROBLEMS.md), and [`ERRATA.md`](../ERRATA.md) consolidate the
   map. When an older report conflicts with `ERRATA.md` or a later audit, the correction
   takes precedence.
4. [`lean/`](../lean/README.md) holds machine-checked deterministic cores. Proved
   declarations use only the standard Lean axioms; analytic hypotheses are stated explicitly.
5. [`reviews/CONSOLIDATED_REVIEW.md`](../reviews/CONSOLIDATED_REVIEW.md) records the scope
   of consolidated verification and which items remain conditional or open.

## Documentation map

```mermaid
flowchart TD
    R["README"] --> S["STATUS"]
    R --> A["ATTACK_MAP"]
    R --> P["READING_PATHS"]
    R --> D["docs hub"]
    D --> AR["ARCHITECTURE"]
    D --> A
    D --> P
    D --> EP["EVIDENCE_POLICY"]
    D --> F["FORMALIZATION"]
    D --> G["GLOSSARY"]
    R --> RES["RESULTS"]
    R --> O["OPEN_PROBLEMS"]
    R --> ER["ERRATA"]
    R --> IDX["research INDEX"]
    IDX --> REP["research reports"]
    REP --> LEAN["lean workspace"]
    REP --> LED["ledger"]
    REP --> REV["consolidated review"]
    ER -. precedence .-> REP
    ER -. precedence .-> RES
    classDef nav fill:#eef2ff,stroke:#3730a3,color:#111827;
    classDef record fill:#f8fafc,stroke:#475569,color:#111827;
    classDef audit fill:#fff7ed,stroke:#c2410c,color:#111827;
    class R,P,D,A,AR,EP,F,G nav;
    class S,RES,O,IDX,REP,LEAN,LED,REV record;
    class ER audit;
```

## Reading order

Start with [`README.md`](../README.md), [`STATUS.md`](../STATUS.md), and
[`OPEN_PROBLEMS.md`](../OPEN_PROBLEMS.md), then [`RESULTS.md`](../RESULTS.md) and
[`ERRATA.md`](../ERRATA.md). Use [`research/INDEX.md`](../research/INDEX.md) to locate a
report for a specific route or obstruction, and [`docs/EVIDENCE_POLICY.md`](EVIDENCE_POLICY.md)
before citing any label. The extended routes are in
[`docs/READING_PATHS.md`](READING_PATHS.md).

## Documentation checks

[`scripts/check_docs.py`](../scripts/check_docs.py) runs offline with the Python standard
library. It checks:

- required root policy and metadata files;
- relative Markdown links and local file targets;
- heading anchors in Markdown files;
- the presence of labeled evidence terms in the main summary records.

The workflow in [`.github/workflows/docs.yml`](../.github/workflows/docs.yml) runs the same
check on pushes and pull requests. It uses read-only repository permissions and no external
services.

## Design constraints

- Static text, Lean source, and one standard-library documentation checker only.
- Relative links only; no external assets are required to read the archive.
- Mermaid diagrams render directly on GitHub from Markdown source.
- Every claim is labeled with its hypotheses and evidence level; see
  [`docs/EVIDENCE_POLICY.md`](EVIDENCE_POLICY.md).
- No build cache, raw download, personal path, or unpublished scratch file belongs in the
  repository.

## See also

- [Documentation hub](README.md)
- [Attack map](ATTACK_MAP.md)
- [Evidence policy](EVIDENCE_POLICY.md)
- [Formalization guide](FORMALIZATION.md)
- [Research index](../research/INDEX.md)
- [Governance](../GOVERNANCE.md)
