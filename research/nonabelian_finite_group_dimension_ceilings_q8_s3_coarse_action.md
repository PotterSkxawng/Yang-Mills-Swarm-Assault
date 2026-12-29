# Nonabelian finite-group dimension ceilings and exact `Q_8`/`S_3` block-spin and coarse-action testbeds

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims and labels** | **PROVED (exact finite-group theorem).** For any finite gauge group `G` on a connected spatial graph with `V` vertices and `E` edges, the dimension of the gauge-invariant spatial-link Hilbert space is `dim H_Gamma = sum_{[h] in Conj(G)} |C_G(h)|^{E-V}`. On an `n`-dimensional spatial torus `S^n` (`V=S^n`, `E=n S^n`) this is `dim H_{S^n} = sum_{[h]} |C_G(h)|^{(n-1)S^n}`, reducing to `q^{(n-1)S^n+1}` for abelian `G=Z_q`. **PROVED / CERTIFIED EXACT (rational and integer arithmetic).** (1) Exhaustive gauge-orbit enumeration matches the formula on small `Z_2`, `S_3`, `Q_8`, `D_4` tori (including 2D/3D torus shapes). (2) Exact arbitrary-precision dimension ratios and memory-order ceilings `D_coarse^r >= D_fine` (conditional on nonsingularity of the fine blocked operator for the hidden-dimension lower bound) for `Q_8` (the finite subgroup of `SU(2)`, centre `Z_2`), `S_3` (trivial centre), `D_4` and `Z_2`: e.g. 2+1D `Q_8`, `L=2, S=1`: fine `8960` vs coarse `28` (ratio `320`, `r>=3`); `S_3`: fine `1393` vs coarse `11` (ratio `1393/11`, `r>=4`, not a group-power ratio); 4D `Q_8`: fine `562962838323200` vs coarse `176` (ratio `3.19865e12`, `r>=7`); 4D `S_3`: fine `2821153019713` vs coarse `49` (ratio `5.75746e10`, `r>=8`); 4D `Z_2`: `131072` vs `8`, `r>=6` (prior finite-abelian value recovered). (3) Exact 2D `Q_8` and `S_3` holonomy transfer matrices at rational positive class weights: `T_S = T_1^S` exactly for `S=1..4`; symmetric, strictly positive, class-invariant, row sum `(sum w)^S`; rank equals the number of conjugacy classes (5 for `Q_8`, 3 for `S_3`), with nonsingular restricted class-function transfer (exact determinants `104000` and `270`). Exact all-`L` operator identities `T_{LS}^L = T_S^{L^2}` hold for `(L,S)=(2,1),(2,2),(3,1),(4,1)`; `Q_8` centre-sector (`+`/`-`, centre `Z_2`) traces satisfy the same identities. (4) Explicit fibre-summed coarse kernel `A_1 = |G|^{L^2-1} T_L^L` for `L=2,3`, with exact fibre count `|G|^{L-1}` per holonomy; `A_1` has positive nonconstant entries at `L=2` (`Q_8`: 4 distinct exact values, min `28606464`, max `31232000`; `S_3`: 5 distinct exact values, min `1732104`, max `2012040`). (5) Exact centre-sensitive principal-tuning ray family on `Q_8`: normalized trace formula `Tr(R_N^M)=1+3 q_E^M+q_O^M` (`q_E=(3/2-2 eps)/(3/2+6 eps)`, `q_O=(1/2)/(3/2+6 eps)`) checked against exact matrix traces; along `N_K=2^K`, `M=4^K`, `eps=sigma_K/N_K^2`, the limit is `1+3 exp(-16 sigma/3)` for constant `sigma`, and alternating `sigma_K in {1,2}` gives two distinct subsequential limits differing by `0.014414 > 1e-4`, so ray `(RG-LIM)` fails. **OPEN (scope lock).** Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, and Clay remain `OPEN`. |
| **Scope** | Exact finite-group (`Q_8`, `S_3`, `D_4`, `Z_2`) rational/integer computations and finite-group dimension ceilings for 2D spatial-circle transfer testbeds and 2+1D/4D spatial torus dimensions. No actual 4D `SU(2)` Wilson theorem or counterexample is claimed; finite groups and finite-dimensional spaces cannot supply continuous-Wilson UV-tail, no-escape, or thermodynamic-limit proofs. |
| **Exact constants** | `Q_8` centralizers `(8,8,4,4,4)` on classes `({1},{-1},{+/-i},{+/-j},{+/-k})`; `S_3` centralizers `(6,2,3)` on classes `(1,3,2)`; `D_4` centralizers `(8,4,8,4,4)`; `Z_2` classes `2`, centralizer `2`. `Q_8` 4D `L=2,S=1`: fine `2*8^16+3*4^16=562962838323200`, coarse `2*8^2+3*4^2=176`, `memory r>=7`; 2+1D `L=2,S=1`: fine `8960`, coarse `28`, `r>=3`. `S_3` 2+1D `L=2,S=1`: fine `6^4+2^4+3^4=1393`, coarse `6+2+3=11`, `r>=4`; 4D `L=2,S=1`: fine `6^16+2^16+3^16=2821153019713`, coarse `6^2+2^2+3^2=49`, `r>=8`. Weights: `Q_8` classes `(9,5,2,2,2)` sum `26`; `S_3` classes `(7,2,1)` sum `15`. Class-transfer determinants: `104000` (`Q_8`), `270` (`S_3`). Coarse-kernel factor `|G|^{L^2-1}`: `8^3=512` (`Q_8,L=2`), `6^3=216` (`S_3,L=2`), `8^8`, `6^8` (`L=3`). `Q_8` ray: `c=1/2`, `q_E=(3/2-2eps)/(3/2+6eps)`, `q_O=(1/2)/(3/2+6eps)`, limits `1+3e^{-16 sigma/3}`, alternating-limit gap `3(e^{-16/3}-e^{-32/3})=0.014414...`. |
| **Files** | `REPORT.md` (this note); `checks.py` (pure Python 3 standard library, deterministic, no file reads, no randomness, no network); `checks.log` (**SUMMARY PASS=80 FAIL=0; ALL CHECKS PASSED**). |
| **Public one-line summary** | Exact nonabelian finite-group dimension/memory ceilings and rational `Q_8`/`S_3` transfer-matrix certificates verify all-`L` block-spin identities, nonconstant coarse kernels `A_1`, centre-sector equivariance, and a finite-group ray `(RG-LIM)` failure while actual 4D Wilson remains open. |
| **Opening exploited** | Accepted finite-group/principal-box state: all-`L` straight-path block-spin equivariance and exact composition `B_M B_L=B_{LM}`; the fibre/OS blocked transfer operator and hidden-dimension/memory-order ceiling proved only for finite abelian `Z_q`; exact 2D nonabelian `D_4` operator and `Z_q` coarse-kernel certificates; exact 2+1D `Z_2` fibre/OS operator and constant coarse kernel `A_1` on `1^3`; finite-atom obstruction for finite spatial Hilbert spaces. |
| **Ledger item moved** | Principal-box limit ledger item `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance: moves the computation/certification side from finite-abelian dimension ceilings and `D_4` 2D tests to (i) a proved arbitrary finite-group gauge-orbit dimension theorem with exhaustive witnesses, (ii) certified nonabelian `Q_8` and `S_3` dimension ratios/memory ceilings on 2+1D and 4D torus geometries (including a non-group-power `1393/11` ratio forcing `r>=4` for `S_3`), and (iii) exact 2D `Q_8`/`S_3` all-`L` transfer identities, nonconstant coarse kernel `A_1`, centre-sector equivariance, and a centre-sensitive ray `(RG-LIM)` nonconvergence family. Actual 4D `SU(2)` Wilson targets remain `OPEN`. |

---

## 1. Setting and definitions

Let `G` be a finite gauge group with identity `1`, centre `Z(G)`, conjugacy classes `C`, and centralizer size `c_C = |C_G(h_C)|` for `h_C in C`. A lattice gauge configuration assigns `U_e in G` to each spatial edge `e` of a connected graph `Gamma=(V,E)`. Gauge transformations `h:V->G` act by `U_{uv} -> h_u U_{uv} h_v^{-1}`. The gauge-invariant spatial-link Hilbert space `H_Gamma = L^2(G^E)^{G^V}` has dimension equal to the number of gauge orbits of `G^E`.

For a torus `S^n` with `S^n` vertices and `n S^n` edges, the straight-path block map with integer block factor `L >= 2` is defined on exact rescaled tori `T_{LN}=L T_N` (the floor-compatible ray condition) and satisfies the inherited exact partition/twist identities and action composition `B_M B_L=B_{LM}`. The present note does not reprove those analytic identities; it certifies the nonabelian finite-group dimension and transfer-matrix consequences for the coarse-action/block-spin ledger item.

All computations below use exact `Fraction`/integer arithmetic; floating-point values appear only in printed convergence diagnostics and never in a proof or exact equality check.

## 2. Theorem: nonabelian finite-group gauge-orbit dimension (`PROVED`)

**Theorem 1.** For any finite group `G` and connected graph `Gamma` with `V` vertices and `E` edges,
\[
\boxed{\ \dim H_\Gamma \;=\; \sum_{[h]\in\mathrm{Conj}(G)} |C_G(h)|^{\,E-V}.\ }
\tag{2.1}
\]
In particular, on the `n`-dimensional spatial torus `S^n` (`V=S^n`, `E=nS^n`),
\[
\boxed{\ \dim H_{S^n} \;=\; \sum_{[h]\in\mathrm{Conj}(G)} |C_G(h)|^{\,(n-1)S^n}.\ }
\tag{2.2}
\]

**Proof.** By Burnside's orbit-counting lemma, `dim H_Gamma = |G|^{-V} sum_{h:V->G} |{U in G^E : U_{uv}=h_u U_{uv} h_v^{-1} for all edges}|`. For a connected graph, a fixed link `U_{uv}` exists only if `h_u` and `h_v` are conjugate; hence all `h_v` lie in a single conjugacy class `C`. For each assignment `h:V->C` (there are `|C|^V`), each edge `uv` has exactly `|C_G(h_v)|=c_C` fixed link values (`U_{uv} h_v U_{uv}^{-1}=h_u`), independently, so the fixed-link count is `c_C^E`. Therefore `dim H_Gamma = |G|^{-V} sum_C |C|^V c_C^E`. Since `|C|=|G|/c_C`, this equals `sum_C c_C^{E-V}`. The torus substitution `E=nS^n`, `V=S^n` gives (2.2). QED.

**Remarks.** (i) For abelian `G=Z_q`, every class is a singleton and `c_C=q`, so (2.2) becomes `q * q^{(n-1)S^n}=q^{(n-1)S^n+1}`, exactly the finite-abelian formula. (ii) For `n=1` (2D spatial circle), `E-V=0`, so (2.2) gives the number of conjugacy classes, i.e. the gauge-invariant holonomy data are the conjugacy class of the holonomy. (iii) For nonabelian groups the dimension is not generally a power of `|G|`; e.g. `S_3` on 2D torus `S=2` has dimension `1393`, not a power of `6`. (iv) `Q_8` and `D_4` have the same centralizer pattern (`8,8,4,4,4`), so their dimension counts agree, while their group/irrep structures differ (notably `Q_8` is a finite subgroup of `SU(2)` with a rational 2D irrep; `D_4` has a different class ordering/structure).

**Exhaustive witnesses (`checks.py` A).** Direct orbit enumeration of all `|G|^E` link configurations under all `|G|^V` gauge transformations reproduces (2.1) exactly:
- `Z_2` shapes `(1,1)` -> `4`, `(2,1)` -> `8`;
- `S_3`: `(1,1)` -> `11`, `(2,1)` -> `49`, spatial 3-torus `(1,1,1)` -> `49`;
- `Q_8`: `(1,1)` -> `28`, `(2,1)` -> `176`, `(1,1,1)` -> `176`;
- `D_4`: `(1,1)` -> `28`, `(2,1)` -> `176`.

## 3. Nonabelian dimension ratios and hidden-dimension/memory ceilings

**Corollary 2 (hidden-dimension and memory-order ceiling; finite group).** Let `G` be finite, `n>=2`, `L>=2`, `S>=1`, and suppose the fine spatial-link transfer operator `T_fine` on `H_{(LS)^n}` is nonsingular (or, more generally, has `dim H_{(LS)^n}` nonzero eigenvalues counted with algebraic multiplicity). Let `T_coarse_sl` be any operator on the naive coarse spatial-link space `H_{S^n}` whose power traces reproduce the blocked torus partition functions `Z_{B_L A}(M x S^n)` for all `M>=1`. Then:
1. `dim H_{S^n} < dim H_{(LS)^n}` whenever `(LS)^n > S^n`; no naive coarse spatial-link operator exists.
2. Any finite-dimensional hidden-space operator `widetilde T` reproducing all blocked traces for all `M>=1` obeys `dim K >= dim H_{(LS)^n}`; the fibre/OS operator `T_fine^L` on `H_{(LS)^n}` attains equality.
3. A Markov-order-`r` operator built on `r` coarse spatial-link slices has dimension `(dim H_{S^n})^r`, hence necessarily
\[
\boxed{\ r \ge \min\{r\in\mathbb Z_{\ge0} : (\dim H_{S^n})^r \ge \dim H_{(LS)^n}\}.\ }
\tag{3.1}
\]

**Proof.** By the exact blocked trace identity, `Tr((T_fine^L)^M)=Z_{B_L A}(M x S^n)`. The formal identity `-x d/dx log det(I-xX)=sum_{M>=1} Tr(X^M)x^M` shows that all power traces determine `det(I-xX)`; if `T_fine` is nonsingular, `deg det(I-x T_fine^L)=dim H_{(LS)^n}`, forcing `dim K >= dim H_{(LS)^n}`. The coarse spatial-link dimension is strictly smaller by (2.2) because every centralizer size is `>=1` and exponent `(n-1)S^n` strictly increases. For `r` coarse slices the Hilbert space dimension is `(dim H_{S^n})^r`, giving (3.1). QED.

**Scope caveat.** For compact continuous `SU(2)` the spatial-link Hilbert space is infinite-dimensional and (2.2)/(3.1) do not apply; they are finite-group dimension statements only. For finite groups in 2+1D and 4D the table below gives exact Hilbert-space dimensions unconditionally and memory lower bounds under the stated nonsingularity hypothesis.

| Group | spatial `n` | `L` | `S` | coarse dim `D_c` | fine dim `D_f` | exact ratio `D_f/D_c` | memory `r>=` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `Z_2` | 2 | 2 | 1 | 4 | 32 | 8 | 3 |
| `Z_2` | 3 | 2 | 1 | 8 | 131072 | 16384 | 6 |
| `Q_8` | 2 | 2 | 1 | 28 | 8960 | 320 | 3 |
| `Q_8` | 2 | 2 | 2 | 8960 | 562962838323200 | `6.28307e10` | 4 |
| `Q_8` | 2 | 3 | 1 | 28 | 269221888 | `67305472/7 = 9.61507e6` | 6 |
| `Q_8` | 3 | 2 | 1 | 176 | 562962838323200 | `3.19865e12` | 7 |
| `Q_8` | 3 | 3 | 1 | 176 | `11692013098647224319185139637010444506715522072576` | `6.64319e46` | 22 |
| `S_3` | 2 | 2 | 1 | 11 | 1393 | `1393/11=126.636...` | 4 |
| `S_3` | 2 | 2 | 2 | 1393 | 2821153019713 | `2.02524e9` | 4 |
| `S_3` | 2 | 3 | 1 | 11 | 10097891 | 917990 | 7 |
| `S_3` | 3 | 2 | 1 | 49 | 2821153019713 | `5.75746e10` | 8 |
| `S_3` | 3 | 3 | 1 | 49 | `1047532535594334280743245943246129236087449` | `2.13782e40` | 25 |

Key exact identities certified: `Q_8`: `D_c(3,1)=2*8^2+3*4^2=176`, `D_f(3,2)=2*8^16+3*4^16=562962838323200`, `r=7` since `176^6 < D_f <= 176^7`; `S_3`: `D_c(2,1)=6+2+3=11`, `D_f(2,2)=6^4+2^4+3^4=1393`, `11^3=1331<1393<=14641=11^4`, so `r>=4` (the nonabelian ratio is not an integer group power). All values are recomputed in exact arbitrary-precision integers (`checks.py` B).

## 4. Exact 2D `Q_8` and `S_3` transfer matrices and coarse kernel `A_1`

### 4.1 Definitions

On a spatial circle of `S` links, with gauge-fixed spatial holonomy representatives `U=(1,...,1,h)`, `V=(1,...,1,h')`, and temporal links `W_0,...,W_{S-1} in G`, define the exact rational matrix
\[
T_S[h,h'] = \frac{1}{|G|}\sum_{W_0,\dots,W_{S-1}\in G}\prod_{i=0}^{S-1} w(P_i),
\qquad P_i = U_i W_{i+1} V_i^{-1} W_i^{-1},\ W_S:=W_0,
\tag{4.1}
\]
for a positive class function `w`. We use `Q_8` class weights `w(1)=9`, `w(-1)=5`, `w(+-i)=w(+-j)=w(+-k)=2` (sum `26`), and `S_3` weights `w(1)=7`, `w(transposition)=2`, `w(3-cycle)=1` (sum `15`). Both are positive rational/integer class functions.

### 4.2 Certified exact identities (`checks.py` C)

For both `Q_8` and `S_3`, with `T_S` built directly from (4.1) (including independent literal enumeration for `S=2`):
1. `T_S = T_1^S` exactly as rational matrices for `S=1,2,3,4`.
2. Every `T_S` is symmetric, strictly positive entrywise, and class-invariant in rows and columns; its constant-vector row sum is `(sum w)^S` (`26^S` for `Q_8`, `15^S` for `S_3`), the Perron eigenvalue.
3. The rank of `T_1` equals the number of conjugacy classes (`5` for `Q_8`, `3` for `S_3`), the physical gauge-invariant dimension on a 2D spatial circle; the remaining `|G|-#classes` zero modes are redundant gauge-copy modes of the holonomy representation. The restricted class-indicator transfer matrix is nonsingular with exact determinants `104000` (`Q_8`) and `270` (`S_3`).
4. **All-`L` block-spin operator identity:** for every tested `(L,S)` with `LS<=4`,
\[
T_{LS}^{\,L} = T_S^{\,L^2}
\]
exactly: `(L,S)=(2,1),(2,2),(3,1),(4,1)` for both groups (this includes even `L=2,4` and odd `L=3`; no odd/even restriction appears).
5. **Explicit fibre-summed coarse kernel:** with fibre count `|G|^{L-1}` configurations per holonomy and `L-1` intermediate fine slices,
\[
A_1[h,h'] = |G|^{L^2-1}\,(T_L^L)[h,h']
\tag{4.2}
\]
verified exactly for `L=2,3` for both groups (factor `8^3=512`, `8^8` for `Q_8`; `6^3=216`, `6^8` for `S_3`); the entries of `A_1` are positive and **nonconstant** (`Q_8,L=2`: 4 distinct exact values, min `28606464`, max `31232000`; `S_3,L=2`: 5 distinct exact values, min `1732104`, max `2012040`).
6. **Coarse action composition:** `B_M B_L = B_{LM}` exactly at the transfer level since `(L^2)(M^2)=(LM)^2` (`(L,M)=(2,2),(2,3),(3,2)` checked), and the iterated coarse actions `A_K=B_2^K` obey `T_{4^K S}=T_S^{4^K}` (`K=1,2,3`, `S=2` checked exactly).

### 4.3 `Q_8` centre sectors

`Q_8` has centre `{1,-1}`. Left translation `h -> z h` (`z=-1`) commutes with `T_S`; `T_S[z h,z h']=T_S[h,h']` holds for `S=1..4`. The centre Fourier projection `P_s=(I+s L_z)/2` (`s=+1,-1`) splits the `8`-dimensional holonomy-function representation into two `4`-dimensional sectors. Exact sector traces `tr_s(T)=(tr T + s sum_h T[z h,h])/2` satisfy `tr_+ + tr_- = tr`, and the exact all-`L` trace identities hold sectorwise for `(L,S)=(2,1),(2,2),(3,1)`. The three zero modes of `T_S` lie outside the nonzero spectrum; all positive eigenvalues are carried by the conjugacy-class modes.

## 5. Exact centre-sensitive principal-tuning ray `(RG-LIM)` on `Q_8`

On the 2D `Q_8` spatial-circle transfer matrix `T_1`, take the class-function principal-tuning family
\[
w_N(1)=1,\qquad w_N(-1)=c=\tfrac12,\qquad w_N(g)=\varepsilon=\frac{\sigma}{N^2}\quad(g\notin\{1,-1\}),
\qquad \lambda_N=\sum_g w_N(g)=\frac32+6\varepsilon .
\tag{5.1}
\]
Let `R_N = T_1(w_N)/\lambda_N`. On the `8`-dimensional holonomy-function space the class-function subspace has dimension 5: the constant mode (eigenvalue `1` after normalization), an odd mode (`L_z=-1`, normalized eigenvalue `q_O=(1-c)/\lambda_N`), and three even mean-zero modes (normalized eigenvalue `q_E=(1+c-2\varepsilon)/\lambda_N`), with three zero modes. Hence for every `M>=1`,
\[
\boxed{\ \operatorname{Tr}(R_N^M)=1+3\left(\frac{\frac32-2\varepsilon}{\frac32+6\varepsilon}\right)^M
+\left(\frac{\frac12}{\frac32+6\varepsilon}\right)^M.\ }
\tag{5.2}
\]
This formula is verified exactly against direct rational matrix powers of `R_N` for `K=1,2` (`N=2^K`, `M=4^K`, `sigma=1,2`).

Along the ray `N_K=2^K`, `M=N_K^2=4^K`, with `varepsilon_K=sigma_K/N_K^2`:
\[
q_E^{M}\longrightarrow e^{-8\sigma/(1+c)}=e^{-16\sigma/3},\qquad
q_O^{M}\longrightarrow 0\quad(q_O\to 1/3).
\]
Thus for a constant `sigma_K -> sigma` the normalized trace converges to `1+3 e^{-16 sigma/3}` (e.g. `1.014484` for `sigma=1`, `1.000070` for `sigma=2`), while alternating `sigma_K in {1,2}` yields two distinct subsequential limits whose gap is `3(e^{-16/3}-e^{-32/3})=0.014414 > 1e-4`. Hence ray `(RG-LIM)` fails for the alternating tuning. Because the spatial Hilbert space of a finite group is finite-dimensional, this family has finitely many nonzero atoms; it cannot certify `(P)` or any infinite-atom/UV-tail statement, and is a finite-group 2D testbed only.

## 6. Toy-to-Wilson scope and overclaim audit

- **No actual 4D Wilson result is claimed or implied.** The dimension theorem (2.2) is a finite-group statement; for compact continuous `SU(2)` the spatial-link Hilbert space is infinite-dimensional and no such dimension count applies. The 2D `Q_8`/`S_3` transfer matrices are finite-dimensional benchmarks; their finite spatial Hilbert space forces finite atoms and cannot prove non-escape `(P)`, ray `(RG-LIM)` convergence for continuous Wilson, or any UV-tightness exponent.
- **Conditional dimension ceiling.** The hidden-dimension/memory bound (3.1) requires a nonsingular fine transfer operator (or the stated full nonzero-eigenvalue count); the Hilbert-space dimensions in the table are unconditional exact integers, the hidden-dimension lower bound is conditional as stated.
- **No toy-to-Wilson overclaim found in the exploited inputs.** The accepted ledger state used here explicitly keeps actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, and Clay `OPEN`; the present report preserves that lock and introduces no promotion of finite-group, 2D, or finite-dimensional results to Wilson.
- **Relation to sibling work.** This computation lane is complementary to the proof/formalization lanes (which cover the finite-abelian ceiling and general straight-path algebra), the audit/referee lanes, and the consumer/floor/scout lanes; no duplicate proof claim is made.

## 7. Reproducibility and check summary

From this directory:
```sh
python3 checks.py > checks.log
```
Pure Python 3 standard library (`fractions`, `math`, `time`), deterministic, no file reads, no randomness, no network. `checks.log` ends `SUMMARY PASS=80 FAIL=0` and `ALL CHECKS PASSED` (runtime about `8.1 s`).

Coverage:
- **A (dimension theorem):** Burnside/centralizer formula; brute-force orbit counts for `Z_2`, `S_3`, `Q_8`, `D_4` on 2D/3D small tori (`(1,1),(2,1),(1,1,1)` shapes); isotropic exponent identity; `n=1` class-number reduction; abelian reduction to `q^{(n-1)S^n+1}`.
- **B (dimensions/ceilings):** exact dimension table for `Z_2,Q_8,S_3` with `n=2,3`, `L=2,3`, `S=1,2`; exact arithmetic verification of the headline integers and memory inequalities (`Q_8` 4D `r>=7`, `S_3` 2+1D `r>=4`, `Q_8` 2+1D `r>=3`, `S_3` 4D `r>=8`, `Z_2` 4D `r>=6`).
- **C (transfer matrices/coarse kernel):** group axioms/class data; direct vs fast `T_S` at `S=2`; `T_S=T_1^S` `S=1..4`; symmetry/positivity/class invariance/row sums; rank `=#classes`; exact nonsingular restricted class transfer (determinants `104000`, `270`); all-`L` operator identity `T_{LS}^L=T_S^{L^2}`; fibre counts `|G|^{L-1}`; explicit coarse kernel `A_1=|G|^{L^2-1}T_L^L` for `L=2,3` and positive nonconstant entries; `B_M B_L=B_{LM}` and iterated `A_K` exponent checks.
- **D (centre/ray):** `Q_8` centre element, left-translation invariance, sector-trace additivity and sectorwise all-`L` identities; exact principal-tuning trace formula against matrix powers; constant-`sigma` limits; alternating-tuning gap.
- **E (scope):** finite-group/finite-dimensional testbed lock and actual 4D `SU(2)` Wilson `OPEN` lock.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
