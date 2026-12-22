# M2_COHERENCE - diagonal coherence `R_coh ≤ C n'^2` for the SU(2) block-averaged coarse law: exact geometry, conditional patch theorem, leading-order sharpness, and obstructions

**Work dir (all writes):** `[internal archive]`

Labels: `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Unconditional answer: `R_coh ≤ C n'^2` for actual 4D SU(2) Wilson at any `β_W>0` is NOT proved here and remains `OPEN`.** What is proved is the exact reduction (`PROVED`, report): `R_coh ≤ C n'^2` together with a uniform `α` bound implies `κ ≤ K₁/n'^2` (`M2`) through the conditional covariance identity. No counterexample to actual Wilson `R_coh ≤ C n'^2` is found. The strongest rigorous new output is the exact codimension-2 geometry/multiplicity theorem (§2), a conditional patch theorem that isolates the exact missing operator estimate (§4), leading-order sharpness on actual Wilson (§3), and sharp obstructions to the standard alternative architectures (§5).

2. **Exact geometry controlling the exponent - `PROVED` (`checks.py §B`).** In `d=4`, for a fixed unit fine link `e`, the number of cube anchors `x` whose boundary cuts `e` is exactly `2 n'^3` (codimension-1 / boundary-face channel). For a fixed unit fine plaquette `q`, the number of cubes whose boundary cuts `q` in both of its plane directions is exactly `4 n'^2` (codimension-2 / corner-patch channel). The cut-link shell overlap count remains `N_ov(n')=96n'^3-168n'^2+104n'-23`, and the `(n'-2)^4` disjoint near-shell partner pairs of H2_LINKED_CLUSTER §1.2 persist. Consequently:
   - any proof indexed by boundary links/faces (`n'^3` incidence) or by the v7 shell kernel (`n'^4` pairs) can never yield `O(n'^2)` - the best link-indexed covering is `n'^3` and the shell Schur bound is `n'^4`;
   - the first possible source of the required `n'^2` is a **gauge-invariant codimension-2 boundary-patch factorization**: fixed fine-plaquette/fibre channels carried by 2D corner patches of `∂V'_x`, each shared by at most `4n'^2` cubes.

3. **Actual Wilson leading order attains `n'^2` - `PROVED` arithmetic from report + `QUOTE`.** For the single coarse-plaquette trial, the exact order-`β_W` leakage vector gives
   \[
   R_{\rm coh}^{(1)}(n)=\frac{\|\sum_xQ_{1,x}\|^2}{\sum_x\|Q_{1,x}\|^2}
   =\frac{4n(7n^2+2)}{5n+4}\ \sim\ \frac{28}{5}n^2=\frac75\,n'^2 .
   \tag{0.1}
   \]
   Hence the exponent `n'^2` is sharp/attained, and any constant in `R_coh ≤ C n'^2` must satisfy `C ≥ 7/5` in the small-`β_W` limit; the coefficient `28/5` cannot be reduced. The order-`β_W` operator is `w_x^{(1)}(g)=P_0\operatorname{Cov}_0(g\circ c, F_1\mid\mathrm{ext}_x)` with `F_1=\frac12\sum_q\chi_{1/2}(U_q)`; its nonvanishing requires coarse links of the perturbing plaquette to be cut in two independent directions, i.e. precisely the codimension-2 corner patches of §2 (`PROOF SKETCH WITH GAPS` for the all-`g` operator version; exact for the report counts).

4. **Conditional patch theorem - `PROVED-CONDITIONAL`.** If the leakage family admits a codimension-2 patch decomposition
   \[
   w_x(g)=\sum_{P\in\partial_2V'_x}a_{x,P}(g)\,v_P ,
   \tag{P2-orth}
   \]
   with `{v_P}` orthonormal in `L^2(μ')` (or bounded finite-overlap Gram) and each patch `P` incident to at most `C_p n'^2` cube positions `x`, then Cauchy-Schwarz over the cubes sharing each `P` gives exactly
   \[
   \Big\|\sum_xw_x(g)\Big\|^2\le C_p\,n'^2\sum_x\|w_x(g)\|^2,\qquad\text{i.e.}\quad R_{\rm coh}\le C_p n'^2 .
   \tag{0.2}
   \]
   `checks.py §D` verifies the scalar frame case (`R_coh` equals the patch multiplicity). For actual Wilson at first order in `β_W`, the geometric multiplicity is `c=4n'^2` (`§2`), so (P2-orth) would give `C=4` at leading order before channel normalizations; `report` gives the sharper normalized value `7/5`. **Gap:** (P2-orth) is not proved for all coarse `g` and all orders; all-order linked-cluster convergence and the cancellation of flat-face clusters (heuristic: a cluster spanning a single flat face caps to an exterior coarse loop and is killed by `P_0`) remain `PROOF SKETCH WITH GAPS`/`OPEN`.

5. **Sharp obstructions to positivity/RP/locality-only routes - `QUOTE`/`COUNTEREXAMPLE`/`NUMERICAL`.**
   - **Reflection-positive block/fibre Gaussian** (report, exact): `κ=675/3619≈0.18652` independent of `n'` and `R_coh≈15.319≈720/47≫n'^2` in its `N=16,V=1` realization (`QUOTE`/`PROVED` constants; `R_coh` `NUMERICAL`, checked in `checks.py §E`). Positivity/RP/coarse-law structure alone cannot prove (C2) or M2.
   - **Non-gauge local massive scalar Gaussian block-average** (`NUMERICAL`, `src/gauss_coh_probe.py`, `tables/gauss_2d_probe.csv`): in 2D (`m^2=1`, dense exact linear algebra on `M×M` fine tori), `max R_coh=41.42` (`M=8,n'=2`), `20.51` (`M=8,n'=4`), `117.88` (`M=12,n'=2`), `86.91` (`M=12,n'=4`). `R_coh` grows with torus side at fixed `n'`, violating any torus-uniform `C n'^2` bound in the non-gauge local/massive class. Finite-range locality plus a mass gap is insufficient; Wilson gauge invariance/absence of a linear coarse constant mode is essential.
   - **v7 shell kernel** (`QUOTE`/`PROVED` H2_LINKED_CLUSTER §1.2): Schur bounds using only Lemma 117(ii) cost `Θ(n'^4)`, yielding `R_coh=O(n'^4)` and only `κ=O(β_W^2)` independent of `n'` (report). It is sharp in that architecture and cannot be improved to `n'^2` without codim-2 cancellation.

6. **Exact missing statement (C2-diag) remains:** uniform `C<∞` with
   \[
   \Big\|\sum_xw_x(g)\Big\|^2\le C n'^2\sum_x\|w_x(g)\|^2
   \quad\text{for all coarse gauge-invariant real }g
   \tag{C2-diag}
   \]
   on every legal torus and every tower law `μ^{(j)}`, together with a uniform `α` bound (`M3`). Proved here: the codim-2 geometry, the conditional patch mechanism, leading-order sharpness, and the obstructions. Not proved: the all-`g`, all-order Wilson patch/orthogonality estimate and the extension to intermediate non-Wilson tower laws (`OPEN`, v7 Remark 123).

---

## 1. Exact reduction (`PROVED`, quoted and rechecked)

Let `Λ_{2L}` be the fine torus, `c` the `b=2` block map, `μ'` a gauge-invariant fine law, `μ^c=c_*μ'`, `Q=E_{\mu'}[\,\cdot\mid c]`, `P=I-Q`, `P'_x` the fine-cube exterior conditional expectation, `Jg=g\circ c`, and
\[
w_x(g):=P P'_x Jg,\qquad g\in H_c\ \text{(mean-zero coarse gauge-invariant functions)}.
\]
With `T=n'^{-4}\sum_x(I-P'_x)`, blocks `T=\begin{pmatrix}A&C\\C^*&D\end{pmatrix}` on `H_c\oplus H_v`, and `A=T_{cc}`, `C^*g=P\,T Jg=-(n')^{-4}\sum_xw_x(g)` (report Lemma 1.1; finite-state check `checks.py §A`, error `3.8×10^{-17}`). The conditional-covariance identity (report Lemma 1.2) gives
\[
\sum_x\|w_x(g)\|^2=\sum_x\langle g_x,(M_x-M_x^2)g_x\rangle
\le\sum_x\langle g_x,(I-M_x)g_x\rangle=n'^4A(g),
\]
and under the v7 `(X)` constant `ρ`, `≤ρ^2 n'^4A(g)`. With `D^{-1}\preceq\alpha I` (`α=\|T^{-1/2}PT^{-1/2}\|`),
\[
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|
\le\alpha\|A^{-1/2}CC^*A^{-1/2}\|
\le\frac{\alpha R_{\rm coh}}{n'^4}
\ \Big(\le\frac{\alpha\rho^2R_{\rm coh}}{n'^4}\Big),
\tag{1.1}
\]
where
\[
R_{\rm coh}:=\sup_{g\in H_c}\frac{\|\sum_xw_x(g)\|^2}{\sum_x\|w_x(g)\|^2}.
\tag{1.2}
\]
Thus `(C2-diag)` plus a uniform `α` (at the top Wilson step `α≤1+O(β_W)` in the strong-coupling window, `QUOTE` v7 Thm. 120) gives `κ≤K₁/n'^2`; under `(X)` with `ρ^2=O(β_W^2)`, `K₁=α₀ρ²C`. Equivalently `C^*` is the family `A_x:=P P'_x J`: `R_coh=sup_g\|(\sum_xA_x)g\|^2/\sum_x\|A_xg\|^2`. `checks.py §F` checks the arithmetic.

**No free lunch (`PROVED`/`QUOTE`):** `R_coh≤C n'^2` is not a formal consequence of positivity, RP, a uniform gap, or the coarse law. The report RP Gaussian violates it (`§5.1`), the local non-gauge scalar model violates torus-uniformity (`§5.2`), and v7 `(D)` only supplies `R_coh=O(n'^4)` (`§5.3`).

---

## 2. Exact codimension-1 vs codimension-2 geometry (`PROVED`)

Fix `n'=2n≥4` and a fine cube `V'_x=x+[0,n'-1]^4` (site coordinates). Define a link `e` to be *cut* by `∂V'_x` if exactly one endpoint lies in the interior site cube; a plaquette `q` is *corner-cut* if links of `q` in both of its two lattice directions are cut. Direct enumeration for `n'=2,3,4` (`checks.py §B`) gives, and the elementary count proves for all `n'`:

| object fixed in fine lattice | cube anchors `x` with property | exact count | role |
|---|---|---:|---|
| unit fine link `e` (oriented `μ`) | `∂V'_x` cuts `e` | `2 n'^3` | codim-1 / face-interior incidence |
| unit fine plaquette `q` (plane `μν`) | `∂V'_x` cuts `q` in both `μ` and `ν` directions | `4 n'^2` | codim-2 / corner-patch incidence |
| fine cut-link shell `B(x)` | `B(x)∩B(x')≠∅` (shift count) | `N_ov=96n'^3-168n'^2+104n'-23` | v7 shell overlap |
| near-shell partner pairs | disjoint shells at partner distance `O(1)` | `(n'-2)^4` | H2_LINKED_CLUSTER ceiling |

*Proof sketch of the two new counts (`PROVED`).* For `e` along `μ`, one boundary hyperplane normal `μ` must separate the two endpoints: `2` choices of side (`x_μ` or `x_μ+n'`), and in each of the other 3 coordinates the cube anchor has `n'` choices so that the face contains `e`; total `2n'^3`. For `q` in plane `μν`, corner-cutting requires boundary hyperplanes in both `μ` and `ν`: `2×2=4` side choices, and the two transverse coordinates each have `n'` choices; total `4n'^2`. The shell count is H2_LINKED_CLUSTER eq. (2), re-enumerated in `checks.py §B`. ∎

**Consequence (`PROVED`).** If a fine operator channel is localized on a single boundary fine link/plaquette face (codim-1), its incidence multiplicity is `Θ(n'^3)`, so the patch lemma of §4 can at best yield `R_coh=O(n'^3)`, one power too large. Any link-indexed shell/Cauchy-Schwarz estimate is even worse (`N_ov~n'^3`, v7 `R~n'^4`). To reach the target `n'^2`, the effective channel index must be a **2D corner patch** (intersection of two boundary hyperplanes) with multiplicity `4n'^2`; equivalently, gauge invariance plus fibre integration must kill flat-face channels and leave only codim-2 channels. This is the exact geometric content behind the order-`β_W` condition in §3.

**report single-coarse-plaquette counts (`PROVED`/`QUOTE`).** For the 8-link coarse plaquette boundary `g=χ_{1/2}(V_∂[0,2]^2)`, the number of cubes with nonzero order-`β_W` projected response is `5n'^2`; the exact pair counts are `S_{Q1}=16n(n+1)`, `S_{Q2}=4n^2`, and the summed vector norm is `\|\sum_xQ_{1,x}\|^2=7n^4+2n^2`. Hence `(0.1)` follows in exact Fractions (`checks.py §C`):
\[
\sum_x\|Q_{1,x}\|^2=\frac{S_{Q1}+S_{Q2}}{16}=\frac{n(5n+4)}4,\qquad
R_{\rm coh}^{(1)}(n)=\frac{7n^4+2n^2}{n(5n+4)/4}
=\frac{4n(7n^2+2)}{5n+4}\sim\frac75n'^2.
\]
The limit `/n'^2` is `7/5` from below (table in `checks.log §C`), proving the exponent and the lower bound `C≥7/5`.

---

## 3. Leading-order Wilson structure and sharpness

At `β_W=0`, `P'_xJg=J P_Tg` is coarse-measurable, hence `w_x(g)=0`. Differentiating the conditional expectation with respect to the Wilson density `1+\beta_W F_1+O(\beta_W^2)` (`F_1=\frac12\sum_p\chi_{1/2}(U_p)`) gives (`PROVED` algebra)
\[
w_x(g)=\beta_W\,P_0\,\operatorname{Cov}_0\big(Jg,F_1\mid\mathrm{ext}_x\big)+O(\beta_W^2)
=:\beta_W\,w_x^{(1)}(g)+O(\beta_W^2).
\tag{3.1}
\]
Under product Haar, factorize each coarse path link into coarse variable `C_e` and fibre variable `V_e`; a fine plaquette `q` can contribute to `\operatorname{Cov}_0(Jg,\chi_q\mid\mathrm{ext}_x)` only if every coarse link touched by `q` is either entirely outside `V'_x` or is cut by `∂V'_x` (a coarse link with both fine halves strictly inside gives `∫dV\,V^{-1}=0`). In particular `q` must have at least one strictly inside link whose coarse partner is cut, and no touched coarse link may be fully inside. A unit plaquette has four links in four distinct coarse links, so the boundary must cut it in both of its plane directions - precisely the corner-cut condition of §2 with `4n'^2` incident cube anchors.

**Remark (translation-invariant coarse `g`, `PROVED` conditional on support).** If `g` is invariant under coarse translations on a torus of `N_x` fine sites and `w_x(g)=T_xw_0(g)`, then `\sum_xT_xw_0` is the uniform translation average, and Cauchy-Schwarz over the support `S` of `w_0` gives
\[
R_{\rm coh}(g)=\frac{N_x\|\bar w_0\|^2}{\|w_0\|^2}\le |S| .
\tag{3.2}
\]
At first order in `β_W`, `w_0(g)` for translation-invariant `g` is supported on the union of the 24 codimension-2 faces of `V'_0` (each of area `n'^2`), so `|S|=O(n'^2)` and `R_coh(g)\le C n'^2`; this explains why even an extensive translation-invariant coarse observable does not force `n'^4` at leading order. Proving the all-order analogue of this support statement is exactly the missing linked-cluster cancellation (`OPEN`).

**Leading-order status:** for fixed `β_W`, the `O(β_W^2)` cross terms in `\|w_x(g)\|^2` and `O(β_W^2)` perturbations of `w_x^{(1)}` are not controlled uniformly in `g`; the all-`g` order-`β_W` operator inequality `(P2-orth)` is stated in §4. The single-plaquette exact result `(0.1)` and the sharp geometry `§2` are unconditional; the full first-order all-`g` theorem is `PROOF SKETCH WITH GAPS`.

---

## 4. Conditional patch theorem and the exact missing input

**Theorem 4.1 (patch-frame coherence; `PROVED`).** Let `X` be the set of cube anchors, `\{P\}` a patch set with `\mathcal P(x)` the patches incident on cube `x`, and assume:
1. *(patch factorization)* for a fixed orthonormal system `\{v_P\}` in `L^2(μ')`, `w_x(g)=\sum_{P\in\mathcal P(x)}b_{x,P}(g)v_P` for all `g`;
2. *(covering multiplicity)* `m:=\sup_P\#\{x:P\in\mathcal P(x)\}<\infty`.
Then for every `g`,
\[
\Big\|\sum_{x\in X}w_x(g)\Big\|^2
=\sum_P\Big|\sum_{x:P\in\mathcal P(x)}b_{x,P}(g)\Big|^2
\le\sum_P\Big(\sum_{x:P\in\mathcal P(x)}|b_{x,P}(g)|^2\Big)m
\le m\sum_x\|w_x(g)\|^2 .
\]
Hence `R_coh≤m`; if `m≤C_pn'^2`, then `(C2-diag)` holds with `C=C_p`. The same proof works for a bounded-overlap Gram frame `|\langle v_P,v_{P'}\rangle|≤\gamma_{PP'}` with `\sum_{P'}\gamma_{PP'}≤G`. `checks.py §D` verifies `R_coh=m` exactly in the scalar frame (`m=4,16,36,64`).

**Application to codimension-2 patches.** For actual Wilson, the natural patches are the 24 codim-2 faces `F=(\partial_\mu V'_x)\cap(\partial_\nu V'_x)` (unordered `\{\mu,\nu\}`, sides `\sigma,\tau\in\{-,+\}`), each a 2D square of `O(n'^2)` fine plaquette sites; a fixed fine plaquette `q` is incident to at most `4n'^2` cubes (`§2`). Thus `m≤4n'^2`, matching the target exponent. The report single-plaquette result `(0.1)` shows the normalized frame coherence can be `7/5 n'^2<4n'^2`.

**Where the proof stops (`PROOF SKETCH WITH GAPS`/`OPEN`).**
- *(i) All-`g` channel orthogonality.* `B_{x,q}g=P_0E_0[Jg\,\chi_q\mid\mathrm{ext}_x]` is linear in `g` and selects fundamental Fourier/Peter-Weyl modes in the one or two cut coarse links touched by `q`, averaged over the remaining coarse links of `T(x)`. Orthogonality of these channels across different `q` is plausible by Peter-Weyl/character orthogonality, and exact for the single-plaquette loop (report 17-type Gram matrix), but not written for arbitrary `g`.
- *(ii) Cancellation of flat-face clusters.* At higher orders, linked fine-plaquette clusters meeting a single flat face can span a coarse loop at depth to the face; a heuristic cylinder argument shows the exterior boundary then forms a coarse loop carried entirely by exterior path links, hence is coarse-measurable and killed by `P_0`. Only clusters meeting two non-parallel faces (codim-2 corners) can leave a non-coarse cut-link boundary dependence. This is not proved; it is the exact linked-cluster cancellation needed.
- *(iii) All-order tail and intermediate laws.* An all-order polymer majorant for these corner clusters, uniform in torus size and `g`, is not available (H2_LINKED_CLUSTER §3-§5; report corrected series through `β^{14}` only). Intermediate tower laws `μ^{(j)}` are non-Wilson (v7 Remark 123), so even a top-step Wilson proof of (P2-orth) would not automatically give `(C2-diag)` along the actual tower.

**Conditional status:** `(P2-orth)` with `m≤C_p n'^2` plus uniform `α` proves `M2` (`κ≤α₀C_p/n'^2`, or `αρ²C_p/n'^2` under `(X)`), `PROVED-CONDITIONAL`; verifying `(P2-orth)` for actual Wilson is `OPEN`.

---

## 5. Sharp obstructions to other routes (`PROVED`/`QUOTE`/`NUMERICAL`)

### 5.1 Reflection-positive Gaussian block/fibre law (`QUOTE`/`COUNTEREXAMPLE`, report)

On `N` blocks with `2N` fine variables `(c_y,d_y)`, covariance `I_{2N}+N^{-1}J_{2N}`, cube volume `V`, `ρ=V/N`, the model is positive and reflection-positive (`C_{A,\theta A}=N^{-1}J\succeq0`), yet the constant coarse mode has exact `2×2` blocks
\[
A=\frac{\rho+\gamma}{2},\quad C=\frac{-\rho+\gamma}{\sqrt{12}},\quad D=\frac{5\rho+\gamma}{6},\quad \gamma=\frac{\rho^2}{3-2\rho},
\]
so at `ρ=1/16` (`r=γ/ρ=1/46`)
\[
\kappa=\frac{(1-r)^2}{(1+r)(5+r)}=\frac{675}{3619}\approx0.186516>0
\quad(\text{independent of }n'),
\]
and the dense `N=16,V=1` coherence is `R_coh≈15.31914894≈720/47` (`NUMERICAL`; `checks.py §E`; report dense check). Thus `R_coh≤Cn'^2` and `κ≤K₁/n'^2` fail in the positive RP block law class for every fixed `C,K₁`. This is not an SU(2) Wilson counterexample; it proves positivity/RP/coarse-law alone cannot establish `(C2-diag)` or M2.

### 5.2 Non-gauge local massive scalar Gaussian block-average (`NUMERICAL`)

`src/gauss_coh_probe.py` computes exactly (dense linear algebra, pure stdlib) the coherence of the family `A_x=PP'_xJ` for linear coarse block averages in a 2D periodic massive Gaussian scalar (`K=m^2-\Delta`, `m^2=1`, `b=2` block average, cube side `n'`). On `M×M` fine tori (`N_fine=64` for `M=8`, `144` for `M=12`; `tables/gauss_2d_probe.csv`):

| `M` | `n'` | `max R_coh` | `max R_coh/n'^2` |
|---:|---:|---:|---:|
| 8 | 2 | 41.423 | 10.356 |
| 8 | 4 | 20.512 | 1.282 |
| 12 | 2 | 117.882 | 29.470 |
| 12 | 4 | 86.915 | 5.432 |

At fixed `n'`, `R_coh` grows strongly with the torus side (roughly with the number of coarse blocks; the maximizer is a delocalized coarse mode). Thus even finite-range local covariance plus a uniform mass gap does not give a torus-uniform `C n'^2` bound without gauge invariance (the scalar block-average coarse variable has a non-gauge-invariant constant linear mode). This is `NUMERICAL` context/obstruction to gauge-blind locality arguments, not actual Wilson.

### 5.3 Shell-kernel ceiling (`QUOTE`/`PROVED`, H2_LINKED_CLUSTER §1.2, report)

The v7 `(D)` Schur bound uses `(2n'+3)^4` near partners and yields `R_{n'}=O(n'^4)`; exact geometry exhibits `(n'-2)^4` disjoint near-shell pairs at partner distance `O(1)`, so any proof using only v7 Lemma 117(ii)'s scalar decay and shell counts cannot improve `R` below `Θ(n'^4)`. Inserting `R=O(n'^4)` into `(1.1)` gives only `κ=O(αβ_W^2)` independent of `n'` (report §2.3), not `K₁/n'^2`. Similarly, any codimension-1/link-indexed covering bound is capped at `n'^3` by `2n'^3` link incidence (§2). Hence the codim-2 patch route is necessary, not cosmetic.

### 5.4 Sharpness of the target exponent (`PROVED`)

`(0.1)` gives `R_coh^{(1)}(n)~7/5\,n'^2` on actual SU(2) Wilson at order `β_W`; therefore the benchmark exponent `n'^2` is optimal and the leading normalized constant is at least `7/5`. Any claimed `R_coh≤Cn'^2` must allow `C≥7/5` (or a `β_W`-dependent constant with limit `≥7/5` as `β_W→0`). The report even `V_2` channel and multi-plaquette superpositions are not controlled by this lower bound and remain open.

---

## 6. Status ledger and files

| Statement | Status | Witness |
|---|---|---|
| Conditional reduction `R_coh≤Cn'^2 + α≤α₀ ⇒ κ≤K₁/n'^2` | `PROVED` | report (1.7)-(1.10); `checks.py §A,F` |
| Fixed fine-link cut incidence `2n'^3`; fixed fine-plaquette corner-cut incidence `4n'^2` | `PROVED` exact enumeration + count | §2; `checks.py §B` |
| Shell overlap `N_ov=96n'^3-168n'^2+104n'-23`; `(n'-2)^4` near pairs | `PROVED`/`QUOTE` | §2; `checks.py §B`; H2_LINKED_CLUSTER |
| report leading coherence `R_coh^(1)=4n(7n²+2)/(5n+4)~(7/5)n'^2` | `PROVED` arithmetic | §2-3; `checks.py §C` |
| Target exponent `n'^2` sharp / `C≥7/5` in small-`β` limit | `PROVED` | §3, §5.4 |
| Patch-frame theorem `(P2-orth) + multiplicity≤C_p n'^2 ⇒ R_coh≤C_p n'^2` | `PROVED-CONDITIONAL` | §4; `checks.py §D` |
| `(P2-orth)` for actual Wilson (all `g`, all orders); flat-face cancellation; linked-cluster tail | `PROOF SKETCH WITH GAPS`/`OPEN` | §3-4 |
| `(C2-diag)` for actual SU(2) Wilson at `β_W>0`, and along tower | `OPEN` | §0, §4 |
| RP Gaussian counterexample `κ=675/3619`; dense `R_coh≈15.319≈720/47` | `QUOTE`/`COUNTEREXAMPLE` (`R_coh` `NUMERICAL`) | §5.1; `checks.py §E`; report |
| Local non-gauge 2D Gaussian coherence grows with torus (`41.4→117.9` at `n'=2`) | `NUMERICAL` | §5.2; `tables/gauss_2d_probe.csv`; `src/gauss_coh_probe.py` |
| v7 shell kernel `O(n'^4)`; codim-1 incidence `O(n'^3)` ceilings | `QUOTE`/`PROVED` | §2, §5.3; H2_LINKED_CLUSTER |

**Files (all in this directory; pure Python stdlib):**
- `src/checks.py` - 6 sections A-F, all assertions pass; log `logs/checks.log`.
- `src/gauss_coh_probe.py` - exploratory dense 2D local massive Gaussian block-average coherence probe (slow; results in `tables/gauss_2d_probe.csv`).
- `tables/gauss_2d_probe.csv` - numerical values quoted in §5.2.
- `M2_COHERENCE.md` - this report.

**Bottom line.** The exact codimension-2 geometry is `PROVED`: link/face channels have multiplicity `2n'^3`, while gauge-invariant fine-plaquette/corner channels have multiplicity `4n'^2`; hence a codimension-2 patch factorization with covering multiplicity `C_p n'^2` implies `R_coh≤C_p n'^2` (`PROVED-CONDITIONAL`), and actual Wilson attains the exponent at leading order with constant `7/5` (`PROVED` arithmetic). The all-`g`, all-order Wilson patch/orthogonality theorem and the flat-face/linked-cluster cancellation are not proved (`PROOF SKETCH WITH GAPS`/`OPEN`), so unconditional `(C2-diag)` and `M2` remain open. Sharp obstructions show that positivity/RP (`κ=675/3619`), non-gauge local locality (`R_coh` grows with torus), and codim-1/shell counting (`n'^3`/`n'^4`) cannot close the gap; only a Wilson-specific codim-2 cancellation can.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
