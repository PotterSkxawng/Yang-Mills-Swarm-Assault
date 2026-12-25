# Unbounded Seam-Link Rank and Representation No-Gos for the SU(2) Wilson Sheet Gas (C09-L4)

## Integrator card

- **Exact claims / labels:**
  1. **Local seam tensor and positive loop-gas/FK obstruction, sharpened - `PROVED` (exact rational algebra); `COUNTEREXAMPLE` to the stated positive local class.** The 4-fundamental SU(2) seam tensor is `T = P0⊗P0 + (1/3) P1⊗P1` on all 256 index tuples, and the four pairing tensors `A,B,C,D` are linearly independent over `Q` (rank 4). Hence the pairing-basis coefficient vector `(1/3, 1/3, -1/6, -1/6)` is unique, with exactly two negative channels, positive mass `2/3`, and **minimal negative pairing mass `1/3`**. Exact `6j` value `{1/2 1/2 1; 1/2 3/2 1} = -1/3` and exact twice-spin `1..4` scan `363` nonzero / `180` negative re-verified. The Temperley-Lieb fundamental loop weights are `tr(J^q) = 2(-1)^{q/2}`, so the closed 2-strand loop weight is `-2κ < 0` for every positive loop fugacity `κ>0`. Since `t_{1/2}(beta)=2I_2(beta)/I_1(beta)>0` for every `beta>0`, no positive local `delta`-pairing / standard-loop-gas / positive-fugacity FK random-cluster tensor can equal the SU(2) Wilson seam tensor at any `beta>0`.
  2. **Unbounded seam-link flattening rank - `PROVED` (new exact algebra); `COUNTEREXAMPLE`/no-go to all finite-state, finite-bond-dimension, finite-rank-factorized link representations.** For the exact degree-3 link-matching weight `L(k1,k2,k3) = 2^m/(m+1)! nadm(k1,k2,k3)`, the infinite matrix `(L(a,b,c))_{a;(b,c)}` has infinite rank over `Q`. Explicitly, for every `R>=1`, the `R×R` minor with rows `a=2r` and columns `(b,c)=(j,j)` (`r,j=1..R`) is upper triangular: `L(2r,j,j)=0` for `j<r` and `L(2r,r,r)=2^{2r}/(2r+1) != 0`; hence determinant `∏_{r=1}^R 2^{2r}/(2r+1) != 0` and rank `R`. All minor entries have even total sheet count `2(r+j)`, so parity does not evade the obstruction. Consequently no finite `D` admits `L(a,b,c)=Σ_{α=1}^D f_α(a) g_α(b,c)`; in particular no finite-state edge-colouring / finite-bond-dimension tensor-network / finite-rank seam-factorized loop or cluster representation reproduces the exact SU(2) Wilson link weights, even with signed weights. This strictly strengthens the prior degree-2-normalized (`D=1`) obstruction `R(t)>=sqrt(3)*2^{t-1}`; exact values `R(1)^2..R(6)^2 = 3, 14.6939, 77.7778, 422.691, 2325.04, 12872.6` re-certified.
  3. **Representation classification and unique remaining lemma - `PROVED` obstruction/classification; `CEILING` local criteria; `PROVED-CONDITIONAL` surviving bridge; `OPEN` missing tail lemma and actual Wilson.** Independent exact re-certification of the 78-cube compatibility graph (1062 edges, degree histogram `{22:12,24:48,34:6,42:12}`, 12 maximal link cliques `K_11`, 356 maximal cliques, independence polynomial `P_78 = 1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8`, 8 simple positive roots of `P_78(-x)`, `r_min ∈ [0.024190252493510478,0.024190252493511366]`) gives: at `beta=2.2`, `w_cube ∈ [0.040165819655058,0.040165819655778]`, `w_cube/r_min > 1.66`, `P_78(-w_cube)<0`; all five local threshold weights (KP, Shearer, Fernández-Procacci, local-zero, regular-tree) lie strictly below `w_cube(2.2)` (max ratio `0.896332`), so every local scalar criterion stops at `beta <= 2.1449403 < 2.2`. Parity (`F` even) is already satisfied by single cubes (`F=6`) and doubled cubes (`F=12`) and does not alter this. The `F=18` cap census re-summed exactly to `11491264/27` (4,056 caps, `k0`-sum 31,632), with 24 anomalous embedded caps of weight `3` versus normal embedded weight `260/27` at the same link/base profiles, refuting profile-only/degree-2-scalar weights. The only surviving positive-term description is the full **infinite-dimensional vector-valued sheet/surface polymer gas** with activities `w_0(K)>0` and exact `L(kvec)`. Its closure reduces to the single missing lemma `(T_168)` below; conditional on it, the corrected fixed-`beta` certificate at `beta_W=55615/100000` has exact total `0.014991710657798652 < 0.015`, margin `8.289342e-6`, `T_0=11608`, lattice gap `>= 5.8356204651e-5`. No crossover or actual 4D Wilson claim is made.
- **Scope:** Fixed-coupling 4D SU(2) strong-coupling sheet/link-tensor algebra and the exact 78-cube local graph only. No actual 4D SU(2) Wilson weak-coupling, continuum, mass-gap, or Clay theorem is claimed. The infinite-rank theorem rules out finite-state/finite-bond-dimension/finite-rank link representations; it does not rule out infinite-dimensional or nonlocal resummations.
- **Constants:** Pairing negative mass `1/3`; `L(2r,r,r)=2^{2r}/(2r+1)`; `L((2)^r)=4/3, 8/3, 8, 1088/45, 4832/63` for `r=2..6`; `r_min` bracket above; `w_cube(2.2)` bracket above; `max local threshold weight / w_cube(2.2) = 0.896332`; `caps18` aggregate `11491264/27`; conditional total `0.014991710657798652`, margin `8.289342e-6`, `T_0=11608`, gap `5.8356204651e-5`. Full machine-checked record in `checks_summary.json` and `checks.log`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`, `checks_summary.json` (pure Python 3 standard library; 31 PASS / 0 FAIL; exact `int`/`Fraction` decisions; ~1.3 s CPU).
- **One-line public summary:** Exact SU(2) Wilson seam weights have infinite flattening rank at a degree-3 link, ruling out positive local loop-gas, finite-state, finite-bond-dimension and finite-rank representations and reducing the surviving positive-term sheet polymer gas to one explicit weighted all-order tail lemma.
- **Opening exploited:** Prior Wave-39 C09-L4 representation dichotomy and local ceiling ladder (`earlier report`), exact seam-link algebra and unbounded normalized-ratio obstruction (`earlier report`), exact `F=18` cap census/anomaly (`earlier report`), parity/degree-2/consumer certificate package (`earlier report`, `earlier report`, `earlier report`, `earlier report`), support-count erratum (`earlier report`), and live Wave-40 sibling claims (`earlier report/162/163/169/171/172/173/175/178/179`). All load-bearing constants above were independently re-derived in `checks.py`.
- **Ledger item moved:** **C09-L4** moves from "dichotomy plus one missing lemma" to a sharpened representation classification: positive local `delta`-pairing/FK loop-gas branch **obstructed for all `beta>0` with minimal negative pairing mass `1/3`** (`PROVED`/`COUNTEREXAMPLE`); **all finite-state, finite-bond-dimension, finite-rank seam-factorized, profile-only and degree-2-scalar branches obstructed/refuted** (`PROVED`/`COUNTEREXAMPLE`); local KP/Shearer/Fernández-Procacci/clique/local-zero/tree criteria **capped at `beta <= 2.1449403 < 2.2`** (`PROVED` finite graph/Sturm, `CEILING`); the sole survivor is the **infinite-dimensional vector-valued sheet polymer gas**, whose closure is precisely the single named lemma `(T_168)` (**`OPEN`**) and which yields the fixed-coupling conditional `(M°)` box at `beta_W=55615/100000` (`PROVED-CONDITIONAL`). Actual 4D SU(2) Wilson weak-coupling/existence remains **`OPEN`**.

---

## 1. Setting and exact objects

Let `beta = beta_W` be the 4D SU(2) Wilson lattice coupling and `u = u(beta) = I_2(beta)/I_1(beta)`. Strong-coupling expansion in characters organizes connected closed sheet components `K` into a polymer gas with positive activities `w_0(K)` carrying face sheet numbers `k_p`, monodromies `mu_p`, and link-matching factors at each link `ell` with incident sheet vector `k_ell = (k_1,...,k_r)`:

```
L(k_1,...,k_r) = 2^m / (m+1)! * nadm(k_1,...,k_r),   m = (1/2) sum_i k_i,
```

where `nadm(kvec)` is the number of perfect matchings of `2m` coloured corners with no equal-colour pair. For degree 2, `L(k,k)=2^k/(k+1)`; for degree 3 and `2m=a+b+c`, writing `x=(b+c-a)/2`, `y=(a+c-b)/2`, `z=(a+b-c)/2` (nonnegative integers),

```
L(a,b,c) = 2^m / (m+1)! * a! b! c! / (x! y! z!),   m=x+y+z.
```

The prior C07/report and C09/report campaign supplies the exact seam tensor/6j/TL algebra, the exact 78-cube compatibility graph and local criteria ladder, the parity lemma (`F=sum_p k_p` even for closed sheet boundaries), the exact `F<=18` one-doubled-plaquette cap census, and the corrected fixed-coupling conditional certificate. The present note asks the C09-L4 representation question with new exact algebra and independently re-certified constants: which local/finite-state/cluster/loop-gas/Shearer/clique/parity/non-KP descriptions can represent this actual Wilson sheet gas, where do they fail, and what is the minimal remaining lemma?

All checks below are in `checks.py` (pure Python 3 stdlib, exact `int`/`Fraction` decisions; floats only for display). `checks.log` records **31 PASS / 0 FAIL**; `checks_summary.json` stores the machine-readable constants.

## 2. Local seam tensor and positive loop-gas obstruction (Theorem 1)

**Theorem 1 (`PROVED` exact rational algebra; `COUNTEREXAMPLE` to the positive local loop-gas/FK class).**

1. Define the four local pairing tensors on `(C^2)^{⊗4}` (indices `a,b,c,d,e,f,g,h ∈ {0,1}`):

   ```
   A = delta_ae delta_cg delta_bf delta_dh,
   D = eps_ac eps_eg eps_bd eps_fh,
   B = eps_ac eps_eg delta_bf delta_dh,
   C = delta_ae delta_cg eps_bd eps_fh.
   ```

   The exact 4-fundamental SU(2) seam tensor is

   ```
   T = (1/3) A + (1/3) D - (1/6) B - (1/6) C
     = P0⊗P0 + (1/3) P1⊗P1,
   ```

   where `P0` is the antisymmetric singlet projector and `P1=I-P0`. On all `2^8=256` index tuples, both expressions agree (0 mismatches). The vector space `span_Q{A,B,C,D}` has dimension 4 (exact row reduction rank 4), so the coefficient vector `(1/3, 1/3, -1/6, -1/6)` is unique. Every pairing-basis loop-gas representation of `T` therefore has exactly two negative pairing channels, total positive pairing weight `2/3`, and **total negative pairing weight `1/3`**; no nonnegative pairing-basis representation exists.
2. In twice-spin labels, `{1/2 1/2 1; 1/2 3/2 1} = -1/3` (sign `-1`, square `1/9`). An exact scan over twice-spin labels `{1,2,3,4}^6` has `363` nonzero symbols, `180` negative, re-certifying the inherited sign census.
3. For `J = [[0,1],[-1,0]]`, exact `2×2` matrix powers give `tr(J^q)=2(-1)^{q/2}`; in particular the closed 2-strand fundamental loop has weight `-2`. With any positive loop fugacity `kappa>0`, the weight is `-2 kappa < 0`.
4. The Wilson seam scalar at any positive coupling is `t_{1/2}(beta) T` with `t_{1/2}(beta)=2I_2(beta)/I_1(beta)>0` (all Bessel series terms positive for `beta>0`). Because `t_{1/2}(beta)>0`, both the negative pairing coefficients and the negative closed-loop weight persist at every `beta>0`. Therefore no positive local `delta`-pairing loop gas, standard positive-fugacity loop gas, or positive-weight FK random-cluster pairing tensor can represent the SU(2) Wilson seam tensor at any `beta>0`.

**Scope.** This is an obstruction to the natural local positive pairing/FK class at a seam link. It does not exclude signed loop gases, positive spin-channel decompositions (`P0⊗P0 + (1/3)P1⊗P1` has positive spin-channel coefficients `(1,1/3)`), or nonlocal representations. It kills the positive local loop-gas/FK branch of C09-L4 and explains why any surviving positive-term representation must be a surface/sheet polymer gas.

## 3. Unbounded flattening rank of the seam link weight (Theorem 2)

**Theorem 2 (`PROVED` exact algebra; no-go to finite-state/finite-bond-dimension/finite-rank link representations).**

Let `L(a,b,c)` be the exact degree-3 seam link weight above. For every integer `R>=1`, consider the `R×R` matrix with rows indexed by `a=2r` (`r=1..R`) and columns indexed by `(b,c)=(j,j)` (`j=1..R`):

```
M_R[r,j] = L(2r, j, j),   1 <= r,j <= R.
```

For `j<r`, the triangle admissibility condition of `nadm(2r,j,j)` fails (`x=(j+j-2r)/2=j-r<0`), so `L(2r,j,j)=0`. For `j=r`, `m=2r`, `x=0`, `y=z=r`, and

```
L(2r,r,r) = 2^{2r}/(2r+1)! * (2r)! (r!)^2 / (0! (r!)^2) = 2^{2r}/(2r+1) != 0.
```

Hence `M_R` is upper triangular with nonzero diagonal, so

```
det(M_R) = ∏_{r=1}^R 2^{2r}/(2r+1) != 0,   rank(M_R) = R.
```

The full flattening matrix `(L(a,b,c))_{a;(b,c)}` therefore has infinite rank over `Q`. All nonzero entries of `M_R` have total sheet number `a+b+c = 2r+2j`, which is even; the infinite-rank obstruction lives entirely inside the parity-even sector.

**Representation consequences (`PROVED` no-go).**

1. No finite `D` admits a finite-rank factorization
   `L(a,b,c) = Σ_{α=1}^D f_α(a) g_α(b,c)` for all positive integers `a,b,c`; otherwise the flattening rank would be at most `D`. In particular no finite-state edge-colouring or finite-bond-dimension tensor-network / matrix-product-state link tensor with `D` states per leg can reproduce the exact SU(2) Wilson seam link weights. This holds for signed weights as well: the obstruction is rank, not positivity.
2. This strictly strengthens the prior `D=1` degree-2-normalized obstruction: the all-twos normalized ratio `R(t) = L(2t,2t,2t)/L(2t,2t)^{3/2}` satisfies `R(1)^2=3` and `R(t)^2 >= 3·4^{t-1}` for `t=1..6` (exact values `3, 14.6939, 77.7778, 422.691, 2325.04, 12872.6`), so no scalar degree-2-normalized factor can work; Theorem 2 excludes any finite-dimensional multi-state repair at a degree-3 link.
3. The exact all-twos weights `L((2)^r)` for `r=2..6` are `4/3, 8/3, 8, 1088/45, 4832/63`, and the vector-valued examples `L(2,2,2)=8/3`, `L(1,2,3)=2`, `L(1,1,4)=0` confirm that `L` is not a function of `(r,m)`. The closed identity `L(a,b,a+b)=2^{a+b}/(a+b+1)` also holds for `1<=a,b<=7`.

**Scope.** The theorem excludes any link representation whose dependence on one incident leg has finite rank across the leg-vs-other-legs cut (finite bond dimension/state space). It does not exclude infinite-dimensional or nonlocal representations; the exact sheet gas itself necessarily uses the infinite-dimensional vector label `k` at each leg.

## 4. Representation classification and the single remaining lemma (Theorem 3)

**Theorem 3 (`PROVED` classification/obstructions; `CEILING` local criteria; `COUNTEREXAMPLE` to profile-only; `PROVED-CONDITIONAL` surviving bridge; `OPEN` missing lemma and actual Wilson).**

Combining Theorems 1-2 with independent exact checks of the inherited local graph, parity, cap census, and conditional certificate:

1. **Killed: positive local loop-gas/FK branch.** No positive local `delta`-pairing/loop-gas/FK random-cluster representation of the actual SU(2) Wilson seam tensor exists at any `beta>0` (Theorem 1).
2. **Killed: finite-state / finite-bond-dimension / finite-rank factorized seam representations.** No finite-dimensional local alphabet, finite tensor-network bond dimension, or finite-rank `L` factorization can produce the exact vector-valued link weights (Theorem 2), even with arbitrary signs and even in the parity-even sector.
3. **Capped: local scalar cluster/KP/Shearer/Fernández-Procacci/clique/local-zero/regular-tree criteria.** Exact re-certification of the 78-cube compatibility graph `G_78`:
   - 78 vertices, 1062 edges, degree histogram `{22:12, 24:48, 34:6, 42:12}`, 12 maximal link cliques `K_11`, 356 maximal cliques (max size 11);
   - exact independence polynomial `P_78(w) = 1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` (532,956 independent sets; `alpha=8`);
   - `P_78(-x)` has exactly 8 simple positive roots; nearest zero bracket `r_min ∈ [0.024190252493510478,0.024190252493511366]`;
   - exact Bessel enclosure at `beta=2.2` gives `w_cube ∈ [0.040165819655058,0.040165819655778]`, so `w_cube/r_min > 1.66` and `P_78(-w_cube)<0`;
   - all five threshold weights (KP, Shearer, FP, local-zero, regular-tree) are strictly less than `w_cube(2.2)` (max threshold ratio `0.896332`), hence every corresponding `beta` threshold is `< 2.2` (largest inherited bracket upper endpoint `2.1449403`).
   - Parity (`F` even) is already satisfied by single cubes (`F=6`) and doubled cubes (`F=12`), so parity does not shrink the local cube graph or lift this ceiling. These are method/representation ceilings, not no-gos for arbitrary nonlocal resummations or for Wilson at crossover `2.2`.
4. **Refuted: profile-only / degree-2-scalar weights.** Re-summing the exact `F=18` one-doubled-plaquette cap census from `caps18.json` (read-only; 6 subgroups, 4,056 caps, `k0`-sum 31,632) gives `Σ k0(S)·conn_w(S) = 11491264/27`. The 24 anomalous embedded caps have `conn_w=3` while 960 normal embedded caps with the identical link-degree/base profiles `((2,32),)`/`((2,28),(3,4))` have `conn_w=260/27`. Thus no link-degree-profile-only or per-plaquette scalar activity determines the seam/cap weight; the full incidence topology and vector `k` are required.
5. **Surviving positive-term representation and unique remaining lemma.** The only surviving positive-term description is the full **vector-valued sheet/surface polymer gas** with monodromy-dependent positive activities `w_0(K)` and exact infinite-dimensional link-matching weights `L(k_1,...,k_r)`. Its finite low shells through one doubled plaquette are exact; parity and local graph data are exact. Closure of the fixed-coupling conditional bridge requires one named missing lemma:

   > **Lemma `(T_168)` (weighted degree-aware all-order seam/mixed-k multi-sheet tail; `OPEN`).** At `beta_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000`, with `q_eff=q_s(1-F_s)^{-2}`, `Psi=(1-2F_s/3)^{-1}`, and exact sheet-component weights `w_0(K)`, the link-centered non-embedded tail majorant satisfies
   > `R_G2 := sup_ell Σ_{K∋ell, K∉E_{1/2}} w_0(K) q_eff^{n(K)} Psi^{|L(K)|} <= S_emb + R_low + R_tail`,
   > where the explicit right-hand side is
   > `S_emb = 12 Σ_{n∈{6,10,12,14,16,18,20,22}} N_p(n) x^n + 12 κ (μ_117 x)^24/(1-(μ_117 x)^2)` with `x=u q_eff Psi^2`, `N_p(12,16)=(80,2728)` corrected and `N_p(18,20,22)=(23508,80480,551408)` quoted, `R_low = R_base + R_caps12 + R_caps16 + R_caps18` (repaired cap classes), and `R_tail = (12/5)(5x)^18/(1-25x^2)`; equivalently the all-order seam/mixed-`k` component sum is bounded by that explicit positive-term envelope. Finite-shell completeness through the repaired cap classes and the quoted shells is part of the same lemma.

   Conditional on `(T_168)` (and the finite shell inputs), exact Fraction Bessel enclosures reproduce the corrected certificate: total `0.014991710657798652 < 0.015`, margin `8.289342e-6`, first wrapping `T_0=11608`, exact lattice gap lower bound `>= 5.8356204651e-5`. Without `(T_168)`, no actual-Wilson strong-coupling closure is obtained. Actual 4D SU(2) Wilson weak-coupling/existence, crossover `2.2` (`2.2/0.55615 = 3.955767`), and Clay remain `OPEN`.

**Why this is the precise C09-L4 movement.** C09-L4 asked for cluster/loop-gas/Shearer/clique/parity/non-KP representations for actual Wilson. The exact answer is now stronger than the prior dichotomy: positive local pairing/FK loop gases are impossible for every `beta>0` with exact minimal negative pairing mass `1/3`; finite-state/finite-bond-dimension/finite-rank seam representations are impossible in the parity-even sector too; local scalar KP/Shearer/FP/clique/local-zero/tree criteria stop below crossover `2.2`; profile-only scalar weights are refuted by exact `F=18` anomalies; the sole surviving positive-term representation is the infinite-dimensional vector-valued sheet polymer gas; and its closure is reduced to the single explicitly stated lemma `(T_168)`. No actual 4D SU(2) Wilson theorem is claimed.

## 5. Cross-thread exploitation and scope audit

- **Opening -> result -> ledger change:** earlier report's representation dichotomy (positive local loop-gas killed; local criteria capped at `2.1449403`; profile-only refuted; vector-valued sheet gas conditional on one missing lemma) -> Theorems 1-3 here add exact minimal negative pairing mass `1/3`, the new infinite-rank no-go covering all finite-state/finite-bond-dimension/finite-rank link representations even in the parity-even sector, independent re-certification of the exact 78-cube/Sturm/caps/certificate constants, and an explicit standalone `(T_168)` minimal missing lemma -> **C09-L4** strengthened from dichotomy to sharpened obstruction/classification with one named `OPEN` lemma.
- **Sibling compatibility checked at claim time:** earlier report audits C09-L4/L1 constants adversarially; earlier report/169 own the degree-2 support-count repair and seam-link table (C09-L1/L6); earlier report owns the `F=18` two-doubled enumeration (C09-L3); earlier report/176 bridge consumer constants; earlier report/162 own ledger/governance. This lane claims none of those; it supplies the representation-theoretic infinite-rank no-go and the cross-thread exact combination.
- **Exact checks in `checks.py` Section D:** (i) `caps18.json` subgroup arithmetic and anomaly profiles; (ii) the corrected `beta=55615/100000` certificate recomputed from raw Bessel enclosures and matching the stored exact `total_exact` string; `T_0=11608`; gap bound; (iii) support-count erratum `C(6,2)+6·15=105>30`; (iv) crossover separation `2.2/0.55615>3.95`.
- **Labels:** `PROVED` exact seam-tensor/pairing-basis/6j/TL algebra, infinite-rank triangular-minor theorem, 78-cube graph/P_78/Sturm/threshold-weight arithmetic, caps18 aggregate/anomaly arithmetic, corrected certificate arithmetic. `COUNTEREXAMPLE`/no-go positive local loop-gas/FK at any `beta>0`; finite-state/finite-bond-dimension/finite-rank seam representations; profile-only/degree-2-factor weights. `CEILING` local criteria `<2.2`. `PROVED-CONDITIONAL` fixed-coupling `(M°)`/lattice gap conditional on `(T_168)` and finite shell data. `OPEN` `(T_168)`, finite-shell completeness beyond quoted/repaired classes, crossover `2.2`, actual 4D SU(2) Wilson weak-coupling/existence/mass gap/Clay.

## 6. Reproduction and file map

Run from this slot directory:

```
python3 checks.py
```

It prints the PASS/FAIL log and writes `checks.log` and `checks_summary.json`. Current result: **SUMMARY PASS=31 FAIL=0** (~1.3 s CPU, pure stdlib).

- `checks.py` - exact checker: Section A (seam tensor, pairing-basis rank/uniqueness/negative mass, 6j scan, TL traces); Section B (degree-3 closed form, triangular minor `L(2r,j,j)`, exact rank/determinant, all-twos and normalized ratios, parity); Section C (78-cube graph, cliques, independence polynomial, exact Sturm roots, `w_cube(2.2)`, all five threshold comparisons); Section D (`caps18` re-sum, corrected `beta=55615/100000` certificate exact total/T0/gap, erratum and crossover arithmetic).
- `checks.log` - full PASS/FAIL log.
- `checks_summary.json` - machine-readable exact constants.
- `REPORT.md` - this report.

**Final labels (stated once):** `PROVED` - exact seam tensor/pairing-basis rank-uniqueness and minimal negative mass `1/3`, exact 6j/TL algebra, infinite-rank triangular-minor theorem, 78-cube graph/P_78/Sturm/threshold-weight ceiling arithmetic, caps18 anomaly arithmetic, corrected conditional certificate arithmetic. `COUNTEREXAMPLE`/NO-GO - positive local `delta`-pairing/FK loop-gas representation at any `beta>0`; finite-state/finite-bond-dimension/finite-rank seam-link representations (all sheet numbers, parity-even sector); profile-only/degree-2-factor scalar weights. `CEILING` - local KP/Shearer/FP/clique/local-zero/tree criteria stop below crossover `2.2`. `PROVED-CONDITIONAL` - surviving infinite-dimensional vector-valued sheet-polymer bridge and fixed-coupling `(M°)`/lattice-gap box conditional on `(T_168)` and finite shell data. `OPEN` - lemma `(T_168)` weighted all-order seam/mixed-`k` tail + finite-shell completeness, crossover `2.2`, actual 4D SU(2) Wilson weak-coupling/existence/mass gap/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
