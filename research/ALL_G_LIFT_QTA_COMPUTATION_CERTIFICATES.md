# Finite central-extension pushforward testbed, exact rational-interval certificates, and a pinned compact-simple invariant table for the all-groups lift question

**Date:** 2026-12-25
**Scope:** exact finite-group enumeration, exact rational and rational-interval arithmetic, finite compact-simple Lie-group invariant tables, and a read-only audit of an inherited numerical table. **No actual 4-D Yang-Mills existence, mass-gap, Osterwalder-Schrader, or Clay theorem or counterexample is proved or refuted; the all-groups lift target and every actual-Wilson leaf remain OPEN, and the SU(2) Clay problem is unaffected.**

## Summary

We provide an independent deterministic computation suite supporting two ingredients of the all-groups lift question: (i) the exact central-quotient lattice pushforward used to reduce all compact simple gauge groups to simply connected covers, tested exhaustively on five finite central extensions (`Q8 -> V4`, `D4 -> V4`, `Z4 -> Z2`, `Z6 -> Z3`, `SL(2,3) -> A4`) for lattices with four and two edge links; and (ii) exact rational-interval certificates for the purity/ascent constant core (`1/4097 <= 2/8192 - 3/8192^2`, nine iterations of `f(x) = (e^{64x}-1)^2` from `x0 = 1/8192` with outward-rounded intervals, `v_i <= theta^{-1} u^{2^i}/64`, `log(63/32) in (0.677, 0.678)`), Smith/dyadic ceilings, and the eight-sector centre-twist bounds (`sqrt(8 e^{-1/548} - 7) in (0.992,0.993)`, two-sector `0.998175...` refuted by an exact witness). We also independently recompute a 46-row compact-simple invariant table (`SU(2..16)`, `SO(3)`, `SO(5..21)`, `Sp(1..8)`, `G2,F4,E6,E7,E8`), exact rank crossings for the raw curvature window at `e^{20}/2` (`SU(83875)`, `Sp(59308)`, `SO(118618)`), central-subgroup counts, sharp-quarter ratios, trivial-centre rows, exterior-route inequalities, and uniform-in-group gap bounds at fixed invariant ratio. The suite matches two inherited tables exactly after repairing an unquoted-comma CSV formatting defect in 17 `SO(N)` rows, recorded as a formatting erratum only. All results are finite/exact or conditional arithmetic; none promotes an actual-Wilson row. Labels used: `PROVED` (finite/exact arithmetic or finite enumeration), `ERRATUM` (formatting/description only), `OPEN` (actual-Wilson targets).

## 1. Finite central-extension pushforward testbed (`PROVED`, finite exact enumeration)

For a compact group `G`, a closed central subgroup `Z`, the quotient map `pi: G -> G/Z`, and a finite lattice complex with `E` edge links, the pushforward of the product Haar measure on `G^E` to `(G/Z)^E` is product Haar on the quotient; every Wilson weight built from a representation pulled back from `G/Z` is identical, normalized partition functions and Wilson-loop expectations agree, and unnormalized raw sums satisfy `Z_raw(G) = |Z|^E Z_raw(G/Z)`. At the finite combinatorial level this is the exact identity, for every quotient element `q`,

`#{(g1,...,gE) in G^E : pi(g1...gE) = q} = |Z|^E #{(h1,...,hE) in (G/Z)^E : h1...hE = q}`.

We built exact integer group tables (full associativity checked) and verified this identity for every quotient element and for `E = 4` and `E = 2`:

| Extension | `|G|` | `|Z|` | `|Q|` | quotient identification checked | `E=4` raw ratio | `E=2` raw ratio |
|---|---:|---:|---:|---|---|---|
| `Q8 -> V4` | 8 | 2 | 4 | quotient exponent 2 (`V4`) | `16` (`4096` vs `256`) | `4` (`64` vs `16`) |
| `D4 -> V4` | 8 | 2 | 4 | centre `{e,r^2}`, quotient exponent 2 | `16` (`4096` vs `256`) | `4` (`64` vs `16`) |
| `Z4 -> Z2` | 4 | 2 | 2 | cyclic quotient order 2 | `16` (`256` vs `16`) | `4` (`16` vs `4`) |
| `Z6 -> Z3` | 6 | 2 | 3 | cyclic quotient order 3 | `16` (`1296` vs `81`) | `4` (`36` vs `9`) |
| `SL(2,3) -> A4` | 24 | 2 | 12 | 24 unit Hurwitz quaternions; quotient order profile `{1:1, 2:3, 3:8}`, nonabelian | `16` (`331776` vs `20736`) | `4` (`576` vs `144`) |

- For `Q8`/`D4 -> V4`, the faithful two-dimensional diagonal representation of `V4` (values `2,0,0,-2`) has equal moments `k = 1..4` under the pushed-forward holonomy law and under `V4^4` (`[0,2,0,8]` exactly). For `Z6 -> Z3`, the `ReTr(omega^q)` character moments agree; for `SL(2,3) -> A4`, the regular-character moments agree.
- Unnormalized equality fails everywhere as required. Eight corruption controls are detected: non-central subgroups `{e,s} in D4`, `<i> in Q8`, and `Q8 in SL(2,3)` (normal but non-central); wrong raw ratios `|Z|^{E-1}` and `|Z|^2` at `E=4`, `|Z|^4` at `E=2`; unnormalized equality; and a faithful two-dimensional complex representation of `Q8` that does not factor through `V4` (whose holonomy-value distribution `{+2:1/8, -2:1/8, 0:6/8}` differs from `{+2:1/4, -2:1/4, 0:1/2}`).
- **Limit.** These are finite enumeration checks of the combinatorial core of an already-proved finite-volume measure theorem; they are not 4-D Wilson results.

## 2. Exact rational-interval certificates (`PROVED`, exact arithmetic)

All inequalities below are certified with exact `Fraction` arithmetic; no floating-point evaluation decides any check. Intervals for `exp`, `log`, `atan`, `pi`, and `sqrt` are computed by positive Taylor/geometric-tail series or alternating decreasing series, with outward rounding.

- **Purity conversion.** `1/4097 <= 2/8192 - 3/8192^2` with exact margin `4093/274945015808 > 0`; integer form `16381*4097 = 67,112,957 >= 2^26 = 67,108,864` (margin `4093`).
- **Ascent constants.** `u = 32/63`, `theta = 127/126`, `252*126 = 31,752 <= 251*127 = 31,877`; `e^{1/128} - 1 <= 1/127` by the geometric bound `y/(1-y)`.
- **Ascent trajectory.** Starting from `x0 = 1/8192`, iterating `f(x) = (e^{64x}-1)^2` with exact outward-rounded rational intervals for nine steps gives: `x1_hi ~ 6.151417378979207e-05 <= 1/16129 < 1/8192`, `x2 < x1`; and `v_i := e^{64x_i}-1 <= theta^{-1} u^{2^i}/64` verified for `i = 0..7` (`v0_hi ~ 7.843097e-3 <= 7.874016e-3`; `v1_hi ~ 3.944667e-3 <= 3.999500e-3`; `v2_hi ~ 9.963615e-4 <= 1.031869e-3`; `v3_hi ~ 6.353713e-5 <= 6.868506e-5`). The exact induction constant `64 B1^2 = 3.968e-03 < 1/127` (`B1 = theta^{-1} u^2/64`) closes all `i >= 8` via `e^y - 1 <= y/(1-y)`.
- **Gap constant and logarithms.** `log(63/32) in (0.677, 0.678)` (`0.67739882...`); `log(3425/3416) in (0.002631195, 0.002631196)`.
- **Smith/dyadic ceilings.** `C_* = 1708/25`, `delta_0 = 2/137`, `q = C_* delta_0 = 3416/3425`, `1-q = 9/3425`, `2/137 = 30/2055`, `625/256 * 16/625 = 1/16`. Exact ceilings `delta_j = (25/1708) q^{2^j}` (`j = 0..11`) are strictly decreasing with `delta_10 ~ 9.892663e-4 > 1/8192 ~ 1.220703e-4 > delta_11 ~ 6.686121e-5`; `15 log 2 > 2/137`.
- **Elementary constants.** Machin's formula gives `pi^2 in (9.8696, 9.8700)`; positive-series bounds give `e^20/2 in (242582597.70, 242582597.71)`.
- **Eight-sector centre-twist witness.** Enclosing `e^{-1/548}` gives `8 e^{-1/548} - 7 in (0.985414..., 0.985415...)`. The configuration `r(0) = 1`, six nonzero sectors `r = 1`, and one sector `r* = 993/1000` satisfies `r* < 0.998175`, `sum r^2 = 7.986049 >= 8 e^{-1/548}`, and `Q = 8/(1+6+0.993) = 8000/7993 > 1`. Thus the two-sector value `sqrt(2 e^{-1/548}-1) ~ 0.998175` is not a universal eight-sector bound; the rigorous worst-case lower bound from the square-sum inequality is `sqrt(8 e^{-1/548}-7) in (0.992, 0.993)` (approx. `0.992680599`), while `sqrt(2 e^{-1/548}-1) in (0.99817, 0.99818)`.

## 3. Independent 46-row compact-simple invariant table and pinned-table audit (`PROVED`, exact arithmetic; `ERRATUM`, formatting only)

**Exact formulas.** For a compact simple group with a representation of dimension `D`, Lie algebra dimension `d_G`, dual Coxeter number `h^v`, Dynkin index `ell_rho` (normalised `1` on the defining representation of `SU(N)`), and named-group centre order `|Z|`: `kappa_G = h^v/(2 ell_rho)`, curvature window `beta_W,curv = (2/29) D kappa_G = D h^v/(29 ell_rho)`, BP windows `D kappa_G/24` and `D kappa_G/21`, ungauged window `D kappa_G/16`, `g^2_min = 58 ell_rho/h^v` at curvature constant `c = 2/29`, `lambda_min = D g^2_min`, and response ratio `2D/kappa_G`. The quotient relation `z_simply_connected = |Z_named| * kernel_order` was verified row-wise (kernel order `1` for `SU(N)`, `Sp(n)` and exceptional simply connected groups; `2` for `SO(odd)`, `SO(even)`, and `SO(3)`).

**Coverage.** 46 rows: `SU(2..16)` (15), `SO(3)` (1), `SO(5..21)` (17), `Sp(1..8)` (8), `G2,F4,E6,E7,E8` (5); all nine Cartan families present; exact match against two inherited tables (46/46 and 14/14 rows) after the formatting repair below.

**Erratum (formatting only; inherited table read-only, unmodified).** An inherited 46-row table has a 15-column header, but its 17 rows `SO(N)`, `N = 5..21`, contain an unquoted comma in the family field `SO(N),N>=5`, producing 16 CSV fields per row and shifting columns under standard CSV parsers. After merging the family fields, all 46 rows match our independently computed invariants exactly; no numerical value is changed.

**Exact rank crossings and unboundedness of the raw curvature window.** Using the certified `e^{20}/2` interval and exact monotonicity:
| Family | curvature window | first index with window `>= e^{20}/2` | bracket check |
|---|---|---:|---|
| `SU(N)` | `N^2/29` | `N = 83875` | previous index `<` lower endpoint; this index `>` upper endpoint |
| `Sp(n)` | `2n(n+1)/29` | `n = 59308` | same strict bracket |
| `SO(N)` | `N(N-2)/58` | `N = 118618` | same strict bracket |
Explicit raw-window witnesses: `SU(6): 36/29 > 1`, `SU(54): 2916/29 > 100`, `SU(539) > 10^4`, `SU(5386) > 10^6`. The Smith-to-curvature ratio lower bound from `e^{20}/2` exceeds `2.7e7` on all 46 rows and `5e7` on the standard 14-row table. The only group-uniform coupling form is the invariant `r = beta_W/(D kappa_G) < 2/29`.

**Sharp-quarter response ratio `2D/kappa_G` (exact).** `SU(2) = 4`, `SU(3) = 4`, `Sp(2) = 16/3`, `SO(3) = 24`, `G2 = 14`, `F4 = 208/3`, `E6 = 54`, `E7 = 448/3`, `E8 = 1984`; minimum over all 46 least-faithful rows is `4`. The printed value `3/(3/2) = 2` for `SU(3)` in an inherited audit is inconsistent with the table; the correct value is `2*3/(3/2) = 4`.

**Centre structure and central-subgroup counts.** Among the 46 named matrix groups the trivial-centre rows are exactly `SO(3)`, the odd `SO(N)` for `N = 5..21`, `G2`, `F4`, `E8` (13 rows); the centre-twist lower bound is vacuous there. Central subgroups of the simply connected covers: `A_n` (`Z_{n+1}`) has `tau(n+1)` (verified `n = 1..20`); `B_n`, `C_n`, `E7` (`Z_2`) and `E6` (`Z_3`) have `2`; `D_n` has `5` for `n` even (`Z_2 x Z_2`) and `3` for `n` odd (`Z_4`); `E8, F4, G2` have `1`. Example quotient rows: `SO(10) = Spin(10)/Z_2` (`z_sc = 4`, named centre `2`); `SO(5) = Spin(5)/Z_2` (`z_sc = 2`, named centre `1`); `Sp(2)` simply connected (`centre = 2`).

**Exterior-route inequalities (from certified `pi^2`).** `22/(3 pi^2) <= 0.743022 < 1` for the `SU(2)` fundamental representation; `99/(8 pi^2) >= 1.253850 > 1` for the `SU(3)` fundamental representation.

**Uniform-in-group gap bounds at fixed invariant `r = beta_W/(D kappa_G)`.** With `y = (1/12)(1/r - 29/2)`, exact rational square inequalities verify `m_G(r) >= sqrt(2y/(1+y))`: at `r = 1/16`, `2y/(1+y) = 2/9 > (4/9)^2`; at `r = 1/24`, `38/43 > (9/10)^2`; at `r = 1/21`, `26/37 > (5/6)^2`; at `r = 1/48`, `134/91 > (6/5)^2`.

## 4. Deterministic checks and corruption controls

A pure-standard-library deterministic computation passed **187 exact checks with 0 failures** and detected **28/28 corruption controls**: eight in the finite-group section (non-central subgroups; wrong ratios/exponents; unnormalized equality; non-factorizing representation) and twenty across constants, intervals, and tables (perturbed purity constant/threshold, `252*126` inequality flip, `log(63/32)` bound flips, perturbed dyadic ceiling, `kappa(E8)` and `h^v(Sp(2))` perturbations, the `SU(3) 2D/kappa = 2` slip, `SO(5)` centre mislabel, twist-witness perturbations, ascent precision violation, `625/255` identity, exterior `pi^2` perturbation, malformed-CSV field-count, `SO(10)` trivial-centre mislabel, `e^{20}/2` bound, `D4` quotient order, and an `A4` order-profile perturbation). Pinned inputs were hashed with SHA-256 and source anchors were checked against the cited primary audit material.

## 5. What is and is not established

- **Established at exact finite scope:** the five finite-group pushforward identities and character moments; the rational-interval purity/ascent/Smith/twist/logarithm/`pi`/`e^{20}` inequalities; the 46-row compact-simple invariant arithmetic, central-subgroup counts, crossing indices, sharp-quarter ratios, trivial-centre set, exterior-route inequalities, and uniform-in-`r` gap bounds; the read-only formatting erratum on the inherited table.
- **Not established:** any actual 4-D SU(2) or all-compact-simple-groups Yang-Mills existence, UV-OS, Wightman reconstruction, mass gap, `H1`, `H2`, `BP_loc`, Smith defect bound, or the all-groups lift itself. The finite-group pushforward checks illustrate a finite-volume measure theorem; the interval checks certify conditional arithmetic only. All actual-Wilson targets remain **OPEN**, and the SU(2) Clay problem is untouched.

## References and credits

1. D. Bhattacharjee, U. Bhattacharya, J. M. Lockwood, T. Romanov, *One Cube Estimate Implies the Yang-Mills Mass Gap*, Hexagon preprint `2610.00341v7` (4 November 2026), CC BY 4.0, https://hexagonmath.org/2610.00341v7. Cited for the conditional all-groups schema (Theorem 321), the curvature range (Theorem 5/Table I), the SU(2)-only smoothing lemmas (Lemma 158; Theorems 160-161, 164; Corollary 166), the one-link response bounds (Proposition 323), the block-spin bootstrap (Theorems 94, 100-101; Corollary 102), the Haar refinement (Theorem 110), and the top-step strong-coupling results (Theorems 120-121).
2. *One Cube Estimate* companion core audit and version-4 results as recorded in Ref. [1] Theorem 2/Table 3, CC BY 4.0.
3. A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 November 2026), Zenodo 24094978, CC BY 4.0. Cited for the centre-twist and flux-defect bounds (Propositions 4.36/4.41), the deterministic defect constants `2/137`, `1708/25`, `3416/3425`, `3425/3416`, and the dyadic/one-box reduction.
4. Standard structure and representation theory of compact simple Lie groups (dual Coxeter numbers, Dynkin indices, centres, central quotients, central-subgroup counts); standard references not copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
