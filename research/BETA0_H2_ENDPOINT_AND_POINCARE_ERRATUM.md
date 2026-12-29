# earlier report REPORT - E3 exact testbeds for C22-L3: actual-beta=0 H2 endpoint, a earlier report counterexample, and a coarse-normalization erratum

## Integrator card

- **Exact claims / labels.**
  1. **`COUNTEREXAMPLE` + `ERRATUM` (exact rational, actual 4D SU(2) Wilson at `beta_W=0`).** earlier report Theorem 1 (`E_n(f) >= (1+1/n)^2 Var(f)` sharp at a single plaquette) is false as stated. A unit plaquette's four links have **three** distinct base vertices (the corner vertex carries two links), not four corners. Exact anchor counting gives `N_plaq(n)=n^3(n+2)` in 4D, hence for `f=ReTr U_p` (gauge-invariant, `Var=1`):
     `E_n(f)/Var(f) = n^3(n+2)/n^4 = (n+2)/n = 1+2/n < (1+1/n)^2` (gap exactly `1/n^2`).
     At `n=2`: `2 < 9/4`; at `n=4`: `3/2 < 25/16`; at `n=16`: `9/8 < 289/256`. This is an exact actual-Wilson counterexample (not a toy/model class). earlier report `checks.py:78` encoded the plaquette support as four corners `(0,0),(1,0),(0,1),(1,1)`, producing the spurious count `(n+1)^2 n^2` (e.g. 400 vs true 384 at `n=4`).
  2. **`PROVED` (actual 4D SU(2) Wilson `beta_W=0`, legal tori, exact).** For product Haar on every legal torus and straight-path block map side `b>=2` (`n'=b n0`), the one-step H2 split inequality `C_A^{-1}P + C_B^{-1}T_c <= L'` holds with `(C_A,C_B)=(1,1)`. Consequently the straight-path dyadic diagonal H2 leaf holds at `beta_W=0` with uniform `C_A=1` and product `C_B=1` (`Gamma=1`). This closes only the `beta_W=0` endpoint of the smallest mass-gap routeI/H2 leaf; `beta_W>0` remains `OPEN`.
  3. **`PROVED` upper-bound/sharp-witness data (beta=0 gauge-invariant sector).** The unit-plaquette mode attains `lambda=(n'+2)/n'` and is non-coarse-measurable, so `C_A^{min,gi} <= n'/(n'+2)`; the single-link mode gives `lambda_min^perp=1` on `A'^perp`, so `C_A^{min,full}=1` and the full/invariant inflation is `(n'+2)/n'`, confirming earlier report's inflation formula. The exact equality `C_A^{min,gi}=n'/(n'+2)` (infimum over all cycle modes) is left as the repaired lemma; `(C_A,C_B)=(1,1)` suffices without it.
  4. **`ERRATUM` (normalization; finite-group 2D Z2 toy).** earlier report `z2_4x4_haar_frontier.py:179` computes the coarse operator eigenvalue as `lamc=Fr(ccov,4)` (denominator `n'^2=4`) instead of `n^2=1`. Corrected `L_c=n^{-d} sum` gives `C_B^{min}=1` (max at a coarse winding loop), factor `(n'/n)^2=4` above the reported `1/4`. `C_A^{min}=1/2` is unaffected. The accompanying claim that the 4x4 toy refutes `C_B>=1` on fixed tori is withdrawn.
  5. **Scope/overclaim flags (`PROVED` audits).** (a) `beta_W=0` H2 constants `(1,1)` and the counterexample to earlier report do not bound `beta_W>0` H2; the finite-beta 2D Z2 toy already has `C_A^{min,gi}` brackets `0.7571866541` (`m=1/2`) and `0.9732842316` (`m=4/5`) and `C_B^{min,inf} ~8.348` (`m=4/5`). (b) `beta_W=0` is actual Wilson only at zero coupling; no finite-coupling, continuum, mass-gap or Clay claim is made. (c) Non-legal 2D `4x4` winding loops can match/beat plaquettes; only legal tori `L>=2n+4` are used for the sharp witness hierarchy.
- **Scope:** exact actual-4D-SU(2)-Wilson `beta_W=0` statements, exact anchor combinatorics, and audits of inherited finite/toy calculations. All actual-Wilson `beta_W>0` targets (`(H1)`, `(H2)_diag`, `(H2)`, `BP_loc`, `E/FVC`, mass gap, Clay) remain `OPEN`.
- **Constants:** unit-plaquette anchor count `N_plaq(n)=n^3(n+2)`, ratio `(n+2)/n=1+2/n`, discrepancy from earlier report `1/n^2`; sample table `n=2:2 vs 9/4`, `n=3:5/3 vs 16/9`, `n=4:3/2 vs 25/16`, `n=6:4/3 vs 49/36`, `n=8:5/4 vs 81/64`, `n=16:9/8 vs 289/256`; `C_A^{min,gi}<=n/(n+2)`; full-space `C_A^{min}=1`; inflation `(n+2)/n`; coarse-lift `N_f(C)>=b^d N_c(C)`; corrected 2D Z2 `4x4->2x2` toy: `C_A^{min}=1/2`, `C_B^{min}=1` (old `1/4`, factor `4`), legal 4D example `b=2,n0=2,n'=4`: `N_plaq=384`, `lambda=3/2`, coarse plaquette `N_c=32`, lifted `N_f=560`, ratio `32/35<1`, winding `N_c=64,N_f=1024`, ratio `1`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (**96 PASS / 0 FAIL**, pure Python 3 stdlib, exact integer/Fraction arithmetic, deterministic, no network/seed-code imports).
- **One-line public summary:** Exact anchor counting refutes the claimed `beta=0` sharp Poincare constant `(1+1/n)^2` by a unit-plaquette counterexample `(n+2)/n`, proves the actual zero-coupling one-step H2 endpoint with `(C_A,C_B)=(1,1)`, and corrects a coarse-normalization slip in an inherited finite-group H2 testbed.
- **Opening exploited:** earlier report H2 feasible-set leaf `C_A^{min}=1/lambda_perp`; earlier report Theorem 1 sharp cube-Poincare theorem and its checks; earlier report exact product-Haar 2D Z2 4x4->2x2 cycle enumeration and `(n'+2)/n'` inflation; earlier report/376 mass-gap routeI cut `{H2_diag, Def44, Z/AC}`.
- **Ledger item moved:** **C22-L3** - the smallest H2 leaf (`uniform lambda_perp>0` / one-step split) is moved at the actual-Wilson `beta_W=0` endpoint: `PROVED` with `(C_A,C_B)=(1,1)` (was unrecorded), while the inherited `beta=0` sharp constant cited for the mass-gap routeI/H2 context is refuted (`COUNTEREXAMPLE` to earlier report Theorem 1, repaired witness `(n+2)/n`), and the finite-group toy `C_B` normal form is corrected. `beta_W>0` remains `OPEN`; obstruction/ceiling is sharpened by the exact failure of the four-corner count. Supplies theorem-card constants for **C22-L7**.

---

## 1. Opening → result → ledger status

- **Opening.** earlier report reduces the one-step H2 split to `C_A^{-1}P + C_B^{-1}T_c <= L'`, with `C_A^{min}=1/lambda_perp` on the non-coarse complement and `C_B^{min}` on the coarse subspace. For the mass-gap routeI/H2 leaf, the smallest missing input is a positive uniform `lambda_perp` (equivalently uniform `C_A`) together with the coarse `C_B` product/summability. earlier report claimed the actual 4D SU(2) Wilson `beta_W=0` constant of `E_n` (and hence the sharp benchmark for `lambda_perp` on gauge-invariant modes) is `(1+1/n)^2`, sharp at a single plaquette. earlier report reported an exact 2D Z2 4x4->2x2 product-Haar frontier `(C_A,C_B)=(1/2,1/4)` and a 4D `beta=0` full-vs-gauge-invariant inflation `(n'+2)/n'`.
- **Result.** (i) The earlier report plaquette witness is mis-supported: an actual unit plaquette has 3 distinct base vertices, giving `N_plaq(n)=n^3(n+2)` and ratio `(n+2)/n`, strictly below `(1+1/n)^2` by `1/n^2`; this is an exact counterexample to earlier report Theorem 1 at actual Wilson `beta_W=0`. The corrected expression matches earlier report's `(n'+2)/n'` inflation. (ii) Independently of the corrected exact infimum, the actual Wilson `beta_W=0` one-step H2 split holds with `(C_A,C_B)=(1,1)` on every legal torus: `L' >= I` on non-coarse modes (any nonempty support covers at least `n'^4` anchors) and the coarse-lift injection `N_f(C) >= b^4 N_c(C)` gives `T_c <= L'` on coarse modes; winding loops make `C_B=1` sharp. (iii) The earlier report 4x4 toy `C_B` value is corrected from `1/4` to `1` under the stated coarse `L_c` normalization.
- **Ledger status change.** C22-L3: `OPEN` → `PARTIAL` - actual-Wilson `beta_W=0` endpoint of the smallest H2 leaf `PROVED` with `(C_A,C_B)=(1,1)`; `beta_W>0` `OPEN`; earlier report `beta=0` sharp-constant input `COUNTEREXAMPLE`/repaired; earlier report toy `C_B` erratum recorded.

## 2. Exact counterexample to earlier report Theorem 1

Let `mu` be product Haar on the links of the legal 4D torus `Lambda_L^4` (`L>=2n+4` even). For a link `e` with base vertex `x`, the cube `V_y` (links with base in `y+[0,n-1]^4`) meets `e` iff `(x_j-y_j) mod L < n` for every coordinate `j`; there are `n^4` anchors `y` covering a single base point. For a support `B` of link base vertices, `An(B)` is the union over `x in B` of those boxes.

A unit plaquette in the `0-1` plane based at `x=0` has four links
`(0,0,0,0;0), (1,0,0,0;1), (0,1,0,0;0), (0,0,0,0;1)`.
Its base-vertex set is `{(0,0,0,0), (1,0,0,0), (0,1,0,0)}` (three points, not four corners). In coordinates `0,1` the anchor union is `A x A` union `(A+1)x A` union `A x (A+1)` with `A={-(n-1),...,0}`, of size `n^2 + n + n = n(n+2)`; the other two coordinates contribute `n^2`; hence `|An(B)|=n^3(n+2)`.

For `f(U)=ReTr U_p`, `Var_mu(f)=1` (SU(2) fundamental character), and `P_x f=0` whenever `V_x` meets `B` (integrating any one loop link over Haar gives zero), so
`E_n(f) = n^{-4} |An(B)| = (n+2)/n = 1+2/n`.
This contradicts earlier report Theorem 1's asserted lower bound `(1+1/n)^2 = 1+2/n+1/n^2` at every `n`. The `checks.py` S2 of earlier report used `corners=[(0,0,0,0),(1,0,0,0),(0,1,0,0),(1,1,0,0)]`, whose four-point product box has `(n+1)^2 n^2` anchors; the extra corner `(1,1,0,0)` is not a link base of the plaquette and inflates the count by `n^2` (400 vs 384 at `n=4`). Exact table:

| `n` | true `N_plaq=n^3(n+2)` | true `E_n/Var=(n+2)/n` | earlier report claim `(1+1/n)^2` | gap |
|---:|---:|---:|---:|---:|
| 2 | 32 | 2 | 9/4 | 1/4 |
| 3 | 135 | 5/3 | 16/9 | 1/9 |
| 4 | 384 | 3/2 | 25/16 | 1/16 |
| 6 | 1728 | 4/3 | 49/36 | 1/36 |
| 8 | 5120 | 5/4 | 81/64 | 1/64 |
| 16 | 73728 | 9/8 | 289/256 | 1/256 |

*Consequence.* Any consumer quoting earlier report's `beta=0` sharp `BP`/`BP_loc` constant `(1+1/n)^2` or its Cor.166/`(H1)` `beta=0` margin must replace it by the corrected value `(n+2)/n` (or the valid weaker bound proved by a repaired argument). The exact coincidence `(n+2)/n = (n'+2)/n'` confirms earlier report's 4D inflation claim.

## 3. Actual Wilson `beta_W=0` one-step H2 endpoint (`PROVED`)

Use product Haar on a legal 4D fine torus (`M=b L0`, `n'=b n0`, `L0>=2n0+4`, `b>=2`) with straight-path block map to the coarse torus. For product Haar, `L'` diagonalizes on the product ANOVA basis indexed by nonempty link supports `B`, with eigenvalue `lambda_f(B)=N_f(B)/n'^4`, where `N_f(B)=|An(B)|`; coarse-measurable ANOVA supports are exactly unions of full block paths, and on them `T_c=U L_c U*` has eigenvalue `lambda_c(C)=N_c(C)/n0^4` (`L_c` is the coarse cube operator with cube side `n0`).

- **`C_A=1`.** Every nonempty support `B` contains at least one link base `x`, so `An(B) supset An({x})` has size at least `n'^4`. Therefore `L' >= I` on every nonempty ANOVA mode, and in particular `lambda_perp := inf sigma(L'|_V) >= 1` on the non-coarse complement `V`; `C_A=1` makes `C_A^{-1}P = P <= L'`.
- **`C_B=1`.** Let `C` be any coarse-measurable support, with `An_c(C)` its coarse anchors (`cube side n0`). For each `y in An_c(C)` pick a coarse link in `C` whose base `x` lies in `y+[0,n0-1]^4`, and for each `s in {0,...,b-1}^4` set `z = b y - s mod M`. The fine cube `V_z` of side `n'=b n0` contains a fine link of the lifted path of that coarse link (`x_f - z = b(x-y)+k e_mu+s in [0,b n0-1]^4`), so `z in An_f(C)`. The map `(y,s) -> z` is injective (`z mod b = -s`, `y` recovered from `b y`), hence `N_f(C) >= b^4 N_c(C)`. Since `n'^4=b^4 n0^4`, `lambda_c(C) <= lambda_f(C)`. Thus `T_c <= L'` on coarse modes and `C_B=1` works.
- **Sharpness of `C_B=1`.** A coarse winding loop of length `L0` along a coordinate has `N_c=L0 n0^3` and lifted `N_f=M n'^3=b^4 N_c`, so `lambda_c=lambda_f=L0/n0`; any `C_B<1` fails. Hence `C_B^{min}=1` on legal tori with coarse winding loops.
- **Gauge-invariant sharp witness.** A single fine plaquette is non-coarse-measurable (`b>=2`) and has `lambda_f=(n'+2)/n'`; thus `C_A^{min,gi} <= n'/(n'+2)`. On full space a single link achieves `lambda_min^perp=1`, so `C_A^{min,full}=max(C_A^{min,gi},1)=1` and the full/invariant inflation is `(n'+2)/n'`, confirming earlier report. The exact equality `C_A^{min,gi}=n'/(n'+2)` (all cycles have at least the unit-plaquette anchor coverage) is a repaired lemma; `(C_A,C_B)=(1,1)` already proves the split.
- **Diagonal tower at `beta_W=0`.** For any straight-path dyadic tower at zero coupling, `C_A=1` is uniform and `prod C_B=1 <= Gamma=1`; hence the diagonal H2 leaf holds at `beta_W=0` with `(C_A,Gamma)=(1,1)`.

## 4. earlier report 2D Z2 4x4->2x2 finite-group toy audit

`z2_4x4_haar_frontier.py` enumerates all `2^17` fine cycles at product Haar (`M=4,L0=2,b=2,n'=2,n0=1`). `C_A^{min}=1/2` is confirmed (`min non-coarse anchor coverage 8`, `lambda=8/4=2`). For the coarse side the script computes `lamc=Fr(ccov,4)` (line 179). Since `L_c=n0^{-2} sum` with `n0=1`, the coarse eigenvalue numerator `ccov` must be divided by `n0^2=1`, not by `n'^2=4`. Corrected ratios are `ratio_corr = 4 * ccov / acov`; the maximum is `1` (attained at coarse winding loops, `ccov=2, acov=8 -> 1`), whereas the script's `ccov/acov` gives `1/4`. Thus `C_B^{min}=1` under the earlier report operator definition; no fixed-torus counterexample to `C_B>=1` survives. `checks.py` §A reproduces every cycle both ways and asserts the factor `4`; §B exhaustively checks the lift inequality `N_f>=b^d N_c` on all 31 nonzero coarse cycles of a 2D `L0=2,n0=1,b=2` torus plus 40 sampled cycles each in 3D/4D.

## 5. Scope, toy-to-Wilson overclaim flags, and remaining leaf

1. **earlier report counterexample is actual Wilson `beta_W=0`**, not finite beta; it refutes the claimed sharp `beta=0` Poincare theorem and any exact constant derived from it. It does not by itself disprove the weaker valid bounds used elsewhere (e.g. `varpi=1` at `beta=0`), which are strictly below `(n+2)/n`.
2. **Finite-beta 2D Z2 toy data are not 4D Wilson bounds.** earlier report's exact brackets at `m=1/2,4/5` show `C_A^{min,gi}` rising from `1/2` (`beta=0`) to `0.757...`/`0.973...` and `C_B^{min,inf}` to `8.348...`; neither the beta=0 endpoint `(1,1)` nor the toy values gives a uniform `beta_W>0` 4D `C_A,C_B`.
3. **Smallest remaining leaf (C22-L3).** Under earlier report/earlier report the mass-gap routeI/H2 chain still needs the actual `beta_W>0` uniform `lambda_perp^(j)>=lambda_0>0` along the dyadic tower (equivalently uniform `C_A`), `C_B` summability, plus `Def44` limit and `Z/AC` regularity. This report closes only its `beta_W=0` endpoint and removes a false `beta=0` sharp constant plus a fake fixed-torus `C_B` counterexample; the `beta_W>0` leaf remains `OPEN`.
4. **Overclaim ruling.** No `beta_W=0`, 2D Z2, finite-group layered, or 3D testbed result here is an actual 4D `beta_W>0` Wilson theorem. The only actual-Wilson statements are at `beta_W=0` (product Haar) and are labelled accordingly.

## 6. Reproducibility

Run `python3 checks.py` from `the working archive report/` (pure Python 3 stdlib, deterministic, exact `Fraction`/integer arithmetic, no file/network reads) → `checks.log`: **SUMMARY PASS=96 FAIL=0 TOTAL=96**, exit 0. Sections: A 2D Z2 toy cycle audit (old vs corrected `C_B`); B exhaustive/sampled coarse-lift anchor injection; C exact 4D plaquette counts for `n=2..16`, counterexample to earlier report, corrected endpoint/inflation tables; D legal 4D `b=2,n0=2,L0=8` anchor sets (fine plaquette 384, coarse plaquette `32/560`, winding `64/1024`, ratios) and legal parameter grid; E eight corruption tests (wrong normalization, perturbed count, warp checks, finite-beta scope). No external code or data copied; all seed artifacts read-only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
