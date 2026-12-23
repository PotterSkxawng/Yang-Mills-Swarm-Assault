# Product-Gaussian all-chaos coherence: sharp constant C=1 repaired via exact Gram and pair certificates

**Campaign C14:** Higher-chaos, SU(2) character chaos, and intermediate laws
**Labels:** `PROVED` (exact testbed theorem/certified finite algebra), `COUNTEREXAMPLE`, `OPEN` (actual 4D SU(2) Wilson). All results below concern the 4D product-Gaussian straight-path block-average testbed unless explicitly marked actual Wilson; no actual 4D SU(2) Wilson/Clay claim is made.

---

## 0. Result summary

1. **Repaired sharp theorem (`PROVED`).** In the 4D product-Gaussian straight-path block-average testbed (`b=2`, cube side `n'=2n`, no-wrap legal torus), for every mean-zero coarse function `g∈L²(μ^c)`, all Wiener chaoses and all finite superpositions,
   \[
   \boxed{\ R_{\rm coh}(g):=\frac{\|\sum_x w_x(g)\|^2}{\sum_x\|w_x(g)\|^2}\le n'^3\ }
   \qquad(w_x(g)=P P'_x Jg),
   \]
   with optimal constant `C=1`. This closes the proof gap in earlier sign-Gram proofs flagged by hostile audit: the cross-`A` inner product is genuinely nonzero (`<W_{e,+},W_{ef,++}>=1/8` for `m=(1,1)`), so `A`-seam orthogonality is false as written, but the bound is restored by a new exact pair certificate handling positive cross terms.
2. **Exact block Gram formula and rational certificates.** For any coarse Hermite multi-index `α` with support `S`, degrees `m_e≥1`, `μ_e=2^{-m_e}`, `P(A)=∏_{e∈A}μ_e`, and cube cut pattern `(A,σ)` (`A⊆S`, `σ∈{±}^A`):
   \[
   K_{(A,\sigma),(B,\tau)}=\frac{\langle W_{A,\sigma},W_{B,\tau}\rangle}{\alpha!}
   =P(A\cup B)\,\mathbf 1[\sigma=\tau\text{ on }A\cap B]-P(A)P(B),\qquad
   K_{(A,\sigma),(A,\sigma)}=P(A)(1-P(A)).
   \]
   All entries are rational dyadic. A pure-stdlib script verifies this against exact Gaussian Wick expectations, checks the pair certificate on exact Fraction grids (min margins `3/32,7/128,63/512,1/16,31/1536,21/2048` for tested supports), checks 9,000 feasible quadratic samples, checks the 4D cut-anchor count `n'^3` per sign for `n'=2,3,4`, and checks sharpness ratios `m=1..14`: **9942 PASS / 0 FAIL**.
3. **Sharpness.** `g=He_m(c_e)` gives
   \[
   \frac{R_{\rm coh}(He_m(c_e))}{n'^3}=\frac{2^m-2}{2^m-1}\nearrow 1
   \]
   (`m=1:0`, `m=2:2/3`, `m=3:6/7`, `m=4:14/15`, `m=10:1022/1023`), and the collinear two-edge pair attains `R_coh=n'^3` exactly; hence `C=1` is optimal.
4. **Adjudications.** The claimed sharp `C=2` and aligned-pair limit `→2` are false (exact aligned-pair ratio `2(1-2/n')²/(3+10/n')→2/3`, `1/11` at `n'=4`, `4/21` at `n'=6`); the earlier `10/9` pair constant is also false (limit `14/15`). The nonzero cross-`A` entry `1/8` is confirmed; the new proof does not use orthogonality.

---

## 1. Theorem and proof

### 1.1 Testbed and monomial block data

Fine torus side `M=2L`, coarse torus `Λ_L`, straight-path `b=2` block map, cube side `n'=2n`. For each coarse path `e`, take iid standard normals `φ_{e,0},φ_{e,1}` and set `c_e=(φ_{e,0}+φ_{e,1})/√2`, `d_e=(φ_{e,1}-φ_{e,0})/√2`; all `{c_e,d_e}` are iid standard normals across paths. `μ^c` is product standard Gaussian on `c`; `Jg=g∘c`, `Q=E[·|c]`, `P=I−Q`, `P'_x=E[·|`fine variables outside cube `V'_x]`, `w_x(g)=P P'_x Jg`, `D(g)=Σ_x||w_x(g)||²`.

Take `g=He_α(c)=∏_{e∈S}He_{m_e}(c_e)`, `m_e≥1`, `α!=∏m_e!`, `λ_e=2^{-m_e/2}`, `μ_e=λ_e²=2^{-m_e}∈(0,1/2]`, `P(A)=∏_{e∈A}μ_e`. For cube `x`, let `I=I(x)∩S` (edges with both halves inside) and `A=A(x)=C(x)∩S` (cut edges) with cut sign `σ∈{±}^A`.

- If `I≠∅`, averaging over the unobserved coarse variable kills `He_α`, so `w_x(He_α)=0`; if `A=∅`, `P` kills `Jg`. Only `A≠∅, I=∅` contribute.
- With outside half-variable `u_{e,σ}=(c_e+σ d_e)/√2`, the Hermite scaling identity `E_z[He_m((u+z)/√2)]=2^{-m/2}He_m(u)` gives
  \[
  W_{A,\sigma}:=\Big(\prod_{e\in A}\lambda_e He_{m_e}(u_{e,\sigma_e})\Big)\prod_{f\in S\setminus A}He_{m_f}(c_f)
   -\Big(\prod_{e\in A}\lambda_e^2\Big)He_\alpha(c),
  \]
  depending on `x` only through `(A,σ)`.
- Let `N(A,σ)=#{x: A(x)=A, \sigma(x)=\sigma}`, `u_{A,\sigma}=N(A,\sigma)/n'^3≥0`. Exactly `n'^3` cube anchors cut a fixed coarse straight path with a prescribed sign (`2n'^3` total), so
  \[
  \sum_{(A,\sigma):\,e\in A,\ \sigma_e=s} u_{A,\sigma}\le 1
  \qquad(\forall e\in S,\ s\in\{\pm\}). \tag{C}
  \]

### 1.2 Exact Gram formula

Using `E[He_m(u_+)He_m(u_-)]=0` for `m≥1`, `E[He_m(u_\pm)He_m(c)]=λ_e m!`, `E[He_m(u_\pm)^2]=m!`, `E[He_m(c)^2]=m!`, direct expansion gives for `i=(A,\sigma)`, `j=(B,\tau)`:
\[
K_{ij}:=\frac{\langle W_{A,\sigma},W_{B,\tau}\rangle}{\alpha!}
=P(A\cup B)\,\mathbf 1[\sigma=\tau\text{ on }A\cap B]-P(A)P(B),\qquad K_{ii}=d_i:=P(A_i)(1-P(A_i)). \tag{G}
\]
If `A∩B=∅`, `K_{ij}=0`; if signs disagree on `A∩B`, `K_{ij}=-P(A)P(B)<0`; if `A∩B≠∅` and signs agree on all of it, `K_{ij}=P(A)P(B)(1/P(A∩B)-1)>0`.

Distinct `α≠β` are orthogonal because `W_x(He_α)` is multihomogeneous of per-edge Hermite degree `α`; hence for any finite superposition `g=Σ_α a_α He_α`, `R_coh(g)` is a weighted average of monomial ratios, and the bound extends to all `g∈L²(μ^c)` by continuity/density. For monomial `α`,
\[
R_{\rm coh}(He_\alpha)=n'^3\,\frac{u^{T}Ku}{\sum_i u_i d_i}. \tag{R}
\]

### 1.3 Slack and pair certificate

**Lemma (pair certificate).** For every pair of distinct types `i=(A,\sigma)`, `j=(B,\tau)` with compatible signs,
\[
C_{ij}:=\sum_{e\in A\cap B}\Big(\frac{d_i}{|A|}+\frac{d_j}{|B|}\Big)\ \ge\ 2K_{ij}. \tag{PC}
\]

*Proof.* Put `a=|A|, b=|B|, c=|A∩B|≥1`, `P=P(A∩B)`, `P(A)=P Q_A`, `P(B)=P Q_B` with `Q_A,Q_B≤1`. Write `x=a-c`, `y=b-c`; since `i≠j` and compatible, not both `x=y=0`. Then `Q_A≤2^{-x}`, `Q_B≤2^{-y}`, `d_i≥P Q_A(1-P)`, `d_j≥P Q_B(1-P)`, and `K_{ij}=P Q_A Q_B(1-P)`. So (PC) reduces to `c(1/(a Q_B)+1/(b Q_A))≥2`, for which it suffices that `c(2^y/(c+x)+2^x/(c+y))≥2`. Using `2^t≥1+t`,
\[
c\Big(\frac{1+y}{c+x}+\frac{1+x}{c+y}\Big)-2
=\frac{(x-y)^2+(c-1)[c(x+y)+x^2+y^2]}{(c+x)(c+y)}\ge 0.
\]
∎

**Main inequality.** Let `u` satisfy (C). With weights `w_{i,e}=1/|A_i|`, capacity at `(e,\sigma_i(e))` gives `1-u_i≥Σ_{j≠i:\,e\in A_j,\ \sigma_j(e)=\sigma_i(e)}u_j`. Multiplying by `d_i u_i/|A_i|`, summing over `e∈A_i` and then `i`, gives
\[
\sum_i d_i u_i(1-u_i)\ \ge\ \sum_{i<j}C_{ij}u_iu_j.
\]
For incompatible pairs `K_{ij}<0` and `C_{ij}≥0`; for disjoint pairs both are `0`; compatible pairs satisfy (PC). Hence
\[
\sum_i u_i d_i-u^TKu
=\sum_i d_i u_i(1-u_i)-2\sum_{i<j}K_{ij}u_iu_j
\ge \sum_{i<j}(C_{ij}-2K_{ij})u_iu_j\ge 0.
\]
By (R), `R_coh(He_α)≤n'^3`; by sector decomposition, `R_coh(g)≤n'^3` for all mean-zero coarse `g`. ∎

---

## 2. Exact computational certification

Pure Python 3 stdlib (`fractions`, `itertools`, `random`), deterministic, no external dependencies. Sections of `checks.py` (`checks.log`: **9942 PASS / 0 FAIL**):
- **A.** Exact rational multivariate Hermite/Wick verification of (G) for support sizes 1-2 and degrees `(1),(2),(1,1),(1,2),(2,2)`, including the cross-`A` value `1/8` and diagonals `P(A)(1-P(A))`.
- **B.** Exact Fraction pair-certificate checks for supports `[1,1],[1,2],[2,2],[1,1,1],[1,2,2],[3,1,2]` (min margins `3/32,7/128,63/512,1/16,31/1536,21/2048`); exact grid check of `c(2^y/(c+x)+2^x/(c+y))≥2`.
- **C.** Exact Fraction verification of `u^TKu≤Σu_id_i` on 9,000 feasible rational samples.
- **D.** Sharpness ratio `(2^m-2)/(2^m-1)` exact for `m=1..14`.
- **E.** Explicit 4D anchor enumeration: cut anchors per sign `=n'^3` for `n'=2,3,4` (`8,27,64`).
- **F.** Full `8×8` rational Gram matrix for `k=2,m=(1,1)` printed in log.

---

## 3. Campaign synthesis and scope

- **Higher-chaos SDPI:** first-chaos truncation is not an upper bound for massive Gaussian `α,δ²,ℓ` (exact rational `m=2` interval `α∈[0.961862868,0.961862870]`, `δ²∈[0.0197450113,0.0197450150]`; witness `α_9>α_1=110/117`); product Gaussian all-chaos `α=1`, exact `δ²=29/3675,1/160` at `m=3,4`, cumulative `D=2` max `(β,δ²,ε_D,ℓ)=(15/14,1/100,1/16,1/48)` observed only to `m=12` (`OPEN` all-`m`). Product all-chaos H2: `C_A=4, C_B=(1-1/(2n))^{-4}≤1+5/n`, `Γ≤e^{10/n_0}`.
- **SU(2) character chaos:** exact `β_W²` trial ratios `R_A=n/(n+1)+β_W²/[16(n+1)²]`, `R_B=1-3/((2n+1)(2n+3))+β_W²(n+2)(17n+16)/[16(2n+1)²(2n+3)²]`; coarse law has no `O(β_W²)` density term; Wilson `V_2` channel `R_coh^{(2)}=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3→1`; weighted quotient `→1/64`, `A_0=(n'+1)(n'+3)/n'^2→1`.
- **Wilson rigidity:** `W_n=0` implies Wilson for L1/decaying central laws; centre mixtures `pδ_I+(1-p)δ_{-I}` are the sharp exception; the mixed zero-tail defect law `μ=(1/25)ν_c+(24/25)(1+\cosθ)dU` (`ν_c=(δ_1+δ_{-1})/2`) has `W_n=0` for all `n`, `r_1=6/25`, `r_{2k}=1/25`, `r_{2k+1}=0`, non-Wilson and non-atomic, so the headline rigidity statement needs the zero-tail caveat.
- **Intermediate laws:** exact 2D planar tower `r_n^{(j)}=r_n(β_0)^{4^j}`; LC4D matched surrogate controlled only to `β_W≲1.4`; tower products `≤5.18905`; H2/M1 pass in trial sector (`C_B≤1+2.30/n`); first failing target form is M2 operator coherence/`X_avg(p=2)` (`N_ov/n'^2∼96n'`, `Xavg_ub=(8n'-4)/(n'(n'+4))`); `β^14` series loses control near `β~1.4-1.5`.
- **Consumer bridge:** `R_coh≤n'^3` plus uniform fibre margin `α_D=O(1)` gives `κ≤α_D C/n'` (`PROVED-CONDITIONAL` algebra; not `n'^2`). Actual 4D SU(2) Wilson `R_coh≤C n'^3`, uniform `α_D`, weak-coupling `(H2)`, SDPI M1/M2 and Clay remain `OPEN`; no breakthrough claim.

**External credits (unchanged; no code copied):** Piazza-Shen arXiv:2610.35286; Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, unrefereed); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; the external public package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only); Alpöge-Sussman (cite only, no licence); Smith Zenodo 24094979; rStation AI preprints (cite URLs only); arhancanli (no licence, cite only).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
