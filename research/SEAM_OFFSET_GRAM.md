# report - E2 Exploit-Bridge: Opening 22 (Seam/offset weighted Gram and boundary layers)

**Slot:** report (E2 Exploit-Bridge, Opening 22) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **Exact 16-offset geometry and offset-resolved overlap algebra - `PROVED` (new sharp form).** For the 4D `b=2` straight-path block map (`n'=2n`) and every offset class `w in {0,1}^4`:
   - Per cube: `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n-1)=n'^3(n'-2)/4`; exact seam fraction `|C|/|T|=2/n'`; along each axis one parity-selected active face (`w_mu=0` lower, `w_mu=1` upper). Verified for all 16 offsets, `n'=4,6`.
   - Per fixed coarse path per offset: `(T,C,I)=(n^4,n^3,n^3(n-1))`; summed over 16 offsets `(n'^4, 2n'^3, n'^3(n'-2))`.
   - **New offset-resolved shift matrix:** for fixed `(w,w')` the number of coarse translations `z` whose cut-path sets overlap is
     \[
     M_k(n')=(n')^k(n'-1)^{4-k}-(n'-2)^4,\qquad k=|w\oplus w'|,
     \tag{0.1}
     \]
     with exact polynomials `M_0=4n'^3-18n'^2+28n'-15`, `M_1=5n'^3-21n'^2+31n'-16`, `M_2=6n'^3-23n'^2+32n'-16`, `M_3=7n'^3-24n'^2+32n'-16`, `M_4=8n'^3-24n'^2+32n'-16`. The aggregated count over `w'` with `|w⊕w'|=k` is `W_k(n')=C(4,k)M_k(n')`; row sum over all 16 offset classes is the sharp overlap constant
     \[
     W(n')=\sum_{k=0}^4\binom4k M_k(n')=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255.
     \tag{0.2}
     \]
   - The 16×16 matrix `M_{w,w'}=M_{|w⊕w'|}(n')` is group-circulant on `(Z_2)^4`. Its **exact Walsh-Hadamard eigenvalues** (multiplicity `C(4,j)`) are
     \[
     \lambda_0(n')=W(n'),\qquad \lambda_j(n')=(-1)^j(2n'-1)^{4-j}\quad(j=1,2,3,4),
     \tag{0.3}
     \]
     verified exactly at `n'=4,8` (`trace=16M_0`). At leading order `n'^3`, `(\lambda_j)=(96,-8,0,0,0)`: the leading offset matrix has rank 2, so same/cross-offset asymptotics differ dramatically (`M_0~4n'^3` vs `M_4~8n'^3`).
   - Exact double-count identity for every pair `(w,w')`: `sum_z |C_w(0) cap C_{w'}(z)| = |C_w(0)| n^3 = 4n^6 = n'^6/16`.
2. **Weighted cross-seam Gram - `PROVED` for product coarse law, `PROVED-CONDITIONAL` with correlation decay, `OPEN` for actual Wilson.** Abstract Schur lemma: if seam subspaces `H_x` carry a nonnegative overlap kernel `rho(x,x')` with `|langle h_x,h_{x'}rangle| <= rho(x,x')||h_x||||h_{x'}||`, then `||sum_x D_x|| <= sup_x sum_{x'} rho(x,x')`. Under a product coarse law with exact cut-path boundary support, `rho=1_{C(x)∩C(x')≠∅}` gives the **unconditional** bound `||S|| <= W(n')=O(n'^3)` with the explicit sharp constant `96n'^3-...` (row sum per single offset class `S_w` is only `M_0~4n'^3`; the full sum pays 24× in leading constant). For actual Wilson the exact cut-boundary support `(Loc)` fails in the finite-range Gibbs class (`COUNTEREXAMPLE` in report/BL_BCK and report Gaussian), and the `L`-independent boundary-projection bound `(BC_K)` fails for Wilson at `0≤β_W≤1/300` (`K≥(c_1/2)(L/D_0)^4→∞`, BL_BCK Thm. 2.1). Thus an actual-Wilson `O(n'^3)` weighted Gram bound remains `OPEN`; only a degree/tail-localized or correlation-decayed Schur route with explicit aspect dependence survives.
3. **Boundary-only `O(n'^4)` counterexample: NOT found in the natural additive boundary-only Gaussian class; the known Θ(n'^4) hidden-fibre family is not boundary-only.** For the additive path Gaussian `X^{0,1}_e = c_e + noise` with arbitrary coarse covariance `C`, on linear chaos `D_x=M_x-P_T` has range exactly in the boundary residual space `(I-P_T)L^2(sigma(c_{C(x)},c_O)) = R_{C(x)}` (`|C|=n'^3/2`, no collar/deep variables). Exact quadratic form derived and rational-checked:
   \[
   \langle h,D_x h\rangle=h_T^T\Sigma_{TB}(\Sigma_{BB}+\tau^2 I)^{-1}\Sigma_{BT}h_T,\qquad \Sigma_{\rm res}=\operatorname{Cov}(c_T\mid c_O)=(Q_{TT})^{-1},\ Q=C^{-1}.
   \tag{0.4}
   \]
   - Exact **exchangeable boundary-only family** `C=I_N+(\alpha/N)11^T`: with `t=|T|=n'^4/4`, `m=|C|=n'^3/2`, `o=N-t`, `N=4L^4`, `gamma=alpha/(N+alpha o)`, the coherent constant test `F=sum_e c_e` gives the exact Fraction computable lower bound
     \[
     \|S\|\ge \frac{4m(1+\gamma t)^2}{(1+\alpha)(1+\tau^2+\gamma m)}.
     \tag{0.5}
     \]
     At `alpha=0` this equals `n'^3`; for fixed `alpha=1,4,16` it stays `≈(0.52,0.21,0.063)/n'^3`-scaled (`n'^3` order) and is bounded uniformly in `L` for legal `L≥n'+2`; no `n'^4` growth appears.
   - **1D translation-invariant numerical test (`NUMERICAL`, toy d=1):** for `n'=8`, `L=16..64`, the corrected operator norm (generalized eigen of `Q M_S` for `L^2(mu^c)`) is bounded in `L`: iid `1.000`; equi `α=1` `1.212→1.060`; AR(1) `ρ=0.9` `1.853→1.745`; precision Laplacian `eps=0.1` `3.18`; `eps=0.001` `7.00→6.57`; alternating precision `5.82→5.46`. Corrected norms avoid the earlier `C^{1/2}`-vs-`C^{-1/2}` bug (noted in lab log). This is evidence only, not a 4D theorem.
   - **Hidden-fibre comparison (`PROVED` algebra, `COUNTEREXAMPLE` non-Wilson):** the constrained hidden-fibre Gaussian of `XAVG_CLASSIFY` §5.1 has `D_S=delta_{N,V}|1_S><1_S|` over the whole aligned cube (deep included, rank-one `J_V` matrix with `delta=(N-V)/(V(N+V))`), exact Fractions reproduce `||S||≥(N-V)V/(N+V)~(15/272)(n')^4`, `eps_X≥(1-q)/2→15/32` (`m=2,4,8,32`; on the 4D link lattice `N=4L^4`, `q→1/4`, `eps≥3/8`). Its Θ(n'^4) coherence comes from **non-boundary/deep fibre leakage**; it does not refute a boundary-only `O(n'^3)` theorem and cannot be cited as a Wilson counterexample.
4. **L-aspect quantifiers - settled ledger (§4).** Translation+support gives `||S_w||≤L^4=O(L^4)`, which is `O(n'^4)` only under bounded aspect ratio `L≤Λ_0 n'` (with `Λ_0^4` constant) and is not `O(n'^4)` for unbounded aspect. Exact overlap Schur constant `W(n')` is `L`-independent on legal tori (`L≥n'+2`). `(BC_K)` with `L`-independent `K` is false for Wilson `0≤β_W≤1/300`; bounded aspect ratio only gives finite `K≥(c_1/2)(2L/n')^4`. Any downstream BL/`(X_avg)`/H2 consumer must state its `L`/`Λ_0` quantifier.
5. **External survey integration (report):** no external 4D weak-coupling estimate closes `E`, `H1`, `H2`, `P`, or this seam Gram target. Adjacent external assets remain method/comparator only: Piazza-Shen 2D SU(N) LSI at all β (two-scale disintegration, not 4D); Goldstein-Guevara 3D abelian Higgs + Lean/`balaban-lean`; Francescato 3D SU(2) purity bootstrap; an external public claim Oct package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only, no unique limit/gap); Alpöge-Sussman (cite only, unlicensed); Shoal issues #8/#11. No a candidate result/Clay claim.

---

## 1. Exact 16-offset enumeration (`PROVED`; `src/offset_geometry.py`)

### 1.1 Geometry and per-offset counts
Setup as in `SEAM_TERMS.md` (report) / `H2_LINKED_CLUSTER.md`: fine torus side `2L`, coarse side `L`, straight-path map `(Q_2U)_{y,mu}=U_{2y,mu}U_{2y+\hat\mu,mu}`, cube `V'_x` with base links `x+[0,n'-1]^4`, `T(x)={e: pi(e)∩V'_x≠∅}`, `C(x)` cut paths, `I=T\C`. Offsets `x=2y-w`, `w∈{0,1}^4`.

Direct local path enumeration (independent of the torus, `n'=4,6`) verifies for all 16 offsets:
- `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n-1)=n'^3(n'-2)/4`, so `|C|/|T|=2/n'` pointwise.
- Active-face parity: for each axis `mu`, the cut paths lie only on face `low` if `w_mu=0` and only on face `up` if `w_mu=1`; opposite face cuts zero.
- Fixed coarse path, per offset: `(T,C,I)=(n^4,n^3,n^3(n-1))`; summed over 16 offsets `(n'^4,2n'^3,n'^3(n'-2))`. (These reproduce `SEAM_TERMS.md` §3 and report, with exhaustive offset-specific verification.)

### 1.2 Offset-pair overlap counts (new)
Fix `w,w'`. A cube `x=2y-w` cuts a path `e` iff `x` lies in the cut-anchor set `X_e`; for a fixed direction `mu`, in coordinates `(x_mu; x_nu, nu≠mu)` this is `{2-n',1} × [-(n'-1),0]^3`. Shifts between two cubes cutting the same path are differences `X_e-X_e`; union over `mu` gives:
- all coordinates `|Delta_nu|≤n'-1`, and at least one `Delta_mu∈{0,±(n'-1)}`.
- For fixed offset pair `(w,w')`, `Delta=2z-(w'-w)≡w⊕w' (mod 2)` fixes the parity pattern `epsilon=w⊕w'` of `Delta`. Of the `n'` odd values in `[-(n'-1),n'-1]`, `2` are special (`±(n'-1)`) and `n'-2` are non-special; of the `n'-1` even values, `1` is special (`0`) and `n'-2` are non-special. Hence
  \[
  M_k(n')=(n')^k(n'-1)^{4-k}-(n'-2)^4
  \]
  for fixed parity weight `k=|w⊕w'|`; aggregating over the `C(4,k)` choices of `w'` gives `W_k=C(4,k)M_k`; summing over `w'` gives `W(n')=(2n'-1)^4-(2n'-4)^4`. Brute-force shift enumeration independently matches `W_k` and row sums for `n'=2,4,6,8`, and row sums for representatives `w` of weights `0,1,2,4`. Exact polynomials:
  \[
  \begin{aligned}
  M_0&=4n'^3-18n'^2+28n'-15, & M_1&=5n'^3-21n'^2+31n'-16,\\
  M_2&=6n'^3-23n'^2+32n'-16, & M_3&=7n'^3-24n'^2+32n'-16,\\
  M_4&=8n'^3-24n'^2+32n'-16.
  \end{aligned}
  \]
  At `n'=8`: `M=(1105,1448,1840,2288,2800)`, row sum `W=29889=96·512-360·64+504·8-255`. At `n'=4`: `M=(65,92,128,176,240)`, row sum `2145`.

### 1.3 Exact Walsh spectrum and double count
For a character indexed by `a∈{0,1}^4`, write `M_{w,w'}=∏_i w_{u_i}-(n'-2)^4` with `w_0=n'-1`, `w_1=n'` and `u=w⊕w'`. The Walsh transform factorizes: coordinate `i` contributes `2n'-1` if `a_i=0` and `-1` if `a_i=1`; the constant term `(n'-2)^4` contributes only for `a=0` (`16(n'-2)^4`). Thus with `j=|a|`:
- `a=0`: `lambda_0=(2n'-1)^4-16(n'-2)^4=W(n')`;
- `a≠0`: `lambda_j=(-1)^j(2n'-1)^{4-j}`.
At `n'=4`: `(2145,-343,49,-7,1)`; at `n'=8`: `(29889,-3375,225,-15,1)`. Trace check `sum_j C(4,j)lambda_j=16 M_0` holds (`1040` and `17680`).
Double count: each cut path in `C_w(0)` (`|C_w(0)|=n'^3/2`) is cut by `n^3` class-`w'` cubes, so `sum_z |C_w(0)∩C_{w'}(z)|=(n'^3/2)n^3=n'^6/16=4n^6`, independent of `(w,w')`.

---

## 2. Weighted cross-seam Gram: exact positive statement and obstructions

### 2.1 Transferable weighted cross-seam Gram lemma (`PROVED` abstract; product-law case unconditional)
**Lemma 2.1 (Schur seam Gram).** Let `D_x=A_xA_x^*≥0` on a Hilbert space, with `ran A_x⊆H_x`. Suppose for all `h_x∈H_x` and some symmetric nonnegative kernel `rho(x,x')` one has `|langle h_x,h_{x'}rangle|≤rho(x,x')||h_x||||h_{x'}||`. Then
\[
\Big\|\sum_x D_x\Big\|=\Big\|\sum_x A_xA_x^*\Big\|
\le \sup_x\sum_{x'}\rho(x,x').
\tag{2.1}
\]
Proof: Cauchy-Schwarz / Schur test on the block Gram: for `h=Σ_x h_x`, `||Σ_x A_xh_x||² = Σ_{x,x'}⟨A_xh_x,A_{x'}h_{x'}⟩ ≤ Σ_{x,x'}rho(x,x')||h_x||||h_{x'}|| ≤ (sup_xΣ_{x'}rho(x,x')) Σ_x||h_x||²`, and `D_x=A_xA_x^*` gives the same norm.

**Application to the seam synthesis operator.** In the notation of `SEAM_TERMS.md` §4.3, `S_w=Σ_y D_{2y-w}=A_wA_w^*` with `D_x=A_xA_x^*`, `A_xh=(I-P_T)U^*h`, `h∈dotH_x=ker(Q_{0,x}|_{L²(F'_x)})`. For a product coarse law (or Haar refinement) and exact cut-boundary support `ran D_x ⊆ (I-P_T)L²(σ(c_{C(x)}))` (zero-mean functions of the cut variables), the subspaces for cubes with `C(x)∩C(x')=∅` are orthogonal. Hence `rho(x,x')=1_{C(x)∩C(x')≠∅}` is valid and:
- for a single offset class `S_w`: row sum over `y'` (same class) `=M_0(n')=4n'^3-18n'^2+28n'-15=O(n'^3)`;
- for the full `S=Σ_w S_w`: row sum `=W(n')=96n'^3-360n'^2+504n'-255=O(n'^3)`, with cross-offset pair contributions `M_1..M_4`.
This gives the explicit sharp constant `96` in `(2.1)` under product/Gibbs localization; report's `(Loc)+(overlap)` conditional bound is thus sharpened and made unconditional in the product case. For **actual Wilson** neither product orthogonality nor exact cut support is available: `(Loc)` is false in the strictly positive finite-range Gibbs class (exact rational 1D Ising in `BL_BCK.md` §3; exact rational Gaussian `m[1]=-1/11088` in report §3), and the remaining needed input is a Wilson-specific degree/tail-weighted localization with explicit correlation decay (still `OPEN`).

### 2.2 Why single-link incidence counts do not suffice: `(BC_K)` and `(Loc)` obstructions (`QUOTE`/re-checked)
- `(BC_K)` with `L`-independent `K` is false for actual 4D SU(2) Wilson at `0≤β_W≤1/300`: sparse cut-link bundle `A`, `|A|=k=(L/D_0)^4`, `D_0=floor(n'/2)+1`, high-degree `F_A=∏_{e∈A}ReTr(c_e)` gives `Σ_x||Q_xF_A||²≥(c_1(β_W)/2)k n'^3||F_A||²`, so `K≥(c_1/2)(L/D_0)^4→∞` (`BL_BCK.md` §2, `PROVED`). At `β_W=0` exact product ANOVA gives `max_A m(A)` growing with `L`, refuting the `K=2` claim. Bounded aspect ratio `L≤Λ_0n'` makes the lower bound finite (`~Λ_0^4`), so an aspect-dependent bound is not excluded.
- `(WLE)_ξ` fails already at `β_W=0` with `C_E≥2k` unbounded (`BL_BCK.md` §4). `(UFD)_ξ`, `(LSF)` at `β_W=0` trivial; at `β_W>0` `OPEN`.
- The literal `1+K/n` target requires `p=2` in `(X_avg)` or `R=O(n'^3)`; the shell kernel has `R=Θ(n'^4)` from `(n'-2)^4` disjoint near partner-distance-1 pairs (`H2_LINKED_CLUSTER.md` §4.3), and `SEAM_TERMS` §5.2 linear Gaussian has `eps_X=1/n'` (`p=1`). Hence any positive weighted-Gram result must beat these exact ceilings, not just re-count seam fraction `2/n'`.

### 2.3 Boundary-only additive Gaussian class: exact structure and exact tests (`src/gaussian_checks.py`)
Let `N=4L^4` coarse links `c~N(0,C)` with arbitrary SPD covariance `C`; put two fine halves per path `X^{(0)}_e=c_e+r^{(0)}_e`, `X^{(1)}_e=c_e+r^{(1)}_e` with independent noise `r~N(0,tau²)` (equivalently `c=(X0+X1)/2` for iid fibre when `C` is induced consistently). For a cube `x`, fine exterior sees both halves of every exterior path (`c_O` exactly) and one outside half of each cut path `e∈C(x)` (`Y_e=c_e+noise`). On linear coarse functions:
- `P_T=E[·|c_O]`, `M_x=U^*P'_xU`; `D_x=M_x-P_T`.
- With `Sigma_res=Cov(c_T|c_O)=(Q_{TT})^{-1}` (`Q=C^{-1}`), and `B=C(x)`,
  \[
  \langle F_g,D_xF_h\rangle_{μ^c}=g_T^T\Sigma_{TB}(\Sigma_{BB}+\tau^2I)^{-1}\Sigma_{BT}h_T.
  \tag{2.2}
  \]
  The resulting coarse function lies in `R_{C(x)}:=(I-P_T)L²(σ(c_{C(x)},c_O))`, i.e. exact cut-boundary support (`|C|=n'^3/2`), with no collar and no direct deep-coordinate dependence in the output. This is a genuinely **boundary-only** seam class even when `C` has long-range correlations. (`PROVED` algebra; exact `2×2` rational check in `src/gaussian_checks.py`.)
- **Product case (`C=I`, `tau²=1`):** `D_x` equals `(1/2)` projection onto `C(x)`; each link is cut by `2n'^3` cubes, so `||S_lin||=n'^3`, `C_∂=1`, `eps_X=1/n'` (re-verified for `n'=4,6,8,12`; consistent with report's corrected constants).
- **Exchangeable family (`C=I_N+(alpha/N)11^T`):** exact Sherman-Morrison gives `Sigma_res=I_T+γ1_T1_T^T`, `γ=alpha/(N+alpha o)` (`o=N-t`). For `h=1_N` (`F=sum_e c_e`), `||F||²=N(1+alpha)`, each of the `4N` fine cubes contributes `m(1+γt)^2/(1+tau²+γm)` with `t=n'^4/4`, `m=n'^3/2`, yielding `(0.5)`. Exact Fractions at `n'=4,8,16` (`alpha=1,4,16`): `LB/n'^3≈0.52,0.21,0.06` (bounded, decreasing in `alpha`), with exact rational example `n'=2,L=4,alpha=1,tau²=1: LB=2097152/522753`. For fixed `alpha`, `t/N=n'^4/(16L^4)≤1/16`, so this coherent boundary-only direction is `O(n'^3)` uniformly in `L`; no `n'^4` growth. (`PROVED` exact formula/lower bound; `NUMERICAL`/`OPEN` full norm upper.)
- **1D translation-invariant numerical table (`NUMERICAL`, d=1 toy, `n'=8`):** norm computed as top eigenvalue of `Q M_S` in the `L²(μ^c)` inner product (i.e. `C^{-1/2}MC^{-1/2}`, implemented via Cholesky of `Q`). Values are bounded across `L=16,32,48,64`:
  `iid [1,1,1,1]`; `equi α=1 [1.212,1.120,1.080,1.060]`; `AR(1) ρ=.9 [1.853,1.765,1.748,1.745]`; `Laplacian-precision eps=.1 [3.197,3.184,3.183,3.183]`; `eps=.001 [7.004,6.781,6.652,6.572]`; alternating precision `[5.817,5.535,5.475,5.462]`. No aspect-`L` growth appeared in fixed-`n'` translation-invariant 1D; this supports (but does not prove) a boundary-only `O(n'^3)` theorem in 4D and rules out using these as `O(n'^4)` counterexamples.
- **Why the hidden-fibre Θ(n'^4) family is not boundary-only:** `XAVG_CLASSIFY` §5.1 has `T=S` (whole aligned cube of `V=m^4` blocks), `D_S=delta_{N,V}|1_S><1_S|` with rank-one covariance difference `delta J_V` spanning all `V` blocks including deep ones (`delta=(N-V)/(V(N+V))`). Exact Fractions `m=2,4,8,32`: `||S||≥4080/257, 10240/41, 2494464/641, 83283148800/87617`, limits `15/272·n'^4`, `eps→15/32` (rechecked `src/gaussian_checks.py`). Because its coherence uses a hidden global fibre constraint (`Σu=0`) not observable from the cut boundary, it is excluded from the boundary-only class (and from finite-range Wilson); it shows exactly what extra deep/global input is required to reach `Θ(n'^4)`.

---

## 3. What would prove weighted `O(n'^3)` for actual Wilson (explicit target)

**Transferable target (Opening 13/15/16/23/24/26):** prove one of:
1. **Degree/tail-localized seam Gram:** for zero-mean boundary seam functions `h_x∈Ran D_x`, there exist weights `rho(x,x')` with `rho(x,x')≤C_ρ (1+|x-x'|/n')^{-(3+δ)}` and row sum `≤C' n'^3` uniformly in `L` (or for `L≤Λ_0n'` with `C'=C'(Λ_0)`), plus exact cut/collar support or a tail error `||(I-Q_{x,d})D_xQ_{x,d}||≤ε(d)` (`BL_BCK.md` §3.3) whose weighted sum is summable. Then Lemma 2.1 gives `||S_w||≤C'n'^3`, `C_∂=O(1)`, and `(BL)` with `L`-uniform constant.
2. **Chosen bounded-aspect regime:** fix `Λ_0` and `L≤Λ_0 n'`; bound the sparse high-degree modes (e.g. degree-weighted WLE or cluster expansion with explicit `Λ_0^4` cost), using the exact `M_k(n')`/`W(n')` constants of §1 for the low-degree/product part. This cannot give a single `L`-independent constant for all tori, and must not claim `(BC_K)` `L`-uniform (refuted in `[0,1/300]`).
3. **Keep the consumer quantifiers honest:** `XAVG_RP` Thm. 2.1 consumes `(BL)` with `⟨F,SF⟩≤C_∂ n'^3||F||²`; `eps_X≤C_∂/(ϖn')`; the H2 tower product is summable only if `C_∂` (or the resulting `K`) is uniform along the dyadic tower/tuning. A proof with `C_∂=C_∂(L)` or `C_∂(Λ_0)` does not close Cor. 102/tuning without a separate uniform argument.

---

## 4. L-aspect quantifier ledger (settled)

| Item | Exact statement | `L`/aspect dependence | Label |
|---|---|---|---|
| Offset/seam counts | `|T|=n'^4/4`, `|C|=n'^3/2`, `|I|=n'^3(n'-2)/4`, active-face parity, seam fraction `2/n'` | none (`L≥n'+2` legal v7 torus; verified local infinite + brute n'=4,6) | `PROVED` |
| Offset overlap matrix | `M_k=(n')^k(n'-1)^{4-k}-(n'-2)^4`; row sum `W=96n'^3-360n'^2+504n'-255` | none on legal tori `L≥n'+2` | `PROVED` |
| Walsh spectrum | `λ_0=W`, `λ_j=(-1)^j(2n'-1)^{4-j}` (`j=1..4`) | none | `PROVED` |
| Translation+support ceiling | `||S_w||≤L^4||D_{-w}||≤L^4` | `O(L^4)`; `O(n'^4)` iff `L≤Λ_0n'` (constant `Λ_0^4`); not `O(n'^4)` for `L≫n'` | `PROVED` (report correction; re-audited) |
| Product/Haar boundary seam Schur | `||S_w||≤M_0(n')`, `||S||≤W(n')` | `L`-independent on legal tori; exact constants | `PROVED` under product coarse law/exact cut support |
| General finite-range Gibbs `(Loc)` | exact cut support `D_x=Q_xD_xQ_x` | fails already 1D Ising/Gaussian; Wilson `β>0` `OPEN` | `COUNTEREXAMPLE` (non-Wilson) / `OPEN` (Wilson) |
| `(BC_K)` `L`-independent | false for Wilson `0≤β_W≤1/300`: `K≥(c_1/2)(L/D_0)^4→∞` | bounded aspect: `K≥(c_1/2)(2L/n')^4` finite, not excluded | `COUNTEREXAMPLE`/`PROVED` (BL_BCK) |
| Weighted `O(n'^3)` actual Wilson | target `||S||≤C_∂ n'^3`, `C_∂` uniform in `L` or explicit `Λ_0` | needs `L`-uniform decay/degree-weighted Gram; not proved | `OPEN` (`PROOF SKETCH WITH GAPS` via tail localization) |
| Additive boundary-only exchangeable | exact lower bound `(0.5)` | `O(n'^3)` uniformly in `L` for fixed `α`; no `n'^4` | `PROVED` lower bound; full norm `NUMERICAL/OPEN` |
| Hidden-fibre counterexample | `||S||≥(N-V)V/(N+V)~(15/272)(n')^4`, `eps≥(1-q)/2→15/32` | lives at minimal aspect `L=2m+4~n'`; not boundary-only; non-Wilson | `PROVED` algebra / `COUNTEREXAMPLE` (non-Wilson) |
| Consumer chain `(BL)⇒(X_avg)⇒H2` | `eps_X≤C_∂/(ϖ n')`; literal `1+K/n` needs `p=2` or `R=O(n'^3)`; shell `R=Θ(n'^4)` | `C_∂`/`K` must be `L`-uniform (or `Λ_0` fixed) for tower Cor. 102; tuning remains `OPEN` | `PROVED-CONDITIONAL` / ceiling |

---

## 5. Transferable lemma, downstream targets, and integration

- **Lemma 2.1 (Schur seam Gram) + exact constants `M_k(n')`, `W(n')`, Walsh `λ_j(n')`** are transferable to:
  - **Opening 13** (`R_coh≤C n'^3`, seam orthogonality): replaces crude `O(n'^4)` row counts with exact `W(n')=96n'^3-...`; identifies the 16-class cross terms (`M_1..M_4`) as the source of the 24× leading constant vs single-class `M_0~4n'^3`.
  - **Opening 15** (weighted coherence `(W)` vs M2 / compressed Schur): the exact 16×16 group-circulant spectrum gives a sharp test matrix for any proposed weighted Gram/degree kernel; leading rank-2 degeneracy (`96,-8,0,0,0`) shows why single-class or scalar row-sum arguments lose information.
  - **Opening 16/23/24/26** (`(X_avg)`/H2 without uniform BL, boundary budgets, intermediate laws): the `L`-aspect ledger §4 supplies explicit ceilings: no `L`-uniform `(BC_K)` (BL_BCK), translation ceiling `L^4`, shell `R=Θ(n'^4)`, and the exact distinction boundary-only additive (no `n'^4` found; exchangeable exact `O(n'^3)` lower formula) vs hidden-fibre/deep leakage (Θ(n'^4)). This moves those openings by **ruling out boundary-only `O(n'^4)` counterexamples in the additive linear-Gaussian class** and localizing any true `Θ(n'^4)` failure to non-boundary/deep fibre modes (or non-Gaussian hidden constraints).
  - **Existence/tuning consumer chain (Openings 29-34, 38-40):** any use of seam/BL estimates at finite `β` inherits the `L`-uniformity requirement; finite strong-coupling windows (`β_W<0.0297/0.0450`, etc.) still cover only finitely many tuning scales (`H2_LINKED_CLUSTER.md` §4-5), and intermediate laws are non-Wilson. No external result from report closes this.
- **External credit/context:** report survey (2026-12-23) confirms Clay still unsolved, no external 4D weak-coupling `(BL)`/H2 input; adjacent works cited there: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2) and `balaban-lean`; Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0); Piazza-Shen arXiv:2610.35286 (2D all-β LSI); Grover arXiv:2611.07400 / an external public claim Haldane purity bootstrap; rStation preprints (AI-generated, no explicit licence, cite only); Yi Yu Zenodo 25530047 (no licence, cite only). None is a 4D pure-YM weak-coupling theorem and none is used as such here.

---

## 6. Files, reproduction, and status ledger

- `src/offset_geometry.py` - exact integer/Fraction checks: all 16 offset seam counts & active-face parity (`n'=4,6`), brute-force shift overlap sets and row sums (`n'=2,4,6,8`), exact polynomials `M_k`, `W_k`, `W`; Walsh-Hadamard eigenvalues and trace identity; double-count `n'^6/16`.
- `src/gaussian_checks.py` - exact Fractions: hidden-fibre table (`m=2,4,8,32`, limits `15/272`, `15/32`), exchangeable boundary-only lower bound `(0.5)` table (`n'=4,8,16`, `α=0,1,4,16`), product Gaussian constants `||S_lin||=n'^3`, `C_∂=1`, `eps_X=1/n'`, boundary-only quadratic form/rational check.
- `explore_boundary.py` - corrected 1D additive boundary-only Gaussian norm routine and numerical table (generalized eigen `Q M_S`; Cholesky `Q`; included for reproducibility of the `NUMERICAL` d=1 rows).
- `logs_offset.txt`, `logs_gaussian.txt` - captured outputs of the above runs (all assertions pass: `ALL OFFSET CHECKS PASSED`, `ALL GAUSSIAN CHECKS PASSED`).

Run:
```
cd [redacted]/yang-mills/the working archive
python3 src/offset_geometry.py
python3 src/gaussian_checks.py
python3 explore_boundary.py
```

**Status / open blockers (`OPEN`):**
1. Actual 4D SU(2) Wilson weighted `O(n'^3)` cross-seam Gram bound `(BL)` with uniform `C_∂` - not proved; exact cut-boundary `(Loc)` fails in the finite-range Gibbs class, and `(BC_K)` `L`-uniform is false at small `β_W`; surviving route is degree/tail-weighted Gram with Wilson-specific decay.
2. Boundary-only additive Gaussian full operator upper bound `O(n'^3)` for arbitrary long-range `C` - proved for product and exact lower bound for exchangeable; 1D numerics bounded but general 4D theorem `OPEN`; no boundary-only `Θ(n'^4)` counterexample found in this class.
3. Hidden-fibre `Θ(n'^4)` family remains non-Wilson/non-boundary-only; no actual-Wilson counterexample to `(BL)`/`(X_avg)` at any `β_W>0` is claimed.
4. `(UFD)_ξ`, `(LSF)` at `β_W>0` and tuning-scale uniform H2 remain `OPEN`; external survey adds no new 4D weak-coupling input.
5. Any public use should keep the labels `PROVED` (finite exact geometry/algebra), `NUMERICAL` (1D toy), `COUNTEREXAMPLE` (non-Wilson models), and avoid presenting any of this as a 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
