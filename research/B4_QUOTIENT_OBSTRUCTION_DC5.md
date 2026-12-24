# C19 Proof/Breach 3: Exact `B4` quotient obstruction at Taylor order 2 for the degree-5 (`d_C=5`) channel, `K_j` representation, and exact coincident subtraction

**Role:** Campaign C19, Proof/Breach 3 · **Date:** 2026-12-23
**Reproducibility:** `checks.py` (pure Python 3 stdlib, exact integers and `fractions.Fraction`; deterministic) → `checks.log`: **107 PASS / 0 FAIL**.
**Labels (strict):** `PROVED` = complete finite/exact proof or certified finite computation checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit abstract finite/kinematic model refuting an implication, never the actual Wilson measure unless stated; `OPEN`. Actual 4D SU(2) Wilson status is stated once at the end.

---

## 0. Verdict at a glance

1. **New exact `B4` module computation (`PROVED`).** Let
   \[
   V_4=\operatorname{Sym}^2(\Lambda^2\R^4)\quad(\dim 21),\qquad
   L_{20}=(\R^4\otimes\Lambda^2\R^4)/\Lambda^3\R^4\quad(\dim 20),
   \]
   \[
   V_5=L_{20}\otimes\Lambda^2\R^4\quad(\dim 120),\qquad
   D\mathcal F=\R^4\otimes V_4\subset V_5\quad(\dim 84),\qquad
   Q:=V_5/D\mathcal F\quad(\dim 36).
   \]
   Exact character summation over all 384 signed permutation matrices gives, for all `m=0..8` and all tested `r=0..8`,
   \[
   \begin{array}{c|rrrrrrrrr}
   m&0&1&2&3&4&5&6&7&8\\ \hline
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^m\R^4\otimes\R^4,V_4)&0&3&0&12&0&31&0&63&0\\
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^m\R^4\otimes\R^4,V_5)&3&0&26&0&89&0&212&0&415\\
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^m\R^4\otimes\R^4,D\mathcal F)&3&0&22&0&71&0&164&0&315\\
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^m\R^4\otimes\R^4,Q)&0&0&4&0&18&0&48&0&100
   \end{array}
   \]
   with closed forms for even `m=2r`:
   \[
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^{2r}\R^4\otimes\R^4,Q)=r(r+1)^2,
   \]
   \[
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^{2r}\R^4\otimes\R^4,V_5)=\frac{10r^3+30r^2+29r+9}{3},\quad
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^{2r}\R^4\otimes\R^4,D\mathcal F)=\frac{7r^3+24r^2+26r+9}{3},
   \]
   and all odd-`m` values vanish. The exact Molien series is
   \[
   \sum_{m\ge0}\dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^m\R^4\otimes\R^4,Q)\,t^m
   =\frac{4t^2+2t^4}{(1-t^2)^4}.
   \]
   Thus Smith's checked order-zero total-derivative lemma (`Hom_{B_4}(\R^4,Q)=0`) is confirmed, but **at Taylor order `m=2` the quotient is nonzero: `Hom_{B_4}(\operatorname{Sym}^2\R^4\otimes\R^4,Q)=4`**.

2. **New proof-gap / obstruction in the `K_j` frame-transport representation (`PROVED` finite module obstruction; abstract `COUNTEREXAMPLE` to the reduction).** In `s07:prop:FT` (Smith `sec07.tex:2143-2175`), `K_j=\bar P(T_jI_j)` has degree-5 part in `V_5`, and the text expands `\chi^{(\nu)}` to Taylor degree 2, writes
   `K_j=\sum_{m=0}^2 L^{m(j+1-N)}s_{j+1}^4\sum_y(\tilde\tau^{(m)}_j(\nabla^m\chi)\cdot W)+R^{\rm Tay}_j`,
   with `\tilde\tau^{(m)}_j:\operatorname{Sym}^m\R^4\otimes\R^4\to\mathcal F=V_4` and `R^{\rm Tay}_j` the third-order Taylor remainder (`m\ge3`, scaling `L^{3(j+1-N)}`). The text verifies only that the **order-zero** (`m=0`) degree-5 coefficient `\R^4\to V_5` lands in `D\mathcal F` (`Hom(\R^4,V_5)=Hom(\R^4,D\mathcal F)=3`, `Hom(\R^4,Q)=0`). At `m=1` and all odd `m`, parity kills `Q`; **at `m=2`, `\operatorname{Hom}_{B_4}(\operatorname{Sym}^2\R^4\otimes\R^4,Q)=4` is nonzero**, while `\operatorname{Hom}_{B_4}(\operatorname{Sym}^2\R^4\otimes\R^4,V_4)=0` (central inversion: source sign `(-1)^{2+1}=-1`, `V_4` sign `+1`). Hence there exist four independent `B_4`-equivariant, degree-5, Taylor-order-2 coefficients taking values in the non-total-derivative quotient `Q`; they are
   - allowed by central-inversion parity (source sign `-1`, `Q` sign `(-1)^5=-1`),
   - not in the derivative image `D\mathcal F` and hence not removable by integration by parts onto `\nabla\chi`,
   - not in the frame-space image `\mathcal F` at `m=2` (`Hom` to `V_4` is zero), and
   - not in `R^{\rm Tay}_j` (order 2 versus order `\ge3`; scaling `L^{2(j+1-N)}` is strictly larger than the claimed `L^{3(j+1-N)}` remainder).
   Therefore the completed equation `s07` line 2167 is not a consequence of `B_4`-equivariance and `P_{\le5}` alone: it needs either (a) an additional quotient term
   \[
   \sum_{y} s_{j+1}^4\,\sigma^{(2)}_{Q,j}\bigl(\nabla^2\chi^{(\nu)}(s_{j+1}y);V_{j+1}(y)\bigr),\qquad
   \sigma^{(2)}_{Q,j}\in\operatorname{Hom}_{B_4}(\operatorname{Sym}^2\R^4\otimes\R^4,Q)\otimes(\text{degree-5 words}),
   \]
   with its own covariance estimate, or (b) an explicit vanishing hypothesis on the four-dimensional `Q`-component at order 2 (not supplied by `B_4` symmetry or parity). As an abstract finite model, a degree-5 `B_4`-equivariant coefficient `\phi\in\operatorname{Hom}(\operatorname{Sym}^2\otimes\R^4,Q)`, `\phi\ne0`, yields a `K_j` term satisfying every symmetry/degree/Taylor hypothesis but not representable by the displayed frame maps plus `R^{\rm Tay}_j`. This is a new gap in the published `(FT1)` verification, independent of the open analytic inputs; it does not assert that the actual Wilson `K_j` has nonzero `Q`-component - that remains `OPEN`.

3. **Consequence for exact coincident subtraction of `d_C\le5` (`PROVED` finite module obstruction; OPE input `OPEN`).** Smith's low space `\mathsf V_5` is 120-dimensional, and the total-derivative image `D\mathcal F` is only 84-dimensional; the 36-dimensional quotient `Q` consists of genuine non-total-derivative degree-5 invariants. The exact computation above shows that even within the `B_4`-equivariant second-Taylor sector used by `s07:prop:FT`, four independent `Q`-channels occur. Therefore **exact coincident subtraction of the entire `d_C=5` channel cannot be reduced to subtracting `D\mathcal F`/low-telescope total derivatives alone**: `(H-OPE-ext)(iii)` must specify identification/subtraction of the quotient sector `Q` (at minimum the 4-dimensional `m=2` equivariant sector) with low-telescope terms, or assume its vanishing. This is load-bearing for the power margin: leaving a nonzero `d_C=5` `Q`-channel unsubtracted gives channel power `\sigma=7-min(5,w)=2` (critical, no `\sigma<2` margin) for every `w\ge5`; subtracting only `D\mathcal F` does not remove it. If full `{0,4,5}` (including `Q`) is subtracted exactly, the existing exact channel theorem gives `\sigma=1<2` for `w\ge7` and `\sigma=1` with critical log for a hypothetical `w=6`.

4. **Consumer bridge / corrected dependency chain (`PROVED-CONDITIONAL`; actual leaves `OPEN`).**
   ```
   (H-I1-ext) [OPEN] + (H-OPE-ext)'(i,ii,iii') [OPEN: R_nu-frame OPE + exact {0,4,5} subtraction incl. Q-sector at m>=2]
        + corrected s07:prop:FT decomposition (add sigma^{(2)}_Q term or assume Q-component vanishes on K_j)
        => sigma=1<2 channel count [exact algebra]
        => (IB_eta) for eta in (0,1) [choose eta<1] => (FT1),(FT) [s07:prop:FT]
        => thm:ward / stress tensor (scalar-sector probes only) => F3 [s08:F3] (no E needed)
        + E = Hypothesis 10.16 [OPEN] => scalar E1 (s08:thm:euclidean(ii), annulus/spin-form)
        + E0',E2,E3 => scalar-D0 Wightman reconstruction (s10:reconstruction-thm on H0)
   ```
   The quotient obstruction adds an explicit missing finite-dimensional term to the `s07:prop:FT` proof and an explicit `Q`-sector requirement to exact `d_C=5` subtraction; it does not change the channel exponent formula `\sigma=max(7-w,7-d_C+\kappa)`, the minimal subtraction set `{0,4,5}`, the `\kappa<1` threshold, or the logical position of `E`, `(I1)`, `(I2)`, `F3`, scalar `E1`, Wightman reconstruction, and the mass gap as open leaves.

---

## 1. Setup, source anchors, and exact module definitions

Smith `sec07.tex` (`QUOTE`, line locators checked in `checks.py`):
- `s07:prop:FT` lines 2143-2175: `K_j=\bar P(T_jI_j)` lies in the range of the `B_4`-averaged projection `\bar P` onto weighted degree `\le5`; gauge-invariant jets of degree `\le5` have degrees `1,2,3` vanishing, degree-4 part in the 21-dimensional frame space `\mathcal F`, degree-5 part in `\mathsf V_5` (`\dim=120`), while `D\mathcal F=\{\partial_\lambda\langle F_A,F_B\rangle\}` has dimension 84.
- Lines 2155-2160 verify: the degree-5 coefficient at the **order-zero Taylor term** of `\chi^{(\nu)}` is a `B_4`-equivariant map `\R^4\to\mathsf V_5`, and every such map lands in `D\mathcal F` because `\dim Hom_{B_4}(\R^4,\mathsf V_5)=\dim Hom_{B_4}(\R^4,D\mathcal F)=3` (finite character computation over the 384 elements of `B_4`).
- Lines 2161-2175: expand `\chi^{(\nu)}` in its Taylor polynomial of **degree 2**, sum degree-5 divergence terms by parts onto `\nabla\chi^{(\nu)}`, obtain
  \[
  K_j(V_{j+1})=\sum_{m=0}^2 L^{m(j+1-N)}s_{j+1}^4\sum_{y\in\Lambda_{j+1}}
  \bigl(\tilde\tau^{(m)}_j(\nabla^m\chi^{(\nu)}(s_{j+1}y))\cdot W(V_{j+1})(y)\bigr)+R^{\rm Tay}_j(V_{j+1}),
  \]
  with `\tilde\tau^{(m)}_j:\operatorname{Sym}^m(\R^4)\otimes\R^4\to\mathcal F` `B_4`-equivariant and `R^{\rm Tay}_j` the third-order Taylor remainder `\|\cdot\|\le C\|\chi\|_{C^3}L^{3(j+1-N)}\|K_j\|_{j+1}/\|\chi\|_\infty`.
- `s05:lem:low` (`sec05.tex:72-80`) gives `\mathsf V_0=\R`, `\mathsf V_1=\mathsf V_2=\mathsf V_3=0`, `\mathsf V_4\cong\operatorname{Sym}^2(\R^6)` (`\dim21`); `sec07.tex:2152-2154` gives `\dim\mathsf V_5=120`, `\dim D\mathcal F=84`. Here `\mathsf V_4=V_4=\operatorname{Sym}^2(\Lambda^2\R^4)` as a `B_4`-module; `\mathsf V_5\cong L_{20}\otimes\Lambda^2\R^4` (verified dimension and character tables in prior reports and independently here); `D\mathcal F\cong\R^4\otimes V_4` is embedded in `V_5` by `\partial_\lambda` of a curvature quadratic.

`B_4` is the 384-element group of signed `4\times4` permutation matrices. For a `B_4`-module `M`, `\chi_M(g)=\operatorname{tr}_M(g)`, and
\[
\dim\operatorname{Hom}_{B_4}(M,N)=\frac1{384}\sum_{g\in B_4}\chi_M(g)\chi_N(g).
\]
All eigenvalues of signed permutation matrices are fourth roots of unity up to sign; `\chi_{\operatorname{Sym}^m\R^4}(g)=h_m(g)` is computed exactly by the Newton recurrence `m h_m=\sum_{k=1}^m p_k h_{m-k}`, `p_k=\operatorname{tr}(g^k)`; `\chi_{\Lambda^2}=((p_1)^2-p_2)/2`, `\chi_{\Lambda^3}=((p_1)^3-3p_1p_2+2p_3)/6`, `\chi_{\operatorname{Sym}^2(\Lambda^2)}(g)=(\chi_{\Lambda^2}(g)^2+\chi_{\Lambda^2}(g^2))/2`. For the quotient `Q`, `\chi_Q=\chi_{V_5}-\chi_{D\mathcal F}` exactly (the quotient character difference is an actual virtual character, dimension 36, since `D\mathcal F\subset V_5`).

---

## 2. Exact character and Molien theorem (`PROVED`)

**Theorem 1 (Exact `B_4` `Hom` table).** With the modules above:
1. `\dim V_4=21`, `\dim V_5=120`, `\dim D\mathcal F=84`, `\dim Q=36`; `\dim V_4^{B_4}=1`, `\dim V_5^{B_4}=0`, `\dim Q^{B_4}=0`; central inversion `-I` acts as `+21` on `V_4`, `-120` on `V_5`, `-84` on `D\mathcal F`, `-36` on `Q`, and as `-4` on `\R^4`.
2. The table of `\dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^m\R^4\otimes\R^4,M)` for `m=0..8` and `M=V_4,V_5,D\mathcal F,Q` is exactly the four rows in §0.
3. For even `m=2r` (`r\ge0`), the three closed forms displayed in §0 hold; for odd `m`, all four multiplicities are zero except the `V_4` row (`m=1,3,5,7`: `3,12,31,63`). Equivalently,
   \[
   \sum_{m\ge0}\dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^m\R^4\otimes\R^4,Q)t^m
   =\frac{4t^2+2t^4}{(1-t^2)^4}.
   \]
4. In particular Smith's order-zero result is confirmed: `\operatorname{Hom}_{B_4}(\R^4,Q)=0`; but
   \[
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^2\R^4\otimes\R^4,Q)=4,
   \qquad
   \dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^2\R^4\otimes\R^4,V_4)=0.
   \]

**Proof (exact finite character calculation; certificate in `checks.py`).** `checks.py` enumerates all 384 signed permutation matrices as signed cycles (20 conjugacy classes, sizes sum to 384), computes every character and every Newton `h_m` in exact integer arithmetic, and verifies all averages are integers. It obtains the exact table and verifies the Molien identity as an exact rational-function identity: for each `g`, with `D_g(t)=\prod_{i=1}^4(1-\lambda_i(g)t)=\sum_{k=0}^4(-1)^ke_k(g)t^k` (elementary symmetric functions from `p_1,\ldots,p_4`),
\[
\sum_{m\ge0}\dim\operatorname{Hom}_{B_4}(\operatorname{Sym}^m\R^4\otimes\R^4,Q)t^m
=\frac1{384}\sum_{g\in B_4}\frac{\chi_{\R^4}(g)\chi_Q(g)}{D_g(t)}.
\]
Summing the 20 exact class contributions as `Fraction` polynomial rational functions yields equality with `(4t^2+2t^4)/(1-t^2)^4`. The exact identities are also checked coefficientwise for `m=0..12` and the closed forms for `r=0..8`; the parity vanishing for odd `m` follows directly from central inversion `\iota=-1` acting by `(-1)^{m+1}` on `\operatorname{Sym}^m\R^4\otimes\R^4` and by `(-1)^5=-1` on `Q`/`V_5`/`D\mathcal F`, while `V_4` is even (`+1`), hence the `V_4` row is supported on odd `m` and the `Q,V_5,D\mathcal F` rows on even `m`. `\square`

**Remark (dimension checks and independent corroboration).** `V_5` and `D\mathcal F` dimensions 120/84 and the `m=0` map `\R^4\to V_5` landing in `D\mathcal F` reproduce Smith lines 2152-2160; prior reports independently checked `\dim V_5=120`, `\dim D\mathcal F=84`; no prior report computed the quotient multiplicities for `m=2,4,\ldots`; the new `4` at `m=2` is the obstruction.

---

## 3. The order-2 quotient obstruction to the `K_j` frame representation (`PROVED` finite obstruction / abstract `COUNTEREXAMPLE`)

### 3.1 What Smith's `s07:prop:FT` representation covers, and what it misses

At `K_j=\bar P(T_jI_j)`, weight-5 terms have three possible sources in the Taylor expansion of `\chi^{(\nu)}`:
- `m=0` (order-zero Taylor): `R^4\to V_5` maps; every such map lands in `D\mathcal F` (`Hom(R4,Q)=0`), so the degree-5 term is a total derivative and is summed by parts onto `\nabla\chi`, producing an `m=1` frame map `Sym^1\R^4\otimes\R^4\to V_4` (`Hom=3`).
- `m=1`: `Hom_{B_4}(Sym^1\R^4\otimes\R^4,V_5)=0` by central inversion (source sign `+1`, `V_5` sign `-1`), so no degree-5 maps; `V_4` maps are `3`-dimensional (the `\tilde\tau^{(1)}_j` frame term).
- `m=2`: `Hom_{B_4}(Sym^2\R^4\otimes\R^4,V_4)=0` by central inversion, so the displayed `\tilde\tau^{(2)}_j` frame-mapped term is identically zero for a `B_4`-equivariant `K_j`. But `Hom_{B_4}(Sym^2\R^4\otimes\R^4,V_5)=26`, of which `22` dimensions lie in `D\mathcal F` and **`4` dimensions lie in the quotient `Q=V_5/D\mathcal F`**. The 'quadratic-divergence' degree-5 terms at `m=2` have a four-dimensional parity-allowed non-total-derivative component. It is not captured by `D\mathcal F` (by definition of the cokernel), not captured by `m=2` frame maps (multiplicity zero), and not captured by `R^{\rm Tay}_j` (which starts at Taylor order 3 and carries the strictly smaller factor `L^{3(j+1-N)}` versus `L^{2(j+1-N)}` for `j+1<N`).

Consequently the equation at `sec07.tex:2167-2169` requires an additional term `\sigma^{(2)}_{Q,j}:Sym^2\R^4\otimes\R^4\to Q` (or a hypothesis that the specific `K_j` has zero `Q`-component at `m=2`). This is an algebraic gap in the proof of `s07:prop:FT`, independent of the analytic `(H-I1-ext)`/`(H-OPE-ext)`/`(I1)` assumptions; it does not assert the physical `K_j` component is nonzero, only that `B_4`-equivariance and `P_{\le5}` do not force it to vanish. A concrete abstract witness is any nonzero `\phi\in Hom_{B_4}(Sym^2\R^4\otimes\R^4,Q)` and the local term `s_{j+1}^4\sum_y \phi(\nabla^2\chi(s_{j+1}y);V_{j+1}(y))`; it satisfies every stated symmetry and degree-5 bound but cannot be written in the frame-map-plus-`R^{\rm Tay}` form.

### 3.2 Exact coincident subtraction of `d_C=5` must include the quotient sector

Smith's low space `V_5` is 120-dimensional; the derivative subspace `D\mathcal F` is 84-dimensional. The quotient `Q` (36-dimensional, with 4 independent `B_4`-equivariant maps at Taylor order `m=2`) consists of degree-5 gauge-invariant jet polynomials that are **not** total derivatives. Exact coincident subtraction of the entire `d_C\le5` channel therefore cannot be obtained solely by:
- the order-zero total-derivative argument `\R^4\to D\mathcal F`,
- integration by parts onto `\nabla\chi`, or
- parity `w\ge7` (which removes only a critical `d_C=6` log, not the `d_C=5` power source).

At least four `Q`-sector structures are parity-allowed at second Taylor order, and the general even-order multiplicities `r(r+1)^2` grow without bound, so no finite-order vanishing follows from `B_4` symmetry at higher derivative orders either. The corrected exact-subtraction hypothesis `(H-OPE-ext)(iii')` must include:
1. subtraction/identification of all `V_5` channels `d_C=5`, including a specified `Q`-sector subtraction map at each Taylor order (`m=0` automatic in `D\mathcal F`; `m=1` parity zero; `m=2` four-dimensional `Q` contribution; higher `m` as required by the finite derivative order of the chosen `C^3` test/smearing), and
2. the previously flagged `d_C=0` connectedness rule and resonant `d_C=5` distributional extension convention (a prior report).

If full `{0,4,5}` subtraction including `Q` is supplied, the exact channel count yields `\sigma(w,5;\kappa)=\max(7-w,2+\kappa)` removed and worst remaining `d_C=6` gives `\sigma=\max(7-w,1+\kappa)`: at `w=7,\kappa=0`, `\sigma=1<2`. If a `Q`-component at `d_C=5` is left unsubtracted, the worst remaining channel `d_C=5` gives `\sigma(w,5;\kappa)=\max(7-w,2+\kappa)\ge2` for every `w\ge5` and every `\kappa\ge0`, so the required `\sigma<2` power margin fails. The load-bearing subtraction set is exactly `{0,4,5}` and acts on the full 142-dimensional low channel space (`1+21+120`), including the 36-dimensional `Q` quotient; the rank-4 order-2 `Q` sector is a new explicit obstacle to any claim that `D\mathcal F` alone suffices.

---

## 4. Adversarial checks and edge cases

| Check | Result | Status |
|---|---|---|
| `Hom(R4,V5)=Hom(R4,DF)=3`, `Hom(R4,Q)=0` (Smith m=0 total-derivative lemma) | confirmed exactly | `PROVED` |
| Central inversion at `m=2`: source `Sym^2⊗R4` sign `(-1)^3=-1`; `Q` sign `-36`; `V4` sign `+21` | `Hom` to `V4=0`, to `Q=4`; parity does **not** kill `Q` at `m=2` | `PROVED` |
| Could `m=2` quotient be absorbed by `R^{\rm Tay}`? | `R^{\rm Tay}` is `O(L^{3(j+1-N)})` (Taylor order `\ge3`); quotient term is order 2 with factor `L^{2(j+1-N)}`, strictly larger by `L^{N-j-1}` | `PROVED` obstruction |
| Could integration by parts remove `Q`? | `D\mathcal F=\partial(V_4)` is the exact derivative image; `Q=V_5/D\mathcal F` is the cokernel; a term in nonzero `Q` is by definition not a local total derivative. Moving two discrete derivatives off `\chi` on the lattice produces degree-7 high words, not a degree-5 frame representation | `PROVED` finite module statement |
| Does a `B_4`-equivariant, degree-5, Taylor-order-2 `K_j` term with nonzero `Q` exist? | yes: `Hom_{B_4}(Sym^2⊗R4,Q)` is 4-dimensional; choosing any nonzero class gives an explicit abstract local term satisfying all stated symmetry/degree bounds but not the frame-map decomposition | `PROVED` abstract `COUNTEREXAMPLE` (not actual Wilson `K_j`) |
| Does this alter the `\sigma` formula or minimal subtraction? | no: with full `{0,4,5}` including `Q` subtracted, `\sigma=max(7-w,1+\kappa)`; leaving any `d_C=5` piece unsubtracted gives `\sigma=2` (no margin); `w=6` remains `\sigma=1` with log; `\kappa<1` unchanged | `PROVED` algebra |
| Does `Q` have trivial `B_4` invariants? | no (`\dim Q^{B_4}=0`); the quotient term must contract with the derivative tensor `Sym^2\R^4` and frame component `\R^4`; it is not a standalone scalar mass term | `PROVED` finite |
| Higher `m` vanishing? | even `m=2r` multiplicity `r(r+1)^2` (`m=4`: 18, `m=6`: 48, `m=8`: 100); no finite-order parity kill | `PROVED` finite |
| Actual Wilson `K_j` or actual `R_\nu`-frame OPE | not computed/decided; occurrence of `Q` at `m=2` in Wilson remains `OPEN`; if present it must be subtracted as above | `OPEN` |

---

## 5. Consumer bridge: updated `(FT1)`/OPE/Ward/reconstruction chain

Let `(H-I1-ext)` be Smith's extended history-weighted pointwise insertion norm for the dictionary containing `W_7=a^{-7}R_\nu` and frame fields (`OPEN`), and let `(H-OPE-ext)'` be the corrected residual `R_\nu`-versus-frame OPE:
- `(i)` remainder bound in the increment norm (strengthened at least to `r^{-5}` or direct `\sigma<2`, per a prior report);
- `(ii)` coefficient singularity `|C^C_{W_7,B}(r)|\le C r^{d_C-11}(1+|\log\mu r|)^P`;
- `(iii')` exact coincident subtraction/identification of all `d_C<=5` channels, including the full 120-dimensional `V_5` space, the 36-dimensional quotient `Q` at Taylor orders `m>=2` (explicitly the 4-dimensional `m=2` equivariant sector), the `d_C=0` connectedness rule, and the resonant `d_C=5` finite-part/contact convention.

The conditional chain is:
```
(H-I1-ext) + (H-OPE-ext)'(i,ii,iii')                           [OPEN]
   => channel sums sigma=1<2                                    [PROVED algebra]
   => (IB_eta) for every eta in (0,1)                           [choose eta<1]
   => (FT1),(FT) via s07:prop:FT with corrected K_j decomposition
      (add sigma^{(2)}_{Q,j} term or assume K_j Q-component=0)   [PROVED-CONDITIONAL]
   => thm:ward stress tensor/Ward identity on scalar-sector probes [PROVED-CONDITIONAL]
   => F3 (s08:F3)                                              [no E needed]
   + E = Hyp. 10.16 (F4 scalar gap)                            [OPEN]
   => scalar E1 on S_{n,neq} (s08:thm:euclidean(ii), annulus/spin-form)
   + E0',E2,E3 => scalar-D0 Wightman reconstruction on H0 (s10:reconstruction-thm)
```
What is new for consumers: (1) the proof of `s07:prop:FT` must include a quotient term `\sigma^{(2)}_{Q,j}` or a vanishing hypothesis, because `B_4` symmetry alone leaves 4 order-2 `Q` channels; (2) `(H-OPE-ext)(iii')` must subtract the full `d_C=5` channel including `Q` (not just `D\mathcal F`/total derivatives); (3) all downstream deductions (`\sigma=1<2`, `\kappa<1`, `(IB_\eta)` for `\eta<1-\kappa`, `(FT1)` feeding `thm:ward`, `F3` without `E`, scalar `E1` needing `E`, scalar Wightman on `H_0`) remain as previously established conditional algebra. Frame/nonscalar `E1`, sharp-time fields, spatial-coincidence contacts, `(I1)`, `(I2)`, `E`, and the mass gap are unchanged `OPEN`.

---

## 6. Exact checks and reproducibility

Command (from repo root):
```sh
python3 checks.py > checks.log 2>&1
```
Result: **TOTAL PASS 107 FAIL 0** (`checks.log`). Contents:
- enumerate 384 signed permutation matrices as 20 signed-cycle classes; exact character computation of `R4`, `\Lambda^2`, `\Lambda^3`, `L_{20}`, `V_4`, `V_5`, `D F`, `Q`;
- verify dimensions `21,120,84,36`; `V_4^{B_4}=1`, trivial multiplicities `V_5,Q` zero; central inversion signs;
- verify full `Hom` table for `m=0..8` for `V_4,V_5,DF,Q`; closed forms for `r=0..8`; odd-`m` parity zeros;
- verify Smith `m=0` priority (`Hom(R4,V5)=Hom(R4,DF)=3`, `Hom(R4,Q)=0`) and new order-2 obstruction (`Hom(Sym^2 R4⊗R4,Q)=4`, `Hom(...,V4)=0`, split `26=22+4`);
- exact rational-function Molien identity `(4t^2+2t^4)/(1-t^2)^4` from 20 class contributions; coefficient checks `m=0..12`;
- Smith `sec07.tex` source-locator checks (5 quotes + SHA-256 readable); witness dimension arithmetic.
No floating-point or external-library steps are used. No files outside `the working archive` were modified.

---

## 7. Labels and status

| Item | Label |
|---|---|
| Exact `B_4` dimensions/characters/Hom table/Molien identity; dims 21/120/84/36; `Hom(R4,Q)=0`; `Hom(Sym^2⊗R4,Q)=4`; `Hom(Sym^2⊗R4,V4)=0`; closed forms `r(r+1)^2` etc. | `PROVED` (exact finite computation, certificate `checks.py`) |
| `s07:prop:FT` Taylor-degree-2 frame representation misses an order-2 degree-5 quotient sector; requires extra `\sigma^{(2)}_{Q,j}` or vanishing hypothesis | `PROVED` finite module obstruction; gap audit (`COUNTEREXAMPLE` in abstract finite model, not actual Wilson) |
| Exact coincident subtraction of `d_C=5` cannot be reduced to total derivatives `D\mathcal F` alone; must include the 36-dim quotient `Q` (4-dim equivariant m=2 sector); full `{0,4,5}` subtraction is load-bearing | `PROVED` finite module/kinematic obstruction; actual OPE subtraction `OPEN` |
| `\sigma(w,d_C;\kappa)=\max(7-w,7-d_C+\kappa)`; minimal `{0,4,5}`; `\kappa<1`; `(IB_\eta)` window; Ward/F3/scalar E1/Wightman conditional chain | `PROVED-CONDITIONAL` (unchanged; premises named) |
| Actual 4D SU(2) Wilson `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)'`, `(I2)`, `E`, scalar `E1`, Wightman reconstruction, mass gap, Clay problem | `OPEN` |
| Abstract order-2 `Q`-term violating frame-map representability | `COUNTEREXAMPLE` (finite `B_4`-module model; not actual Wilson) |

---

## 8. Credits and source anchors

Primary source locators verified read-only in `sec05.tex`, `sec07.tex`: `s05:lem:low`, `s05:def:dictionary`, `s07:prop:FT`, `s07:lem:parity-ward`, `s07:rem:IB`; prior internal exact algebra and caveats credited to prior reports (channel power, exact subtraction, resonance/remainder audits, `B_4` character computations). External work is context only (prior reports surveys: Clay OPEN; the external public October package existence-only, no unique limit/mass gap; Shoal issues #8/#11 verification only; Alpöge-Sussman cite-only no licence; Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), rStation/arhancanli/Yi Yu etc. lower-dimensional/strong-coupling/unrefereed) and does not discharge any Smith `(I1)/(I2)/E` or OPE premise; no external unlicensed material is copied. Credit for the exact quotient calculation and proof-gap identification: this slot `the working archive`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
