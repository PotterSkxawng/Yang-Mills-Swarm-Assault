# report: Exact all-length 2D Z2 gauge-tube theorem for `(X_avg)` and `(BL)`

**Role:** Computation/Certification 4 (E4, Campaign C13) · **Wave:** report
**Labels (strict):** `PROVED` (exact finite/algebraic theorem in the stated 2D Z2 gauge testbed and local Ising calculation), `COUNTEREXAMPLE`/exact separator (2D sub-legal tube, non-Wilson), `OPEN` (actual 4D SU(2) Wilson `(BL)`, `(X_avg)`, `(H2)`). No a Clay-level result/a candidate result actual-Wilson claim is made.

---

## 0. Verdict at a glance

1. **`PROVED` - exact all-`L_x` formula for the 2D Z2 gauge tube.** On the fine torus `Λ_{L_x×2}` (`L_x=2L_c` even, `L_c≥2`; periodic), with the base-link block map of side `2`, cube side `n'=2`, and Z2 gauge coupling `m=tanh β∈(0,1)` (plaquette weight `∏_p(1+m p_p)`), define as in prior testbeds
   \[
   D_x=(I-P_T)M_x(I-P_T),\quad S=\sum_x D_x,\quad A=\sum_x(I-P_T),\quad
   \varepsilon_X=\inf\{\varepsilon:S\le \varepsilon A\}.
   \]
   Then for every even `L_x≥4` and every `m∈(0,1)`,
   \[
   \boxed{\ \varepsilon_X(m)=\frac{m^4}{1+m^4+m^8},\qquad
   \|S\|=\frac{2L_x\,m^4}{1+m^4+m^8}.\ }
   \tag{0.1}
   \]
   More precisely, on the gauge-invariant coarse Hilbert space split by the global horizontal holonomy `w=∏_X H_X`:
   - the `w`-even sector (functions of the coarse vertical links `V=(V_0,…,V_{L_c-1})`) satisfies the exact operator identity
     \[
     S\big|_{w\text{-even}}=\frac{m^4}{1+m^4+m^8}\,A\big|_{w\text{-even}};
     \tag{0.2}
     \]
   - the `w`-odd sector satisfies `S=0` and `A=2L_x I`;
   - the top eigenvalue of `A` on the `w`-even sector is exactly `2L_x`, attained on the explicit vector `F_*(V)=(∏_j V_j)/ν(V)`.

2. **Settles the earlier working reports open item ("all-`L_x` analytic tube formula").** Prior exact rational certificates covered `L_x=4,6,8` at `m=1/2` and `L_x=4,6` at `m=4/5`, leaving all-`L_x` independence/linearity `OPEN`. (0.1) gives it for every even `L_x≥4` and every rational/real `m∈(0,1)`. At `m=1/2`:
   \[
   \varepsilon_X=\frac{16}{273},\qquad \|S\|=\frac{32L_x}{273}
   \quad(L_x=4,6,8,10,\dots;\ \tfrac{128}{273},\tfrac{64}{91},\tfrac{256}{273},\dots),
   \]
   and at `m=4/5`:
   \[
   \varepsilon_X=\frac{160000}{616161},\qquad
   \|S\|=\frac{320000\,L_x}{616161}
   \quad(L_x=4:\ 2.07737913\ldots,\ L_x=6:\ 3.11606869\ldots).
   \]
   The weak-coupling expansion
   `ε_X=m^4−m^8+O(m^{12})`, `‖S‖=2L_x m^4+O(L_x m^8)` recovers the report scaling `n'ε_X=2m^4` at `n'=2` and `‖S‖=16m^4` at `L_x=8`.

3. **`PROVED` exact `(BL)` versus `(X_avg)` separator in a genuine 2D gauge law (all tube lengths).** For every `m∈(0,1)`,
   \[
   C_\partial=\frac{\|S\|}{n'}=\frac{\|S\|}{2}=L_x\,\frac{m^4}{1+m^4+m^8}\xrightarrow[L_x\to\infty]{}\infty
   \]
   linearly in `L_x`, while `(X_avg)` holds with the exact `L_x`-independent constant `ε_X=m^4/(1+m^4+m^8)<1`. Thus unnormalized `(BL)` fails along the whole infinite tube family while normalized `(X_avg)` has a closed-form bounded optimum. This is the exact all-`L_x` version of the `L_x=4,6,8` finite certificates. **Scope:** `Λ_{L_x×2}` is a sub-legal degenerate tube (`Ly=2`, coarse `Ly_c=1`, non-Wilson Z2 gauge); it is a Wall-II testbed separator, not a 4D SU(2) Wilson theorem.

4. **Certified computation.** `checks.py` (pure Python stdlib, deterministic, reads no files) proves the key local variance-ratio identity symbolically in exact polynomial arithmetic over `Q` for all four boundary-sign cases and checks rational evaluations plus the explicit kernel vector `F_*`; output `checks.log`: **58 PASS, 0 FAIL**. Finite exact `S,A` data at `L_x=4,6,8` (`m=1/2`) and `L_x=4` (`m∈{1/3,2/3,1/5,4/5,3/4,2/5}`) independently verify `S=c(m)A` and match (0.1) to the last rational digit.

---

## 1. Model, conventions, and exact reduction

### 1.1 Fine Z2 gauge tube and coarse block map

Let `L_x=2L_c` be even (`L_c≥2`), fine torus `Λ=Z_{L_x}×Z_2`, links `h(x,y),v(x,y)` (`x∈Z_{L_x}`, `y∈Z_2`). Write link spins `A_x=h(x,0)`, `B_x=h(x,1)`, `U_x=v(x,0)`, `W_x=v(x,1)` in `{±1}`. The two plaquettes based at `(x,0)` and `(x,1)` have spins
\[
P_{x,0}=A_xB_xU_{x+1}W_x,\qquad P_{x,1}=A_xB_xU_xW_{x+1},
\]
and the gauge measure is
\[
\mu(A,B,U,W)\propto\prod_{x\in Z_{L_x}}\big(1+mP_{x,0}\big)\big(1+mP_{x,1}\big),
\qquad m=\tanh\beta\in(0,1)\ \ (\text{equivalently }(1+m)/(1-m)=e^{2\beta}).
\tag{1.1}
\]
For `m=1/2` this is the exact integer weight `3^{#(+)}1^{#(-)}` used in the report/204 certificates. The coarse block map `c` (side `2`, base-link convention) is
\[
H_X=A_{2X}A_{2X+1},\qquad V_X=U_{2X}W_{2X},
\qquad X\in Z_{L_c},\quad E_c=2L_c
\tag{1.2}
\]
(raw coarse torus `L_c×1`). For `n'=2` the cube `x=(a_x,a_y)` covers fine columns `{a_x,a_x+1}` and both rows; `a_y∈{0,1}` gives two copies of every `a_x` cube. The `T(x)` sets are
\[
T(2j)=\{H_j,V_j\},\qquad T(2j-1)=\{H_{j-1},H_j,V_j\}
\tag{1.3}
\]
(indices modulo `L_c`). Each `V_j` lies in exactly four cubes (`a_y=0,1` times the two `a_x` values `2j` and `2j-1`), each cube contains at least one `H` link, and `S=Σ_x D_x`, `A=Σ_x(I-P_T)` are the pinned operators of `XAVG_RP`/an earlier working report. The quadratic form identity
\[
\langle F,D_xF\rangle_{\mu^c}=\|P'_x(g_x\circ c)\|^2_{\mu'},\qquad
g_x=(I-P_T)F
\]
is quoted/proved in `XAVG_DIRECT`/an earlier working report and not re-derived here.

### 1.2 Weight reduction: fine `R`-chain and coarse Ising chain (`PROVED`)

Set `S_x=A_xB_x`, `R_x=U_xW_x`, `q_x=U_xU_{x+1}` (so `∏_x q_x=1`). The column factor at `x` is
\[
F_x=(1+mS_xP_{x,0})(1+mS_xP_{x,1})
   =1+mS_xq_x(R_x+R_{x+1})+m^2R_xR_{x+1}.
\tag{1.4}
\]
Summing over `S_x∈{±1}` column-by-column gives `2(1+m^2 R_xR_{x+1})`, i.e. a 1D Ising chain on the `2L_c` spins `R_x` with coupling `t:=m^2`:
\[
\int\prod_x dS_x\ \prod_xF_x=2^{2L_c}\prod_{x}(1+tR_xR_{x+1}).
\tag{1.5}
\]
The variables `A_x` are iid fair and independent of `(S,R,q)`; hence `H_X=A_{2X}A_{2X+1}` are iid fair independent of `V_X=R_{2X}`. Marginalising the odd spins `R_{2X+1}` in (1.5) gives the exact coarse vertical-link measure
\[
\nu(V)=\frac{1}{Z_\nu}\prod_{X\in Z_{L_c}}(1+t^2 V_XV_{X+1})
=\frac{1}{Z_\nu}\prod_{X}(1+m^4 V_XV_{X+1}),
\tag{1.6}
\]
with `Z_ν=2^{L_c}[(1+t^2)^{L_c}+(1−t^2)^{L_c}]`; for `L_c=2` the product counts both pairs `(X,X+1)` and gives `(1+m^4V_0V_1)^2`, matching the exact double-edge orbit weights `289/2056,225/2056` at `m=1/2` (`289=17^2,225=15^2`). The coarse pushforward measure of (1.2) is exactly **iid fair `H` × `ν(V)`**.

Gauge-invariant coarse functions are functions of `V∈{±1}^{L_c}` and the loop parity `w:=∏_X H_X=∏_x A_x∈{±1}`. Since `H_X` are iid fair, `w` is fair and independent of `V`. Thus
\[
L^2_{\rm gi}(\mu^c)=L^2(\nu)\otimes L^2(\{w=\pm1\})
\]
orthogonally as `w`-even ⊕ `w`-odd, each of dimension `2^{L_c}`.

---

## 2. Exact block-parity and single-cube channel lemmas

### 2.1 `w`-parity lemma (`PROVED`)

**Lemma 2.1.** For every `L_x≥4`, `m∈(0,1)`:
1. `P_T` and `I−P_T` preserve the `w`-parity decomposition; `P_T` vanishes on the `w`-odd sector.
2. `M_x` vanishes on the `w`-odd sector, hence `D_x=0` on `w`-odd; consequently `S=0` on `w`-odd.
3. `A=2L_x I` on `w`-odd; on `w`-even, `P_T` acts as the coarse conditional expectation `P_j` of `V_j` given `V_{-j}` (where `j` is the unique index with `V_j∈T(x)`), and
   \[
   A\big|_{w\text{-even}}=4\sum_{j=0}^{L_c-1}(I-P_j).
   \tag{2.1}
   \]

*Proof.* (1) Every `T(x)` in (1.3) contains one (`2j`) or two (`2j-1`) `H` links. Conditioning on all coarse links outside `T(x)` observes the remaining `H`'s; because the observed `H`'s are iid fair, the product of the missing `H`'s (equivalently `w`) is uniform `±1` independent of `V`. Thus `P_T F=0` for every `w`-odd `F=wG(V)` (and in general `P_T` averages `w`). (2) For a `w`-odd `F=wG(V)`, `F∘c=wG(V)`. In any cube `x`, choose one fine column `x_0∈{a_x,a_x+1}` inside the cube and flip both `A_{x_0}` and `B_{x_0}`. This keeps `S_{x_0}=A_{x_0}B_{x_0}` and all `R,U,W` unchanged, hence leaves the weight (1.1) and every fine link outside the cube unchanged, while it flips `w=∏A` by `−1` and leaves `V` unchanged. The conditional expectation `P'_x` over cube-interior links therefore pairs `+w` and `−w` with equal weights, so `P'_x(F∘c)=0`; hence `M_xF=0`. (3) On `w`-odd, every `P_T=0`, so `A=Σ_x I=2L_x I`. On `w`-even, functions depend only on `V`, and conditioning on coarse links outside `T(x)` reveals `V_{-j}` (the other `V`'s lie in columns outside the cube) plus irrelevant fair `H`'s; the missing `V_j` has law `ν(V_j|V_{-j})`. Each `V_j` is carried by exactly two `a_x` cubes times two `a_y` copies, so summing over `x` gives (2.1). ∎

### 2.2 Single-cube channel lemma (`PROVED`)

**Lemma 2.2.** Let `x` be any cube, and let `V_j` be its unique coarse vertical link (`T(x)∋V_j`). On the `w`-even sector,
\[
D_x = c(m)\,(I-P_{T(x)}) = c(m)\,(I-P_j),
\qquad c(m):=\frac{m^4}{1+m^4+m^8}.
\tag{2.2}
\]
In particular, the constant is independent of the cube alignment (`2j` aligned or `2j-1` offset) and of the exterior configuration.

*Proof.* On `w`-even, both `P_T=P_j` and `D_x=(I-P_j)M_x(I-P_j)` preserve the fibre of fixed `V_{-j}`. The range of `I-P_j` on that fibre is one-dimensional: the mean-zero functions of the binary variable `V_j` under the conditional law `ν(V_j|V_{-j})`. Hence `D_x` acts on this line by the scalar
\[
\lambda_x(V_{-j})=\frac{\|P'_x(g\circ c)\|_{\mu'}^2}{\|g\|_{\mu^c}^2}
=\frac{\operatorname{Var}(E[V_j\mid\text{fine exterior}]\mid V_{-j})}
       {\operatorname{Var}(V_j\mid V_{-j})},
\]
independent of the choice of mean-zero test `g` in that fibre. It remains to compute it.

Fix an aligned cube `x=2j` (the offset case is its left-right reflection: the exterior reveals the right odd neighbour instead of the left). By (1.4), after summing over the two interior `S` variables and the interior odd spin `R_{2j+1}`, the fine conditional weight of `R_{2j}=V_j` given the fine exterior depends only on the observed odd neighbour `r:=R_{2j-1}` and the right even neighbour `R:=V_{j+1}`, and equals
\[
W_{\rm fine}(V_j\mid r,R)\propto(1+t\,rV_j)(1+t^2 V_jR),\qquad t=m^2.
\tag{2.3}
\]
Indeed, summing `S_{2j}` and `S_{2j+1}` kills the linear terms in `F_{2j},F_{2j+1}`; summing the interior odd spin `R_{2j+1}` produces `(1+tR_{2j}R_{2j+2})=(1+tV_jR)`, while the exterior column `2j−1` factor, after summing its interior `U` variable, gives `(1+tR_{2j-1}R_{2j})=(1+t rV_j)`. (The local `S,U` variables outside the cube cancel in the conditional ratio.)

Marginalising `r` and the two odd neighbours in the bulk chain (1.5) reproduces the coarse weight (1.6), so with `L:=V_{j-1}` and `R:=V_{j+1}`,
\[
W_{\rm coarse}(V_j\mid L,R)\propto(1+t^2LV_j)(1+t^2V_jR).
\tag{2.4}
\]
Thus the joint weight of `(r,V_j)` given `L,R` after summing the right interior odd spin is
\[
W(r,V)=(1+tLr)(1+trV)(1+t^2VR).
\tag{2.5}
\]
Its fine conditional mean and coarse mean are
\[
\mu_f(r)=E[V\mid r]=\frac{tr+t^2R}{1+t^3rR},
\qquad
\mu_c=E[V\mid L,R]=\frac{t^2(L+R)}{1+t^4LR},
\]
and `P(r\mid L,R)∝(1+tLr)(1+t^3rR)`. Therefore
\[
\lambda(L,R;t)=
\frac{\sum_{r=\pm1}P(r\mid L,R)\mu_f(r)^2-\mu_c^2}{1-\mu_c^2}.
\tag{2.6}
\]
Expanding over the two values `r=±1` and clearing denominators gives, as an exact polynomial identity in `t` (verified in `checks.py` Part A for all four pairs `(L,R)∈{±1}^2`),
\[
\lambda(L,R;t)=\frac{t^2}{1+t^2+t^4}
=\frac{m^4}{1+m^4+m^8}=c(m),
\tag{2.7}
\]
independent of `L,R`. This proves (2.2). ∎

---

## 3. Main theorem and exact `ε_X`, `‖S‖`

### 3.1 Theorem (all even `L_x≥4`, all `m∈(0,1)`)

**Theorem 3.1 (`PROVED`).** In the 2D Z2 gauge tube `Λ_{L_x×2}` with the base-link block map (`n'=2`) and coupling `m=tanhβ∈(0,1)`:
\[
\boxed{\
S\big|_{w\text{-even}}=c(m)\,A\big|_{w\text{-even}},\qquad
S\big|_{w\text{-odd}}=0,\qquad
A\big|_{w\text{-odd}}=2L_x I,
\ }
\tag{3.1}
\]
with `c(m)=m^4/(1+m^4+m^8)`. Moreover
\[
\boxed{\
\varepsilon_X(m)=c(m)=\frac{m^4}{1+m^4+m^8},\qquad
\|S\|=2L_x\,c(m)=\frac{2L_x\,m^4}{1+m^4+m^8}.
\ }
\tag{3.2}
\]

*Proof.* For each cube `x`, Lemma 2.2 gives `D_x=c(m)(I-P_{j(x)})` on `w`-even and `0` on `w`-odd. Summing over the `2L_x` cube translates (each `V_j` in four cubes: two `a_x` alignments × two `a_y` copies),
\[
S\big|_{w\text{-even}}=4c(m)\sum_{j=0}^{L_c-1}(I-P_j)=c(m)\,A\big|_{w\text{-even}}
\]
by (2.1). This is the first identity in (3.1); the second and third are Lemma 2.1. Since `A≥0`, (3.1) implies `S≤c(m)A` globally, so `ε_X≤c(m)`. The inequality is attained: `S=cA` on the nonzero `w`-even sector, so `ε_X≥c(m)`; hence `ε_X=c(m)`.

For `‖S‖`, `S=0` on `w`-odd, so `‖S‖=c(m)‖A|_{w\text{-even}}‖`. From (2.1), `I-P_j≤I` gives the upper bound `A_even≤4L_c I=2L_x I`. For the matching lower bound define the strictly positive (for `m∈(0,1)`) function
\[
F_*(V):=\frac{\prod_{j=0}^{L_c-1}V_j}{\nu(V)}.
\]
For every `j`, conditioning on `V_{-j}` and summing the two values `V_j=±1`,
\[
(P_jF_*)(V_{-j})
=\frac{\sum_{V_j=\pm1}\nu(V)\,F_*(V)}{\nu(V_{-j})}
=\frac{\big(\prod_{i\ne j}V_i\big)(1-1)}{\nu(V_{-j})}=0.
\]
Hence `A_even F_* =4∑_j(I-P_j)F_*=4L_c F_*=2L_x F_*`, so `‖A_even‖=2L_x` and `‖S‖=2L_x c(m)`. ∎

### 3.2 Exact tables (rational, all exact)

`c(m)=p^4q^4/(p^8+p^4q^4+q^8)` for `m=p/q` reduced, and `‖S‖=2L_x c(m)`.

| `m` | `c(m)=ε_X` | `‖S‖/L_x=2c(m)` | float `c(m)` | prior finite exact check |
|---|---|---|---|---|
| `1/2` | `16/273` | `32/273` | `0.058608058608…` | `L_x=4,6,8`: `128/273,192/273,256/273` (report/204) |
| `1/3` | `81/6643` | `162/6643` | `0.012193286166…` | new exact `L_x=4` |
| `2/3` | `1296/8113` | `2592/8113` | `0.159743621348…` | new exact `L_x=4` |
| `1/5` | `625/391251` | `1250/391251` | `0.001597440007…` | new exact `L_x=4` |
| `4/5` | `160000/616161` | `320000/616161` | `0.259672390820…` | `L_x=4: 2.07737913`, `L_x=6: 3.11606869` (report) |
| `3/4` | `20736/92833` | `41472/92833` | `0.223368845131…` | new exact `L_x=4` |
| `2/5` | `10000/400881` | `20000/400881` | `0.024945058509…` | new exact `L_x=4` |

At `m=1/2`, the exact formula gives `‖S‖` at `L_x=4,6,8,10,…` equal to `128/273, 64/91, 256/273, 320/273,…`; `ε_X=16/273` is exactly constant in `L_x`, and the `L_x`-linear slope `32/273` is exact. At `m=4/5`, `‖S‖(4)/4=2.07737913/4=0.51934478=2c(4/5)`, `‖S‖(6)/6=3.11606869/6` equals the same slope.

### 3.3 Corollaries for mass-gap routeI testbed tables

1. **All-length `(BL)` failure with uniform `(X_avg)` (`PROVED`, 2D tube).** Since `n'=2`, `C_∂=‖S‖/n'=L_x c(m)→∞` linearly, while `(X_avg)` holds with the exact `L_x`-independent `ε_X=c(m)<1` for every `m∈(0,1)`. This closes the all-`L_x` analytic gap left by report/204 and gives an exact rational separator between unnormalized `(BL)` and normalized `(X_avg)` in a 2D gauge model.
2. **Exact weak-coupling law (`PROVED`).** `c(m)=m^4−m^8+O(m^{12})`, `2L_x c(m)=2L_x m^4+O(L_x m^8)`. At `n'=2`, `n'ε_X=2c=2m^4+O(m^8)`, matching the report numerical weak-coupling observation `n'ε_X=2m^4` and the `L_x=4` row `‖S‖≈8m^4`. This is an exact `m^4` law at fixed `n'=2`, not a 4D `p=1` scaling statement.
3. **Topological/holonomy sector separation (`PROVED`).** The `w`-odd (global horizontal holonomy) sector is invisible to `S` (`M_x=0`), while `A=2L_x I`; the top generalized eigenvalue `ε_X` lives entirely in the `w`-even sector, where `S` is exactly proportional to `A`. The norm `‖S‖` is carried by the explicit delocalized vector `F_*(V)=χ_all(V)/ν(V)` with all single-coordinate conditional expectations zero, giving `‖A_even‖=2L_x`. This is an exact low-dimensional mechanism: extensivity of `S` comes from the same local proportionality as `A`, so normalizing by `A` cancels the volume growth.
4. **Not a 4D Wilson theorem.** The geometry `Λ_{L_x×2}` is a degenerate sub-legal tube (`Ly=2`, coarse `Ly_c=1`), and the model is Z2 gauge, not 4D SU(2) Wilson. Actual 4D SU(2) Wilson `(BL)`, `p=1` `(X_avg)`, pinning/intermediate-law `(H2)` remain `OPEN`.

---

## 4. Verification and reproducibility

All code is pure Python 3 stdlib (`fractions` only), deterministic, and reads no external files for the packaged checker.

| File | Purpose | Result |
|---|---|---|
| `checks.py` → `checks.log` | Exact polynomial proof of `λ(L,R;t)=t²/(1+t²+t⁴)` for all four `(L,R)`; rational evaluations at `m=1/2,1/3,2/3,1/5,4/5,3/4,2/5`; `c(m)=p⁴q⁴/(p⁸+p⁴q⁴+q⁸)`; explicit `F_*` kernel checks for `L_c=2..5` | **58 PASS, 0 FAIL** |
| `inspect_tube.py`, `check_prop.py`, `check_blocks.py`, `check_percube3.py`, `c_m_values.py`, `lam_check.py`, `lam_poly2.py`, `A_topeig_vec.py` | Exploration/independent checks against report/204 exact rational tube data (`L_x=4,6,8`), per-cube channel identity, rational `c(m)` values, and local variance ratio | logs/printed outputs match (0.1)-(0.2) exactly |
| finite exact tube data (internal report/204 `z2_tube_{4,6,8}_exact.json`) | Independent exact rational `S,A` at `L_x=4,6,8`, `m=1/2` and `m=4/5`; checked `S=c(m)A` on `w`-even (all entries) and rank/nullity of `A_even−2L_x I` = `1` | matches Theorem 3.1 |

The packaged proof (`checks.py` Part A) is self-contained: it constructs the rational function `λ(L,R;t)` from the exact 2×2 sums (2.5)-(2.6) and verifies the cross-multiplied polynomial identity
`(t²/(1+t²+t⁴))(1−μ_c²) = E[μ_f²]−μ_c²` for all `L,R∈{±1}` with zero residual. Thus the theorem does not rest on numerical fit or finite-`L_x` extrapolation.

---

## 5. Red-team audit, scope, and inherited constants

1. **No extrapolation error.** The all-`L_x` result is proved by the local Lemma 2.2 (`PROVED` symbolically) plus the trivial upper bound `A_even≤2L_x I` and explicit eigenvector `F_*`; it does not rely on checking `L_x=4,6,8` alone.
2. **Factor/convention audit.** `A` includes both `a_y=0,1` copies and both `a_x` alignments per `V_j`, giving `A_even=4Σ_j(I-P_j)` and `‖S‖=2L_x c(m)`. At `L_x=4,m=1/2`: `2L_x=8`, `8·16/273=128/273`, matching the independent exact `S` eigenvalue in `z2_tube_4_exact.json` and report/204. At `m=4/5`: `L_x=4` gives `8·160000/616161=1280000/616161=2.07737913…`; `L_x=6` gives `12c=3.11606869…`, matching report. No factor-2 discrepancy remains.
3. **Earlier finite claims checked.** report/204 `ε_X=16/273`, `‖S‖=32L_x/273` at `L_x=4,6,8`, `m=1/2` and `‖S‖/L_x` constancy at `m=4/5` are confirmed; the open status "all-`L_x` analytic tube formula" is now `PROVED` for all even `L_x≥4` and all `m∈(0,1)`.
4. **Scope limits stated once.** `Λ_{L_x×2}` is a sub-legal degenerate 2D Z2 gauge tube; no actual 4D SU(2) Wilson measure, no continuum, no a Clay-level result/a candidate result is claimed. `(BL)`/`(X_avg)`/`(H2)` for actual 4D SU(2) Wilson remain `OPEN`.

---

## 6. Credit and prior inputs

Internal prior testbed setup and finite certificates: `research/XAVG_TOYS.md` (report) for the 2D Z2 tube setup and weak-coupling observations `n'ε_X=2m^4`; `the working archive` and `the working archive` (and their exact JSON/rational data) for the exact `L_x=4,6,8` certificates `ε_X=16/273`, `‖S‖=32L_x/273` and the explicit "all-`L_x` analytic tube formula `OPEN`" item; `research/XAVG_DIRECT.md` / `research/XAVG_RP.md` for the pinned `(X_avg)`/`(BL)` operator definitions and `S≤ε_XA` equivalence. No external literature was needed; no external code or data was copied. All new algebra, proofs, and code in this report were produced in this slot.

**Public submission:** candidate report submitted privately to the wave integrator inbox; `the public repository` was not edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
