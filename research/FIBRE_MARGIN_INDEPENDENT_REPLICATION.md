# Independent replication and referee report for the fibre-margin, D-block and weighted-M2 campaign seeds

**Role:** Campaign C06, Adversarial/Red-Team 2 (independent replication and referee).
**Date:** 2026-12-24.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement below is an exact finite-dimensional block-algebra result, an exact finite-group/testbed computation, or a model-class replication verdict. Nothing here is an actual 4D SU(2) Wilson proof.

## Integrator card

- **Exact claims / labels.**
  1. **Independent replication verdict (`PROVED` exact computation, model-class):** a from-scratch pure-stdlib replication harness passes **180 checks with 0 failures** and logs 4 erratum lines. It independently reproduces the block sandwich and S1/S2 admissibility; the Schur bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`; the product-Gaussian all-chaos compressed `D_block` spectra (`m=1..4`, `n'=2,4,8`) and the `RQ=1` vertical eigenvector; product-Haar base-in-cube cube-hit counts by brute force; hidden-layer counts, beta schedule and an exact 3x3 Z2 gauge test of the hidden-loop mechanism; the exact 2D Z2 `4x2` GKS numbers; the aligned-pair bundle table (12/12), per-F obstruction, seam, 4-star and dense reflection-positive common-mode values; and the layered-separator Lemma A potentials, gauge-ordering repair, product-Haar ANOVA inequality and geometry rows.
  2. **Erratum E1 (`COUNTEREXAMPLE` to an inherited constant; independently confirmed):** the product-Haar base-in-cube unit-plaquette hit count is `N_hit = n'^3(n'+2)`, not `(n'+1)^2 n'^2`, and the `T`-eigenvalue is `1+2/n'` (`2, 5/3, 3/2` at `n'=2,3,4`), not `(1+1/n')^2` (`9/4, 16/9, 25/16`). Brute force over all torus anchors gives `32 vs 36`, `135 vs 144`, `384 vs 400`. The qualitative conclusion `lambda_min(D_block^{gi}) > 1` and its limit `1` survive.
  3. **Erratum E2 (`AUDIT`, rounding):** the seed sample display `varpi >= 0.279018` is rounded up. Exact interval `0.5*exp(-7/12) in (0.2790175730, 0.2790175731)`; the certified floor is `varpi >= 0.279017` (and `> 27/100` is true). `Gamma <= 1.792002` is true (`exp(7/12) = 1.792001826...`).
  4. **Erratum E3 (`COUNTEREXAMPLE`; matches a sibling bridge report):** the closed-form `Gamma_k <= exp(2K_inf/n_0 + 8rK_1^2/(3n_0^2))` bound requires `n_0 >= 2K_1`. Without it the bound fails: own violation `x=K1/n0=0.99, r=1.2, K0=0` gives `log Gamma = 6.20369 > 5.51232`; the sibling single-step counterexample `n0=1000, K1=999, r=11/10, K0=0` is reproduced: `C_B = 1099.9 > exp(5.12527) = 168.219`. On the grid `x in (0,1/2]`, `r>1`, `K0>=0` the bound holds (worst margin `2.02e-4`).
  5. **Admissibility flag confirmed (`PROVED` exact algebra):** S1 (`A=1,C=1/n',D=1/n'^2`) with `c0=1` has `lambda_max(T)=1+1/n'^2 > 1`, so it violates `0<=T<=c0 I`. In the legal geometry (`M >= n'+2`, both even), `c0=(M/n')^4 >= (1+1/n')^4 > 1+1/n'^2` for all `n'>=1`, so S1 is admissible there; the seed sandwich proof only uses `D<=c0`, so the sandwich itself is unaffected. S2 non-realizability is confirmed (`D=n'^2>c0`).
  6. **Literal Cor. 2.2(c) "iff" refuted (`COUNTEREXAMPLE` in the block class):** `A=1, C=(1/n')E_11, D=diag(1,eps)` gives `W=1, kappa=1/n'^2, c_* = kappa n'^2/W = 1, alpha_D=1/eps -> infinity` while M2 holds. The bracket `1/lambda_max(D) <= c_* <= alpha_D` and the product-Gaussian values `m=2,n'=4`: `W=2/9, kappa=1/81, c_*=8/9, alpha_D=1` are verified. Fibre margin is sufficient, conservative, and not necessary.
  7. **Hidden-layer counterexample mechanism (`PROVED` model-class; exact 2D test):** the 4D counts `M n'^3 = r n'^4`, per-vertex plaquette incidence 24, link-plaquette incidence 6, exact side-2 cube plaquette union `192 <= 384 = 24 n'^4`, `1-tanh(b)=2/(e^{2b}+1)<=2e^{-2b}`, beta schedule `6.0945, 7.8274, 9.5602, 11.2931` and table `1.106e-2`, `2.026e-4` are confirmed. An exact 2D Z2 gauge enumeration on a 3x3 torus with cube side `n'=2` (all `2^18` link configurations aggregated exactly) gives `E[f_gamma]=0`, the GKS bound, and `E'_{n'}(f_gamma) = 1.434919, 0.224348, 0.002298` at `m=1/2, 9/10, 99/100`, each below the derived 2D bound `8 r n'^2 (1-m) = 24, 4.8, 0.48`. This supports the hidden-layer mechanism; it is not a 4D proof.
  8. **Coherence and fibre arithmetic replicated:** aligned-pair table 12/12 exact values by independent bundle enumeration; closed `(1,1)` law `2(n-2)^2/[n(3n+10)]`; per-F `Phi_ef=96, V_ef=24, Phi_e=160, V_e=56`, pair ratio `768 > 512`, joint `R/n'^3 = 9/34`; limits consistent (error decays from `n=40` to `n=80`); seam values `47,1535,7439,20831`, `R_w` identity `65` at `n'=4`, raw union `2145`; 4-star `R_w` at `n'=4` `1048591/1572608`, `>1/4`; dense reflection-positive common-mode `720/47`, `36/11`, `(45/47)n'^4`. Caveat: the bundle two-slice and 4-star/Gaussian formulas were replicated at the arithmetic/identity level, not re-derived from the Gaussian Gram.
  9. **Layered-separator obligations replicated (line-by-line read plus finite checks):** Lemma A integer potentials exist on all 23 tested boxes (`M=8,b=2,s=2,3,4`; `M=16,b=4,s=2,4`, zero contradictions); the repaired conjugation `U_e=g_x U_e^0 g_y^{-1}` telescopes and is gauge covariant in `60/60` S3 trials, while the literal right-multiplication is non-covariant in `57/60` and fails telescoping in `36/60`; ANOVA holds for all 256 functions at `d=1,L=3,n=2` (minimum ratio `1`, 6 equalities), and the `d=2,L=4,n=2` ratios are exactly `1, 7/4, 3/2, 9/4`; six geometry rows satisfy `n'^2<|S|`, `n'+1<M`, `eps=(n0/L0)^4`. No proof defect found. The global witness `E'_{n'}(f_4)=0` does not conflict with the local `BP_loc` theorem or with ANOVA.
  10. **Sibling spot-audit:** independent checks confirm the sharp-constant certificate (S1 admissibility, Schur bracket, scalar extremizer), the coupled-channel `c_*` correction and its decoupled counterexample, the Gamma-bound counterexample and the `varpi` rounding. The ordered-phase flat-limit count `lambda=(1-1/n')^3` (`1/8` at `n'=2`, `27/64` at `n'=4`) is confirmed at the arithmetic level. **Propagation flag:** the superseded `(n'+1)^2 n'^2` and `(1+1/n')^2` still appear in three sibling reports that predate the correction; they should be reconciled by the campaign errata owner.
- **Scope.** All replicated results are finite-dimensional block algebra, exact finite-group/testbed computation, or model-class theorems. Actual 4D SU(2) Wilson targets (uniform `lambda_min(D_block)>=lambda_0>0`, curvature-coupled exclusions of hidden modes, actual-Wilson coherence/SDPI/Gram inputs and the missing-estimate list) remain **`OPEN`**. The seed hidden-layer counterexample is a `COUNTEREXAMPLE` in the local `SU(2) x Z2` gauge-Gibbs class only.
- **Constants.** `N_hit=n'^3(n'+2)`; `lambda_min(D_block^{gi}, beta_W=0)=1+2/n'`; `c_* = kappa n'^2/W`, `1/lambda_max(D)<=c_*<=alpha_D`; `varpi in (0.2790175730,0.2790175731)`; the closed-form Gamma bound needs `n_0>=2K_1`; `min_union=(n'-1)^3 n'`, `lambda_flat=(1-1/n')^3 >= 1/8`.
- **Files.** Replication scripts `replicate.py` and `replicate2.py`, combined log `replicate.log`, referee report `REPORT.md`, this public report `PUBLIC_REPORT.md`.
- **One-line public summary.** An independent from-scratch replication of the fibre-margin campaign passes 180 exact checks with no failures, confirms four errata (corrected product-Haar count and eigenvalue, a rounded coherence constant, a missing Gamma-bound hypothesis, and an admissibility/non-necessity correction), and leaves every actual 4D SU(2) Wilson claim open.
- **Opening exploited.** The three seed deliverables: the exact fibre-factor sandwich and sharp constants, the hidden `SU(2) x Z2` layer counterexample and spectra, and the coherence/fibre audit plus layered hidden-holonomy separator. Result: independent pass/fail/scope verdicts and named errata; ledger items on exact equivalence and constants, hidden-layer scope, spectra and tower identities move to line-locked referee verdicts, while all actual-Wilson items stay open.
- **Ledger item moved.** Exact `(W)<->M2` equivalence and sharp constants (sandwich/Schur/`c_*` confirmed; admissibility and non-necessity corrections); hidden-layer counterexamples and scope (confirmed, model class); certified small-torus spectra (Gaussian spectra confirmed; product-Haar constant corrected; actual `beta_W>0` SU(2) spectra `OPEN`); uniform scale/tower identities confirmed; actual-Wilson scope locked `OPEN`.

## 1. Verdict table (independent replication)

| # | Seed claim | Independent result | Verdict |
|---|---|---|---|
| 1 | Sandwich `W/(c0 n'^2)<=kappa<=alpha_D W/n'^2`; S1/S2 extremals | S1 and S2 exact values; 40/40 random admissible blocks pass | PASS |
| 2 | S1 `c0=1` admissible for `0<=T<=c0 I` | `lambda_max(T)=1+1/n'^2>1=c0`; legal `c0=(M/n')^4>1+1/n'^2` | PASS + FLAG |
| 3 | S2 non-realizable by `T<=c0 I` | `D=n'^2>c0`; confirmed | PASS |
| 4 | Schur bracket `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)` | scalar equality family; 40/40 random admissible 2-channel blocks certify both sides by exact PSD | PASS |
| 5 | Literal Cor. 2.2(c) `iff sup alpha_D<infty` | decoupled channel `W=1,kappa=1/n'^2,c_*=1,alpha_D=100`; `c_*` bracket verified | COUNTEREXAMPLE |
| 6 | Product-Gaussian all-chaos spectra | all 12 exact rational spectra reproduced; vertical eigenvector `RQ=1`; coarse overlap `2^{1-m}` | PASS |
| 7 | Product-Haar unit-plaquette hit count `(n'+1)^2 n'^2`, `lambda_min=(1+1/n')^2` | brute force `32,135,384 = n'^3(n'+2)`; `lambda=2,5/3,3/2 = 1+2/n'` | ERRATUM E1 |
| 8 | Single-link hit count `n'^4`, `lambda=1` | brute force `16,81,256` | PASS |
| 9 | Hidden-layer counts, `<=24 n'^4`, `1-tanh b<=2e^{-2b}`, schedule, table | all confirmed; `192<=384` exact union; schedule and table values exact | PASS |
| 10 | Hidden-layer Thm 3.1 mechanism | exact 2D Z2 3x3 test: `E[f_gamma]=0`, GKS holds, `E'_{n'}(f_gamma)` below 2D bound at `m=1/2,9/10,99/100` | PASS (model-class mechanism) |
| 11 | 2D Z2 `4x2` `m=1/2`: `E[sigma_p]=387/514`, `P(-1)=127/1028` | exhaustive `2^16` enumeration exact match | PASS |
| 12 | Aligned-pair table, per-F `768>512`/joint `9/34`, closed `(1,1)` law, limits | independent bundle enumeration reproduces all; limits decay | PASS (identity level) |
| 13 | Seam values, `R_w`, raw union, 4-star, dense common-mode | all exact arithmetic identities | PASS (identity level) |
| 14 | Seam-cancellation Lemma A potentials | 0 contradictions on 23 boxes | PASS |
| 15 | Gauge-ordering repair vs literal right-multiplication | repaired 60/60 covariant and telescoping; literal fails covariance 57/60, telescoping 36/60 | PASS |
| 16 | ANOVA `E_n>=Var` | d=1 all 256 functions min ratio 1 (6 equalities); d=2 ratios `1,7/4,3/2,9/4` | PASS |
| 17 | Geometry rows `n'^2<|S|`, `n'+1<M`, `eps=(n0/L0)^4` | six rows exact | PASS |
| 18 | Consumer sample `K1=1/4`, `logGamma=7/12`, `Gamma<=1.792002`, `varpi>=0.279018` | first three true; `varpi=0.279017573...<0.279018` | ERRATUM E2 (rounding) |
| 19 | Closed-form Gamma bound | holds on grid `n0>=2K1` (worst margin `2e-4`); fails without: `logGamma=6.2037>5.5123` at `x=0.99,r=1.2,K0=0`; sibling k=1 case `1099.9>168.2` | ERRATUM E3 (missing hypothesis) |
| 20 | Ordered-phase flat-limit count `lambda=(1-1/n')^3` | `2s^4-(s-1)s^3=s^3(s+1)`, `(n'-1)^3 n'/n'^4`; `1/8` at `n'=2`, `27/64` at `n'=4` | PASS (arithmetic audit) |

## 2. Details of the errata and referee findings

### 2.1 E1: product-Haar base-in-cube plaquette count
The four links of a unit plaquette based at `x` in plane `(0,1)` have **three** distinct base sites: `x` (two links), `x+e_0` (direction 1) and `x+e_1` (direction 0). A cube `V_y` hits the plaquette iff `y` lies in the union of the three anchor boxes. Inclusion-exclusion gives
```
3n'^4 - 2(n'-1)n'^3 - (n'-1)^2 n'^2 + (n'-1)^2 n'^2 = n'^3(n'+2).
```
Brute force over `(Z/M)^4` anchors (`M=2n'`, `n'=2,3,4`) gives `32, 135, 384`, matching `n'^3(n'+2)` and disproving `(n'+1)^2 n'^2 = 36, 144, 400`. The latter is the union for the four vertex sites of the square, not the link base-site support. Hence `T` on gauge-invariant fibre functions has `lambda_min(D_block^{gi}) = 1+2/n'` at `beta_W=0` (attained by a unit-plaquette character, the minimal closed-loop support), with values `2, 5/3, 3/2` at `n'=2,3,4`. The conclusions `>1`, limit `1`, and the consumer constants are unchanged; the seed's consumer sample does not use this baseline.

### 2.2 E2: `varpi` rounding
`log Gamma = 7/12` exactly; exact rational Taylor enclosure gives `1.792001826 < exp(7/12) < 1.792001827`, so `0.279017572 < varpi = 0.5 exp(-7/12) < 0.279017574`. The printed `varpi >= 0.279018` is false at the sixth decimal because the seed's upper bound on `Gamma` was a truncated Taylor polynomial. Correct certified statement: `varpi >= 0.279017` (and `> 27/100`). `Gamma <= 1.792002` remains true.

### 2.3 E3: missing `n_0 >= 2K_1` hypothesis
The theorem lists `n_{j-1} > K_1` only; the closed-form product bound additionally needs `n_0 >= 2K_1`. Own counterexample (`K_0=0`, `r=1.2`, `x=K_1/n_0=0.99`, limit `k->infinity`): `log Gamma = 6.20369 > 5.51232 = 2rx + 8rx^2/3`. The sibling one-step counterexample `n_0=1000, K_1=999, r=11/10, K_0=0` is reproduced: `C_B = 1099.9 > exp(5.12527) = 168.219`. For `x in (0,1/2]`, `r>1`, `K_0>=0`, a grid check (`5 x 5 x 4` points, `k<=200`) found no violation, worst margin `2.02e-4`.

### 2.4 Admissibility and non-necessity
- S1 at `c0=1` violates `0<=T<=c0 I` (`lambda_max(T)=1+1/n'^2`), but every legal `M=2L>n'=2n` satisfies `c0=(M/n')^4 >= (1+1/n')^4 > 1+1/n'^2`, so S1 is admissible in actual legal geometry. The sandwich needs only `D<=c0`, so the theorem is unaffected.
- `c_* = kappa n'^2/W` is the exact smallest constant in `kappa <= c W/n'^2`, with `1/lambda_max(D)<=c_*<=alpha_D`. The literal "iff" fails when a decoupled channel drives `alpha_D -> infinity` while `W, kappa, c_*` stay bounded; explicit block `A=1, C=(1/n')E_11, D=diag(1,eps)` gives `W=1, kappa=1/n'^2, c_*=1, alpha_D=100`. Product-Gaussian `m=2,n'=4` values `W=2/9, kappa=1/81, c_*=8/9, alpha_D=1` verified.

### 2.5 Hidden-layer mechanism: exact 2D Z2 test
In 2D the same structure gives `E[(f-P'_x f)^2] <= 4 mu(B_x^c)` and `mu(B_x^c) <= (n'+1)^2(1-m)/2`, hence `E'_{n'}(f_gamma) <= 8 r n'^2(1-m)` (cubes meeting a noncontractible loop: `M n'`). Exact enumeration of all `2^18` Z2 gauge configurations on the 3x3 torus (`n'=2`, `M=3`, `r=3/2`) with integer weights `K^{nplus}`, `K=(1+m)/(1-m)`:

| `m` | `K` | `E[sigma_p]` | `P(sigma_p=-1)` | `E_2(f_gamma)` exact | 2D bound `8 r n'^2(1-m)` |
|---|---|---|---|---|---|
| 1/2 | 3 | 0.50292 | 0.12427 | 1.434919 | 24 |
| 9/10 | 19 | 0.95895 | 0.01026 | 0.224348 | 4.8 |
| 99/100 | 199 | 0.99960 | 0.00010 | 0.002298 | 0.48 |

`E[f_gamma]=0` exactly at every `m` (twist symmetry); the GKS inequalities hold; `E_2` is an exact rational from the conditional-expectation table.

## 3. Scope and ledger line-lock

| Ledger item | Independent verdict | Evidence in this report |
|---|---|---|
| C06-L1 actual-Wilson uniform `lambda_min(D_block)>=lambda_0>0` | **OPEN** (no proof, no actual-Wilson counterexample; the hidden-layer counterexample is `SU(2) x Z2` model class) | S1, S4 |
| C06-L2 curvature-coupled D-block estimates and hidden modes | **OPEN** for actual Wilson; hidden-layer mechanism and `SU(2) x Z2` obstruction confirmed at model-class level | S4, S7 |
| C06-L3 exact `(W)<->M2` and sharp constants | **PROVED** block-class sandwich/Schur/`c_*`; admissibility erratum; literal "iff" refuted; actual-Wilson inputs `OPEN` | S1, S8 |
| C06-L4 hidden-layer/local-product/common-mode counterexamples and scope | **COUNTEREXAMPLE** model class confirmed; scope locked (not actual Wilson) | S4, S3, S6 |
| C06-L5 certified small-torus `beta_W>0` D-block spectra | product-Gaussian spectra `PROVED` model-class; product-Haar `beta_W=0` constant corrected; actual `beta_W>0` spectra **OPEN** | S2, S3 |
| C06-L6 uniform `L, n'<2L, L0, q` bounds and tower invariance | count/tower/geometry identities confirmed; uniform actual-Wilson bounds **OPEN** | S3, S4, S7 |
| C06-L7 bridge to SDPI/Gram (sufficient/necessary/conservative) | sufficient with `(W),(S),(B),(H1)`, conservative and not necessary; sharp bracket confirmed; Gamma bound needs `n0>=2K1`; actual-Wilson inputs `OPEN` | S1, S8 |
| C06-L8 actual-Wilson instantiation and missing estimate list | missing inputs `(F),(W),(S),(B),(SO)/(CM)` and all intermediate tower laws remain **OPEN** | all sections |

## 4. Reproducibility

Pure Python 3 standard library (`fractions.Fraction`, `math`, `itertools`, `random` with fixed seeds); no seed code imported or executed; deterministic; both scripts exit 0. `replicate.py` covers S1-S4 (block algebra, admissibility, Schur, `c_*`, consumer sample and Gamma grid, Gaussian spectra, product-Haar brute force, hidden-layer counts and exact 3x3 Z2 enumeration). `replicate2.py` covers S5-S8 (2D Z2 4x2 GKS, coherence bundle table and identities, layered-separator obligations, sibling spot-audits). The combined log records 180 PASS lines, 0 FAIL lines and 4 erratum lines.

## 5. Credits

Read-only inputs: the campaign ledger/lane board/directives and live ledger; the three seed reports and their exact check scripts; landed sibling reports read for overlap and audit only (never copied as code). Standard external inequality: GKS/Griffiths for ferromagnetic Z2 lattice gauge (Ginibre-Grossmann-Ruelle 1971; Griffiths 1967), used as a comparison lemma only. No external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
