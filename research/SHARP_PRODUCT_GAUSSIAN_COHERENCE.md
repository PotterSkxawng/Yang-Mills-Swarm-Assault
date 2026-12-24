# earlier report - Sharp product-Gaussian coherence `C_*=1`: complete proof of the sign-packing inequality (SIG-PACK)

**Slot:** earlier report (Exploitation Reserve; C10 / C25 target) · **Date:** 2026-12-23 · **Workdir:** `the working archive report/` only.
**Labels:** `PROVED`, `COUNTEREXAMPLE`, `OPEN` (stated once at the end; every positive result is an exact model-class theorem for the finite-dimensional product-Gaussian testbed, **not** an actual 4D SU(2) Wilson theorem).

---

## 0. Verdict

1. **`PROVED` - sharp product-Gaussian coherence constant is exactly `C_*=1`.** In the 4D straight-path product-Gaussian testbed, for every finite set `S` of coarse paths, every Hermite multi-index `alpha=(m_e)`, every cube side `n'>=1` and every legal torus,
   \[
   R_{\rm coh}(\mathrm{He}_\alpha)\le n'^3 ,
   \]
   and therefore `R_coh(g) <= n'^3` for every finite coarse Hermite function `g`. The bound is attained exactly by an adjacent collinear pair (`He_1 He_1`, `n'>=3`, e.g. `n'=4`), so `C_*^{prodG}=1`. In `d` dimensions the same proof gives `R_coh <= n'^{d-1}` with sharp constant `1`.
2. **The proof repairs the earlier report/117 sign-Gram gap by a completely different route.** It does **not** use `A`-seam orthogonality (which remains a `COUNTEREXAMPLE`; the cross-`A` inner product is `+1/8`). The key new lemma is a short per-`(T,tau)` Cauchy-Schwarz inequality that proves the abstract signed-packing inequality `(SIG-PACK)` of earlier report for all nonnegative weights satisfying the cut-sign conservation laws, and hence closes the residual parallel-slice lemma of earlier report and the open `C_*=1` status of earlier report/163/165/433.
3. Corrected finite tables from earlier report/163/165 and the refutation of `C=2` and `10/9` are unchanged. Actual 4D SU(2) Wilson coherence, seams/common modes, uniform fibre margin, weighted `(W)`/M2, mass-gap route/II and Clay remain `OPEN`.

---

## 1. Exact setting and full Gram identity (`PROVED`)

Let `S` be a finite set of coarse coordinate edges `e=(z,mu)` in `Z^4` with Hermite degree `m_e>=1`; `alpha! = prod_e m_e!`, `p_e=2^{-m_e}`, `lambda_e=2^{-m_e/2}`, `p_A=prod_{e in A} p_e`. Per edge `e` let `phi_{e,0},phi_{e,1}` be independent standard normals and
\[
c_e=\frac{\phi_{e,0}+\phi_{e,1}}{\sqrt2},\qquad d_e=\frac{\phi_{e,1}-\phi_{e,0}}{\sqrt2},\qquad u_{e,\pm}=\frac{c_e\pm d_e}{\sqrt2}\in\{\phi_{e,1},\phi_{e,0}\}.
\]
For a cube anchor `x` of side `n'` in the straight-path cube geometry, let `A_x subset S` be the set of paths cut by `x` (exactly one endpoint inside the cube) with outside-half signs `sigma_x in {+-}^{A_x}`; call `x` admissible if no path of `S` has both endpoints inside the cube. Put `He_alpha(c)=prod_{e in S} He_{m_e}(c_e)` and
\[
W_{A,\sigma}(\alpha)=\Big(\prod_{e\in A}\lambda_e \mathrm{He}_{m_e}(u_{e,\sigma_e})\Big)\Big(\prod_{f\in S\setminus A}\mathrm{He}_{m_f}(c_f)\Big)-p_A\,\mathrm{He}_\alpha(c),
\]
with `W_x=W_{A_x,sigma_x}` for admissible `x` and `W_x=0` otherwise (cubes with an interior path have zero conditional expectation; cubes cutting no path give zero projection). Then `R_coh(g)=||sum_x w_x(g)||^2 / sum_x ||w_x(g)||^2` with `w_x=P P'_x g`.

**Lemma 1 (exact full Gram; earlier report/156/158/159/160/162/163/164/165/166/170).** For all `A,A'`, signs `sigma,sigma'`,
\[
\langle W_{A,\sigma},W_{A',\sigma'}\rangle
=\alpha!\big(p_{A\cup A'}\,\mathbf 1_{\{\sigma=\sigma'\ \mathrm{on}\ A\cap A'\}}-p_Ap_{A'}\big).
\]
*Derivation.* Expand `W=T-C`. Per edge `e in A cap A'`, the local Hermite moments are `E[He_m(c)^2]=m!`, `E[(lambda He_m(u_sigma))^2]=p_e m!`, `E[(lambda He_m(u_sigma))(lambda' He_m(u_tau))]=p_e delta_{sigma,tau} m!`, and `E[He_m(c)(lambda He_m(u))]=p_e m!`; each edge not in `A cup A'` contributes `m!`. Multiplying over edges gives `⟨T,T'⟩=alpha! p_{A u A'} delta`, `⟨T,C'⟩=⟨C,T'⟩=⟨C,C'⟩=alpha! p_Ap_{A'}`, hence Lemma 1. (Independently re-derived from the Hermite recurrence and Gaussian moments in `verify.py` section F for `m,n<=5`.)

**Lemma 2 (pure-Hermite reduction).** `W_x(alpha) perp W_y(beta)` in the fine Gaussian `L^2` for all `alpha!=beta` and all `x,y`. Indeed the fine space factorizes over edges `e`, and at each edge the local functions `1`, `He_m(c)`, `lambda He_m(u_sigma)` lie in distinct Hermite degrees; if only one of `alpha,beta` uses `e`, the other local factor is `1` (or the cube is non-admissible and the vector is `0`). Orthogonal projection `P` preserves orthogonality. Hence for `g=sum_alpha g_alpha He_alpha`,
\[
R_{\rm coh}(g)=\frac{\sum_\alpha |g_\alpha|^2 D_\alpha\,R_{\rm coh}(\mathrm{He}_\alpha)}{\sum_\alpha |g_\alpha|^2 D_\alpha},\qquad D_\alpha=\sum_x\|W_x(\alpha)\|^2\ge0,
\]
so `sup_g R_coh(g)=sup_alpha R_coh(He_alpha)`. It therefore suffices to bound pure monomials.

---

## 2. The theorem and its proof (`PROVED`)

**Theorem (sharp product-Gaussian coherence).** In dimension `d>=1`, for every finite `S`, every `alpha=(m_e)_{e in S}`, every legal torus and every `n'>=1`,
\[
\boxed{\ R_{\rm coh}(\mathrm{He}_\alpha)\le n'^{\,d-1}\ }\qquad(\text{in } d=4:\ R_{\rm coh}\le n'^3).
\]
In particular `C_*^{prodG}=1`, attained exactly by an adjacent collinear pair.

**Proof.** Write `s=(A_s,sigma_s)` for cut states and let `N_s=#{admissible cubes x:(A_x,sigma_x)=s}`, `w_s=N_s/n'^{d-1}>=0`, so `sum_s w_s g_ss` and `sum_{s,s'} w_sw_{s'}g_{ss'}` equal `D_coh/alpha!` and the numerator `/alpha!`, where
\[
g_{ss'}=p_{A_s\cup A_{s'}}\,\mathbf 1\{s\sim s'\}-p_{A_s}p_{A_{s'}},\qquad g_{ss}=p_{A_s}(1-p_{A_s}),
\]
and `s~s'` means the signs agree on `A_s cap A_{s'}`. We prove `sum_{s,s'} w_sw_{s'}g_{ss'} <= sum_s w_s g_ss`.

*Step 1 (cut-sign conservation).* For every `e in S` and `sigma in {+-}`,
\[
\sum_{s:\,e\in A_s,\ (\sigma_s)_e=\sigma} w_s\le 1.
\]
A cube cutting `e` with prescribed sign has its longitudinal anchor fixed (one of two points) and each of the other `d-1` anchor coordinates in a range of length `n'`, so at most `n'^{d-1}` cubes cut `e` with that sign; admissible cubes are a subset. ∎

*Step 2 (algebra).* Set `r_e=1/p_e=2^{m_e}>=2`, `r_A=prod_{e in A}r_e`, `c_T=prod_{e in T}(r_e-1)>0` for `T!=empty`, and `Q_s=w_s p_{A_s}`. For every nonempty `T subset S` and `tau in {+-}^T` define
\[
U_{T,\tau}:=\sum_{s:\,T\subseteq A_s,\ \sigma_s|_T=\tau} Q_s,\qquad
V_{T,\tau}:=\sum_{s:\,T\subseteq A_s,\ \sigma_s|_T=\tau} \frac{Q_s}{r_{A_s}}=\sum_{s\supseteq(T,\tau)}\frac{w_s}{r_{A_s}^2}.
\]
Since `r_A-1 = sum_{empty != T subset A} c_T`, we have `1/p_{A cap A'}-1 = r_{A cap A'}-1 = sum_{empty != T subset A cap A'} c_T` (empty sum `0` when `A cap A'=empty`). Therefore:

- **Denominator identity.** `sum_s w_s p_{A_s}(1-p_{A_s}) = sum_s Q_s(r_{A_s}-1)/r_{A_s} = sum_s Q_s sum_{empty!=T subset A_s} c_T/r_{A_s} = sum_{T!=empty} c_T sum_tau V_{T,tau}`.
- **Numerator upper bound.** Split the numerator into sign-compatible pairs (`s~s'`, contributing `w_sw_{s'}p_{A_s}p_{A_{s'}}(r_{A_s cap A_{s'}}-1)=Q_sQ_{s'} sum_{empty!=T subset A_s cap A_{s'}} c_T`) and incompatible pairs (contributing `-w_sw_{s'}p_{A_s}p_{A_{s'}}=-Q_sQ_{s'}<0`). Dropping the nonpositive incompatible part and noting that compatible pairs extending `(T,tau)` form a subset of *all* pairs `(s,s')` with `s,s' supseteq (T,tau)`,
  \[
  \sum_{s,s'} w_sw_{s'}g_{ss'}'\ \le\ \sum_{T\ne\emptyset}\sum_\tau c_T\Big(\sum_{s\supseteq(T,\tau)}Q_s\Big)^2=\sum_{T\ne\emptyset}\sum_\tau c_T\,U_{T,\tau}^2 .
  \]
- **Per-`(T,tau)` Cauchy-Schwarz.** Fix any `e in T`. By Step 1, `sum_{s supseteq (T,tau)} w_s <= sum_{s: e in A_s, (sigma_s)_e=tau_e} w_s <= 1`. Hence
  \[
  U_{T,\tau}^2=\Big(\sum_{s\supseteq(T,\tau)}\sqrt{w_s}\,\frac{\sqrt{w_s}}{r_{A_s}}\Big)^2
  \le\Big(\sum_{s\supseteq(T,\tau)}w_s\Big)\Big(\sum_{s\supseteq(T,\tau)}\frac{w_s}{r_{A_s}^2}\Big)
  \le 1\cdot V_{T,\tau}.
  \]
- **Conclusion.** `sum_s w_s g_ss = sum c_T V_{T,tau} >= sum c_T U_{T,tau}^2 >= sum_{s,s'} w_sw_{s'}g_{ss'}`. Dividing by `sum_s w_s g_ss>0` gives `R_coh(He_alpha)<=n'^{d-1}`. ∎

**Corollary (`SIG-PACK` closed).** The argument only used `w>=0` and the marginal bounds (Step 1), not integrality or geometry beyond the bounds. Hence `(SIG-PACK)` of earlier report - and the equivalent residual parallel-slice lemma `(PS)` of earlier report - hold for all admissible weights:
\[
\sum_{s,s'}w_sw_{s'}g_{ss'}\le\sum_s w_s g_{ss}\qquad\text{whenever } w_s\ge0,\ \sum_{s:e\in A_s,\,(\sigma_s)_e=\pm}w_s\le1\ \ \forall e,\pm.
\]
This also explains why a term-by-term `B`-block bound fails while the `(T,tau)`-graded Cauchy-Schwarz succeeds (multi-`B` balancing is automatic after summing over compatible sign patterns `(T,tau)`).

**Sharpness (`PROVED`).** For the adjacent collinear pair `S={e=(0,0,0,0), f=(2,0,0,0)}` (direction 0, `alpha=(1,1)`, `n'>=3`), the only admissible cut states are `(e,-)` and `(f,+)`, each with `n'^{d-1}` cubes; no cube cuts both and the two blocks are orthogonal (`A cap A'=empty`), so `R_coh = (n'^{d-1})^2 p(1-p)+(n'^{d-1})^2 q(1-q)` over the same denominator, i.e. `R_coh = n'^{d-1}` exactly (in `d=4`, `R_coh=n'^3`; verified `n'=3,4,6`, `alpha in {(1,1),(2,1),(2,2),(3,2),(4,3)}`). For `n'=2` the cube at longitudinal anchor `1` cuts both paths, producing the extra state `(ef,+-)` of count `n'^3=8`; the exact ratio is `3/11<1` (`verify.py`), so the `n'>=3` restriction in the sharpness statement is necessary (the hypothesis "no cube cuts both" of earlier report fails at `n'=2`). Single-edge modes give `(2^m-2)/(2^m-1) -> 1`, and collinear chains / 8-edge stars / large-degree stars approach `1` from below (earlier report). Hence the supremum `C_*^{prodG}=1` is **attained**, not merely approached: `C_*=1`.

---

## 3. Reconciliation with report campaign state

- **Supersedes the open status, not the counterexample.** earlier report/156/163/165 and the earlier report referee table correctly refuted earlier report/117 `A`-seam orthogonality (the exact cross-`A` inner product `+1/8`/`-1/8` at `alpha=(1,1)` stands as `COUNTEREXAMPLE`) and correctly downgraded the old proof to `OPEN in [1,2]` / `PROOF SKETCH WITH GAPS` with residual `(SIG-PACK)`/`(PS)`. The present theorem supplies the missing proof without any orthogonality claim; `1 <= C_* <= 2` is replaced by `C_*=1`.
- **Corrected finite tables stand.** Full-Gram values `He_2He_2: 55/111, 92/189, 143/282` (`n'=4,6,8`), `He_1He_2: 11/35, 8/21, 43/98`, `He_3He_3: 73/137, 100/219, 951/2170`, `He_1He_1: 1/11, 4/21, 9/34`, and the refutations of `C=2` (earlier report/405) and `10/9` (earlier report) are unchanged.
- **Quarantines survive.** earlier report's stale `C=1 PROVED`/orthogonal-`A`/old-table claims remain quarantined; its exact weighted arithmetic is unaffected. earlier report/earlier report consumer uses of `C=1` are now valid only through the present proof (and earlier report's E1-E4 repairs for Cor. 102 remain).
- **Consumer effect (conditional chain, still model-class).** With `R_coh <= C n'^3` now `PROVED` with `C=1`, the coherence-to-M2 transport of earlier report/166 becomes `kappa <= alpha_D C/n' = alpha_D/n' = alpha_D/(2 n_{j-1})` (for `n'=2n_{j-1}`), i.e. `K_2=alpha_D/2`, conditional on uniform fibre margin `alpha_D=O(1)` (actual Wilson `OPEN`). The stronger weighted target `Lambda=||C^*A^{-1/2}||^2 <= K/n'^2` (equivalently `C_wc=n'^2Lambda=O(1)`) is **not** implied by diagonal coherence and remains `OPEN` in the product-Gaussian testbed (earlier report/165/433: `K_W=1/4` refuted, 4-edge star `C_wc -> 1`, `K_W>=1`). Actual 4D SU(2) Wilson all-`g`/all-order coherence, `(SO)/(CM)`, uniform `alpha_D`, `M2`, `X_avg`, mass-gap route/II and Clay are `OPEN`. Nothing here is a Wilson mass-gap statement.

---

## 4. Certified verification and red-team

All code pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files; run from `the working archive report/`.

- `verify.py` → `verify.log`: **1095 PASS / 0 FAIL**. Contents: (A) independent Wick-polynomial verification of all per-edge Hermite moments (`m,n<=5`) yielding Lemma 1; (B) exact Gram/geometry engine reproduces `He_1He_1` ratios `1/11, 4/21, 9/34`; (C) collinear sharpness `R=n'^3` for `n'=3,4,6` and five `alpha`, and exact `3/11` at `n'=2`; (D) 180 randomized multi-edge configurations (`k=2..4`, mixed directions/offsets/multiplicities `m<=4`, `n'<=5`) plus exhaustive two-edge offset scan at `n'=4`, all with `R/n'^3<=1`; (E) on every enumerated configuration, exact decomposition identities `D=sum c_T V`, `Numerator<=sum c_T U^2<=D` and termwise `U^2<=V`; (E2) exact enumeration of all 33 vertices of the `k=2` signed polytope for three `p`-sets with excess `<=0`, and the fractional triangle vertex giving `5/6` exactly.
- `vert3.c` → `vert3.log`: exhaustive floating-point enumeration of all **181,779** feasible bases of the `k=3` signed packing polytope (26 state variables, 6 marginal constraints) for four `p`-sets (`(1/2)^3`, `(1/4)^3`, `(1/2,1/4,1/8)`, `(1/8)^3`): maximum excess `0.0` (single-state vertex), no positive excess. (Proof covers all `k`; computation is a sanity check.)
- `stress.py` → `stress.log`: 40 random larger configurations (`k=4,5`, `n'<=6`, `m<=4`) worst `R/n'^3=0.89109`; 1600 random fractional `(SIG-PACK)` points (`k=3,4`) all `<=0`, maximum excess `-0.05433`.
- Exploratory: `sigpack.py`, `scan_k2.py`, `scan_allplus.py` (the all-plus sign-coherent subcase was first proved by a simpler `r_A`-decomposition and then extended by `(T,tau)` grading).
- **Red-team checks.** (i) Marginal bound re-derived from cube anchors, with admissible subset only smaller; (ii) incompatible pairs are nonpositive and enter the numerator bound with the correct inequality direction; (iii) compatible pairs extending `(T,tau)` over-counted only in the safe direction (`<= U^2`); (iv) equality conditions: sharpness requires `w_s/r_{A_s}` constant on each `(T,tau)`-class and no incompatible pairs, matching the isolated-cut collinear/star configurations; (v) no use of torus periodicity beyond local cut counts (legal torus has at most `n'^3` anchors per cut sign); (vi) `n'=2` edge case checked explicitly.

**Internal credits:** earlier report/156/158/159/160/162/163/164/165/166/167/169/170/433 (Gram identity, `A`-orthogonality counterexample, corrected tables, `(SIG-PACK)`/`(PS)` formulation, weighted/transport context); earlier report/116/117/356/363/376/368/417/432; earlier report..178/189/204 consumer chain. No external material was used or copied.

**Final labels:** `PROVED` - Theorem (`R_coh<=n'^{d-1}`, sharp `C_*=1`), Lemma 1 (Gram), Lemma 2 (pure-Hermite reduction), `(SIG-PACK)`/`(PS)`, sharpness; `COUNTEREXAMPLE` - inherited `A`-seam orthogonality and omitted-cross-`A` tables (unchanged); `OPEN` - actual 4D SU(2) Wilson coherence/seams/common-mode, uniform fibre margin, weighted `(W)`/M2, mass-gap route/II, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
