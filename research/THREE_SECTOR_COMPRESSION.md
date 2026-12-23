# Three-sector compression theorem, exact full-space block correction, and gauge-artifact/obstruction criterion

**Role:** Campaign C15, Proof/Breach 3
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All statements below are exact finite-lattice/finite-group algebra or exact rational computations; **no actual 4D SU(2) Wilson theorem is claimed**.

---

## 0. Verdict at a glance

1. **Four-sector compression theorem (`PROVED`).** For any gauge-invariant probability law `μ'`, equivariant straight-path coarse map `c`, pushforward `μ^c=c_*μ'`, and `U F=F∘c`, the pullback `U:L²(μ^c)→L²(μ')` is an isometry and
   \[
   L^2(\mu')=(UA^c)\oplus H_\perp\oplus(UB^c)\oplus W,
   \qquad H_\perp:=A'\ominus UA^c,\quad W:=(A')^\perp\ominus UB^c,
   \]
   is an orthogonal four-sector decomposition (`A'`=fine gauge-invariant algebra, `A^c`=coarse gauge-invariant algebra, `B^c=(A^c)^\perp`). The operators `Q=UU^*`, `P=I-Q`, `T_c=U L_c U^*`, and the two gauge averages are diagonal across these four sectors (exact block table in §1). `L'` preserves the coarse grouping `A'⊕(A')^\perp` and can couple `UA^c` with `H_\perp` and `UB^c` with `W`; the exact H2/Schur data live on `UA^c⊕H_\perp`.

2. **Correction to the full-space penalty theorem (`COUNTEREXAMPLE` to an intermediate assertion; proof gap).** The claim (a prior report Theorem T1) that on `(A')^\perp` one has `Q=0` and `T_c=0` for the natural full-space extension of Def. 99 is **false**. On `UB^c` one has `Q=I`, `P=0`, and `T_c=U L_c^{B^c}U^*\ne0`. The exact natural full-space feasible set is the **intersection** of the gauge-invariant H2 feasible set on `A'` with a genuine two-constant inequality on `(A')^\perp`; in particular it carries independent necessary conditions `C_A \ge 1/\lambda_{\min}^W(L')` (on `W`) and `C_B \ge r_B:=\sup_{F\in B^c} E^c(F)/E'_{n'}(UF)` (on `UB^c`). The final equality `C_B^{\min,\rm full}=C_B^{\min,gi}` is not established by that proof and remains `OPEN` in general (in our 2D Wilson toy `r_B=273/269>1`, though the invariant `C_B` is larger there).

3. **Exact 1D gauge-invariant family (`PROVED`).** On the `Z_2` chain `4→2` (`n'=2,n=1`) every gauge-invariant law is specified by `p=P(H=0)` on the two holonomy orbits. For every `p∈[0,1]`: `P=0` on `A'`, `C_A^{\min,gi}` arbitrary, `C_B^{\min,gi}=1`; on `B^c` the exact ratio is
   \[
   r_B(p)=\frac{2-2p_*}{2-p_*},\qquad p_*=\min(p,1-p)<1,
   \]
   and `r_A=\max_{A^c_0}E^c/E'_{2}(UF)=1`; hence the natural full-space extension still has frontier `C_A\ge1, C_B\ge1`. This extends the 1D exact compression theorem beyond product Haar and shows the gauge-variant coarse block is active but strictly dominated in 1D.

4. **Exact 2D `Z_2` Wilson certificate (`PROVED` exact rational; `NUMERICAL` geometry TOY).** On the fine `4×2 → 2×1` torus (`n'=2,n=1`) at `m=\tanh\beta=1/2` we independently certify
   \[
   \|S|_B\|=\frac{32}{273},\qquad \|S_{gi}\|=\frac{128}{273},\qquad
   r_B=\max_{F\in B^c}\frac{E^c(F)}{E'_{2}(UF)}=\frac{273}{269}>1,\qquad
   r_A=\max_{F\in A^c_0}\frac{E^c(F)}{E'_{2}(UF)}=\frac{273}{257},
   \]
   each with exact rational null witnesses and exact `LDL^T` PSD upper certificates. This independently reproduces the prior report BL split and proves that the `UB^c` block contributes a nontrivial `C_B` constraint at finite coupling (the first exact `B^c` H2/coarse-form table in this testbed).

5. **Gauge-artifact vs physical-obstruction criterion (`PROVED`).** A mode is a **gauge artifact for Def. 99 H2** iff it lies in `(A')^\perp=UB^c\oplus W` (zero Def. 99 forms; e.g. single-link class functions, coarse-gauge-variant pullbacks, free-Maxwell longitudinal corner `w`). It is a **physical obstruction** iff its fine gauge average `R'f∈A'` violates the compressed inequality; equivalently iff either `λ_{\min}(D)<1/C_A` on `H_\perp` (`D=PL'P`) or `λ_{\min}(L_c^{-1/2}S(1/C_A)L_c^{-1/2})<1/C_B` on `A^c_0`, where `S(α)=U^*L'U-U^*L'P(PL'P-αI)^{-1}PL'U`. The exact greedy criterion and block formulas are in §2.

6. **Adversarial search on the open BL dominance lemma (`NUMERICAL` only).** In exact-orbit 2D `Z_2` tests, 120 random sparse gauge-invariant orbit mixtures plus 12 dense log-normal orbit-weight laws all satisfy `||S_B||/||S_{gi}||\le1` (maximum exactly `1.0` at 2-orbit supports; Wilson `m=1/2` gives `1/4`). No counterexample to `||S_B||≤||S_{gi}||` was found; proof remains `OPEN`.

---

## 1. Four-sector compression theorem and exact block table

### 1.1 Setting and theorem

Let `G` be compact (or finite); `μ'` a `G^{V'}`-gauge-invariant probability on the fine torus links; `c` an equivariant coarse map (straight-path `b=2` in tests), `μ^c=c_*μ'`, and `U:L²(μ^c)→L²(μ')`, `(UF)(U)=F(c(U))`. Let `Π'`, `Π` be fine/coarse gauge averages, `A'=Ran Π'`, `A^c=Ran Π`, `B^c=(A^c)^\perp`, `H_\perp=A'\ominus UA^c`, and `W=(A')^\perp\ominus UB^c`.

**Lemma 1.1 (`PROVED`).** `U` is isometric, `U^*:L²(μ')→L²(μ^c)` equals `F↦E[f|c]`, `Q=UU^*` is the orthogonal projection onto `UL²(μ^c)=UA^c\oplus UB^c`, and `UB^c\subset(A')^\perp`. Hence the four-sector decomposition holds.

*Proof.* Isometry is change of variables. For `F∈B^c`, `f∈A'`: `<UF,f>_{μ'}=∫F(cU)f(U)dμ'=∫F(V)E[f|c](V)dμ^c(V)`. Since `f` is gauge invariant and `c` is equivariant with surjective induced coarse gauge map, `E[f|c]∈A^c` (re-derivation of the standard equivariance lemma); hence the integral is zero because `F\perp A^c`. ∎

**Theorem 1.2 (block table, `PROVED`).** On the four orthogonal sectors:

| sector | `Q=UU^*` | `P=I-Q` | `T_c=U L_c U^*` | Def. 99 H2 role |
|---|---|---|---|---|
| `UA^c` | `I` | `0` | `U L_c^{A^c}U^*` | physical coarse |
| `H_\perp` | `0` | `I` | `0` | physical fine fibre |
| `UB^c` | `I` | `0` | `U L_c^{B^c}U^*\ne0` | gauge-covariant coarse artifact |
| `W` | `0` | `I` | `0` | gauge-variant fine artifact |

Moreover `L'` commutes with `Π'`, so it preserves `A'=UA^c\oplus H_\perp` and `(A')^\perp=UB^c\oplus W`, but in general it has cross blocks between `UA^c` and `H_\perp`, and between `UB^c` and `W`. On `A'`, the gauge-invariant H2 inequality is exactly `L'|_{A'}\succeq \alpha P+\beta U L_c^{A^c}U^*` (`α=1/C_A`, `β=1/C_B`); on `A'^\perp`, the natural full-space extension is
\[
L'|_{(A')^\perp}\succeq \alpha(I-Q_B)+\beta U L_c^{B^c}U^*,\qquad Q_B=\text{proj}_{UB^c}.
\]
In particular, testing `UF` with `F∈B^c` gives the necessary condition `C_B\ge r_B:=\sup_{F\in B^c}E^c(F)/E'_{n'}(UF)`; testing `w∈W` gives `C_A\ge1/\lambda_{\min}^W(L')`. ∎

### 1.2 Correction to the literature full-space penalty formula

The earlier formula (a prior report Theorem T1) asserted that on `A'^\perp` one has `Q=0,T_c=0`, so full-space H2 would be `gi H2` plus only `C_A\ge1/\lambda_{\min}^\perp`. That assertion treats `Q,T_c` as zero-extensions of their `A'`-compressed operators. For the **natural** full-space extension of Def. 99 (same `Q=UU^*` with `U` on all of `L²(μ^c)`, same `T_c=UL_cU^*`), Theorem 1.2 shows `Q_B\ne0` and `T_c^{B^c}\ne0` are present. Exact witness from the 1D `4→2` model: for `f_B(U)=(-1)^{U_0+U_1}` (pullback of coarse `F(W)=(-1)^{W_0}`), `Qf_B=f_B`, `q_A=||(I-Q)f_B||^2=0`, `q_B=<f_B,T_cf_B>=1`, `q_L=3/2` (log `threeblock_1d.log`). Thus the displayed zero-block assertion is `COUNTEREXAMPLE`; the correct full-space feasible set is the intersection described in Theorem 1.2. Whether the final numerical frontier nevertheless equals `gi frontier ∩ {C_A≥...}` is `OPEN` in general (not proved by T1 as stated).

---

## 2. Gauge-artifact vs physical-obstruction criterion

For mean-zero `f∈A'` write `f=UF+r`, `F=U^*f∈A^c_0`, `r∈H_\perp`. Then
\[
E'_{n'}(f)=\langle f,L'f\rangle,\qquad
\mu'(\mathrm{Var}(f|c))=\|r\|^2,\qquad
E^c_n(F)=\langle F,L_cF\rangle .
\]
Let `A=U^*L'U` on `A^c_0`, `D=PL'P` on `H_\perp`, `C=PL'U:H_\perp?` (the cross leakage), and
\[
S(\alpha)=A-C(D-\alpha I)^{-1}C^*\quad(\alpha=1/C_A,\ D>\alpha I).
\]

**Theorem 2.1 (exact physical criterion, `PROVED`).** For any `C_A,C_B>0`, Def. 99 H2 holds on `A'` iff
\[
\frac1{C_A}<\lambda_{\min}(D)\quad\text{and}\quad
\lambda_{\min}\!\big(L_c^{-1/2}S(1/C_A)L_c^{-1/2}\big)\ge\frac1{C_B}
\]
(on `A^c_0`; boundary cases by limiting Schur complement). Equivalently
\[
C_A^{\min,gi}=\frac1{\lambda_{\min}(D)},\qquad
C_B^{\min,gi}(C_A)=\Big[\lambda_{\min}\!\big(L_c^{-1/2}S(1/C_A)L_c^{-1/2}\big)\Big]^{-1},
\]
with the reciprocal interpretation when `λ_min=0`. Every violating vector decomposes uniquely into a **physical part** (`UF∈UA^c` and `r∈H_\perp`) and an **artifact part** (`UB^c` and `W`); the artifact part is invisible to Def. 99. In particular:

- **Gauge artifact test.** Project a suspected mode to `A'` via the fine gauge average `R'`, and for low-momentum modes to the co-closed coarse space `ker s_c(K)^*`. If the projection is zero, it is an artifact (pure-gauge/longitudinal, coarse-gauge-variant, or non-coarse fine gauge-variant). Example: the free-Maxwell corner vector `w=(1/2,...,1/2)=-s_c(K_*)/4` is longitudinal and removed; the co-closed corner covariance is `2/(8+m^2)I_3>0`.
- **Physical obstruction test.** If the gauge-invariant projection is nonzero, the obstruction is physical in the fibre iff `λ_min(D)<1/C_A` (caught by a vector in `H_\perp`), and physical in the coarse/leakage channel iff `λ_min(L_c^{-1/2}S(1/C_A)L_c^{-1/2})<1/C_B` (caught by `F∈A^c_0` with leakage `C` optimized). A nonzero `C` can make the physical `C_B` requirement strictly larger than the naive `sup_{A^c}E^c/E'` coarse-only ratio.

**Corollary 2.2 (full-space artifacts, `PROVED`).** For the natural full-space extension, artifact sectors acquire floors: `UB^c` contributes `C_B\ge r_B`, `W` contributes `C_A\ge1/\lambda_{\min}^W(L')`, and `L'` cross coupling gives additional Schur conditions between `UB^c` and `W`. These are not physical H2 obstructions and must not be reported as Def. 99 constants.

---

## 3. Exact computations

### 3.1 1D `Z_2` gauge-invariant family (`PROVED`, exact rational)

On the `M=4→L=2` chain (`n'=2,n=1`), gauge orbits are indexed by holonomy `H∈{0,1}`; every gauge-invariant law has weight `p/8` on each of the 8 states with `H=0` and `(1-p)/8` on `H=1`. Exact calculation (`threeblock_1d.py`, `one_d_family.py`; logs `threeblock_1d.log`, `one_d_family.log`) gives:

| `p` | `r_B(p)` | `r_A` | `gi C_B^{\min}` | `gi C_A^{\min}` | full-space floor |
|---:|---:|---:|---:|---:|---|
| `1/2` | `2/3` | `1` | `1` | `0` (P=0; `C_A` arbitrary) | `C_A≥1, C_B≥1` |
| `1/4` or `3/4` | `6/7` | `1` | `1` | `0` | same |
| `1/10` or `9/10` | `18/19` | `1` | `1` | `0` | same |
| `1/100` or `99/100` | `198/199` | `1` | `1` | `0` | same |
| general `p` | `(2-2p_*)/(2-p_*)` | `1` | `1` | `0` | same |

Exact witnesses: `E^c` block diagonal `p(1-p)/?`; the generalized pencil on `B^c` has exact root `r_B(p)<1` (checked by exact polynomial identity `A r^2+B r+C=0` in code). Thus the `UB^c` block is nonzero but never strengthens the 1D full-space `C_B` frontier; full-space H2 adds only `C_A≥1` (single-link class function, `E'=1,C_A≥1`) and the `W` floor `1`. Note `r_A=1` here is an equality coarse ratio, not `C_B^{\min,gi}` (which uses leakage optimization and equals `1` in 1D since `P=0`).

### 3.2 2D `Z_2` Wilson `4×2→2×1` at `m=\tanh\beta=1/2` (`PROVED` exact rational)

Exact orbit weights at `p/q=1/2` (`Wc∈{1183744,921600}`); `S,B^c,A^c` built as in a prior report. Exact certificates (`exact_2d_cert.py` → `exact_2d_cert.log`):

- `S` commutes with coarse gauge average `R`; `R^2=R`; `S` weighted-selfadjoint.
- `||S_B||=32/273` (nullspace dimension 4, exact conservative PSD `(32/273)I-SB`); `||S_gi||=||S||=128/273` (exact null vector, PSD certificate). This reproduces a prior report exactly.
- `E'_{2}(UF)=<F,L_pF>_{μ^c}`, `L_p=(A-S)/4` (since `A-S=Σ_x(I-M_x)`). On `B^c` (`dim=8`): `r_B = max E^c/E' = 273/269 = 1.0148698884758365>1`, certified by exact PSD of `(273/269)L_p-L_c` on `B^c` and exact null witness `Ep=339802521600/26299`, `Ec=3789619200/289` with ratio `273/269`.
- On `A^c_0` (`dim=7`): `r_A=273/257=1.0622568093385214`, same two-sided certificate (`Ep=678089464180270694400/13`, `Ec=14239878747785684582400/257`).

Interpretation: the `UB^c` block is genuinely active at finite coupling and requires `C_B≥r_B>1` in the natural full-space extension; the `B^c` BL/leakage spectrum is not a gauge-zero artifact (`||S_B||>0`) but is subdominant to `S_gi` here (`ratio=1/4`).

### 3.3 BL norm dominance search (`NUMERICAL`)

Using exact-orbit 2D `Z_2 4×2→2×1` evaluator, we tested 120 random sparse-support gauge-invariant measures (2-8 fine orbits, random positive weights) and 12 dense log-normal orbit-weight measures. All satisfy `||S_B||/||S_gi||≤1`; maximum `1.0` attained by 2-orbit supports, Wilson `m=1/2` ratio `1/4`. No counterexample to `||S_B||≤||S_gi||` found; this remains `OPEN` (logs `search_sparse.log`; dense exploratory log not saved as authoritative).

### 3.4 Inherited exact testbed table (context; not new here)

Product-Haar compression (`β=0`) frontiers cited for comparison: 1D `Z_2 4→2 n'=2`: gi `(C_A=0,C_B=1)`, full `(1,1)`; 2D `Z_2 2×2→1×1`: both `(1,1)`; 3D `Z_2 2^3→1^3`: both `(1,1)`; 4D any compact `n'=2n`: gi `(n'/(n'+2),1)`, full `C_A=1` (with `C_B` unchanged at `β=0` because `U B^c=0` for the degenerate coarse torus; in nondegenerate finite-β `UB^c\ne0`, see §3.2). Free-Maxwell low-K projected covariance growth `λ_min/L²→1/(2^{d-2}π²)` and exact corner `2/(2d+m²)I_{d-1}` are inherited comparators; no actual-Wilson conclusion.

---

## 4. Red-team audit and consumer bridge

1. **Full-space correction audit.** Checked the intermediate zero-block claim against exact 1D matrices: `Qf_B=f_B`, `T_cf_B\ne0`, `q_A=0,q_B=1,q_L=3/2`. Therefore any downstream use of a prior report T1 must replace “`Q=T_c=0` on `A'^\perp`” by the four-sector block table and test both `UB^c` (`C_B≥r_B`) and `W` (`C_A≥1/λ_min^W`). The prior report theorem for 1D (`C_B=1`, full adds `C_A≥1`) survives; our p-family gives its non-product extension with `r_B(p)<1`.
2. **Constant audit.** Independent exact `Fraction` reproduction confirms a prior report `32/273` and `128/273`, and adds exact `273/269`, `273/257`. The earlier prior reports corner inequality direction error (`≥1/4` vs `2/(8+m²)≤1/4`) is respected; no direction errors here (both PSD tests use `λ_upper L_p - L_c ⪰0` and exact null witness).
3. **Gauge artifact separation.** F1 single-link counterexample (`C_A≥1` full vs `gi n'/(n'+2)`) is reproduced conceptually in the 1D exact log (`f0`: `q_L=1,q_A=1`); it is a `W`-sector artifact for Def. 99. Free-Maxwell longitudinal corner `w` is removed by co-closed projection; physical low-momentum mode remains in `H_\perp`/co-closed sector. Tree-gauge coordinate conditioning and equal-orbit weighting remain invalid shortcuts (prior exact toys).
4. **Actual-Wilson status.** no breakthrough claim. Actual 4D SU(2) Wilson H2, `(BL_gi)`, `(X_avg)`, toron fluctuation control, principal-box trace, and mass gap remain `OPEN`. Missing inputs are still uniform fibre Schur bounds on `H_\perp` and physical boundary-layer/coarse leakage control; this report supplies exact compression bookkeeping and testbed constants only.

---

## 5. Reproducibility

All code is pure Python 3 stdlib in this slot; logs recorded:

- `threeblock_1d.py` → `threeblock_1d.log`: exact 1D `4→2` three-block forms (`qL,qA,qB`), single-link/holonomy/Bc witnesses, PSD of natural full-space (1,1).
- `one_d_family.py` → `one_d_family.log`: exact `p`-family `r_B(p)` formula checks and `r_A=1`.
- `exact_2d_cert.py` → `exact_2d_cert.log`: exact rational certificates `||S_B||=32/273`, `||S_gi||=128/273`, `r_B=273/269`, `r_A=273/257`, all PSD/witness assertions passed. Uses a prior report geometry/operator builder read-only with attribution.
- `threeblock_2d.py`: exploratory float 2D block evaluator (used to locate `r_B=273/269,r_A=273/257`; exact certification supersedes it).
- `search_bl_dominance.py`, `search_sparse_bl.py` → `search_sparse.log`: exact-orbit sparse/dense BL norm dominance search, no ratio `>1`.

**Final labels:** four-sector compression theorem and block table `PROVED`; natural full-space zero-block assertion `COUNTEREXAMPLE`; exact 1D family and 2D rational certificates `PROVED` (finite toys); BL dominance `OPEN` (search `NUMERICAL`); actual 4D SU(2) Wilson targets `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
