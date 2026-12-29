# Guard-Necessity Obstruction for Synthesis-Only Routes, Exact Scope-Promotion Countermodels, and a Next-Wave Opening-Ledger Audit

**Scope.** This note is a finite derivation-logic obstruction, exact rational countermodel suite, and snapshot audit of a proposed next-wave opening ledger. It proves no theorem about actual four-dimensional SU(2) lattice Wilson theory: every actual-Wilson global target (existence/UV-OS, uniqueness, continuum mass gap, Clay problem, global H1/H2/BP_loc) remains **OPEN**. All labels below use the standard scale `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`.

## 1. Guard-Necessity Obstruction Theorem (`PROVED`, finite derivation logic)

Represent a claim record by flags `(ω, w, κ)`:
- `ω = 1` iff the claim asserts an unconditional actual-Wilson global statement or row;
- `w = 1` iff it is accompanied by a direct actual-Wilson proof or counterexample witness (Wilson-specific, no OPEN hypothesis, uniform quantifiers);
- `κ = true` iff a conditional/scope tag is retained from an OPEN premise.

Synthesis-only leaves (finite algebra, model class, testbed, leading-order, adjacent-dimension, external source, audit, summary) have `ω = 0, w = 0`. Six soundness guards delimit a synthesis calculus:
- **gA (scope):** a rule all of whose premises have `ω = 0` has a head with `ω = 0`;
- **gB (slice/uniformity):** fixed-slice or fixed-parameter bounds never promote to moving-box/principal-box bounds without a moving-box premise;
- **gC (quantifier order):** `∀N ∃C_N` premises never promote to an `∃C ∀N` head;
- **gD (discharge):** a conclusion inherits the meet of premise labels; an OPEN premise forces a conditional tag;
- **gE (aggregation):** a table row's label is the meet over its source rows and its own scope; majority/count voting over foreign-scope rows is forbidden;
- **gF (source/kernel):** source-level claims or kernel-checked claims with imported axioms/`sorry`/unverified pins never count as kernel-proved theorems.

**Theorem.** With all six guards enforced, a derivation whose leaves are synthesis-only has no unconditionally actual-Wilson conclusion. Equivalently, any synthesis-only route claiming an actual-Wilson global row must violate at least one of `gA..gF`.

**Proof.** Give a claim credit `1` iff `(ω, w) = (1, 1)` and `0` otherwise. By `gA`, no rule with all premises `ω = 0` produces a head with `ω = 1`; hence any `ω = 1` conclusion has an `ω = 1` premise. Following the finite derivation to a leaf yields either a direct witness leaf (credit `1`) or an OPEN leaf, in which case `gD` propagates the conditional tag to the root. The credit is non-increasing along every guarded rule, with the direct witness as its only source. ∎

The theorem is sharp: dropping any one guard admits an exact finite countermodel below. A finite testbed exhausts the 3-bit state space `(ω, w, κ)` under all 8 subsets of the three guarded rule schemas up to depth 6; the synthesis-only seed closes to `{ (0,0,false) }` in every subset, while the unguarded `gA`-free rule reaches `(1,0,false)` in one step.

## 2. Exact countermodel for each dropped guard (all checks `PROVED` by exact rational arithmetic)

| Dropped guard | Countermodel |
|---|---|
| `gA` scope | Zero-coupling BP_loc: `(1+1/n)^2 − (1+2/n) = 1/n^2 > 0` for all integers `n = 2..50`; at `n = 2`, the wrong formula gives `9/4` and the correct anchor count `n^3(n+2) = 32` gives `2`, difference `1/4`. Adjacent-dimension prefactor: 2D vs 4D hypercubic torus has plaquette/link ratio `1/2` vs `3/2` for every `L = 2..6`; a 2D Z2 defect ratio `273/257 = 1 + 16/257 > 1` is recorded. |
| `gB` slice → uniform | On a two-level system take `D = diag(1, 1/2)` and admissible `K_* = diag(10, 1/10)` inside the two-sided class `[mI, MI]` with `m = 1/10, M = 10`. The trace ratio at power `T` is `1 + r^T` with `r = 1/200`. Since `201/200 > e^c > 40001/40000` at `c = 1/8192`, we have `X_1 > c` while `X_2 < c` and `X_3 < c`. The class-optimal `T = 2` ratio equals `1 + 1/40000`. Thus a fixed-slice ceiling cannot promote to `T ≥ 2` or moving-box class bounds. |
| `gC` quantifier order | For `a_N = 1/N`, every `c = 1/k` has witness `N = k+1` with `a_N < c`, yet no positive uniform lower bound exists: the sequence is strictly decreasing on `N = 1..5000` with minimum `1/5000` and infimum `0`. |
| `gD` conditional discharge | For `H ⇒ G`, exactly three of four valuations satisfy the implication, and `(H,G) = (0,0)` among them falsifies `G`; `H` itself is false in two of the three models. A finite-order step model has `b_0 = 17/72`, `b_1 = 3624365/3258288`, `b_2 = 1362750495/305166356` with `b_0 < b_1 < b_2` and gaps `0.876241 > 7/8`, `3.353246 > 3`. |
| `gE` row aggregation | The predicate `A(n): n ≤ 2` on `{1,2,3}` has `A(1) = A(2) = true` (two `PROVED` premises) but `∀n A(n)` is false at `n = 3`. A label table `[PROVED, PROVED, OPEN]` has majority `PROVED` while the all-premise meet is `OPEN`. |
| `gF` source vs kernel | The synthetic source `import Mathlib; axiom cheat : False; theorem main : False := by exact cheat` passes a naive "contains a theorem" check but fails a kernel gate that rejects axioms and non-`Init` imports; a clean `theorem t : 1 + 1 = 2 := rfl` passes. |

Additional exact checks: `c = 1/8192 = 1.220703125e-4`; a 48-term rational Taylor bracket encloses `e^c` with `lo = hi = 1.000122077763383688` (width below `1e-24`); `δ = e^c − 1 = 1.220777633837710763e-4`; a fixed-slice ceiling `X(1) > 0.699862173314` satisfies `5733.27c < X(1) < 5733.28c` (`X(1)/c = 5733.270924`); inherited class-extremum constants satisfy `A_2 = 1.713115041e-5 = 0.140330δ < δ` and `A_3 ≤ 6.526223088e-9 < δ`; two currency versions of a series coefficient differ exactly by `56187600/547930452787200 = +1.025451e-7` and the associated integer `K` values differ by `500,224`.

## 3. Snapshot screen of the live wave corpus (`PROVED` for the timestamped snapshot)

At a recorded snapshot (2026-12-24T09:28:51Z), the 24 live campaign ledgers contained 192 ledger item rows (24 × 8; all ids present): 147 `OPEN`, 22 `OPEN` with notes, 8 in progress, 4 accepted lane deliverables on non-Wilson-support items, and 11 free-text update cells. A line-based detector for claims that a global actual-Wilson row is closed, solved, proved or established fired **zero** times; three synthetic overclaims fired the detector and two scope-locked controls stayed silent. All 117 landed wave reports carried an integrator card, and no report triggered the strict promotion detector. The wave's live policy sentence declares 72 actual-Wilson row slots (24 campaigns × 3), but the 24 ledgers enumerate zero explicit G-row records; the next-wave ledger supplies explicit rows for its 24 campaigns.

## 4. Audit of the proposed next-wave opening ledger

The proposed 24-campaign next-wave ledger (each campaign: one atom, one `G53` row, label `OPEN`, scope, target, seed, first action, kill test, consumer, `row_kind`) satisfies a pure-stdlib structural and falsifiability validator:

- 24 sequential ids and 24 sequential `G53` rows, all `OPEN`; 24 unique single-token atoms; all required fields nonempty;
- kill tests 147-656 characters, each containing at least one decidable cue and one kill/falsifiability cue; zero synthesis-only campaigns;
- `row_kind` classifies 17 rows as actual-Wilson leaves and 7 as non-leaf scoped rows (all-G lift, bridge-lemma firewall, proof-chain structural, kinematic exact algebra, external kernel replay, scope audit, adjacent-dimension transfer); the `no_go` section cites the synthesis fixed-point obstruction;
- 12 corruption controls (duplicate atom, two-atom field, empty/short kill test, synthesis-only campaign, missing scope, `PROVED` label or status on an OPEN row, duplicate row id, missing campaign, dropped first rule, invalid atom token) all produce the expected validator errors.

Six improvement items are recorded with the ledger owner (details and recommended fixes in the internal report):

1. **High:** one campaign (`COUNTEREXAMPLE_SWEEP`) is a multi-lemma sweep naming four already-refuted items, violating the one-atom rule; its kill test is a certification predicate rather than one atom-refutation event. Recommend removing it from the 24-campaign opening or replacing it with one genuine open atom.
2. **Medium:** eight campaigns bundle at least two named load-bearing targets in one campaign (moving/principal-box objects and tuned-box floor; seam/mixed-k tail plus uniform-in-polymer-bound and crossover; series-currency reconciliation, remaining amplitude sector and resummation; step invariance plus analytic UV estimate; the sweep; two Clay bundles; audit sweep plus loop-moment question; 3D cohort replay, 3D-only step and 4D translation). Recommend splitting or declaring a single conjunction atom and one kill predicate.
3. **Resolved, residual wording:** `row_kind` now distinguishes non-leaf rows, but the per-campaign field `actual_wilson_status` still reads `OPEN` on the seven non-leaf rows. Recommend renaming it `row_status` so merged counts never report 24 actual-Wilson rows.
4. **Low-medium:** one seed attribution cites two campaign ledgers whose named targets are tuned-box, not diagonal-H2/Schur; relabel as route-adjacent context.
5. **Medium:** the earlier frontier atom for local RP/PSTS tuned-box implication/separator has zero next-wave campaign coverage; record an explicit drop rationale or fold one kill line into the moving-box campaign.
6. **Medium:** six kill tests mix atom-refutation with card-hygiene, fallback, already-known-refutation or formatting clauses; split into `kill_when`, `close_when` and `hygiene_when` fields.

## 5. Reproduction

All checks are pure Python 3 standard-library, deterministic, read-only and network-free: exact `fractions.Fraction` arithmetic with rational Taylor enclosures for `e^c`, exhaustive 3-bit guarded-calculus closure over 8 rule subsets, snapshot corpus screen with corruption controls, and validator corruption controls. The run reports `PASS=70 FAIL=0`. Exact constants, file digests, and line-level evidence are recorded in the check log. Limits: snapshot inputs are live and hash-bound; the report screen is a line-based detector with manual triage; the guarded calculus is a finite abstraction of inference soundness and formalizes no source theorem; no actual-Wilson theorem is claimed or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
