# report - Fibre margin `alpha_D`, weighted M2 and a fixed-aspect full-support Gaussian counterexample

**Slot:** report (Campaign C11, P2 independent proof/breach) · **Wave:** report

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (each used strictly; actual 4D SU(2) Wilson is `OPEN`).

---

## 0. Result card

1. **Exact fibre-factor theorem (`PROVED`, measure-agnostic).** For any fine probability law with positive block `T=n'^{-d}\sum_x(I-P'_x)=[[A,C],[C^*,D]]` on `H_c\oplus H_v`,
   \[
   \frac{W}{\tau}\le \kappa\le \alpha_D W\le \alpha_{\rm SDPI} W,\qquad
   \alpha_D\le \alpha_{\rm SDPI}\le \frac{\alpha_D}{1-\kappa},
   \]
   where `W= n'^2\|C^*A^{-1/2}\|^2`, `\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|`, `\tau=\|D\|`, `\alpha_D=1/\lambda_{\min}(D)`, `\alpha_{\rm SDPI}=1/\lambda_{\min}(D-C^*A^{-1}C)`. Both constants in the sandwich are sharp on scalar blocks and the two-`\alpha` loss `1/(1-\kappa)` is exact. Hence uniform `\alpha_D` (equivalently `\lambda_{\min}(D\ block)\ge\lambda_0>0`) closes `(W)_K\Rightarrow M2` with `K_{M2}=\alpha_0K`; with `D\preceq c_0I`, `M2` conversely gives `(W)` with the automatic upper fibre factor `c_0` (fixed aspect). Certified in `checks.py` §A (157 Fraction checks total).

2. **New fixed-aspect, full-support Gaussian counterexample (`PROVED`).** On the 1D legal fixed-aspect tower `M=2L`, coarse side `L`, cube side `n'=L=2n` (so `L` even and `L/n=2` is fixed), take independent
   \[
   c_y,\psi_y,\sigma \sim N(0,1),\qquad
   x_{2y}=\frac{c_y+\psi_y+\sigma}{\sqrt2},\quad
   x_{2y+1}=\frac{c_y-\psi_y-\sigma}{\sqrt2},\quad y\in\mathbb Z_L .
   \]
   The fine law `\mu_L` is a **full-support positive-definite Gaussian** (`\operatorname{Cov}(x)` has determinant `L+1>0`), its coarse variables are `c_y=(x_{2y}+x_{2y+1})/\sqrt2`, and
   \[
   f:=\frac1L\sum_y d_y=\sigma+\frac1L\sum_y\psi_y,\qquad d_y=\psi_y+\sigma ,
   \]
   is mean-zero and lies in `H_v` (`E[f\mid c]=0`). Exact Gaussian conditional-variance calculation gives, for every even `L\ge4`,
   \[
   \boxed{\ \lambda_{\min}(D_{\rm block})\ \le\
   \frac{\langle f,T f\rangle}{\langle f,f\rangle}\ \le\
   \frac{2(L^2+2L+2)}{L^2(L+2)}\ \le\ \frac3L\ \longrightarrow\ 0\ } .
   \]
   Thus **no volume-uniform lower bound `\lambda_{\min}(D_{\rm block})\ge\lambda_0>0` holds in the positive-definite Gaussian class even on fixed-aspect legal tori with strictly positive (no null) fibre spectrum**. Equivalently `\alpha_D\to\infty` at rate at least `L/3`, while all coarse variables are independent i.i.d. and `A=I`. This removes the fixed-aspect loophole of the earlier reflection-positive RP Gaussian (`D=77/1472` at fixed aspect) and the null-mode caveat of the exact hidden-mode law (`d_y=\sigma`, singular fibre covariance).

   Exact proof of the bound: for an even anchor the cube exterior contains `L/2` complete pairs, for an odd anchor `L/2-1`. Conditioning on those `m` pairs `d_y=\sigma+\psi_y` gives posterior `Var(\sigma)=(1+m)^{-1}` and independent inside `\psi`-variables, so
   \[
   E\mathop{\rm Var}(f\mid {\rm outside})\le E\mathop{\rm Var}(f\mid m\ {\rm complete\ pairs})
   =(1-m/L)^2/(1+m)+(L-m)/L^2 .
   \]
   At `m=L/2`: `R_even=(L+1)/(L(L+2))`; at `m=L/2-1`: `R_odd=(L+1)(L+2)/L^3`. Since `<f,Tf>=L^{-1}\sum_x E Var(f|outside)` with `2L` anchors and `<f,f>=1+1/L`,
   \[
   \frac{\langle f,Tf\rangle}{\langle f,f\rangle}\le\frac{L}{L+1}(R_{\rm even}+R_{\rm odd})
   =\frac{2(L^2+2L+2)}{L^2(L+2)}\le\frac3L .
   \]

3. **Exact numerical spectrum of the same full-support family (`NUMERICAL`, exact rational covariance).** Direct first-chaos alias/block diagonalization (pure stdlib; `src/explore_lib.py`, `src/explore_blocks.py`, `src/run_s1_scan.py`) gives the exact-looking values `\lambda_{\min}(D_{\rm block})=2/(L+2)` at `L=4,6,8,10,12` (`0.3333333, 0.25, 0.2, 0.1666667, 0.1428571`), consistent with the proved upper bound and substantially sharper. Also reproduced independently: 1D massive Gaussian first-chaos values `M=8,n'=4,m^2=1: 117/110=1.06363636` (`L`-independent), `m^2=0.25: 1.13383407`, `m^2=0.1: 1.16694144` (matches inherited constants).

4. **Consumer constants to mass-gap routeI (`PROVED-CONDITIONAL`).** On each dyadic rung, if `(W)_K` (`\|\sum_x w_x(g)\|^2\le K n'^6A(g)`) holds and `\alpha_D\le\alpha_0` uniformly, then
   \[
   \kappa\le\frac{\alpha_0K}{n'^2}=\frac{\alpha_0K}{4n_{j-1}^2}\le\frac{\alpha_0K/4}{n_{j-1}},
   \]
   feeding fixed-margin Gram/SDPI closure with `K_1=\alpha_0K/4`; equivalently uniform `\alpha_{\rm SDPI}\le a_1` suffices with `a_1\ge\alpha_0`, and if `\kappa\le\kappa_0<1`, `\alpha_{\rm SDPI}\le a_1` implies `\alpha_D\le a_1` (and `\alpha_{\rm SDPI}\le\alpha_D/(1-\kappa_0)`). Actual Wilson still needs both hypotheses uniformly over all rungs (`OPEN`); the new Gaussian result shows that positivity, full support, fixed aspect, and product coarse law alone cannot supply the fibre margin.

---

## 1. Exact fibre-factor / SDPI bridge

Let `P'_x` be the cube-exterior conditional expectation, `P` the coarse-orthogonal projection, `T=n'^{-d}\sum_x(I-P'_x)=[[A,C],[C^*,D]]`, `A,D\succ0`. On `H_v` define
`\alpha_D=\|D^{-1}\|=1/\lambda_{\min}(D)`, `\tau=\|D\|`, `\alpha_{\rm SDPI}:=\|T^{-1/2}PT^{-1/2}\|=1/\lambda_{\min}(D-C^*A^{-1}C)` (Schur complement `S_V=D-C^*A^{-1}C`), `\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|`, and `W=n'^2\|C^*A^{-1/2}\|^2`.

**Theorem 1 (`PROVED`).** With `T\succeq0`, `A,D\succ0`:
1. `S_V=D^{1/2}(I-K)D^{1/2}` with `K=D^{-1/2}C^*A^{-1}CD^{-1/2}`, `0\preceq K\preceq\kappa I`; hence `(1-\kappa)D\preceq S_V\preceq D` and
   \[
   \alpha_D\le\alpha_{\rm SDPI}\le\frac{\alpha_D}{1-\kappa},\qquad
   \lambda_{\min}(S_V)\le\lambda_{\min}(D)\le\frac{\lambda_{\min}(S_V)}{1-\kappa}.
   \]
2. `W=\|A^{-1/2}C\|^2` and `\kappa=\|A^{-1/2}CD^{-1/2}\|^2`; submultiplicativity with `D^{-1/2}` gives
   \[
   W/\tau\le\kappa\le\alpha_D W\le\alpha_{\rm SDPI}W,\qquad W\le\tau\le c_0,\quad c_0=|\Lambda|/n'^d .
   \]
3. If `\kappa\le\kappa_0<1`, uniform `\alpha_D\le a` and uniform `\alpha_{\rm SDPI}\le a/(1-\kappa_0)` are equivalent; if `T^{-1}` exists, `\alpha_{\rm SDPI}=1/\lambda_{\min}(S_V)`.

*Proof.* (1) Schur complement and `K` computation as in §0; `(T^{-1})_{vv}=S_V^{-1}` gives `\|T^{-1/2}PT^{-1/2}\|=\lambda_{\max}((T^{-1})_{vv})=\alpha_{\rm SDPI}`. (2) `C^*g=-n'^{-d}\sum_xw_x(g)` gives `W=n'^2\|C^*A^{-1/2}\|^2`; write `\widehat C=A^{-1/2}C`; then `W=\|\widehat C\|^2`, `\kappa=\|\widehat CD^{-1/2}\|^2`, and the two submultiplicative bounds give the sandwich. Sharpness: for scalar block `[[a,c],[c,d]]`, all five inequalities are equalities; for `\kappa>0`, `\alpha_{\rm SDPI}=\alpha_D/(1-\kappa)` exactly. Exact Fraction checks (`checks.py` §A, including nonscalar `A=2,C=(1,1),D=diag(1,4)` giving `W=1,\kappa=5/8`) pass `157/157`.

---

## 2. Fixed-aspect full-support Gaussian counterexample (proof)

The model is defined in §0.2. It is a 1D scalar Gaussian block law; no gauge structure is claimed, so it is a class-level `COUNTEREXAMPLE` (positive-definite Gaussian/measure class), not a 4D SU(2) Wilson counterexample.

Positivity/full support: given nonzero `a=(a_0,\ldots,a_{2L-1})`,
`\sum_i a_i x_i` has variance `(1/2)\sum_y[(a_{2y}+a_{2y+1})^2+(a_{2y}-a_{2y+1})^2]` (from independent `c_y,\psi_y`) plus the nonnegative global-`\sigma` term; if `a\ne0`, one of the pair sums/differences is nonzero hence variance `>0`. For `L=4,6`, exact rational determinants of `Cov(x)` are `5,7>0`; generally `Cov(x)` is nonsingular because the latent map `(c,\psi,\sigma)\mapsto x` has full row rank `2L` (its kernel is `\{(0,0,s)\}`? actually `\sigma` column is nonzero but duplicate-free; matrix rank `2L`). Coarse variables recover exactly `c_y=(x_{2y}+x_{2y+1})/\sqrt2`, so `T`'s coarse/fibre split is the law's natural product split `(c)\otimes(\psi,\sigma)`.

The vector `f=L^{-1}\sum_y d_y`, `d_y=\psi_y+\sigma`, satisfies `E[f|c]=0` because `c` is independent of `(\psi,\sigma)`; hence `f\in H_v`. For each cube anchor, condition on the at most full exterior; monotonicity of conditional variance under more conditioning (`Var(f|{\rm exterior})\le Var(f|m\ {\rm complete\ pairs})`) gives the exact `R_{\rm even},R_{\rm odd}` formulas in §0.2. Summing `2L` anchors divided by `n'=L` and dividing by `\langle f,f\rangle=1+1/L` gives the stated bound. The bound is strict for finite `L` and `\le3/L` for all even `L\ge4`; `checks.py` §B verifies the algebra for `L=4,6,8,12,16,32,104` (`R_even,R_odd>0`, `\le3/L`, decreasing to `0`).

Numerical spectrum (`src/run_s1_scan.py`, `s1_scan.log`): independent first-chaos solver using `K=Cov(x)^{-1}`, exact conditional covariance `K_{II}^{-1}` and pair-zero dual basis gives `\lambda_{\min}=0.3333333333,0.25,0.2,0.1666666667,0.1428571429` at `L=4,6,8,10,12`, matching `2/(L+2)` to all digits. We record `2/(L+2)` as `NUMERICAL` (not proved for general `L`), while the `3/L` upper bound is `PROVED`. The same solver reproduces 1D massive Gaussian values (`117/110` at `M=8,n'=4,m^2=1`, etc.).

**Why this matters for C11.** report fixed-aspect reflection-positive Gaussian has `D=77/1472>0`; the exact hidden global mode law has `D=0` but singular covariance (no local noise in the fibre direction). The new sequence has strictly positive full-support covariance, `\lambda_{\min}(Cov)>0`, product coarse variables, fixed aspect `L/n=2`, and `\lambda_{\min}(D_{\rm block})\le3/L\to0`. Therefore any proof of a uniform fibre margin for actual Wilson must use Wilson-specific curvature/blocking structure, not merely positive-definite Gaussianity, full support, product coarse law, or fixed aspect.

---

## 3. Consumer constants and red-team scope

- **Conditional mass-gap routeI chain (`PROVED-CONDITIONAL`).** With `(W)_K` and `\alpha_D\le\alpha_0`: `\kappa\le\alpha_0K/n'^2`; then `\delta^2\le\alpha_D\beta_0\kappa/(1-\kappa)^2=O(1/n'^2)` for `\kappa\le\kappa_0<1` (quoted submultiplicative chain). For `R_{\rm coh}\le C n'^3` plus `\lambda_{\min}(D)\ge\lambda_0`, use `\alpha_D\le1/\lambda_0` and `\kappa\le C/(\lambda_0n')`. The sharp fibre-factor choice `\alpha_D` (not the looser `\alpha_{\rm SDPI}`) is optimal; scalar blocks attain `\alpha_{\rm SDPI}=\alpha_D/(1-\kappa)`.
- **S1/S2 sharpness.** Positive-definite `S1_n=[[1,1/n],[1/n,2/n^2]]` has `W=1/n^2`, `\kappa=1/2`, `\alpha_D=n^2/2`; `S2_n=[[1,1],[1,n^2]]` has `\kappa=1/n^2`, `W=1`, `\alpha_D=1/n^2`. Thus `(W)` without `\alpha_D` does not imply `M2`, and `M2` without the upper `\tau` factor does not imply `(W)`.
- **Scope boundary.** Actual 4D SU(2) Wilson uniform `\lambda_{\min}(D_{\rm block})\ge\lambda_0`, all-`g`/all-order `(W)`, and intermediate tower laws remain `OPEN`; our counterexample is a scalar positive-definite Gaussian fixed-aspect model, not a Wilson or gauge-invariant non-Wilson counterexample. No a Clay-level result/a breakthrough claim.

---

## 4. Files and reproduction

All in `the working archive`; pure Python 3 stdlib, no external downloads:
- `checks.py` → `checks.log` - exact `Fraction` checks, `SUMMARY PASS=157 FAIL=0`: scalar/S1/S2/two-`\alpha` identities, Gaussian counterexample bound arithmetic, covariance determinants `L+1` (`L=4,6`).
- `src/explore_lib.py`, `src/explore_gauss1d.py`, `src/explore_blocks.py`, `src/explore_general_gauss.py`, `src/run_s1_scan.py` - first-chaos Gaussian solvers and scans.
- Logs: `explore_gauss1d.log` (massive 1D validation), `explore_blocks.log`, `explore_general_gauss.log`, `s1_scan.log` (fixed-aspect family and hidden-noise spectrum).
- Submission: public candidate via `submit_public.py --wave report --slot report --theme block` (integrator owns commit/push; `the public repository` untouched).

**Credits (internal lineage):** report/124/125/126/127/128/129/130/134/406/417 for definitions, fibre-factor algebra, RP Gaussian and hidden-mode testbeds, product-Gaussian baseline and opening ledger; earlier working reports target cards. No external unlicensed material copied; external context (Clay unsolved; an external public claim `yang-mills-group/YM` pin `319ecd5...`, Apache-2.0, existence only; Shoal issues #8/#11; Piazza-Shen arXiv:2610.35286 2D; Nissim arXiv:2510.22788 large-N) is context only, not a proof input.

**Status ledger.** Exact sandwich/two-`\alpha` theorem and sharpness: `PROVED`. Fixed-aspect full-support Gaussian counterexample bound `\lambda_{\min}(D_{\rm block})\le3/L\to0`: `PROVED` (class-level `COUNTEREXAMPLE`, non-Wilson). Numerical exact-looking spectrum `2/(L+2)`: `NUMERICAL`. Conditional consumer closure with `\alpha_D\le\alpha_0`: `PROVED-CONDITIONAL`. Actual 4D SU(2) Wilson uniform fibre margin / `(W)` / `M2` / SDPI rungs: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
