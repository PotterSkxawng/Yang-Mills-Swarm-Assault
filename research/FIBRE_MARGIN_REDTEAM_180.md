# report - Fibre-Margin Red-Team: Sharp Active-Subspace Factor, Exact Local AR(1) Collapse, and Quantifier Audit

**Role:** adversarial/red-team 1 for the fibre-margin campaign (`alpha_D`, `lambda_min(D_block)`, weighted coherence `(W)`, M2). **Scope:** exact Hilbert-space algebra, exact rational certificates, a solvable local Gaussian testbed, and consumer-constant audit. Actual 4D SU(2) Wilson uniform fibre margin remains `OPEN`; no actual-Wilson theorem or counterexample is claimed.

## 0. Verdict at a glance

1. **Refuted: the proposed active-subspace upper factor `alpha_{D,R}=||(P_R D P_R)^{-1}||` does not control `kappa/Lambda`.** An exact rational positive block gives `Lambda=1/4`, `kappa=1/2`, `alpha_{D,R}=1`, so `kappa <= alpha_{D,R} Lambda` fails (`1/2 > 1/4`). The correct sharp active-subspace factor is `beta_R := ||P_R D^{-1} P_R|| = 1/lambda_min(S_D)` (Schur complement of `D` on `R`), with `beta_R >= alpha_{D,R}` and `beta_R <= alpha_D`; the corrected inequality `kappa <= beta_R Lambda` is sharp (attained by rank-one `Z`). Exact certificate: `checks.py` §1, `18 PASS / 0 FAIL`.
2. **New local finite-range counterexample family: AR(1) Gaussian on a 6-cycle, `M=6`, block size `2`, cube side `n'=2`.** Covariance `C_{ij}=r^{d(i,j)}` (nearest-neighbour precision matrix, reflection-positive for `r in [0,1)`) has exact first-chaos fibre gap
   `lambda_min(D_block) = (1-r)(1+r)^2` (verified by exact rational PSD/determinant certificates at `r=1/2,4/5,9/10,99/100`), hence `lambda_min(D_block) -> 0`, `alpha_D -> infinity` as `r -> 1-`. At the same time `lambda_max(D_block) -> 3`, `Lambda -> 1/2`, and `kappa -> 1/6` (numerical limits; exact rational matrices). This is a local finite-range reflection-positive scalar Gaussian model where coherence is bounded while the fibre margin diverges and `kappa` persists; it refutes any mass/correlation-length-uniform fibre margin even in the local finite-range RP Gaussian class. It is not an actual 4D SU(2) Wilson counterexample.
3. **Quantifier correction for the campaign target.** A `beta_W`-uniform fibre margin on continuous-group Wilson is inconsistent with weak-coupling scaling (`alpha_D` expected to grow with `beta_W`); the correct consumer target is dyadic summability with explicit `alpha_D(beta_{W,j})` factors, i.e. `kappa_j <= alpha_D(beta_{W,j}) K_W/n_j'^2`, not a single constant `alpha_0` along a continuum tower. For actual Wilson this remains `OPEN`.
4. **Inherited constants survive red-team checks.** Exact inequalities `alpha_D <= alpha <= alpha_D/(1-kappa)` (`S_V=D-Z A^{-1}Z^*`) and `alpha_D <= C_A^{min}`, product-Gaussian `lambda_min(D_block)=1`, and the fibre-factor sandwich `tau^{-1}W <= n'^2 kappa <= alpha_D W` are consistent with the exact certificates below.

## 1. Exact active-subspace correction (`PROVED` + `COUNTEREXAMPLE`)

Let `T=[[A,Z^*],[Z,D]] > 0` on `H_c (+) H_v`, `A>0`, `D>0`, `Lambda=||Z A^{-1/2}||^2`, `kappa=||A^{-1/2}Z^*D^{-1}ZA^{-1/2}||`, `R=cl Ran Z`, `D_R=P_R D P_R`, `alpha_{D,R}=||D_R^{-1}||`.

- The prior-wave claim `kappa <= alpha_{D,R} Lambda` is **false**. Counterexample:
  `A=1`, `D=[[1,1],[1,2]]`, `Z=(1/2,0)^T`; `T` has leading minors `1, 3/4, 1/2`, so `T>0`.
  Then `Lambda=1/4`, `kappa=1/2`, `R=span e_1`, `D_R=1`, `alpha_{D,R}=1`, and `kappa=1/2 > 1/4=alpha_{D,R}Lambda`.
- Correct replacement: put `D=[[D_R,E^*],[E,D_perp]]` and `S_D=D_R-E^*D_perp^{-1}E` (the Schur complement of `D_perp` in `D`). Then `P_R D^{-1}P_R=S_D^{-1}` and
  \[
  \boxed{\ \Lambda/\tau \le \kappa \le \beta_R\,\Lambda \le \alpha_D\Lambda,\qquad
  \beta_R:=||P_RD^{-1}P_R||=\frac1{\lambda_{\min}(S_D)}\ge \alpha_{D,R}=||D_R^{-1}||.\ }
  \]
  Proof: `D^{-1}` compressed to `R` equals `S_D^{-1}`; `S_D <= D_R` gives `beta_R >= alpha_{D,R}`; compression gives `beta_R <= ||D^{-1}||=alpha_D`; `kappa = ||D^{-1/2}ZA^{-1/2}||^2 <= ||P_RD^{-1}P_R|| ||ZA^{-1/2}||^2`. Sharpness: if `Z=v w^*` is rank one with `v in R` the top eigenvector of `P_R D^{-1}P_R` and `A=1`, then `kappa/Lambda = <v,D^{-1}v> = beta_R`.
- In the counterexample `beta_R=2` and `kappa=beta_R Lambda=1/2` exactly. The global fibre-margin chain `alpha_D <= alpha <= alpha_D/(1-kappa)` is unaffected; only the false active-subspace shortcut is withdrawn.

## 2. Exact local AR(1) Gaussian fibre-gap collapse (`PROVED` rational certificates; limits `NUMERICAL`)

**Model.** Fine scalar sites `i in Z_6`; covariance `C_{ij}=r^{d(i,j)}` with cyclic distance `d`, `0<=r<1` (precision matrix cyclic tridiagonal, nearest-neighbour Gaussian action, reflection-positive). Coarse blocks are the three pairs `{2j,2j+1}`; cube side `n'=2`; `T=(1/2) sum_{x=0}^{5}(I-P'_x)`; `D_block=P T P|_{H_v}` on first-chaos fibre space.

**Exact gap certificate.** For every rational `r in {1/2,4/5,9/10,99/100}`, exact `Fraction` construction of `(M_D,G)` on `H_v` gives `det(M_D-lambda G)=0` and all principal minors of `M_D-lambda G` nonnegative at `lambda=(1-r)(1+r)^2`, proving `lambda_min(D_block)=(1-r)(1+r)^2` (`checks.py` §2; `checks.log` 18 PASS / 0 FAIL). Product `r=0` gives `M_D=G` (`D_block=I`), matching the product-Gaussian baseline.

**Consequence table** (pure-stdlib double-precision generalized eigensolve; `Lambda=||ZA^{-1/2}||^2`, `kappa=||D^{-1/2}ZA^{-1/2}||^2`):

| `r` | `lambda_min(D)` | `lambda_max(D)` | `Lambda` | `kappa` | `alpha_D=1/lambda_min` |
|---:|---:|---:|---:|---:|---:|
| 0.99 | 0.039601 | 2.950448 | 0.483543 | 0.163888 | 25.25 |
| 0.999 | 0.003996 | 2.995004 | 0.498335 | 0.166389 | 250.25 |
| 0.9999 | 0.000400 | 2.999500 | 0.499833 | 0.166639 | 2500.25 |
| 0.99999 | 0.000040 | 2.999951 | 0.500078 | 0.166696 | 25000.25 |

Thus `alpha_D -> infinity` while `Lambda -> 1/2` stays uniformly bounded and `kappa -> 1/6 > 0` persists. At fixed `n'=2` this is a sharp local realization of the `(W)`-bounded-but-`alpha_D`-divergent block mechanism (abstract `S1`), upgrading the nonlocal all-to-all RP Gaussian witness to a local finite-range reflection-positive scalar Gaussian. It does not by itself refute uniform-in-`n'` fibre margin at fixed mass, nor actual Wilson.

## 3. Consumer constants and quantifier audit (`PROVED` algebra; actual Wilson `OPEN`)

- **Exact dictionary:** with `tau=||D||`, `W=n'^2 Lambda`, `alpha_D=||D^{-1}||`, `beta_R` active factor,
  `tau^{-1}W <= n'^2 kappa <= beta_R W <= alpha_D W`, and `alpha_D <= alpha <= alpha_D/(1-kappa)` on `S_V` positive (`kappa<1`).
  For constant `(alpha_D,tau)` along a class, `(W)` and M2 are equivalent with optimal conversion `W/tau <= n'^2 kappa <= alpha_D W`; the active replacement `beta_R` improves the upper factor without changing the global theorem.
- **Uniformity failure:** the AR(1) family proves no theorem can bound `alpha_D` uniformly over correlation length/mass even with local finite-range reflection-positive Gaussian structure. For actual Wilson, a `beta_W`-uniform `alpha_D` is incompatible with expected weak-coupling scaling; consumers must carry `alpha_D(beta_{W,j})/n_j'^2` summability explicitly.
- **What is not claimed:** no uniform actual-Wilson `lambda_min(D_block)>=lambda_0` along the dyadic tower; no actual-Wilson counterexample; no closure of mass-gap routeI SDPI/M2/H2; no a Clay-level result/a breakthrough claim.

## 4. Reproducibility and status ledger

- `checks.py` (`python3 checks.py`; pure Python 3 stdlib): exact rational active-subspace counterexample, exact rational AR(1) `M=6,n'=2` certificates, product baseline, limit rows. Result: **18 PASS / 0 FAIL** (`checks.log`).
- `explore.py`, `explore_metrics.py`: pure-stdlib Gaussian first-chaos generalized-spectrum routines reproducing the numerical `Lambda,kappa` table.
- **Labels:** active-subspace erratum/corrected sharp `beta_R` theorem: `PROVED`/`COUNTEREXAMPLE`; AR(1) exact `lambda_min=(1-r)(1+r)^2` rational certificates: `PROVED`; `Lambda -> 1/2`, `kappa -> 1/6` table: `NUMERICAL`; local-Gaussian no-uniform-fibre-margin family: `COUNTEREXAMPLE` (scalar local finite-range RP class, not actual Wilson); actual 4D SU(2) Wilson fibre margin and mass-gap routeI M2: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
