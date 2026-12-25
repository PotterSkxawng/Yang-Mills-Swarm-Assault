# Exact cube-translate audit of the layered Z2 thin-rectangle BP_loc witness: corrected counts, corrected quotient 39/16 - rho_240/64, and certified rectangle tables

## Integrator card

- **Exact claims and labels.**
  1. `COUNTEREXAMPLE` (arithmetic audit, exact rational; constrained Z2 sign-character layered pure-link model, minimal legal geometry `(b,n0,L0,M,n')=(2,2,8,16,4)`, `K=240`): the prior-wave hand count for the gauge-invariant thin `n' x 1` Wilson loop is wrong in the literal cube convention of the layered measure. Actual cube-translate enumeration gives `N_B=624` (not `560`), odd single-side matched cubes `16` (not `32`), even both-side matched cubes `0` (not `48`), and `608` non-matched/invalid cubes. Consequently the global quotient is not `549/256 = 2.14453125`.
  2. `PROVED` (exact rational enumeration, same model and geometry): for that loop, `E_{n'}(f)/Var(f) = 39/16 - m^2 rho_240(m)/16`; at `m=1/2` this is `39/16 - rho_240/64 = 2.421875...` (exact rational with 5577-digit `rho_240`), strictly larger than the inherited `549/256`. For every `0<m<1` it is `> 19/8 > 1`, so the corrected loop still does not refute `BP_loc(n', 1-m^4)`.
  3. `PROVED` (certified finite exact table, same geometry, `m=1/2`): for all thin rectangles `L x 1` with `L=1,...,7` in a spatial plane `(1,2)` and in the time plane `(1,4)`, `E_{n'}(f)/Var(f) >= 3/2`, with minimum `3/2` attained by the unit plaquette `L=1` (which has no matched cubes because `L<n'=4`). Exact rational values and matched-cube histograms are tabulated below.
  4. `PROVED` (exact basis-mode audit, same geometry, `m=1/2`): the single-link Z2 basis mode has `E_{n'}/Var = 1` exactly (`N_B=256`, all cubes non-matched); single-line direction-1 segments of length `L=1,...,8` have `E_{n'}/Var >= 1`, e.g. the full `n'=4` segment has `E_{n'}/Var = 7/4 - rho_240/16 = 1.6875...` and `384` invalid cubes plus `64` odd matched cubes. These modes are not gauge-invariant; they calibrate the spectral scale.
  5. `OPEN`: truth of `BP_loc(n', 1-m^4)` for the layered Z2 model remains open. The corrected loop is not a counterexample; the qualitative observations that a gauge-invariant loop can have a single matched cube with `||P_x f||^2 = m^2 rho_240 = 0.249999999999999972 > m^4 = 1/16` (on 16 cubes) and that the global quotient stays above 1 survive. The valid replacement rate `1 - m^2 Lambda^2 rho_K` and Theorem 3 of the prior wave are untouched.
  6. `OPEN` (actual Wilson): actual finite-beta 4D SU(2) Wilson `(H2)`, `(H1)`, `BP_loc`, `E`, `FVC`, mass gap and Clay status are unchanged; all results here are exact finite-model arithmetic in a constrained pure-link layered law.
- **Scope.** Z2 sign-character (`g=chi`) full-support latent-tau layered pure-link measure on the 4D torus, independent time slices, no temporal plaquettes; literal cube convention `V_x = {links with base vertex v: v_i - x_i mod M in {0,...,n'-1}}`; minimal legal geometry `(b,n0,L0,M,n')=(2,2,8,16,4)`, `K=M^2-n'^2=240`; loops are Z2 1-cycles supported in boxes of side `<= M/2 = 8`; exact rational arithmetic.
- **Constants.** `rho_1=1/4, rho_2=2/5, rho_3=29/56, rho_4=124/205`; `rho_240 = 0.99999999999999989...` (5577-digit numerator); `m=1/2`; inherited `BP_loc` target `1-m^4=15/16`; corrected loop quotient `39/16 - rho_240/64 = 2.421875...`; inherited claimed quotient `549/256 = 2.14453125`; corrected loop counts `(N_B, odd, even, invalid) = (624,16,0,608)`; inherited claimed `(560,32,48,?)`; table minimum `3/2`; single-link mode `1`; full-segment mode `7/4 - rho_240/16`.
- **Files.** `REPORT.md` (this file), `checks.py` (pure Python 3 stdlib, deterministic, self-contained), `checks.log` (51 PASS / 0 FAIL, exit 0), `results.json` (machine-readable tables and constants), `explore.py` and `search1.py`/`search2.py`/`search3.py` (auxiliary exploratory scripts).
- **One-line public summary.** Exact cube-by-cube recomputation of the gauge-invariant thin-rectangle witness in the layered Z2 model corrects the prior-wave loop counts and quotient from `549/256` to `39/16 - rho_240/64 > 2.37`, and certifies `E_{n'}/Var >= 3/2` across spatial and temporal thin rectangles, leaving the global `BP_loc(n',1-m^4)` statement open.
- **Opening exploited.** Prior-wave §5/checks A13-A15 hand-counted the gauge-invariant Z2 thin-rectangle loop (`E/Var=2.14453125`) without simulating cube membership under the literal base-vertex cube convention of the layered measure, and left global `BP_loc(n',1-m^4)` open.
- **Ledger item moved.** C08-L2 (layered `BP_loc` margins) and C08-L7 (audited separator/BP_loc constants), with C08-L3 secondary: the exact loop witness constant and matched-cube counts are corrected by exact rational counterexample to the hand count; a certified finite table of spatial and temporal thin rectangles is added; `BP_loc(n',1-m^4)` truth remains OPEN and actual-Wilson targets remain OPEN.

---

## 1. Setting and the exact conditional projection formula used

Work in the Z2 sign-character (`g=chi in {+1,-1}`) full-support latent-tau layered pure-link model on `Lambda_M^4` with the minimal legal geometry `(b,n0,L0,M,n')=(2,2,8,16,4)`, so `K=M^2-n'^2=240` non-hit direction-1 lines per time slice. Cube translates are indexed by `x in Z_M^4`; `V_x` contains exactly those links whose base vertex `v` satisfies `v_i - x_i mod M in {0,...,n'-1}` for all four coordinates. Every fixed link lies in `n'^4=256` cube translates. A local support box has side `<= M/2 = 8`, hence meets each direction-1 line in a proper subset and has exact product-Haar marginal.

For a Z2 link character `f=chi_S`, `S` a Z2 1-cycle (so `f` is gauge-invariant), the prior-wave posterior-parity formula gives, for a cube `V_x`:

- If `S cap V_x = empty`, then `f` is exterior-measurable and `P_x f=f` (contribution `0` to `E_{n'}`).
- Otherwise `P_x f=0` unless `S cap V_x` consists solely of direction-1 links forming, on each hit line `l in H_x`, either the full inside segment of `n'` links or nothing (and no transverse/temporal link of `S` lies inside `V_x`, and no partial direction-1 segment lies inside `V_x`). Let `T subset H_x` be the matched set, split by time slice `T_t=T cap H_{x,t}`, `|T|=sum_t |T_t|`, and `o(T)=#{t: |T_t| odd}`. Then

  `||P_x f||^2 = m^{2|T|} rho_K^{o(T)}`,

  with `kappa_even=1`, `kappa_odd=delta_t` from the latent-tau posterior, `E[delta_t^2]=rho_K`, and different time slices independent.
- All other cubes meeting `supp S` contribute `1` to `(1/n'^4) sum_x (1 - ||P_x f||^2)` because `||P_x f||^2=0`.

Since `S` is supported in a box of side `<= M/2`, `Var(f)=1` under the product-Haar marginal, and the exact global quotient is

`E_{n'}(f)/Var(f) = (1/n'^4) sum_{x: V_x meets supp S} (1 - ||P_x f||^2)`.

`checks.py` implements this literally: it forms the exact candidate cube set `{v - off : v in supp S, off in {0,...,n'-1}^4}`, classifies each cube as exterior (not in the set), valid matched with `(T,o)`, or invalid, and evaluates exact rationals from `rho_K`.

## 2. Erratum: the prior-wave thin-rectangle loop counts and quotient

The prior wave considered `f=chi(product of rectangle n' x 1 in directions 1,2)` at `n'=4` and asserted `N_B = n'^2(2n'-1)(n'+1) = 560`, `32=2n'^2` odd single-side matched cubes with `||P_x f||^2 = m^2 rho_240`, `48=n'^2(n'-1)` even both-side matched cubes with `||P_x f||^2 = m^4`, and `E/Var = 35/16 - [32(1/4)rho_240 + 48(1/16)]/256 = 549/256 = 2.14453125`.

Exact enumeration under the literal cube convention gives for the same `4 x 1` rectangle:

- support links: `10` (two parallel direction-1 segments of `4` links on adjacent lines, plus two direction-2 connectors); the support is a certified even-degree Z2 cycle;
- cubes meeting the support: `N_B = 624` (not `560`);
- valid matched cubes: exactly `16`, all with `(T,o)=(1,1)` (one full direction-1 segment in one time slice); `0` cubes have both lines matched;
- invalid/non-matched cubes meeting the support: `608`;
- exact quotient: `E/Var = (624 - 16 m^2 rho_240)/256 = 39/16 - m^2 rho_240/16`. At `m=1/2` this is `39/16 - rho_240/64 = 2.421875...` (exact rational, slightly below the 15-digit decimal `2.421875000000000` by `O(10^-16)`), not `549/256 = 2.14453125`.

Why the hand count failed: the base-vertex cube convention counts a link as inside `V_x` when its base vertex is inside `x+{0,...,n'-1}^4`. A cube aligned with one long side of the rectangle necessarily meets the rest of the cycle: for one orientation it contains the adjacent transverse connector or a partial segment of the other long side, so the interior integral vanishes (invalid cube); the opposite orientation can avoid both connectors and gives `16` valid single-side matched cubes, not `32`. When both long sides are aligned with a cube, the connectors or the shifted bases of the opposite side give a partial interior overlap or an interior transverse link, so no cube yields the even `m^4` term. The repaired exact count keeps the qualitative observation (`16` cubes do have `||P_x f||^2 = m^2 rho_240 > m^4`) and keeps the conclusion `E/Var > 1`, but changes the exact witness constant and count vector. The valid replacement rate `1 - m^2 Lambda^2 rho_K` and the proof of the prior Theorem 3 do not use this loop count and are unaffected.

## 3. Certified exact tables (`m=1/2`, `M=16`, `n'=4`, `K=240`)

All loops below are certified even-degree Z2 1-cycles. Histograms list `(|T|,o): count` for valid matched cubes; `invalid` counts cubes meeting the support with zero projection. Exact quotient `E/Var = (N_B - sum_hist count * m^{2|T|} rho_240^o)/256`.

### 3.1 Spatial thin rectangles `L x 1` in plane (directions 1,2), fixed time

| L | links | N_B | invalid | matched histogram | E/Var (m=1/2) |
|---:|---:|---:|---:|---|---:|
| 1 | 4 | 384 | 384 | {} | 3/2 = 1.5 |
| 2 | 6 | 464 | 464 | {} | 29/16 = 1.8125 |
| 3 | 8 | 544 | 544 | {} | 17/8 = 2.125 |
| 4 | 10 | 624 | 608 | {(1,1):16} | 39/16 - rho_240/64 = 2.421875... |
| 5 | 12 | 704 | 608 | {(2,0):48, (1,1):48} | 608/256 + 48(1-1/16)/256 + 48(1-rho_240/4)/256 = 2.69140625... |
| 6 | 14 | 784 | 608 | {(2,0):96, (1,1):80} | 2.9609375... |
| 7 | 16 | 864 | 608 | {(2,0):144, (1,1):112} | 3.23046875... |

### 3.2 Temporal thin rectangles `L x 1` in plane (directions 1,4), one time step

| L | links | N_B | invalid | matched histogram | E/Var (m=1/2) |
|---:|---:|---:|---:|---|---:|
| 1 | 4 | 384 | 384 | {} | 3/2 = 1.5 |
| 2 | 6 | 464 | 464 | {} | 29/16 = 1.8125 |
| 3 | 8 | 544 | 544 | {} | 17/8 = 2.125 |
| 4 | 10 | 624 | 608 | {(1,1):16} | 39/16 - rho_240/64 = 2.421875... |
| 5 | 12 | 704 | 608 | {(1,1):48, (2,2):48} | 608/256 + 48(1-rho_240/4)/256 + 48(1-rho_240^2/16)/256 = 2.69140625... |
| 6 | 14 | 784 | 608 | {(1,1):80, (2,2):96} | 2.9609375... |
| 7 | 16 | 864 | 608 | {(1,1):112, (2,2):144} | 3.23046875... |

In both tables the exact quotient is `>= 3/2`, attained at the unit plaquette (`L=1`), which has no matched cubes because a segment of length `1<n'=4` never equals a full cube inside segment. Hence none of these gauge-invariant loops comes close to the target threshold `1-m^4 = 15/16`; the smallest value is `3/2`.

## 4. Basis-mode scale audit

For comparison, exact enumeration of non-gauge-invariant product-Haar basis modes at `m=1/2`:

- single-link mode `chi(U_e)`: `N_B=256`, invalid `256`, no matched cubes, `E/Var = 1` exactly (the minimal possible value in these examples).
- single-line direction-1 segment of length `L`: `L=1: 1`; `L=2: 5/4`; `L=3: 3/2`; `L=4: 7/4 - rho_240/16 = 1.6875...` (`N_B=448`, invalid `384`, exactly `64` matched cubes with `(1,1)`); `L=5..8: 1.875, 2.0625, 2.25, 2.4375`. All are `>= 1`.

These modes are open-segment products, not gauge-invariant local functions; they are included only to calibrate the global quotient and confirm that the per-cube bound `m^2 rho_240 > m^4` does not by itself force a global quotient below `1-m^4`.

## 5. Sharpened gauge-invariant target (open, proof sketch with gaps)

In the minimal geometry, distinct cycle characters `chi_S, chi_S'` have orthogonal cube projections `P_x chi_S, P_x chi_S'` for every cube `V_x`: a valid matched projection on a nonempty matched set `T` carries the full complement segment `D_l` of `M-n'=12` exterior links on each matched line, while a local support box contains at most `M/2=8` links per line, so distinct matched sets or exterior supports cannot cancel on exterior links; product-Haar exterior orthogonality then gives zero inner product. Therefore `E_{n'}` is diagonal in the cycle-character basis in this geometry, and a bound for all gauge-invariant local `f` reduces to a bound for individual cycle characters `chi_S`. The certified tables give `E_{n'}(chi_S) >= (3/2) Var(chi_S)` for all tested spatial and temporal thin rectangles, and exploratory random-cycle runs (`search3.py`) gave much larger values (E/Var >= 5.78) for dense cycles. We record the target `E_{n'}(f) >= (3/2) Var(f)` for all gauge-invariant local `f` as `PROOF SKETCH WITH GAPS` / `OPEN`: the needed general combinatorial lemma `N_B - sum_valid m^{2|T|}rho^o >= (3/2) n'^4` for every Z2 cycle `S` supported in a box of side `<=M/2` is not proved here; only the certified rectangle families above are established. If proved, it would sharpen the layered gauge-invariant `BP_loc` rate from `1-m^4` (and from `1-m^2 rho_240`) to `1-(3/2)n'^4/M^4`.

## 6. Reproducible checks

Run from the report directory:

    python3 checks.py

It writes `checks.log` and `results.json` and exits `0` on success. Final log: **51 PASS / 0 FAIL**. Sections: A (exact `rho_K`, 5577-digit `rho_240`, monotonicity, `m^2 rho_240 > m^4`); B (spatial `L x 1` rectangles `L=1..7`, cycle test, exact histograms and quotient); C (temporal `L x 1` rectangles `L=1..7`, cycle test); D (audit of the prior-wave loop counts and exact `39/16 - rho_240/64` quotient); E (single-link and single-line basis modes); F (scope).

## 7. Credits, scope and final labels

- Opening/seed: prior-wave exact phase-selection computation and its §5 thin-rectangle loop check (credits: prior report and its `checks.py`; no external code or unlicensed material copied).
- `COUNTEREXAMPLE` (exact arithmetic audit, constrained layered Z2 model): inherited thin-rectangle count vector `(N_B=560, odd=32, even=48)` and quotient `549/256 = 2.14453125`; corrected `(624,16,0,608)` and `39/16 - rho_240/64 = 2.421875...`.
- `PROVED` (exact certified finite computation, minimal legal geometry): corrected loop formula for all `0<m<1`; exact thin-rectangle tables (spatial and temporal, `L=1..7`) with minimum `3/2`; single-link and single-line basis-mode quotients; cycle certification.
- `PROOF SKETCH WITH GAPS` / `OPEN`: universal gauge-invariant bound `E_{n'}(f) >= (3/2) Var(f)` in the minimal geometry (diagonalization argument plus unproved combinatorial lemma); truth of layered `BP_loc(n',1-m^4)` remains OPEN (corrected loop is not a counterexample).
- `OPEN`: actual finite-beta 4D SU(2) Wilson `(H2)`, `(H1)`, `BP_loc`, `E`, `FVC`, mass gap and Clay status; no actual-Wilson theorem or counterexample is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
