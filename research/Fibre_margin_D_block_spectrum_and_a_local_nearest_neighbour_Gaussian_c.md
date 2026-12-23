# report - Campaign C11 (S1 Scout/Literature): fibre margin `alpha_D`, `D_block` spectrum, weighted M2

**Slot:** report · **Role:** Scout/Literature (S1) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every exact/finite statement below is Hilbert-space algebra, an exact finite-dimensional certificate, or a specified non-Wilson Gaussian/model-class result. **No statement is an actual 4D SU(2) Wilson theorem; actual Wilson remains `OPEN`.**

---

## 0. Verdict at a glance

1. **State of Opening 14 / C11 (actual Wilson `OPEN`).** The report corpus already settles the exact fibre-factor algebra and the product/testbed spectra: product-Gaussian first-chaos `lambda_min(D_block)=1` for all chaos/d/tori (`PROVED`, report/124/125/128); product-Haar full `lambda_min(D_block)=1`; product-Haar gauge-invariant `lambda_min(D_block^{gi})=(1+1/n')^2` (`PROVED`, base-site convention, report); massive 1D Gaussian `m^2=1` first-chaos values `117/110, 839/770` exact and `>1` numerically for `m<=4`; 2D Z2 toy `lambda_min(D_block) in [1,4/3]` while `lambda_min(A)->0`; nonlocal hidden-sign law gives `lambda_min(D_block)=0` exactly; RP all-to-all Gaussian has `kappa=675/3619`, `W->infinity`; no proof or actual-Wilson counterexample of uniform `lambda_min(D_block)>=lambda_0>0` exists (`OPEN`).

2. **Exact fibre-factor equivalence and SDPI bridge (re-audited, `PROVED`).** With `T=n'^{-d} sum_x(I-P'_x)=[[A,C],[C*,D]]` on `H_c oplus H_v`, `alpha_D=||D^{-1}||`, `tau=||D||`, `W=n'^2||C^*A^{-1/2}||^2`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`:
   \[
   \tau^{-1}W\ \le\ n'^2\kappa\ \le\ \alpha_D W\ \le\ \alpha W,\qquad
   \alpha_D\ \le\ \alpha_{\rm SDPI}=\|(D-C^*A^{-1}C)^{-1}\|\ \le\ \frac{\alpha_D}{1-\kappa}.
   \]
   Hence on fixed-aspect-ratio legal tori `(W) <=> M2` quantitatively iff `alpha_D` is uniformly bounded; `(W)` alone cannot replace fibre margin. The SDPI margin `C_A^0 > alpha_{\rm SDPI}` follows from `C_A^0 > alpha_D/(1-\kappa)`; conversely `alpha_{\rm SDPI}<infinity` forces `alpha_D<infinity`. Thus **uniform fibre margin ⇔ uniform SDPI margin given `kappa<=kappa_0<1`** (`PROVED`, consumer constants below).

3. **New result - a local nearest-neighbour Gaussian counterexample to coupling-uniform fibre margin despite bounded `(W)` and coarse margin (`COUNTEREXAMPLE`, exact + certified numerics).** On the 1D torus `M=2n'`, block pairs `{2y,2y+1}`, base-site cubes, coarse map `c_y=(x_{2y}+x_{2y+1})/sqrt2`, take the genuine local finite-range Gaussian law
   \[
   x\sim N(0,C),\qquad C=(I+\lambda L^\top L)^{-1},\qquad (Lx)_i=x_i+x_{i+1}\ \text{(cyclic)} ,
   \]
   with nearest-neighbour precision only. As `lambda -> infinity` the near-null alternating mode `(-1)^i` is hidden from block sums (`c_y=0` on it) and becomes determined by every cube exterior, so `lambda_min(D_block) -> 0` (`alpha_D -> infinity`). For fixed `n'=4` (`M=8`) across `lambda=1..10^4`: `D_min: 0.700, 0.1985, 0.02437, 2.494e-3, 2.499e-4` (`~2.5/lambda`), while `A in [1.05,1.20]`, `W in [0.543,0.835]` (`K<=0.84<1`), and `kappa: 0.0588, 0.0912, 0.662, 6.70, 68.1 -> infinity` (fails M2). At `n'=2` (`M=4`) we give an **exact rational certificate** `lambda_min(D_block)=1/(lambda+1)`, `W=kappa=0` (`lambda=1,2,5,10,100`). Thus in the local finite-range Gaussian class, positivity + coarse margin + `(W)` with `K<1` still do **not** imply a coupling-uniform fibre margin or M2; the sharp factor `alpha_D` in `n'^2 kappa <= alpha_D W` is genuinely load-bearing. This partially resolves report OPEN item 6 negatively in the **coupling-uniform local-Gibbs** sense; a **fixed-law dyadic tower** with bounded `(W)` and `alpha_D->infinity` remains `OPEN` (in this family `W` grows with `n'` at fixed `lambda`).

4. **Complementary positive testbed (`NUMERICAL`).** For **fixed** local Gaussian precision (`P=diag(2+m^2)-adjacency`), first-chaos `lambda_min(D_block)` approaches `1` from above as `n'` grows: `m^2=1`: `1.125, 1.063636(=117/110), 1.042440, 1.031831, 1.025464` at `n'=2,4,6,8,10`; `m^2=0.01`: `1.32894, 1.19608, 1.13918, 1.10761, 1.08755`; 1D massless (zero-mode removed): `1/3, 1.05, 1.047619, 1.064971, 1.058182` for `n'=2,4,6,8,10`. So fixed-law local Gaussian towers show no fibre-gap collapse; the counterexample requires coupling growing with the observability scale.

5. **Top three concrete attacks for C11 (in priority order).**
   - **A1 (local-Gibbs phase diagram):** prove/refute whether any **fixed-interaction** finite-range Gibbs tower can have `alpha_D->infinity` with bounded `(W)`; our family shows the critical coupling scale `lambda >> n'^2` drives `D_min->0` but `W` grows with `n'`. Determine the exact joint scaling `(n',lambda)` of `(D_min,κ,W,A)`; this isolates the missing Wilson-specific input.
   - **A2 (Wilson `beta_W>0` `D_block` trial):** compute the O(`beta_W^2`) `D_block` quadratric form on the all-fibre unit-plaquette orbit-sum trial in the v7 base-site convention (extending report's `beta=0` exact `(1+1/n')^2`), to test whether strong-coupling curvature raises or lowers the fibre margin; no all-`f` upper/lower proof at `beta_W>0` exists.
   - **A3 (direct SDPI margin without Schur loss):** sharpen `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)` using the active-subspace/weighted spectrum of `D^{1/2}(I-K^*K)D^{1/2}` (`K=A^{-1/2}CD^{-1/2}`); seek tower-uniform `C_A^0` directly from `S_T` instead of routing through global `alpha_D` or `alpha`. Actual Wilson remains `OPEN`.

---

## 1. State map and inherited constants (checked)

- **Operator dictionary (`QUOTE`/`PROVED`, report/124/128/130, report):** `Q=E[·|c]`, `P=I-Q`, `P'_x=E[·|outside cube x]`, `T=n'^{-d} sum_x(I-P'_x)`; `D_block=PTP|_{H_v}`; `alpha_D=1/lambda_min(D_block)`. `W=n'^2||C^*A^{-1/2}||^2=n'^2 Lambda`; `W<=K` in `d=4` is `||sum_x w_x(g)||^2 <= K n'^6 A(g)`; **M2** is `kappa<=K_M/n'^2`.
- **Fibre-factor equivalence (`PROVED`, report Thm 2.1):** `tau^{-1}W <= n'^2 kappa <= alpha_D W <= alpha W`, `alpha_D=||D^{-1}||`, `tau=||D||<=c_0=(L/n)^d`, `alpha=||T^{-1/2}PT^{-1/2}||`. Sharp factors: S1 (`A=1,C=1/n',D=1/n'^2`) and S2 (`A=1,C=1,D=n'^2`) saturate opposite sides; active-subspace refinement `tau_R^{-1}W <= n'^2 kappa <= alpha_{D,R}W` on `R=cl Ran(C^*)`.
- **SDPI inequalities (`PROVED`, report + Schur):** writing `K=A^{-1/2}CD^{-1/2}`, `||K||^2=kappa` and `S=D^{1/2}(I-K^*K)D^{1/2}=D-C^*A^{-1}C=s_T` (normalisation `a` cancels), `(1-kappa)D <= S <= D`, so `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`. Scalar `T_x=[[1,sqrt x],[sqrt x,1]]` gives `alpha_D=1`, `alpha_SDPI=1/(1-x)`, equality in the upper bound; `C=0` gives lower equality.
- **Model spectra checked/reproduced:** product Gaussian first chaos `D_min=A_min=1`, `kappa=W=0` in 1D scalar block-average model (our check `n'=2,4`); product-Haar gauge-invariant `lambda_min(D_block^{gi})=(1+1/n')^2` at `beta=0` via unit-plaquette support count `n'^2(n'+1)^2/n'^4` (base-site convention, report; all-fibre plaquette exists at odd transverse coordinates); massive Gaussian exact first-chaos `117/110` at `M=8,L=4,n'=4,m^2=1` matches report; Z2 4x2 toy `lambda_min(D_block)=1.0000,1.0016,1.0586,1.2597,1.3144,1.3287,1.3332` at `m=0,0.2,0.5,0.8,0.9,0.95,0.99` with `lambda_min(A)->0` (report); hidden-sign law `lambda_min(D_block)=0` (report); RP Gaussian `kappa=675/3619`, `delta^2=675/124`, `alpha_D=1472/77` (earlier working reports).
- **Errata/scope flags confirmed:** (i) `C_A^{min}=1/lambda_min(S_V)` (Schur), not `1/lambda_min(D_block)`; `1/lambda_min(D_block)=alpha_D` is only a sufficient denominator (report note); (ii) `lambda_min(D_block)>=lambda_0` is not equivalent to `lambda_min(A)>=epsilon` (Z2 and massive Gaussian separations); (iii) cube convention base-site `n'^d` vs link-interior `n'^3(n'-1)` remains an `OPEN` adjudication (all new counts here are base-site); (iv) `V_2` weighted quotient is `1/64`, not `1/16` (report); (v) report OPEN item 6 is now PARTIALLY RESOLVED as stated in §0 item 3.
- **External comparators (report survey, `CLAIMED` only; not re-proved):** Piazza-Shen arXiv:2610.35286 (2D SU(N) volume-uniform LSI all `beta`, two-scale disintegration) and Nissim arXiv:2510.22788 (large-`N` U(N) 't Hooft mass gap/uniqueness) remain method comparators only; no external estimate for 4D finite-`N` `lambda_min(D_block)`, `(W)`, or M2.

---

## 2. New local-Gibbs counterexample: exact and certified data

**Model (`COUNTEREXAMPLE`, non-Wilson).** 1D periodic fine torus `M=2n'`, i.i.d. block decomposition `b=2`, coarse map `c_y=(x_{2y}+x_{2y+1})/sqrt2`; precision `P=I+lambda L^T L` with `(Lx)_i=x_i+x_{i+1}` (so `P_{ii}=1+2lambda`, `P_{i,i+1}=lambda`). This is a nearest-neighbour finite-range Gaussian Gibbs measure. For fixed `lambda`, correlations alternate and decay with length `~sqrt(lambda)`; as `lambda->infinity`, `C->(1/M)vv^T` on the alternating vector `v_i=(-1)^i`, which is `C`-orthogonal to every block sum `c_y`.

**Exact rational certificate (`PROVED` for `M=4,n'=2`, lambda in {1,2,5,10,100}).** Computing all conditional covariances `S_x=C_{II}-C_{IE}C_{EE}^{-1}C_{EI}` and the generalized pencil `(V^T MT V, V^T C V)` in `Fraction` arithmetic gives:
\[
\lambda_{\min}(D_{\rm block})=\frac{1}{\lambda+1},\qquad W=\kappa=0,
\]
with 2x2 PSD/singularity certificate (`Q>=0`, `det Q=0`, `tr Q>0`, `det G_v>0`) and zero cross block. (Script assertions pass; log lines 1-6.)

**Certified float scan (`NUMERICAL`, Jacobi generalized eigenproblem, no numpy).** Representative rows (`P=I+lambda L^T L`):

| `n'` | `M` | `lambda` | `D_min` | `D_max` | `A_min` | `A_max` | `kappa` | `W` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 1 | 0.5 | 1.125 | 1.125 | 1.25 | ~0 | ~0 |
| 2 | 4 | 10000 | 9.999e-5 | 1.3333 | 1.3333 | 1.3333 | ~0 | ~0 |
| 4 | 8 | 1 | 0.7 | 1.0636 | 1.05 | 1.1364 | 0.058756 | 0.83537 |
| 4 | 8 | 100 | 0.0243666 | 1.1961 | 1.0971 | 1.1990 | 0.66224 | 0.54332 |
| 4 | 8 | 1000 | 0.00249352 | 1.1996 | 1.0997 | 1.1999 | 6.7026 | 0.54460 |
| 4 | 8 | 10000 | 0.000249935 | 1.2000 | 1.1000 | 1.2000 | 68.124 | 0.54723 |
| 6 | 12 | 1 | 0.794872 | 1.0424 | 1.0363 | 1.0920 | 0.27754 | 8.9324 |
| 6 | 12 | 10000 | 0.000466433 | 1.1428 | 0.99999 | 1.1428 | 20.57 | 3.1282 |
| 8 | 16 | 10 | 0.413449 | 1.0866 | 0.97835 | 1.1030 | 0.15048 | 10.084 |

At `n'=4` throughout `lambda in [1,10^4]`: `A_min>=1.05`, `W<=0.836`, while `D_min<=0.7/(lambda/1)` decreases `~2.5/lambda -> 0` (`alpha_D~0.4 lambda -> infinity`) and `kappa~6.8e-3 lambda -> infinity`. Thus `(W)` holds with a uniform constant at this torus, coarse margin holds uniformly, yet both M2 and uniform fibre margin fail as the local coupling grows. At fixed `lambda=0` our code reproduces product Gaussian `D_min=A_min=1`, `kappa=W=0`; at `lambda=1` it reproduces the report massive/massless first-chaos trend (`D_min->1` as `n'` grows for fixed `lambda`). Log: `logs/cert_local_hidden.log`.

**What this proves and does not prove.** `COUNTEREXAMPLE` to: “positivity + local finite-range Gaussian + uniform coarse margin + `(W)` with coupling-free constant imply a coupling-uniform fibre margin/M2.” It does **not** refute actual 4D SU(2) Wilson (non-Wilson 1D scalar Gaussian), nor the fixed-interaction dyadic-tower uniformity question. It confirms the exact algebra warning of earlier working reports from a genuine local measure rather than an all-to-all RP Gaussian.

---

## 3. Exact algebra checks and consumer constants

- **Consumer chain (`PROVED`):** if `alpha_D<=a_0`, `kappa<=kappa_0<1`, and `C_A^0 > a_0/(1-kappa_0)`, then `C_A^0 > alpha_SDPI`, so exact Schur SDPI criterion holds; if in addition `beta_0<=b_0` and `kappa<=K_1/n'^2`, then `delta^2 <= alpha_D beta_0 kappa/(1-kappa)^2 <= a_0 b_0 K_1/[(1-kappa_0)^2 n'^2]` (using report (0.1)). Under `(W)<=K`, this becomes `delta^2 <= a_0 b_0 K/[(1-kappa_0)^2 n'^2]` via M2 (`kappa<=a_0 K/n'^2`).
- **Sharpness checks (`COUNTEREXAMPLE`/`PROVED`):** S1/S2 saturate `tau^{-1}W <= n'^2 kappa <= alpha_D W`; scalar `T_x` saturates `alpha_SDPI=alpha_D/(1-kappa)`; our local Gaussian table satisfies the sandwich with `n'^2 kappa` between `W/tau` and `alpha_D W` (`n'=4,lambda=10^4`: `W/tau~0.456 <= n'^2 kappa=1090 <= alpha_D W=2190`).
- **Numerical residuals:** dense symmetric Jacobi eigenproblems, no Lanczos; all matrices sizes `M<=16` and generalized metrics positive definite (`chol` checks). Float values are `NUMERICAL`; exact statements are the `Fraction` certificates in §2.

---

## 4. Top attacks / handoff to C11 consumers

1. **A1 (resolve fixed-law tower question):** prove or refute existence of a fixed-interaction local finite-range Gibbs tower with bounded `(W)` and `alpha_D->infinity`; the present model shows `(W)` stays bounded in `lambda` at fixed `n'`, but grows with `n'` for fixed `lambda`. A scaling analysis `(n',lambda) -> (D_min,kappa,W,A)` would decide whether the RP all-to-all obstruction can be localized along a tower.
2. **A2 (`beta_W>0` Wilson trial):** compute O(`beta_W^2`) correction to the `beta=0` exact gauge-invariant fibre gap `(1+1/n')^2` on the all-fibre plaquette trial (base-site convention), and test monotonicity vs `beta_W`.
3. **A3 (direct SDPI):** bound `alpha_{SDPI}=1/lambda_min(D^{1/2}(I-K^*K)D^{1/2})` directly; the gap between `alpha_D` and `alpha_D/(1-kappa)` is controlled by the relative position of `Ran(K^*)` and the bottom eigenspace of `D`, a sharper target than global Schur loss.

**Bottom line.** Exact fibre-factor equivalence and SDPI bridge are verified (`PROVED`); product/testbed spectra are pinned; a new local nearest-neighbour Gaussian family (`COUNTEREXAMPLE`) shows bounded `(W)` and coarse margin still allow `alpha_D->infinity` and M2 failure when the local coupling grows, making the missing Wilson-specific fibre-margin estimate unavoidable. Actual 4D SU(2) Wilson uniform fibre margin, M2, `(W)`, and the fixed-law tower question remain `OPEN`.

---

## 5. Files

- `REPORT.md` - this report.
- `src/cert_local_hidden.py` → `logs/cert_local_hidden.log` - pure stdlib; exact `Fraction` checks for `M=4,n'=2` (`lambda_min=1/(lambda+1)`, `W=kappa=0`) and float generalized-spectrum scan (`n'=2,4,6,8`; `lambda=1..10^4`).
- `src/explore_gauss.py`, `src/explore_massless.py`, `src/explore_antiferro.py` - exploratory drivers used for fixed-mass/massless first-chaos tables and antiferro scans (stdlib only).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
