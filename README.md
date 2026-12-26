# Yang-Mills Swarm Assault

[![Status: OPEN](https://img.shields.io/badge/status-OPEN-red.svg)](#status)
[![License: MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-red.svg)](LICENSE)
[![Evidence: labeled](https://img.shields.io/badge/evidence-labeled-2f6feb.svg)](docs/EVIDENCE_POLICY.md)
[![Research reports: 1845](https://img.shields.io/badge/research%20reports-1845-2f6feb.svg)](research/INDEX.md)
[![Lean 4: 198 source files](https://img.shields.io/badge/Lean%204-198%20source%20files-6f42c1.svg)](lean/README.md)

A structured, evidence-first research attack on the Clay Millennium Problem:
**Yang-Mills Existence and Mass Gap** in four-dimensional pure Yang-Mills theory.

The goal is to solve the whole Clay problem: establish existence of a non-trivial
four-dimensional quantum Yang-Mills theory for every compact simple gauge group and prove
a positive mass gap. The archive follows that goal down to the level of individual
reductions, exact constants, obstructions, source claims, and formalized cores. Every step
is linked into one navigable research graph so the current frontier is explicit and the
next proof step can be attacked directly.

> [!IMPORTANT]
> **Status: OPEN.** The Yang-Mills existence and mass gap problem is unsolved. This archive
> records partial progress: reductions, conditional theorems, obstructions, audits, and
> formalized deterministic cores.

## Why this repository exists

A serious attack on a Millennium Problem is not one argument. It is a stack of precise
reductions, exact equivalences, counterexamples, audited source claims, computations, and a
small number of decisive estimates. Each layer changes what the next layer can assume.
Without a strict record, the structure of the attack disappears into scattered notes.

This archive keeps the full stack in one place. Reports carry explicit hypotheses and
evidence labels, external claims carry quotations and locators, deterministic cores carry
Lean source, and corrections carry precedence. The current attack surface is consolidated
in [`STATUS.md`](STATUS.md), [`RESULTS.md`](RESULTS.md), and
[`OPEN_PROBLEMS.md`](OPEN_PROBLEMS.md).

## How the attack is organized

The problem splits into an existence chain and a mass-gap side with two independent
analytic targets. The diagram shows the top-level structure. The detailed map, including
closed routes and the exact missing inputs, is in [`docs/ATTACK_MAP.md`](docs/ATTACK_MAP.md).

```mermaid
flowchart LR
    P["Clay problem<br/>4D Yang-Mills existence + mass gap"] --> E["Existence side<br/>L10, RG, UV and OS reconstruction"]
    P --> M["Mass-gap side"]
    M --> S["Principal-box spectral target<br/>FVC, pinned trace, fixed-box gap"]
    M --> B["Block-averaging target<br/>H2, BL, X_avg, SDPI"]
    E --> OE["Open inputs<br/>O4c/LOC2, c2, (I1)/(I2)"]
    S --> OS["Open inputs<br/>uniform Wilson trace bound or continuum limit"]
    B --> OB["Open inputs<br/>Wilson bounds and intermediate laws"]
    OE --> G["Complete existence and mass-gap proof"]
    OS --> G
    OB --> G
    classDef target fill:#fff7ed,stroke:#c2410c,color:#111827;
    classDef open fill:#eef2ff,stroke:#3730a3,color:#111827;
    classDef goal fill:#ecfdf5,stroke:#047857,color:#111827;
    class P,S,B target;
    class E,OE,OS,OB open;
    class G goal;
```

Around those open targets, the archive records exact operator identities, reflection-positive
and Gaussian testbeds, compact-group obstructions, character and series computations, and
Lean-checked deterministic steps. The result is a precise boundary between proved algebra,
sharp counterexamples, and the Wilson-specific inputs that remain open.

## Evidence architecture

The archive is built as a linked evidence graph. Claims in reports point to sources,
audits point to corrections, Lean modules point to their informal statements, and summary
records point back to every layer.

```mermaid
flowchart LR
    S["Primary sources<br/>papers, preprints, official statements"] --> L["Claim ledger<br/>51 claims, quotations, locators, hashes"]
    L --> R["Research reports<br/>1845 reports, proofs, counterexamples, computations"]
    R --> A["Audits and consolidated review"]
    R --> F["Lean 4 workspace<br/>198 source files, 84 module groups"]
    A --> X["Errata and precedence"]
    X --> R
    F --> V["Axiom and fidelity audits"]
    V --> M["Status, Results, Open problems"]
    A --> M
    R --> M
    classDef source fill:#f8fafc,stroke:#475569,color:#111827;
    classDef record fill:#eef2ff,stroke:#3730a3,color:#111827;
    classDef audit fill:#fff7ed,stroke:#c2410c,color:#111827;
    class S,L,R,F source;
    class A,X,V record;
    class M audit;
```

The full mathematical map is in [`docs/ATTACK_MAP.md`](docs/ATTACK_MAP.md), the file layout is
in [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md), and the reading routes are in
[`docs/READING_PATHS.md`](docs/READING_PATHS.md).

## Scale of the archive

| Entry point | Exact scope | Count |
| --- | --- | --- |
| [Research index](research/INDEX.md) | Curated working reports: 1006 on trace criteria and principal boxes, 596 on block averaging and operator obstructions, 243 on existence, renormalization, and series | 1845 reports |
| [Open problems](OPEN_PROBLEMS.md) | Numbered missing inputs and separation targets | 20 items in 4 groups |
| [Claim ledger](ledger/CLAIMS.md) | Primary-source claims with status, quotations, locators, and recorded discrepancies | 51 claims |
| [Lean workspace](lean/README.md) | Lean 4 source files for deterministic cores and interfaces | 198 files across 84 module groups |
| [Errata](ERRATA.md) | Corrected constants, withdrawn claims, and precedence rules | Living record |
| [Consolidated review](reviews/CONSOLIDATED_REVIEW.md) | Scope verdicts on accepted reductions, testbeds, and open inputs | Living record |
| [Documentation graph](scripts/check_docs.py) | Markdown files with offline-verified relative links and anchors | 1871 documents, 1,300+ links |

## Start here

| Reader | Reading path |
| --- | --- |
| New visitor | [Status](STATUS.md) -> [Attack map](docs/ATTACK_MAP.md) -> [Results](RESULTS.md) |
| Mathematician | [Open problems](OPEN_PROBLEMS.md) -> [Evidence policy](docs/EVIDENCE_POLICY.md) -> [Research index](research/INDEX.md) |
| Formalization reviewer | [Formalization guide](docs/FORMALIZATION.md) -> [Lean workspace](lean/README.md) -> [Lean fidelity audit](research/LEAN_FIDELITY_AUDIT.md) |
| Referee or auditor | [Consolidated review](reviews/CONSOLIDATED_REVIEW.md) -> [Claim ledger](ledger/README.md) -> [Errata](ERRATA.md) |

The longer route guide is [`docs/READING_PATHS.md`](docs/READING_PATHS.md). The glossary in
[`docs/GLOSSARY.md`](docs/GLOSSARY.md) defines the main objects and notation.

## Selected results

- **Universal mixed-aspect comparison.** For every positive-transfer reflection-positive
  system, a small principal-box trace implies a Smith defect bound at twice the side length.
  The sharp threshold is `x_crit = 2.711571818e-3`; the aspect ratio `C = 1` fails by an
  explicit counterexample. See [`research/MAC_REFEREE.md`](research/MAC_REFEREE.md).
- **Exact Smith-Wilson identity.** The Smith defect equals a Wilson defect at a rescaled
  coupling, `D_N(h;S) = D_W(beta_N(h) / D^2; n)`. See
  [`research/SMITH_AUDIT.md`](research/SMITH_AUDIT.md) and
  [`research/THRESHOLDS.md`](research/THRESHOLDS.md).
- **Finite-volume criteria and thresholds.** Trace, twist, flux, and zero-flux criteria are
  linked by proved identities. The corrected generic flux-gap bound is
  `l_0 * Delta_flux >= log(m_f / q_i)`; the earlier factor-7 bound is withdrawn in
  [`ERRATA.md`](ERRATA.md).
- **Block-averaging algebra and obstructions.** Exact Schur and SDPI reductions, the
  averaged split theorem, and sharp Gaussian testbeds are proved. Straight-path massless
  free Maxwell has `C_A^min ~ L^2` and `C_B^infinity > 1`, while compact U(1) fails the
  diagonal block inequality. See [`research/XAVG_RP.md`](research/XAVG_RP.md),
  [`research/SDPI_GRAM_CLOSE.md`](research/SDPI_GRAM_CLOSE.md), and
  [`research/NOGO_THEOREM.md`](research/NOGO_THEOREM.md).
- **Principal-box spectral reduction.** Finite-volume transfer traces have the exact form
  `X(s) = log(1 + sum_j exp(-s E_j))`, and the threshold `X <= 1/8192` is equivalent to a
  uniform gap-density-trace condition. The finite-N reconstruction is proved; the actual
  Wilson bound is open. See [`research/PRINCIPAL_BOX_ATTACK.md`](research/PRINCIPAL_BOX_ATTACK.md)
  and [`research/TRACE_POSITIVITY.md`](research/TRACE_POSITIVITY.md).
- **Existence-side audit.** The Smith one-loop chain is organized into named printed
  inputs and explicit remainder obligations. Literal L10, `O4c/LOC2`, the two-loop
  coefficient, and UV reconstruction steps remain open. See
  [`research/SMITH_SECTIONS7_11.md`](research/SMITH_SECTIONS7_11.md),
  [`research/L10_LITERAL.md`](research/L10_LITERAL.md), and
  [`research/UV_OS_RECONSTRUCTION.md`](research/UV_OS_RECONSTRUCTION.md).
- **Lean 4 cores.** Transfer spectra, mixed-aspect comparison, finite-volume trace criteria,
  tuning bridges, and conditional block inequalities are formalized with standard axioms
  only. Analytic hypotheses are isolated in Lean statements. See
  [`docs/FORMALIZATION.md`](docs/FORMALIZATION.md).

## Documentation

- [Attack map](docs/ATTACK_MAP.md): the problem split, open targets, and closed routes.
- [Repository architecture](docs/ARCHITECTURE.md): layout, evidence flow, and precedence.
- [Reading paths](docs/READING_PATHS.md): role-based routes through the archive.
- [Evidence policy](docs/EVIDENCE_POLICY.md): labels, hypotheses, and precedence rules.
- [Formalization guide](docs/FORMALIZATION.md): Lean scope, axioms, and module map.
- [Glossary](docs/GLOSSARY.md): mathematical terms and notation.
- [Acknowledgments](docs/ACKNOWLEDGMENTS.md): external projects and works credited for context and attribution.
- [Research index](research/INDEX.md): curated reports by theme.
- [Results](RESULTS.md): verified reductions, obstructions, and exact constants.
- [Open problems](OPEN_PROBLEMS.md): the minimal statements that still block a solution.
- [Errata](ERRATA.md): corrections and withdrawn claims that take precedence.
- [Claim ledger](ledger/README.md): primary-source claims and provenance manifest.
- [Consolidated review](reviews/CONSOLIDATED_REVIEW.md): scope verdicts and accepted items.
- [Citation metadata](CITATION.cff): how to cite this archive.
- [Security policy](SECURITY.md): scope and private reporting for sensitive findings.
- [Contributing](CONTRIBUTING.md): read-only archive policy and correction model.
- [Support](SUPPORT.md): what support is and is not offered.
- [Governance](GOVERNANCE.md): ownership, review, and release rules.
- [Code of Conduct](CODE_OF_CONDUCT.md): standards for project spaces and attribution.

## Repository map

| Path | Contents |
| --- | --- |
| [`README.md`](README.md) | Purpose, attack diagram, scale, and navigation |
| [`STATUS.md`](STATUS.md) | Current snapshot of verified results and missing inputs |
| [`RESULTS.md`](RESULTS.md) | Verified theorems, obstructions, and formalization summary |
| [`OPEN_PROBLEMS.md`](OPEN_PROBLEMS.md) | Numbered open estimates and separation targets |
| [`ERRATA.md`](ERRATA.md) | Corrections, withdrawn constants, and precedence rules |
| [`docs/`](docs/README.md) | Attack map, architecture, reading paths, evidence policy, formalization, glossary |
| [`research/`](research/INDEX.md) | Curated reports, counterexamples, audits, and computations |
| [`reviews/`](reviews/CONSOLIDATED_REVIEW.md) | Consolidated verification and scope review |
| [`ledger/`](ledger/README.md) | Primary-source claim ledger and source manifest |
| [`lean/`](lean/README.md) | Lean 4 source modules and pinned build metadata |
| [`scripts/`](scripts/check_docs.py) | Offline documentation link and anchor check |
| [`.github/`](.github/workflows/docs.yml) | Documentation workflow and ownership metadata |

## Verification

The repository is static text, Lean source, and one standard-library documentation check.
Run the offline link and anchor check from the repository root:

```sh
python3 scripts/check_docs.py
```

The check scans every Markdown file for relative links, heading anchors, required policy
files, and the evidence-label vocabulary. It makes no network requests. The GitHub Actions
workflow in [`.github/workflows/docs.yml`](.github/workflows/docs.yml) runs the same command
on every push and pull request.

For Lean modules, see [`docs/FORMALIZATION.md`](docs/FORMALIZATION.md). Proved declarations
use only `[propext, Classical.choice, Quot.sound]`; analytic hypotheses are stated
explicitly. The `.lake/` build cache is excluded from version control.

## Scope and guardrails

- It is a read-only showcase. External pull requests and issues are not part of the workflow;
  see [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`GOVERNANCE.md`](GOVERNANCE.md).
- Every mathematical claim carries an evidence label from
  [`docs/EVIDENCE_POLICY.md`](docs/EVIDENCE_POLICY.md). Numerical and finite-lattice
  computations are evidence only. They are never presented as continuum proofs.
- The archive excludes working directories, raw downloads, build caches, logs, binaries, and
  unpublished source data.
- Corrections take precedence through [`ERRATA.md`](ERRATA.md). Reports in `research/` are
  working documents with explicit hypotheses, not all refereed publications.

## Citation and license

Citation metadata is in [`CITATION.cff`](CITATION.cff). Cite the archive with its title,
author, version, and release date, or cite a specific report and commit.

The archive is source-available under the **MIT + NO CLAUDE License (MITNC-1.0)**. See
[`LICENSE`](LICENSE) for the full terms. MITNC-1.0 applies MIT-style permissions to everyone
except Anthropic, PBC and its affiliates, personnel acting for it, and its automated systems.
It is not OSI open source because it restricts rights for a specific organization.
