# report - E3 Exploit-Computation: Opening 22 (Seam/offset weighted Gram and boundary layers)

**Slot:** report (E3 Exploit-Computation) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson weighted `O(n'^3)` cross-seam Gram bound / `(BL)` remains `OPEN`.** Nothing here proves or refutes Wilson `(BL)` or `(X_avg)` at `β_W>0`. All new unconditional results are exact finite-torus geometry/overlap arithmetic, exact Gaussian-model statements, and quantifier corrections. No breakthrough claim is made.

2. **Dual-convention correction and exact 16-offset enumeration - `PROVED`.** The v7 convention (`BL_COVARIANCE` §3.1; an earlier working report §2.1) is **base-in-cube**: `V'_x={fine links with base in x+[0,n'-1]^4}`, not the closed-link convention (`both endpoints`) used by `SEAM_TERMS` and by report/156/157/162. In v7 base-in-cube, for offset `w∈{0,1}^4`, `k=|w|`, `n'=2n`:
   \[
   |C_w(x)|=2k n^3=\frac{k(n')^3}{4},\quad |I_w(x)|=4n^4-k n^3,\quad |T_w(x)|=4n^4+k n^3 .
   \tag{0.1}
   \]
   Per fixed coarse path `e` in direction `μ`:
   \[
   (T,C,I)=
   \begin{cases}
   (n^4,\,0,\,n^4),& w_\mu=0,\\
   ((n+1)n^3,\,2n^3,\,(n-1)n^3),& w_\mu=1.
   \end{cases}
   \tag{0.2}
   \]
   Cut anchors occur only in offsets with `w_μ=1`; both longitudinal cut faces (`x_μ=2p_μ-n'+1` and `2p_μ+1`) are odd. **Consequences:** the pointwise seam fraction `|C|/|T|=2/n'` and uniform per-cube counts `4n^3,4n^4` of `SEAM_TERMS` are **closed-link only**; in v7 they hold only in the leading average (`\bar{|C|}=4n^3=n'^3/2`, `\bar{|T|}=4n^4+2n^3`, ratio `2/(2n+1)=2/(n'+1)`), while the offset `w=0` has **zero cut paths** yet can have `D_x\neq0` through boundary fibre coupling. The closed-link formulas are re-derived for comparison (`|C|=4n^3`, `|I|=4n^3(n-1)`, `|T|=4n^4` every offset; fixed path `(n^4,n^3,n^3(n-1))`).

3. **Exact 16×16 overlap row-sum tables (new) - `PROVED` exact arithmetic (all 256 pairs checked for n'=4,6).** For cut-path sets `C_w(y)` and coarse shifts `z=y'-y` (legal `L≥n'`), `R_{w,w'}:=#\{z:C_w(0)\cap C_{w'}(z)\ne\emptyset\}`:
   - **v7 base-in-cube:** let `m=2n-1=n'-1`, `s=|\operatorname{supp}(w)\cap\operatorname{supp}(w')|`.
     \[
     R_{w,w'}=0\ (s=0),\qquad
     R_{w,w'}=m^4-m^{4-s}(m-1)^s+2s\,m^3\quad(s\ge1) \tag{0.3}
     \]
     with `R_1=3m^3`, `R_2=6m^3-m^2`, `R_3=9m^3-3m^2+m`, `R_4=12m^3-6m^2+4m-1`. Fixed-cube row sum for offset weight `k`:
     \[
     \mathrm{Row}^{C}_{\rm bic}(k)=2^{4-k}\sum_{s=1}^k {k\choose s}R_s
     =0,\ 24m^3,\ 48m^3-4m^2,\ 72m^3-12m^2+2m,\ 96m^3-24m^2+8m-1
     \tag{0.4}
     \]
     for `k=0,..,4`: leading `24k\,(n')^3`; max `96(n')^3` at `w=1111`; average over 16 offsets `48(n')^3`. Mixed-support pairs can have `R_{w,w'}=0` exactly (no decay needed).
   - **closed-link:** with `k=|w\oplus w'|`,
     \[
     R_k=m^4-m^k(m-1)^{4-k}+k\,m^3,\qquad m=n'-1, \tag{0.5}
     \]
     so `R_0=(n'-1)^4-(n'-2)^4` (matches report `R_w`), `R_4=4m^3`. Fixed-cube row sum
     \[
     \mathrm{Row}^{C}_{\rm cl}=\sum_{k=0}^4{4\choose k}R_k
     =16m^4-(2m-1)^4+32m^3=64m^3-24m^2+8m-1=\Theta((n')^3). \tag{0.6}
     \]
   **Reconciliation/errata:** (i) report's `W(n')=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+\dots` is the number of **distinct fine shift vectors** in the union over all offsets/signs, **not** the fixed-cube Schur row sum (`16R_0` diagonal, or `Row_cl≈64n'^3` full, or `Row_bic≈64..96n'^3`). It overcounts the row sum by a factor `3/2` asymptotically. (ii) report's `16R_0≈64n'^3` is the closed-link diagonal-block bound and is valid by triangle inequality; direct full row sum `Row_cl` and base-in-cube `Row_bic(k)` are larger by subleading/leading terms respectively. (iii) No contradiction among them; all are `O(n'^3)` only under the corresponding cut-path orthogonality hypotheses.

4. **Boundary-layer `B(x)` overlap is `Theta((n')^4)`, not `O((n')^3)` - `PROVED` exact formula for n'=4 all 256 pairs and n'=6 S4-complete 80 pairs (general-n leading `16(n')^4` also follows from the face-mixing count).** Let `B(x)` be the depth-0 boundary layer of `T(x)` (cut paths plus one-interior-layer paths; `|B_w|=4n^4+k n^3-(n-1)^3(4n-8+k)=20n^3+O(n^2)`). Exact enumeration gives for all checked 16×16 pairs (n'=4,6):
   \[
   R^B_{w,w'}=(m+k+k')m^3-\mathbf 1_{\{w'=1-w\}}(n-2)^4,\qquad m=2n-1,\ k=|w|,\ k'=|w'|, \tag{0.7}
   \]
   \[
   \mathrm{Row}^{B}_{\rm bic}(k)=16m^3(m+k+2)-(n-2)^4=16(n')^4+O((n')^3) \quad\text{for every }k. \tag{0.8}
   \]
   Numerics: `w=0` row `=2160, 13999, 49376, 276592, 916704` at `n'=4,6,8,12,16` (`row/n'^4=8.44,10.80,12.05,13.34,13.99→16`). Thus support-only Schur on boundary collars is `Theta((n')^4)` even at fixed aspect, although `|B(x)|=O((n')^3)`. **Mechanism:** interior-layer paths can sit near a boundary face perpendicular to their own direction (`j≠k`), freeing all four shift coordinates to range over `O(n')` values, whereas cut paths of direction `μ` can only pierce faces perpendicular to `μ`. This refutes the claim (report §1.2/§5) that the active-cut overlap weight `W=O(n'^3)` controls general boundary-layer `B(x)`-supported seam functions; a boundary-layer support-only proof can only give `O(n'^4)`. (For closed-link the same mixed-face mechanism gives `Theta((n')^4)`; exact closed-link B formula is left `OPEN`, but the obstruction already holds in v7.)

5. **Weighted `O(n'^3)` cross-seam Gram: conditional theorem, exact constants, and boundary-only/global counterexamples.**
   - **Conditional Schur theorem (`PROVED-CONDITIONAL`):** if `D_x=A_xA_x^*` is cut-path-localized (`A_x` factors through `C_w(x)`) and seam images are orthogonal on disjoint `C`-sets (`B(y)∩B(y')=∅⇒ ran A_y⊥ran A_{y'}`), then `\|Σ_{x∈w}D_x\|≤R_{w,w}` and `\|S\|≤Row^C(k)`; in v7 worst `k=4` gives `\|S\|≤96(n')^3+O((n')^2)`, in closed-link `Row_cl≤64(n')^3+O((n')^2)`. Coordinate-supported first-chaos class gives the `L`-uniform `2(n')^3` bound (report §1.3, unchanged). The localization/orthogonality input is not available for actual Wilson at `β_W>0`: `(Loc)` fails in finite-range Gibbs (earlier working reports), `(BC_K)` fails `L`-uniformly for Wilson `0≤β_W≤1/300` (report), and `B` has `Theta(n'^4)` overlap. Actual Wilson weighted `O(n'^3)` remains `OPEN`.
   - **Boundary-only `O(n'^4)` families:** (a) **local product Gaussian, boundary-support-only sparse monomials** (extending report to v7 base-in-cube) give exact expectation
     \[
     \mathbb E[\lambda_A(S_w)]=L^4(1-p)^{|I_w|}\big[(1-p/2)^{|C_w|}-(1-p)^{|C_w|}\big],
     \]
     with `|C_w|=2k n^3`, `|I_w|=4n^4-k n^3`. With `p=1/(4n^4)` and `k≥1`, `|I|p\le1`, `|C|p=k/(2n)`, so some boundary-supported `A` attains `||S_w||=\Omega(L^4/n')=\Omega(\Lambda^4 (n')^3)`; at `\Lambda=L/n'\asymp (n')^{1/4}` this is `\Theta((n')^4)` - a **boundary-limited** family, but not at bounded aspect in this local model (isoperimetry Theorem below). (b) **Global coarse-fibre Gaussian at bounded aspect** (report/157 model, exact limit rechecked): `c_e=aZ+\xi_e, d_e=aZ+\eta_e`, `a^2=1/N`; for every offset the constant coarse mode gives `||S_w||≥(15/45632+o(1))(n')^4` (`PROVED` exact limit; base-in-cube finite values recomputed). This uses only cut half-link exterior observations, but has nonlocal covariance (not Wilson/finite-range).

6. **Product-Gaussian isoperimetric/packing and L-aspect quantifier theorem - `PROVED` (local product-Gaussian model), exact checks.** In the additive iid-fibre straight-path product Gaussian with interior boxes `I_e` of size `n'^3(n'-2)` (closed-link) / `n'^3(n'-1)` (v7 base-in-cube):
   \[
   \lambda(A)\le \frac{4(2L)^4}{n'-\gamma},\qquad
   \gamma=\begin{cases}1&\text{v7 base-in-cube},\\2&\text{closed-link},\end{cases} \tag{0.9}
   \]
   and a disjoint grid (transverse spacing `n`, longitudinal spacing `n+1`) gives `\lambda\ge \lfloor L/n\rfloor^3\lfloor L/(n+1)\rfloor (n')^3` (asymptotic `16\Lambda^4(n')^3` with `\Lambda=L/n'`). Hence, for fixed `\beta_W=0` product-Gaussian model (not Wilson):
   - `\Lambda\le\Lambda_0` constant: `\|S\|=\Theta(\Lambda_0^4(n')^3)`, `(BL)` holds with `C_\partial=O(\Lambda_0^4)`;
   - `\Lambda\to\infty`: `\|S\|=\Theta(\Lambda^4(n')^3)`; `O((n')^4)` iff `\Lambda=O((n')^{1/4})`; at `\Lambda\asymp (n')^{1/4}` the boundary-support sparse family gives `\Theta((n')^4)`;
   - fixed `n'`, `L\to\infty`: `16\,L^4/n'\lesssim\|S\|\lesssim64\,L^4/n'`, i.e. `\Theta(L^4)`; **no `L`-uniform `O(n'^3)` constant exists** even in this local RP product model.
   - Quantifier for the dyadic consumer chain (`PROVED-CONDITIONAL`, report/XAVG_RP/H2_LINKED_CLUSTER arithmetic): if `C_\partial(\Lambda,\beta_W)\lesssim C\Lambda^4` (sharp aspect growth in the product-Gaussian model) and `\Lambda_j=L_j/n_j\sim n_j^\alpha`, then `C_B-1\asymp C_\partial/\sqrt{n_j}\sim n_j^{4\alpha-1/2}`; the dyadic product `\prod C_B` converges iff `\alpha<1/8`. Thus bounded aspect (`\alpha=0`) is summable; the `n'^4` boundary threshold `\Lambda\sim n'^{1/4}` (`\alpha=1/4`) diverges as `\sqrt{n_j}`. This is a quantifier obstruction/caveat for any aspect-growing tower, not an actual-Wilson claim.

7. **Linear-chaos constants (`PROVED`, rechecked).** `\|S_{\rm lin}\|_{L^2(\mu^c)}=n'^3`, `C_\partial^{\rm lin}=1`, `\varepsilon_X^{\rm lin}=1/n'` (correcting `SEAM_TERMS` factor 2; an earlier working report/`report/157` agree). Per-offset: closed-link `\|S_{w,\rm lin}\|=n'^3/16=(n^3/2)` for all 16 `w`; v7 base-in-cube `S_w=n^3=n'^3/8` on link directions with `w_\mu=1` and `0` on directions with `w_\mu=0` (so per-offset first-chaos norm is not uniform; total remains `n'^3`). `w=0` acts as `0` on first chaos but need not be zero for interacting fibre laws.

---

## 1. Exact geometry derivations (`PROVED`)

Let `n'=2n`, coarse torus `Λ_L`, fine torus `Λ_{2L}`, offset bijection `x=2y-w`, `y∈Λ_L^4`, `w∈{0,1}^4` (report Lemma 2.1).

### 1.1 v7 base-in-cube
A fine link with base `z` lies in `V'_x` iff `z∈x+[0,n'-1]^4` (cyclic). For coarse path `(p,μ)` bases `2p,2p+e_μ`:
- cut condition `x_μ∈{2p_μ-n'+1,\,2p_μ+1}` (both odd); transversally `x_ν∈[2p_ν-n'+1,2p_ν]` (`n'` values);
- interior condition `x_μ∈[2p_μ-n'+2,2p_μ]` (`n'-1` values), same transverse.
Per offset `w`: for `w_μ=1`, `x_μ` odd fixes one parity, but both cut values are odd, giving `2·n^3` cut anchors per fixed path in direction `μ`; for `w_μ=0` no cuts. Summing over 16 offsets: per fixed path `T=(2n+1)8n^3=(n'+1)n'^3`, `C=2n'^3`, `I=(n'-1)n'^3`, matching report §2.1/report. Per cube: (0.1). Depth-`r≥1` interior count per cube from `both bases in [x+r,x+n'-1-r]^4`: `G_r=(n'-2r-1)(n'-2r)^3` (report), giving `|D_{≥1}|=(n-1)^3(4n-8+k)` and `|B_w|=|T_w|-|D_{≥1}|`.

### 1.2 Closed-link comparison
Fine link inside iff both endpoints in site cube: `x_ν∈[2p_ν-n'+1,2p_ν]` transverse (`n'` values); longitudinal link0 `[2p-n'+2,2p]`, link1 `[2p-n'+3,2p+1]`; cut values `x_μ=2p_μ-n'+2` (even) and `2p_μ+1` (odd); interior longitudinal `[2p-n'+3,2p]` (`n'-2` values). Per offset `w`: cut only in the parity-selected face (`w_μ=0` lower even, `w_μ=1` upper odd), `n^3` per fixed path per direction, `n^4` T, `n^3(n-1)` I for every `w`; per cube `4n^3,4n^4,4n^3(n-1)`, pointwise seam fraction `2/n'`.

### 1.3 Overlap derivations
- Base-in-cube `C_w(0)` paths: for each direction `μ` with `w_μ=1`, `p_μ∈{n-1,-1}`, `p_ν∈{0,...,n-1}` (`ν≠μ`). Shifting by `z`: valid iff for some `μ∈supp(w)∩supp(w')`, `z_μ∈{0,±n}` and `|z_ν|≤n-1` otherwise; union over `s=|supp(w)∩supp(w')|` coordinates gives (0.3). (The `s=0` intersection is empty: supports disjoint.)
- Closed-link `C_w(0)` paths: for every direction `μ`, `p_μ=n-1` if `w_μ=0` else `-1`, and `p_ν∈{0,...,n-1}` transverse. Difference slices are pinned in one coordinate to `0` (if `w_μ=w'_μ`) or `±n` (if differ); pinned-0 slices overlap, pinned-`±n` slices are disjoint from bounded slices and from each other; with `k` differing coordinates and `a=4-k` pinned-0 coordinates the union size is `m^4-m^k(m-1)^{4-k}+k m^3` (0.5).
- Boundary layer B: exact pair formula (0.7) verified by brute enumeration for n'=4,6 all 256 pairs; `|B_w|` formula verified. Leading `Row^B=16m^3(m+k+2)-(n-2)^4=16(n')^4+O((n')^3)`.

---

## 2. Model counterexamples and L-aspect theorem (statements and scope)

### 2.1 Additive iid-fibre product Gaussian (`PROVED` model)
Each coarse path `e` has fine halves `X^{(0)}_e,X^{(1)}_e` iid `N(0,1)`, `c_e=(X0+X1)/2`, `r_e=(X0-X1)/2`. On product Hermite monomials `F_{A,k}`, `D_x` is diagonal with eigenvalue `2^{-Σ_{e∈A∩C(x)}k_e}` if `A∩I(x)=∅, A∩C(x)≠∅`, else `0` (report Theorem 2.1, `QUOTE`/re-derived). At degree 1, `λ(A)=Σ_x 2^{-|A∩C(x)|}1_{A∩I(x)=∅}`.

**Isoperimetric bound (re-derived from report §3.2, valid in both conventions).** Let `U_A=∪_{e∈A}I_e` in anchor torus, `I_e` a box of transverse side `n'` and longitudinal side `n'-2` (closed-link) or `n'-1` (base-in-cube). Every contributing anchor `x` is adjacent to `I_e⊂U_A` while `x∉U_A`, so `x∈∂U_A`; line intersections of `U_A` are unions of intervals of length `≥n'-γ`; hence `|∂U_A|≤8|U_A|/(n'-γ)` and `λ(A)≤1/2|∂U_A|≤4|U_A|/(n'-γ)≤4(2L)^4/(n'-γ)`. This does not use product-Walsh beyond the Hermite eigenvalue formula.

**Grid lower bound.** In base-in-cube choose direction `μ=0`, bases `p` with `p_0∈{0,n+1,2(n+1),...}` (spacing `n+1`) and `p_1,p_2,p_3∈{0,n,2n,...}` (spacing `n`), counts `q_l=⌊L/(n+1)⌋`, `q_t=⌊L/n⌋`. `I_e` boxes are pairwise disjoint and cut faces avoid other `I_{e'}`; hence each path contributes `n'^3` (total cut anchors `2n'^3`×`1/2`), giving `λ≥q_t^3 q_l n'^3`. Closed-link analogous with spacing `n` in all coordinates (report Theorem 3.2): `λ=⌊L/n⌋^4 n'^3`; report exact checks pass. For fixed `n'`, letting `L→∞` gives `Θ(L^4)`; for `L=n'+4`, both give `Θ((n')^3)` with asymptotic lower constant `16`.

**Sparse boundary-support family.** For random `A` with each coarse link included independently with probability `p`, in base-in-cube
`E[λ_A(S_w)]=L^4(1-p)^{|I_w|}[(1-p/2)^{|C_w|}-(1-p)^{|C_w|}]`; with `p=1/(4n^4)`, `|C_w|=2k n^3`, `|I_w|=4n^4-k n^3`, this is `~L^4 e^{-1} k/(2n')` for `k≥1`, so some boundary-supported `A` attains `Ω(L^4/n')=Ω(Λ^4(n')^3)`; closed-link formula (report) gives the same scaling. At `Λ≈c(n')^{1/4}`, `Θ((n')^4)`. This is a `COUNTEREXAMPLE` to any `L`-uniform `O((n')^3)` bound in the local RP product-Gaussian class and to the claim that boundary support alone caps at `O((n')^3)`.

### 2.2 Global coarse-fibre Gaussian (an earlier working report family; `PROVED` exact limit, `COUNTEREXAMPLE` to nonlocal-class shortcuts)
`c_e=aZ+\xi_e`, `d_e=aZ+\eta_e`, `X0=c+d`, `X1=c-d`, `a^2=1/N`; bounded covariance spectrum `[2,6]`, all-to-all through `Z`. `per_cube_ratio_frac` gives exact `R_x=\|P'_x(g_x∘c)\|^2/\|F\|^2` for `F=Σ c_e`; at `q=M/N=1/16`, `m=0`, `a^2=1/16` it equals `15/45632`; with `L=n'+4`, `\|S_w\|\ge L^4R_x=(15/45632+o(1))(n')^4` for every offset. In v7 base-in-cube, use `M=4n^4+k n^3`, `m_+=m_-=k n^3` (`k=|w|`); the exact finite `Sw_w/(n')^4` values are `n'=4`: `(k=0,1,2,4)=(2.036e-5, 3.943e-3, 7.867e-3, 1.572e-2)`, `n'=8`: `(6.443e-5, 2.043e-3, 4.022e-3, 7.987e-3)`, `n'=16`: `(1.339e-4, 1.136e-3, 2.140e-3, 4.149e-3)`; `k=0` (no cut paths, small `q=1/256` at n'=4) is tiny at finite n' but the `n'→∞` limit remains `15/45632`. This model is not finite-range Wilson; it refutes only incidence/RP/bounded-covariance routes.

---

## 3. Audits and errata ledger

| Item | Result | Label |
|---|---|---|
| v7 base-in-cube 16-offset counts (0.1)-(0.2), total per path `(n'+1)n'^3,2n'^3,(n'-1)n'^3`, `w=0` cut-free, depth `G_r` | exhaustive exact n'=4,6; matches earlier working reports | `PROVED` |
| Closed-link 16-offset counts | exhaustive n'=4; matches earlier working reports/156/157 | `PROVED` |
| `SEAM_TERMS` pointwise seam fraction `2/n'` and uniform per-cube counts | **valid only closed-link**; v7 has offset-dependent `2k/(4n+k)`, average `2/(n'+1)`, `w=0` zero cuts | `PROVED` erratum / convention flag |
| Base-in-cube `R_{w,w'}` formula (0.3), row sums (0.4) | all 256 pairs n'=4,6 exact | `PROVED` |
| Closed-link `R_k=m^4-m^k(m-1)^{4-k}+km^3` (0.5), row sum (0.6) | all 256 pairs n'=4 exact; `R_0=(n'-1)^4-(n'-2)^4` matches report | `PROVED` |
| report `W(n')=(2n'-1)^4-(2n'-4)^4≈96n'^3` | **not** fixed-cube row sum; it is cardinality of distinct fine-shift union over all offsets/signs; fixed-cube closed-link row sum is `Row_cl=64m^3-24m^2+8m-1≈64n'^3` (diagonal `16R_0≈64n'^3`); W is still an upper bound | `PROVED` correction |
| Boundary layer `B` overlap formula (0.7)-(0.8), row `16(n')^4+O((n')^3)` | n'=4 all 256 pairs; n'=6 80 S4-complete pairs (plus full exploratory run); disproves support-only `O(n'^3)` via `B` collars | `PROVED` (checked) / leading asymptotic |
| Cut-path Schur conditional bound `\|S\|≤Row^C(k)` (`96(n')^3` max bic; `64(n')^3` closed) | algebra valid; needs localization+orthogonality on C | `PROVED-CONDITIONAL`; Wilson `OPEN` |
| Linear-chaos `\|S_lin\|=n'^3`, `C_\partial=1`, `\varepsilon_X=1/n'`; per-offset `n'^3/16` (cl) vs `n'^3/8` on active dirs / `0` (bic) | exact; corrects `SEAM_TERMS` factor 2; per-offset uniform value convention-specific | `PROVED` |
| Product-Gaussian isoperimetric bound (0.9) and grid lower | re-derived; matches report; base-in-cube adjusts `n'-2→n'-1` and lower grids | `PROVED` model |
| Boundary-support sparse family `E[λ_A(S_w)]` base-in-cube exact; `Ω(Λ^4 n'^3)`, `Θ(n'^4)` at `Λ~n'^{1/4}` | exact expectation; some `A` attains; extends report to v7 | `PROVED` model |
| report Gaussian limit `15/45632`; boundary-observed `Θ(n'^4)` at bounded aspect | exact limit verified; finite base-in-cube counts recomputed | `PROVED` model; not Wilson |
| L-aspect classification `Θ(Λ^4 n'^3)`, `O(n'^4)⇔Λ=O(n'^{1/4})`, fixed-`n'` `Θ(L^4)`; dyadic summable iff `α<1/8` under `C∂~Λ^4` | exact asymptotic two-sided bounds + arithmetic | `PROVED` model / `PROVED-CONDITIONAL` consumer |
| Actual SU(2) Wilson `(BL)`, weighted `O(n'^3)`, `(X_avg)` at `β_W>0`/tuning | no proof/refutation | `OPEN` |

**Other audits:** report's `p=1/(4n^4)` sparse-monomial statement uses closed-link counts; leading scaling unchanged in v7 with (0.1). report's product-Gaussian spectrum and isoperimetric proof survive verbatim after replacing `I_e` longitudinal length `n'-2` by `n'-1` in v7; its finite exact table (closed-link) should be relabelled. report's exact `R_w=(n'-1)^4-(n'-2)^4` is `R_0` (same-offset block), not the all-offset row sum; asymptotic leading `64(n')^3` for `16R_w` coincides with `Row_cl`, so its constant is unaffected at leading order, finite subleading term differs. earlier working reports `T=(n'+1)n'^3`, both `(n'-1)n'^3`, cut `2n'^3`, `G_r=(n'-2r-1)(n'-2r)^3` are the correct v7 base-in-cube values; report off-by-one table not used/repeated. report external survey contains no direct input for opening 22; its external items (Shoal #8/#11, an external public claim Oct package `319ecd5` Apache-2.0, Alpoge-Sussman cite-only, etc.) are statement-fidelity/context only and do not alter any claim here.

---

## 4. Files and reproducibility

All in `[redacted]/yang-mills/the working archive`, pure Python 3 stdlib:
- `src/w37_198_checks.py` - exact checks: base-in-cube and closed-link 16-offset geometry; all 256 pair overlap formulas for C (n'=4,6 bic; n'=4 cl), B (n'=4 all 256, n'=6 S4-complete 80); Gaussian exact Fraction formulas; sparse monomial expectations; aspect tables and dyadic summability arithmetic; linear-chaos constants. Full log ends `ALL report CHECKS PASSED`.
- `logs/w37_198_checks.log` - full run output (`ALL report CHECKS PASSED`).
- `src/explore_bic.py`, `src/explore_bic2.py`, `src/explore_bpair.py`, `src/explore_brow.py`, `src/explore_closed_b.py`, `src/debug_cl.py`, `src/debug_cl2.py`, `src/debug_gauss.py` - exploratory scripts kept for provenance (not required for final claims).
- Run: `cd [redacted]/yang-mills/the working archive && python3 src/w37_198_checks.py | tee logs/w37_198_checks.log`.

---

## 5. OPEN / blockers

1. **Actual Wilson weighted `O(n'^3)` cross-seam Gram / `(BL)` at `β_W>0`:** `OPEN`. Needs a Wilson-specific localization/orthogonality or decay estimate on cut-path seam innovations; cut-only geometry gives conditional `O(n'^3)`, boundary-layer support alone gives only `Θ(n'^4)`.
2. **Wilson `w=0` offset:** cut-free (`C=∅`) but `D_x` is not zero for interacting fibre laws; controlled only through the boundary collar `B(x)` or fibre response, not by cut-path Gram tables.
3. **Exact closed-link `B`-overlap formula:** qualitative `Θ(n'^4)` via mixed faces; exact closed form not derived (v7 formula (0.7) is exact).
4. **Local finite-range/Gibbs boundary-only `O(n'^4)` at bounded aspect:** not constructed; product-Gaussian isoperimetry gives `O(Λ^4 n'^3)`, while report/157 `Θ(n'^4)` is nonlocal. Whether a genuine finite-range Wilson-type Gibbs law can attain `Θ(n'^4)` at fixed aspect is `OPEN`.
5. **Aspect-growing dyadic towers:** if Wilson `C_\partial` grows like `Λ^4`, the consumer-chain product converges only for `\Lambda_j=o(n_j^{1/8})`; bounded-aspect towers are safe. Actual Wilson aspect dependence `OPEN`.
6. No top-tier/a candidate result or Clay claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
