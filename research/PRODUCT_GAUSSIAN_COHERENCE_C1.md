# earlier report - Sharp product-Gaussian coherence `C=1` for all chaos: exact proof of the parallel-slice lemma

**Slot:** earlier report (Exploitation Reserve; C25 moonshot/counterexample/hostile synthesis; attacking C10's live open constant).
**Labels (used strictly):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Everything below is an exact finite-dimensional theorem about the 4D straight-path **product-Gaussian testbed**. It is **not** an actual 4D SU(2) Wilson theorem; actual-Wilson `R_coh<=C n'^3`, `(SO)`, `(CM)`, `alpha_D`, M2 and the Clay problem remain `OPEN`.

---

## 0. Verdict

1. **Theorem (sharp product-Gaussian coherence, `PROVED`).** In the 4D straight-path `b=2` product-Gaussian testbed (fine torus side `2L`, coarse side `L`, cube side `n'=2n>=2`, non-wrapping `L>=n+1`), for every finite coarse edge support `S`, every Hermite multi-index `alpha=(m_e)_{e in S}` with `m_e>=1`, every even cube size `n'>=2`, and every mean-zero coarse function `g` in the Gaussian `L^2` closure,
   \[
   R_{\rm coh}(g)=\frac{\left\|\sum_x w_x(g)\right\|^2}{\sum_x\|w_x(g)\|^2}\le n'^3 .
   \]
   The constant is **sharp**: `R_coh=n'^3` exactly for every collinear adjacent pair of coarse paths (all multiplicities), and the single-edge law `R_coh(He_m)/n'^3=(2^m-2)/(2^m-1) -> 1` in general. Hence
   \[
   \boxed{\ C_*^{\rm prodG}=\sup_{g\ne0,\ \mathbb E g=0} R_{\rm coh}(g)/n'^3 = 1\ }
   \]
   in the full all-chaos, arbitrary-superposition, 4D straight-path product-Gaussian class.
2. **The missing report lemma is proved (`PROVED`).** This closes earlier report's residual *Parallel-Slice Lemma (PS)* and the proof gap left open by earlier report/158/159/160/162/163/164/165/166/167/169/170 after the refutation of earlier report/117 `A`-seam orthogonality. No sign-Gram or cross-`A` orthogonality is used.
3. **Proof mechanism (one paragraph).** In the exact monomial Fourier decomposition, every `F` not contained in a single common-longitudinal-base parallel group is termwise bounded by `T(F,eps)^2<=n'^3 V(F)`. For a same-base group the numerator and denominator weights are `A_even(F)=(B_F+(-1)^{|F|})/2`, `A_odd(F)=(B_F-(-1)^{|F|})/2`, `B_F=\prod_{e\in F}(2^{m_e}-1)`; Cauchy-Schwarz on the two longitudinal slices gives `W_F^\pm^2<=n'^3 V_F^\pm`, and the cross-slice residual `2(-1)^{|F|}W_F^+W_F^-` sums to **nonpositive** because `\sum_{\emptyset\ne F\subseteq I}(-1)^{|F|}=-1` for every nonempty `I`. That single sign identity replaces the false `A`-seam orthogonality.
4. **Certified computation.** `verify.py` (pure Python 3 stdlib, exact `Fraction`, reads no files) -> `verify.log`: **3326 PASS / 0 FAIL**. It checks the parity algebra, exact equality of the full Gram and monomial formulas, Lemma PS group inequalities, exact single-edge/collinear/aligned-pair formulas, perpendicular/star/multiedge/random configurations, and `n'=2` probes.
5. **Red-team audit.** earlier report's claimed "sign-Gram `C=1` all-chaos `PROVED`" proof is **not valid as written** (it retains the refuted sign-Gram/`N(A,sigma)<=n'^3` mechanism and omits cross-`A` terms); its conclusion is nevertheless true by the independent proof here. earlier report's weighted-coherence formula likewise omits cross-`A` terms for overlapping cuts and its overlapping-path table should be recomputed. earlier report/117's `A`-seam orthogonality remains refuted (`+1/8` witness); earlier report `C=2` and earlier report `10/9` remain refuted. The sharp **weighted** coherence constant and actual Wilson remain `OPEN`.

---

## 1. Setup and borrowed exact inputs

We work in the model of earlier report / earlier report/156: coarse torus `Lambda_L`, fine torus side `2L`, cube side `n'=2n`, straight-path `b=2` block map. Each coarse path `e` has two iid standard normal half-link variables `phi_{e,0},phi_{e,1}`, coarse variable `c_e=(phi_{e,0}+phi_{e,1})/\sqrt2`; distinct coarse paths are independent. For a coarse Hermite monomial `He_alpha(c)=\prod_{e\in S}He_{m_e}(c_e)`, let `p_e:=2^{-m_e}`, `p_A:=\prod_{e\in A}p_e`, and `W_x=P P'_x He_alpha` (the cube leakage). Write `A_x=C(x)\cap S` for the set of paths cut by cube `x`, `sigma_e(x)\in\{\pm1\}` for their cut signs, and `w_x:=p_{A_x}` (the factor `alpha!` cancels in `R_coh`).

We use the exact monomial Fourier decomposition of earlier report §2 (`PROVED` there independently of sign-Gram):
\[
R_{\rm coh}(He_\alpha)=
\frac{\sum_{\emptyset\ne F\subseteq S}\sum_{\varepsilon\in\{0,1\}^F}A(F,\varepsilon)\,T(F,\varepsilon)^2}
     {\sum_{\emptyset\ne F\subseteq S}\sum_{\varepsilon\in\{0,1\}^F}A(F,\varepsilon)\,V(F)},
\tag{1.1}
\]
where
\[
A(F,\varepsilon)=\prod_{e\in F}a_{m_e}(\varepsilon_e),\qquad
a_m(1)=2^{m-1},\quad a_m(0)=2^{m-1}-1,
\]
\[
T(F,\varepsilon)=\sum_{x:\,F\subseteq A_x}w_x\prod_{e\in F}\sigma_e(x)^{\varepsilon_e},\qquad
V(F)=\sum_{x:\,F\subseteq A_x}w_x^2 .
\tag{1.2}
\]
Identity check: `\sum_{F,\varepsilon}A(F,\varepsilon)V(F)=\sum_x w_x(1-w_x)` and
`\sum_{F,\varepsilon}A(F,\varepsilon)T(F,\varepsilon)^2=\sum_{x,y}w_xw_y(K^{-1}\text{-Gram})`; both are exact (and re-verified in `verify.py` on every test configuration). Write
\[
B_F:=\prod_{e\in F}(2^{m_e}-1),\qquad
A_{\rm even}(F):=\sum_{\varepsilon:\ |\varepsilon|\text{ even}}A(F,\varepsilon)=\frac{B_F+(-1)^{|F|}}2,
\]
\[
A_{\rm odd}(F):=\frac{B_F-(-1)^{|F|}}2,\qquad A_{\rm even}+A_{\rm odd}=B_F,\qquad A_{\rm even}\ge0,\ A_{\rm odd}\ge0.
\tag{1.3}
\]
(The parity signs are proved by `\sum_\varepsilon(-1)^{|\varepsilon|}A(F,\varepsilon)=\prod_e(a_{m_e}(0)-a_{m_e}(1))=(-1)^{|F|}`; `a_m(0)-a_m(1)=-1`. Nonnegativity is immediate: `B_F\ge1` and `B_F-1\ge0`.)

### 1.1 Geometry facts (`PROVED`; earlier report §3 plus `n'=2` note)

For a coarse path `e` in direction `mu`, the cube anchors cutting `e` are the product of two longitudinal anchor values `L_e={2z_\mu+1,\,2z_\mu+1-n'}` with a transverse box `B_e` of `n'` anchors per transverse coordinate (`|B_e|=n'^3=C`, `C:=n'^3`). For a nonempty `F\subseteq S`, put `C_F=\{x:F\subseteq A_x\}`.

- **(M1) Nonparallel `F`.** If `F` contains edges in two different directions, `|C_F|<=4n'^2`; for even `n'>=4` this is `<=n'^3`. For `n'=2`: in each of the two longitudinal coordinates, `L_e` consists of two odd residues while the transverse box of a perpendicular edge is two consecutive residues (one even, one odd), so their intersection has size `<=1`; the remaining two coordinates have `<=n'` choices each, hence `|C_F|<=n'^2<=n'^3`.
- **(M2) Parallel, not all same longitudinal base.** The intersection of the two-point sets `L_e` over `e\in F` has size `<=1` (two distinct two-point sets sharing both values are equal). On that single slice every sign `sigma_e(x)` is fixed, so `T(F,\varepsilon)^2<=|C_F|V(F)<=n'^3V(F)` termwise.
- **(M3) Same longitudinal base.** For fixed direction `mu` and longitudinal coarse coordinate `z`, let `S_{(\mu,z)}=\{e\in S:\text{ edge }e\text{ has direction }\mu\text{ and }b_e(\mu)=z\}`. If `\emptyset\ne F\subseteq S_{(\mu,z)}`, all `e\in F` share `L_e=\{a,b\}` (`b=a-n'`) and on slice `x_\mu=a` (resp. `b`) all cut signs `sigma_e(x)` equal the same value `s` (resp. `-s`). Split `C_F=C_F^+\sqcup C_F^-` by `x_\mu=a` / `x_\mu=b`.

Thus the nonempty subsets `F\subseteq S` partitioned by (M1), (M2), or (M3) for a unique key `(\mu,z)` cover all monomial terms.

---

## 2. Lemma PS and its proof (`PROVED`)

**Lemma PS (parallel-slice).** Fix a key `(\mu,z)` and let `S_0=S_{(\mu,z)}`. For any configuration of the remaining edges in `S` (affecting weights `w_x` but not the two-point set of this group) and any multiplicities `m_e>=1`,
\[
\sum_{\emptyset\ne F\subseteq S_0}\sum_{\varepsilon\in\{0,1\}^F}A(F,\varepsilon)T(F,\varepsilon)^2
\ \le\ n'^3\sum_{\emptyset\ne F\subseteq S_0}B_F\Big(V_F^++V_F^-\Big),
\tag{2.1}
\]
where
\[
W_F^\pm:=\sum_{x\in C_F^\pm}p_{A_x},\qquad
V_F^\pm:=\sum_{x\in C_F^\pm}p_{A_x}^2,\qquad V(F)=V_F^++V_F^-.
\]

**Proof.** For `F\subseteq S_0`, the sign product in `T(F,\varepsilon)` is `s^{|\varepsilon|}` on slice `+` and `(-s)^{|\varepsilon|}` on slice `-`. Therefore
\[
T(F,\varepsilon)^2=
\begin{cases}
(W_F^++W_F^-)^2,&|\varepsilon|\text{ even},\\
(W_F^+-W_F^-)^2,&|\varepsilon|\text{ odd}.
\end{cases}
\]
Summing over `\varepsilon` with weights `A(F,\varepsilon)` and using (1.3),
\[
\sum_\varepsilon A(F,\varepsilon)T(F,\varepsilon)^2
=A_{\rm even}(F)(W_F^++W_F^-)^2+A_{\rm odd}(F)(W_F^+-W_F^-)^2
=B_F\big((W_F^+)^2+(W_F^-)^2\big)+2(-1)^{|F|}W_F^+W_F^- .
\tag{2.2}
\]
For each slice, `|C_F^\pm|<=|\cap_{e\in F}B_e|<=|B_e|=n'^3=:C` for any `e\in F` (the slice fixes one longitudinal coordinate and transverse anchors lie in a box of size `n'^3`), so Cauchy-Schwarz gives
\[
(W_F^\pm)^2\le |C_F^\pm|\,V_F^\pm\le C\,V_F^\pm .
\tag{2.3}
\]
It remains to control the cross-slice sum. Summing over `F\subseteq S_0,F\ne\emptyset`,
\[
\sum_{\emptyset\ne F\subseteq S_0}(-1)^{|F|}W_F^+W_F^-
=\sum_{x\in C^+}\sum_{y\in C^-}w_xw_y
\sum_{\substack{F\subseteq A_x\cap A_y\cap S_0\\F\ne\emptyset}}(-1)^{|F|}.
\]
Here `C^+= \bigcup_{\emptyset\ne F\subseteq S_0}C_F^+` (and similarly `C^-`); for `I:=A_x\cap A_y\cap S_0`, the elementary alternating identity gives
\[
\sum_{\emptyset\ne F\subseteq I}(-1)^{|F|}=
\begin{cases}-1,&I\ne\emptyset,\\ 0,&I=\emptyset,\end{cases}
\tag{2.4}
\]
so the whole cross sum equals
\[
-\sum_{\substack{x\in C^+,\ y\in C^-\\ A_x\cap A_y\cap S_0\ne\emptyset}} w_xw_y\ \le\ 0.
\tag{2.5}
\]
Insert (2.3) into (2.2), sum over `F\subseteq S_0`, and use (2.5):
\[
\sum_{\emptyset\ne F\subseteq S_0}\sum_\varepsilon A(F,\varepsilon)T(F,\varepsilon)^2
\le \sum_F B_F\,C(V_F^++V_F^-)+2\sum_F(-1)^{|F|}W_F^+W_F^-
\le C\sum_F B_F(V_F^++V_F^-).
\]
This is (2.1). QED.

*(No sign-Gram, no `A`-seam orthogonality, and no assumption that the two slices have equal weights: `w_x` on the two slices is arbitrary, e.g. when other-base or perpendicular edges cut one slice and not the other.)*

---

## 3. Proof of the theorem

Fix `n'` even `>=2`, torus `L>=n+1`, and `\alpha` with support `S`. Write the numerator of (1.1) as the sum over the partition of nonempty `F\subseteq S`. For each `F` in class (M1) or (M2), Cauchy-Schwarz `T(F,\varepsilon)^2<=|C_F|V(F)<=n'^3V(F)` holds for every `\varepsilon`, so
\[
\sum_\varepsilon A(F,\varepsilon)T(F,\varepsilon)^2\le n'^3\sum_\varepsilon A(F,\varepsilon)V(F)=n'^3B_FV(F).
\]
These `F` belong to disjoint classes (each `F` is in exactly one of M1/M2/M3 or is same-base for a unique key `(\mu,z)`). For each key `(\mu,z)`, Lemma PS bounds the sum over `F\subseteq S_{(\mu,z)}` by `n'^3\sum_FB_FV(F)`. Summing all classes gives
\[
\sum_{\emptyset\ne F\subseteq S}\sum_{\varepsilon}A(F,\varepsilon)T(F,\varepsilon)^2
\le n'^3\sum_{\emptyset\ne F\subseteq S}B_FV(F)
=n'^3\sum_{\emptyset\ne F\subseteq S}\sum_{\varepsilon}A(F,\varepsilon)V(F).
\]
Both sides are exactly the numerator and denominator of (1.1), so `R_coh(He_\alpha)<=n'^3`.

**Sharpness.** For a single edge, (1.1) gives `R_coh(He_m)/n'^3=(2^m-2)/(2^m-1)` (the `\varepsilon=0` term has weight `2^{m-1}-1`, the `\varepsilon=1` term weight `2^{m-1}` with `T=0`, denominator total `2^m-1`; separately re-verified by exact enumeration). For a collinear adjacent pair, only two isolated cut endpoints survive, giving `R_coh=n'^3` exactly for all `m_1,m_2` (re-verified for `n'=4,6`, multiplicities `1..3`). Thus `C_*^{\rm prodG}\ge1`; together with the bound, `C_*^{\rm prodG}=1`.

**General mean-zero coarse `g`.** Expand `g=\sum_{\alpha\ne0}c_\alpha He_\alpha(c)` in the Gaussian Hermite basis. Distinct `\alpha` sectors are orthogonal for both numerator and denominator (each leakage `W_x(He_\alpha)` lies in a distinct fine Wick multi-degree sector; earlier report §2 / earlier report). Hence
\[
R_{\rm coh}(g)=\frac{\sum_\alpha |c_\alpha|^2 N_\alpha}{\sum_\alpha |c_\alpha|^2 D_\alpha}\le n'^3
\]
for every finite expansion, and by `L^2` density/orthogonal decomposition for every mean-zero coarse `g` in the Gaussian `L^2` class. This proves Theorem 1.

---

## 4. Certified checks (`verify.py -> verify.log`: 3326 PASS / 0 FAIL)

`verify.py` is pure Python 3 stdlib (`fractions.Fraction`), deterministic, reads no files. Its checks:

1. **Parity/algebra (`A_identities`):** `A_even=(B_F+(-1)^{|F|})/2`, `A_odd=(B_F-(-1)^{|F|})/2` for all `1<=m_i<=6`, `|F|<=4` (and nonnegativity); alternating subset identity (2.4) for all nonempty `I\subseteq\{0,..,4\}`.
2. **Exact geometry and both `R_coh` formulas:** builds the exact fine-torus anchor table (`fine^4` anchors, inside test, skip `in`/all-`out` cubes), computes full Gram `N,D`, and independently the monomial Fourier `N_m,D_m`; checks `N=N_m, D=D_m` exactly.
3. **Exact laws:** single edge `n'=4,6,8`, `m=2..5`; collinear adjacent pair `n'=4,6`, `(m_1,m_2)=(1,1),(2,1),(2,2),(1,3)` with `R/n'^3=1`; aligned transverse pair `n'=4,6` against the exact closed formula (`1/11, 4/21`, etc.).
4. **Lemma PS group inequality:** for every tested configuration and every same-base key, checks exact `N_group<=n'^3 D_group` with `D_group=\sum_{F\subseteq S_0}B_FV(F)`.
5. **Multi-edge/star/mixed/random:** perpendicular pairs `(1,1),(2,2)`, 4-star, mixed perpendicular+parallel 3-edge, parallel mixed-base, `n'=6` perpendicular pair, and 5 random multi-edge configs on `n'=4`: all `R_coh<=n'^3`, monomial identities exact, PS inequalities exact.
6. **`n'=2` probes:** perpendicular `1/2`, aligned `0`, mixed 3-edge `367/926` (all `<=1`; `INFO` lines).

Log tail: `PASS=3326 FAIL=0`; reproducible with `python3 verify.py`.

---

## 5. Audit, erratum, and consumer bridge

- **earlier report/117 `A`-seam orthogonality (`COUNTEREXAMPLE`, confirmed).** `\langle W_{e,+},W_{ef,++}\rangle=+1/8\ne0`; the earlier report/360/432 "C=1 PROVED" adjudication was proof-gapped (earlier report/158/159/160/162/163/164/165/166/167/169/170 all correctly flag this). Our proof supersedes that step rather than repairing it.
- **earlier report residual PS (`PROVED` here).** earlier report's monomial decomposition (1.1)-(1.2), geometry reduction (M1)-(M2) and PS formulation are used with credit; Lemma PS is proved in §2 above. The exact `C=1` result also agrees with all exact scans in earlier report/160/162/164 (`max=1` only at collinear saturation).
- **earlier report audit (`PROOF SKETCH WITH GAPS` / erratum).** Its §0.1 "sign-Gram `C=1` certified all-chaos (`PROVED`)" relies on the refuted sign-Gram / `N(A,\sigma)<=n'^3` mechanism and is not a valid proof; its conclusion is true by Theorem 1. Its weighted-coherence formula `N=\alpha!\sum_A[\delta_A\sum_\sigma n_{A,\sigma}^2-\delta_A^2(\sum_\sigma n_{A,\sigma})^2]` also omits the cross-`A` terms `\alpha![Q_{A\cup B}\delta-Q_AQ_B]` whenever cut sets overlap, so the overlapping-path weighted table (aligned/star `C_wc`) should be recomputed before use; single-edge formulas coincide.
- **Sharpness constants unchanged:** `C=2` (earlier report) and `C=10/9` (earlier report) remain `COUNTEREXAMPLE`/refuted; `R_coh<=n'^3` (`C=1`) is now `PROVED` in the full product-Gaussian 4D straight-path class.
- **Consumer bridge (`PROVED-CONDITIONAL`).** Diagonal product-Gaussian coherence `R_coh<=n'^3` (now unconditional) gives, via the exact Schur sandwich and `L(g)=D_{\rm coh}/(n'^4A)` bounded, the transport `\Lambda_{\rm coh}<=1/n'` and, with the independent fibre margin `\alpha_D=O(1)`, `\kappa<= \alpha_D/n'` (earlier report/166/167 algebra; `K_2=\alpha_D/2`). It does **not** give the stronger weighted `\Lambda_{\rm coh}<=K/n'^2` (sharp product-Gaussian weighted supremum remains `OPEN`) and says nothing by itself about actual Wilson: actual 4D SU(2) Wilson all-`g`/all-order `R_coh<=C n'^3`, `(SO)/(CM)`, uniform `\alpha_D`, M2, mass gap remain `OPEN`.

## 6. Files

- `REPORT.md` (this file).
- `verify.py` - exact pure-stdlib verifier (3326 checks); `verify.log` - captured output (`PASS=3326 FAIL=0`).
- Exploratory scripts `explore*.py`, `search_abs.py`, `opt_abs.py`, `sym.py` (not needed for the theorem; scratch).

**End labels:** Theorem 1 (product-Gaussian 4D straight-path `C_*^{\rm prodG}=1`, all chaos) = `PROVED`; Lemma PS = `PROVED`; parity/geometry/monomial identities = `PROVED`; exact verifier = `PROVED` finite computation; earlier report sign-Gram proof and weighted formula = `PROOF SKETCH WITH GAPS` / erratum; report `A`-seam orthogonality = `COUNTEREXAMPLE`; actual 4D SU(2) Wilson coherence/Clay = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
