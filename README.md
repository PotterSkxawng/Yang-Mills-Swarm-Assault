# Yang-Mills Swarm Assault

[![Status: OPEN](https://img.shields.io/badge/status-OPEN-red.svg)](#status)
[![License: MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-red.svg)](LICENSE)

A public, read-only research showcase on the Clay Millennium Problem:
**Yang-Mills Existence and Mass Gap** for four-dimensional pure Yang-Mills theory.

This is a showcase archive. No solution is claimed.

## Status

**OPEN. No proof of the Yang-Mills mass gap is claimed.**

The repository collects reductions, conditional theorems, counterexamples, no-go results,
audits, errata, and Lean 4 formalizations produced during a large-scale research campaign. The
material is organized to show what is proved, what is conditional, what is false, and what
remains missing.

The central bottleneck is the weak-coupling behavior of the actual four-dimensional Wilson
measure. Two closely studied routes remain open:

- **The mass-gap estimate.** For the actual Wilson theory, finite-volume spectral and
  confinement criteria, Smith's defect bound, and pinned-box trace conditions are linked by
  proved identities. What remains missing is a genuine uniform finite-volume gap and
  thermal/flux control in the crossover regime.
- **Block-averaging inequalities.** The block-bracket route needs a uniform two-block
  Dirichlet-form inequality with summable loss on every intermediate block law. The operator
  algebra, exact Gaussian testbeds, and several necessary conditions are proved; the required
  uniform bounds for Wilson and for non-Wilson intermediate laws are open.

The existence side is mapped as well. Audited renormalization-group inputs, conditional
one-loop chains, volume barriers, and exact identities are included, while the full existence
proof, uniform remainder control, reconstruction steps, and large-field bounds remain
incomplete.

## Why this repository exists

A long mathematical attack produces many conditional steps, negative results, constants, and
corrections. Without a strict record, those results become noise. This showcase keeps a
curated record of:

- proved reductions and conditional theorems for the actual 4D Wilson measure;
- sharp counterexamples and no-go results, so dead routes stay visible;
- corrected constants and withdrawn claims;
- Lean 4 modules with explicit analytic inputs;
- the exact open lemmas that still block a solution.

The repository is not a Clay submission. A valid solution requires a complete, human-verifiable,
refereed proof of both existence and a positive mass gap for all compact simple gauge groups.

## Repository layout

| Path | Contents |
| --- | --- |
| `README.md` | Purpose, status, and overview |
| `STATUS.md` | Current mathematical status and verified results |
| `OPEN_PROBLEMS.md` | Minimal open lemmas and attack surface |
| `RESULTS.md` | Summary of verified results and no-go theorems |
| `ERRATA.md` | Corrected constants and withdrawn claims |
| `LICENSE` | MITNC-1.0 license terms |
| `CITATION.cff` | Citation metadata |
| `docs/` | Architecture, evidence policy, glossary, and documentation index |
| `research/` | Selected proofs, audits, counterexamples, and no-go notes (indexed in `research/INDEX.md`) |
| `reviews/` | Consolidated review and verification notes |
| `ledger/` | Claim ledger and source manifest |
| `lean/` | Lean 4 source modules and build metadata |
| `governance/` | Read-only archive notice |

## Selected results

- **Universal MAC(2).** For every positive-transfer reflection-positive system, a small
  `X_{(2S)^3}(S)` implies `D(2S) ≤ Φ(x)` with sharp threshold `x_crit = 2.71157e-3`. The
  aspect ratio `C = 1` fails by an explicit counterexample.
- **Exact Smith-Wilson identity.** `D_N(h;S) = D_W(β_N(h)/D²; n)` with bulk constants
  cancelling. Smith's defect bound reduces to a pinned-box trace condition plus trajectory
  data.
- **Finite-volume trace and confinement criteria.** Exact two-time trace identities, sharp
  thresholds, twist-moment identities, and corrected flux-gap bounds. The factor-7 flux-gap
  bound is withdrawn.
- **Gauge-invariant Gaussian obstruction.** Straight-path massless 4D free Maxwell has
  `C_A^min ~ L²` and `C_B^∞ > 1`, so the straight-path first-chaos route is not volume-uniform.
  The cube-average map is a different object.
- **No-go results.** Compact U(1) failure of diagonal block inequalities; parity 2-cocycle
  obstruction; pure-link gauge separation between block inequalities and finite-volume defect
  bounds; reflection-positivity and density-ratio obstructions; a finite-support Borel branch at
  `t = 2`; principal-box toron obstruction; finite-jet non-identifiability for exact shooting.
- **Lean 4 modules.** Machine-checked deterministic cores for transfer spectra, MAC(2),
  finite-volume trace criteria, tuning bridges, and conditional block inequalities. Proved
  declarations use only the standard Lean axioms; analytic inputs are stated explicitly.

## Reading order

Start with `STATUS.md`, then `OPEN_PROBLEMS.md`, then `RESULTS.md`. Read `ERRATA.md` before
citing an older report. `docs/EVIDENCE_POLICY.md` defines the evidence labels, and
`research/INDEX.md` indexes the curated reports. Reports in `research/` are working documents
with explicit labels and named hypotheses; they are not all refereed publications.

## Scope

- This repository does not claim to solve the Clay problem.
- It is not an open-collaboration venue. External pull requests and issues are not part of the
  workflow. See `governance/README.md` for the read-only archive notice.
- It excludes working directories, raw downloads, model logs, build caches, and unpublished
  source data.
- Numerical data and finite-lattice calculations are evidence only. They are never presented as
  proofs of continuum Yang-Mills.

## License

This repository is source-available under the **MIT + NO CLAUDE License (MITNC-1.0)**.
See `LICENSE` for the full terms. MITNC-1.0 applies MIT-style permissions to everyone except
Anthropic, PBC and its affiliates, personnel acting for it, and its automated systems.
It is not OSI open source because it restricts rights for a specific organization.
