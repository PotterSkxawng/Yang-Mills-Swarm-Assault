# Legal-torus t=2 exclusion in finite-subgroup Wilson models: noncentral-plaquette sector and 2D critical censuses

**Campaign C17 (exact series, Borel structure, legal-torus singularities, H2) - finite-group / finite-box testbeds.**
**Date:** 2026-12-24.
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every exact theorem below is a finite-lattice / finite-subgroup model statement; no actual 4D continuum `SU(2)` Wilson existence, `(H2)`, `O4c`, mass-gap routeI, or mass-gap theorem is claimed.

---

## Integrator card

- **Exact claims / labels.**
  1. **`PROVED` (finite-subgroup noncentral-plaquette sector, all-side-`≥3` 4D tori).** Let `G ∈ {Q8, 2T, 2O, 2I}` be one of the binary polyhedral subgroups of `SU(2)` and let `Λ` be a 4D torus with every side length `L_i ≥ 3` (in particular every legal `L ≥ 8` torus). For **every** connection `U` with all link variables in `G` (not only projective-flat configurations), the Wilson action satisfies `A(U) ≠ 2`. Together with the projective-flat theorem on central plaquettes, this excludes action 2 in the entire noncentral-plaquette sector of these finite-group lattice models on all-side-`≥3` tori; it does not even require criticality.
  2. **`PROVED` (2D `L=2` finite-subgroup critical censuses).** Exhaustive gauge-fixed enumeration on the 2D `2×2` torus: `Q8` has `8^5 = 32,768` configs and `608` critical points, with critical action histogram `A=0:40, 2:96, 4:336, 6:96, 8:40`; `2T` has `24^5 = 7,962,624` configs and `3,360` critical points, with histogram `A=0:168, 2:96, 4:2832, 6:96, 8:168`. In both groups the action-2 critical locus has exactly `96` configs and consists solely of the single-`-I`-plaquette pattern `(1,0,0,0,3)` (one `-I` and three `+I` plaquettes); all other action-2 configurations are noncritical.
  3. **`PROVED` (lift scaling).** Replicating a 2D `L=2` configuration on transverse dimensions of a legal `L=8` 4D torus multiplies the action by `8·8 = 64`. The 2D `L=2` critical action set is `{0,2,4,6,8}` for both `Q8` and `2T`, lifting to `{0,128,256,384,512}`; action 2 on `L=8` would require 2D action `1/32`, which is absent, and the 2D action-2 criticals lift to action `128`, not `2`.
  4. **`OPEN` / scope guards.** General `SU(2)` legal-torus membership `2 ∈ V_crit(L)`, non-projective-flat complex `SL(2,C)` saddles, nonlinear H2 convolution collisions at `t=2`, and all actual 4D continuum `SU(2)` Wilson H2/O4c/mass-gap routeI/mass-gap statements remain `OPEN`. The finite-group theorem does **not** transfer to continuous `SU(2)`: the minimum positive noncentral plaquette contribution tends to 0 in `SU(2)`, so the support bound `k ≥ 5` only yields positivity, not a gap above 2; conversely the 2D action-2 criticals are `L=2` wrap/defect artifacts and do not lift to 4D action 2.
- **Scope.** Finite 4D lattice tori with all sides `≥3` (plus explicitly verified `L=3` and `L=8` incidence), finite gauge groups `Q8, 2T, 2O, 2I`; 2D `L=2` finite-group testbeds; exact finite arithmetic in `Q(√2)`, `Q(√5)`, `Z` quaternions. Not actual `SU(2)` or continuum Wilson.
- **Constants.** Support floor `k ≥ 5` noncentral plaquettes on all-side-`≥3` tori (max shared cubes between distinct plaquettes = `1`; `20` distinct neighbour plaquettes per face); exact minimum noncentral contributions: `Q8: 1` (`5·1>2`), `2T: 1/2` (`5·1/2>2`), `2O: 1-√2/2` (`k=5..6`, `336` exact multisets, no sum 2), `2I: (3-√5)/4` (`k=5..10`, `19,118` exact multisets, no sum 2); 2D census sizes `32,768` and `7,962,624`, critical counts `608` and `3,360`, action-2 critical counts `96` each; lift factor `64`.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`, `checks_summary.json`, `census2d.c`, `q8.log`, `t2.log`, `crit_q8.txt`, `crit_2t.txt`.
- **One-line public summary.** Exact finite-group testbeds exclude Wilson action 2 on all-side-`≥3` 4D tori for `Q8`, `2T`, `2O`, `2I` even with noncentral plaquette curvature, while 2D `L=2` critical censuses and lift arithmetic isolate why their action-2 critical points do not create a legal-torus `t=2` singularity; no actual-Wilson claim is made.
- **Opening exploited.** Previous projective-flat classification left noncentral plaquette curvature open; earlier partial 2D finite-group runs supplied raw logs without a report; finite-group support/trace arithmetic was unused.
- **Ledger item moved.** `C17-L3` (legal-torus `t=2` singularities/membership in allowed sectors; noncentral/complex sectors): adds a new `PROVED` finite-group noncentral-plaquette action-2 exclusion theorem on all-side-`≥3` tori for all four binary polyhedral groups, plus certified 2D critical-value censuses and lift obstruction; reduces the open boundary precisely to continuous `SU(2)` / complex `SL(2,C)` noncentral curvature and non-finite-group sectors.

---

## 1. Setup and finite-subgroup theorem

Let `Λ = (Z/L_0)×…×(Z/L_3)` with `L_i ≥ 3`. Links are `U_μ(x) ∈ G`, where `G ⊂ SU(2)` is one of the binary polyhedral subgroups `Q8` (8), `2T` (24), `2O` (48), `2I` (120). Plaquettes are
`U_P = U_μ(x) U_ν(x+μ̂) U_μ(x+ν̂)^{-1} U_ν(x)^{-1}`,
and the Wilson action is `A(U) = Σ_P (1 - ½ tr U_P)`. Writing a unit quaternion as `q = w + xi + yj + zk` (with matrix trace `½ tr = w`), each plaquette contributes `a_P = 1 - w_P ≥ 0`.

### 1.1 Cube-boundary lemma (`PROVED`)

For every 3-cube `c`, the ordered product of its six face holonomies (with edge transports to a common basepoint) equals the identity in `G`. Consequently, if a cube has a face with noncentral holonomy (`U_P ∉ {±I}`) and the other five faces are central `±I`, the product cannot be `I`, since conjugation preserves centrality. Therefore:

> **Lemma 1.** On any 4D torus, every 3-cube containing at least one noncentral plaquette contains at least two noncentral plaquettes.

### 1.2 Incidence lemma (`PROVED`; machine-checked on `L=3,8`)

On a 4D torus with all `L_i ≥ 3`:
- each plaquette is a face of exactly `4` distinct 3-cubes (two for each transverse direction);
- any two distinct plaquettes share at most one 3-cube (local cubical intersection; wrap degeneracy is absent because `L_i ≥ 3`).

`checks.py` verifies these counts exactly for `L=3` (`486` plaquettes) and `L=8` (`24,576` plaquettes): each face has `4` incident cubes, `20` distinct neighbour faces, and maximum pairwise shared-cube count `1`. On `L=2` the second claim fails (max shared cubes `2`), showing the `L_i ≥ 3` hypothesis is sharp for incidence.

> **Lemma 2 (support floor).** On an all-side-`≥3` 4D torus, any connection with at least one noncentral plaquette has at least `5` noncentral plaquettes.

*Proof.* Pick a noncentral plaquette `P`. It lies in `4` cubes; by Lemma 1 each contains another noncentral face. A distinct plaquette lies in at most one of those `4` cubes, so at least `4` distinct additional noncentral plaquettes are needed, giving `k ≥ 5`. ∎

### 1.3 Exact finite-group trace arithmetic (`PROVED`)

The noncentral plaquette contributions `a = 1 - w` lie in `Q(√d)` with `d=2` for `Q8, 2T, 2O` and `d=5` for `2I`:

| group | order | min noncentral `a` | max `k` with `k·a_min ≤ 2` | exact multiset check for `k=5..kmax` | hits `Σa=2` |
|---|---:|---:|---:|---:|---:|
| `Q8` | 8 | `1` | `2` (so `5·1>2`) | inequality `5a_min>2` | 0 |
| `2T` | 24 | `1/2` | `4` (so `5·(1/2)>2`) | inequality `5a_min>2` | 0 |
| `2O` | 48 | `1-√2/2` | `6` | `336` exact multisets in `Q(√2)` | 0 |
| `2I` | 120 | `(3-√5)/4` | `10` | `19,118` exact multisets in `Q(√5)` | 0 |

`checks.py` constructs the four groups exactly as unit quaternions in `Q(√2)` / `Q(√5)`, verifies group orders and closure under multiplication, enumerates all multisets of noncentral contribution values with `5 ≤ k ≤ kmax` using exact quadratic-field arithmetic, and confirms no sum equals `2`. (For `Q8` and `2T`, `5 a_min > 2` already closes the check; for `2O` and `2I` the finite multiset enumeration does.)

> **Theorem (`PROVED`, finite-group noncentral-plaquette action-2 exclusion).** For `G ∈ {Q8, 2T, 2O, 2I}` and every 4D torus with all side lengths `≥3` (including every legal `L≥8` torus), no `G`-connection has Wilson action `A=2`. Hence no action-2 critical point exists in these finite-group sectors, whether plaquette curvature is central or noncentral.

*Proof.* If all plaquettes are central, `A = 2·wt(z)` for a `Z2` 2-cocycle `z`; a single marked plaquette is not a cocycle on all-side-`≥2` tori, so `A ∈ {0} ∪ [12, ∞)` (`2 ∉` action values; this is the projective-flat sector). If at least one plaquette is noncentral, Lemma 2 gives `k ≥ 5` noncentral plaquettes. Each noncentral contribution is positive and belongs to the exact value sets enumerated in §1.3; for `Q8`/`2T` the minimum bound gives `A ≥ 5·a_min > 2`, and for `2O`/`2I` no multiset of `5..kmax` noncentral contributions sums to `2` (larger `k` exceeds `2` by definition of `kmax`). Thus `A ≠ 2`. ∎

*Remark (complexification of finite groups).* The complexification of a finite group is itself; hence the same statement covers complexified finite-group connections with link variables in `G`. It does not cover general `SL(2,C)` connections with arbitrary complex traces.

---

## 2. Certified 2D `L=2` finite-group critical censuses

We gauge-fix the 2D `2×2` torus tree: `U1(0,0)=U2(0,0)=U2(1,0)=I`, leaving five free links `U1(0,1), U2(0,1), U1(1,0), U1(1,1), U2(1,1)`. The exact quaternion gradient formula was validated independently in Python with dual numbers (each link × three su(2) directions × two random configs per group, exact `Fraction` derivatives; zero mismatches), and the C enumeration was independently reproduced in Python for all `32,768` `Q8` configs and by exact re-verification of all `3,360` `2T` critical rows.

| group | configs `|G|^5` | critical count | critical action histogram `A` (not `2A`) | action-2 criticals | pattern |
|---|---:|---:|---|---:|---|
| `Q8` | 32,768 | 608 | `0:40, 2:96, 4:336, 6:96, 8:40` | 96 | all `(1,0,0,0,3)` (one `-I`, three `+I`) |
| `2T` | 7,962,624 | 3,360 | `0:168, 2:96, 4:2832, 6:96, 8:168` | 96 | all `(1,0,0,0,3)` (one `-I`, three `+I`) |

Every action-2 critical config in both groups is a single `-I` plaquette. On 2D torus `L=2` there are no 3-cubes, so a single marked plaquette is a valid curvature configuration; the many other action-2 configurations (two noncentral plaquettes or half-integer `2T` contributions) are all noncritical (e.g. `Q8`: `2304` configs of pattern `(0,0,2,0,2)` with 0 critical; `2T`: `320,352` total action-2 configs with only the `96` single-`-I` criticals).

## 3. Lift obstruction to legal `L=8`

Replicating a 2D `L=2` configuration across two transverse directions of an `8^4` torus multiplies every plaquette count by `8·8=64`. Lifting the critical action set `{0,2,4,6,8}` gives `{0,128,256,384,512}`; action 2 on `L=8` would require 2D critical action `2/64=1/32`, which is not in the spectrum, and the 2D action-2 criticals lift to `2·64=128 ≠ 2`. This is a finite-group/testbed arithmetic obstruction, not a proof for continuous `SU(2)` or other non-product 4D configurations.

## 4. Toy-to-Wilson scope audit (explicit flags)

- **Do not cite the finite-group theorem as a continuous `SU(2)` exclusion.** In `SU(2)` the trace `w ∈ [-1,1]` is continuous, so `a=1-w` has infimum `0`; the support count `k≥5` gives only `A>0`, not `A>2` or `A≠2`. The finite-group exclusion relies on the finite trace gap (`a_min>0` for each named group and exact algebraic non-representability of 2 by ≥5 noncentral contributions).
- **Do not transfer 2D `L=2` action-2 critical points to legal 4D tori.** They are non-liftable (lift to `128`) and rely on the absence of 3-cubes at `L=2` / 2D.
- **Do not treat projective-flat or finite-group results as complex `SL(2,C)` exclusions.** Non-projective-flat complex saddles and atypical values at infinity remain `OPEN`.
- **No actual 4D continuum `SU(2)` Wilson H2/O4c/mass-gap routeI/existence/mass-gap conclusion follows.** Public/consumer text must keep `t=2` Borel singularity statements in their finite-support/algebraic scope unchanged.

## 5. Reproducibility

Run from the package directory:
```
cc -O2 -o census2d census2d.c
./census2d 1 crit_q8.txt > q8.log
./census2d 2 crit_2t.txt > t2.log
python3 checks.py > checks.log
```
Observed: `checks.log` reports `TOTAL: 33 PASS / 0 FAIL`; `checks_summary.json` records the census histograms, incidence counts, exact `Q(√d)` multiset counts (`0` hits), and lift table. `census2d.c` contains only stdlib C; `checks.py` uses only Python 3 stdlib (`fractions`, `itertools`, `random`, `json`). The optional `DBG` print remains dormant.

**Credits/read-only seeds:** finite legal-torus exclusions, projective-flat classification, and saddle context from prior exact-series / legal-torus campaign reports (read-only; no unlicensed external material copied). New material: support/incidence finite-group theorem, exact quadratic-field multiset exclusion for `Q8,2T,2O,2I`, clean-room 2D `L=2` critical censuses with dual-number gradient validation, action-2 pattern classification, and lift arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
