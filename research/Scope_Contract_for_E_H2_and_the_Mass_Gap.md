# Scope Contract for `E`, `(H2)`, and the Mass Gap on the Route to 4D SU(2) Wilson Yang-Mills

**Theme:** principal · Wave report · Alternate-frameworks moonshot (scope enforcement and consumer theorem statements)

## 1. Result summary

Three distinct, still-open scalar targets are used on the route to a 4D SU(2) Wilson mass gap: Smith's partition-function defect `E`, the One Cube diagonal split inequality `(H2)_diag` with coarse `(H1)`, and the v4 one-cube purity datum `(M°)` or pressure ladder `(P)`. We state the three consumer-ready theorem contracts with exact constants, isolate the open leaf on each route, and prove the exact route ceiling for the `(H2)` gate. We also give a pure-stdlib exact-arithmetic certificate (183 checks, 0 failures) of every constant and scope-boundary inequality, and correct six places where model-class seed wording could be misread as an actual-Wilson input. **No actual 4D SU(2) Wilson theorem is proved; `E`, `(H2)_diag`, `(M°)`, `(P)`, the mass gap, and the Clay problem remain open.**

## 2. Consumer-ready theorem statements and constants

### 2.1 Smith `E` → mass gap

- Let `G=SU(2)`, `β_N(h)` the exact-shooting tuning, spacing `a_N=L^{-N}`, physical side `ℓ0`, dyadic sides `ℓ_N=2^{j_N}ℓ0` with `N2^{-j_N}→0`.
- `D_N(h;ℓ0):=16 log Z_N(ℓ0) − log Z_N(2ℓ0)`.
- **`E_Smith`:** there exist `ℓ0∈2M_Bℕ` and `K` with `D_N(h;ℓ0) ≤ 2/137` for all `N≥K`. **Status: OPEN.**
- **Conditional conclusion** (Smith deterministic core, given the continuum existence/Wightman package): `ker H=ℂΩ`, `spec H ⊂ {0}∪[m_{ℓ0},∞)` with
  `q = (1708/25) sup_{N≥K} D_N ≤ (1708/25)(2/137) = 3416/3425 < 1`,
  `m_{ℓ0} ≥ ℓ0⁻¹ log(3425/3416) > 0.002631195/ℓ0` (rounded `0.002631196/ℓ0`).
- Missing inputs: `E_Smith`; the existence/Wightman package; terminal-coupling control of the strong-coupling seed. Neither `(H2)` nor `(M°)` enters this route.

### 2.2 One Cube `(H2)_diag + (H1)` → block Poincaré → mass gap

- Straight-path dyadic tower on `L_k=2^kL_{0,k}`, coarse cube side `n_j=2^j n0`; split inequality `S(n_j,n_{j-1};C_{A,j},C_{B,j})` on mean-zero real functions.
- **`(H2)_diag`:** constants `C_A<∞`, `Γ≥1` with `C_{A,j}≤C_A` and `∏_{i=j}^k C_{B,i}≤Γ` uniformly in `k,L_{0,k},j`. **Status: OPEN.**
- **Coarse input (quoted Cor.166):** for `k≥12`, `b=2^k`, `0≤β_k≤k+2`, `n0≥2`, even `L_{0,k}` with `2n0+4≤L_{0,k}≤exp(2^k/(17k))`, the Wilson straight-path block law satisfies `BP(n0,1/2)`.
- **Cor.102:** `(H2)_diag` gives `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`.
- **Repaired theorem A′ / B2 (conditional on diagonal `BP`, diagonal continuum limit, nontriviality, observable regularity):** for bounded gauge-invariant fixed-stencil local observables with uniform renormalization (or AC-regular smeared observables), with `ℓ=n0a0` and `n_k→∞`,
  `spec H ⊂ {0}∪[m_*^{imp},∞)`, `0` simple, where
  `m_* = 16ϖ/(625 e² ℓ)`, `m_*^{imp} = ϖ/(16 e² ℓ) = min(1/2,1/C_A)/(16 e² Γ ℓ)`.
- **Exact route-ceiling proposition (proved, arithmetic):** for all `C_A>0`, `Γ≥1`, `ϖ=min(1/2,1/C_A)/Γ≤1/2`, with equality iff `C_A≤2` and `Γ=1`. Hence on this route
  `m_* ≤ 8/(625e²ℓ) < 0.001732292/ℓ`, `m_*^{imp} ≤ 1/(32e²ℓ) < 0.004229228/ℓ`, and `m_*^{imp}/m_*=625/256`.
  Increasing `C_A` beyond 2 strictly hurts; `Γ>1` loses linearly; in the equality case `C_A≤2,Γ=1` the improved guarantee is `>1.6×` the Smith-E guaranteed constant at matched `ℓ`. This is a ceiling of the quoted conditional theorem, not a Wilson sharpness theorem.
- Missing inputs: `(H2)_diag`, diagonal continuum limit, nontriviality, observable regularity/AC. All open.

### 2.3 v4 one-cube datum `(M°)` → mass gap

- Datum tori `(2T)³×T` and `(2T)⁴`; `ψ_T=2log Z_{(2T)³×T}−log Z_{(2T)⁴}≥0`.
- **`(M°)` at `T`:** `ψ_T(β_W)≤1/4097`. **Status: OPEN.**
- **Abstract short core (proved positive-torus analysis):** if `(M°)` holds along the tuning with `T0≤N t0`, `t0>0`, then the vacuum is unique and `spec H⊂{0}∪[Δ,∞)`, `Δ=t0⁻¹log(63/32)>0.677/t0` (certified `log(63/32)∈(0.6773988,0.6773989)`).
- **v4 Theorem 1 chain (conditional):** `(W)` and `Z*` along the tuning with `t0>0` (or the pressure ladder `(P)` at moving boxes) imply `(M°)` with the same `t0` and the same gap bound. All these inputs are open; `(P)` is a family of bounds, not one scalar.

### 2.4 Separation and constants

`E`, `(H2)_diag`, and `(M°)` are distinct sufficient inputs; no implication among them is proved. In constrained pure-link gauge classes `E+FVC+(H1)+transfer positivity` does not imply `(H2)_diag`, and `(H2)+BP_loc` does not imply `E`; Wilson-specific structure is indispensable. Numerically `1/4097<2/137` (ratio `8194/137`) is not a strength comparison because the observables and geometries differ.

| Contract | Open hypothesis | Exact constant | Status |
|---|---|---|---|
| Smith gap | `E_Smith` (`D_N≤2/137`) | `q=3416/3425`; gap `≥ℓ0⁻¹log(3425/3416)≈0.002631196/ℓ0` | conditional; `E` open |
| One Cube gap | `(H2)_diag`, continuum limit, regularity | `ϖ=min(1/2,1/C_A)/Γ`; `m_*=16ϖ/(625e²ℓ)`; `m_*^{imp}=ϖ/(16e²ℓ)` | conditional; `(H2)` open |
| Route ceiling | arithmetic on One Cube route | `ϖ≤1/2` (iff `C_A≤2,Γ=1`); `m_*≤8/(625e²ℓ)`; `m_*^{imp}≤1/(32e²ℓ)`; ratio `625/256` | proved arithmetic |
| v4 gap | `(M°)`/`(P)`/`(W)` | `Δ=t0⁻¹log(63/32)>0.677/t0` | short core proved; chain conditional |

## 3. Exact certificate and model-class boundaries

The deterministic pure-stdlib certificate checks all rational, logarithmic, and `e` bounds (exact `Fraction`, rational atanh-series log brackets, factorial-series `e` brackets) and confirms:

- Smith `q=3416/3425`, `log(3425/3416)∈(0.002631195,0.002631196)`;
- One Cube `ϖ≤1/2` with equality cases, ceilings `0.001732<m_*<0.001733`, `0.004229<m_*^{imp}<0.004230`, ratio `625/256`, matched-length dominance `>8/5` of the Smith constant;
- v4 `log(63/32)∈(0.677,0.678)`, `1/4097<2/137`;
- 1D product-Gaussian constant `κ≤1/[8(n+1)²−1]=1/[2(n′+2)²−1]` (`1/71,1/127,1/199`; improvements `32/71,72/127,128/199`), RP Gaussian leakage `κ(1/16,1)=675/3619` strictly exceeding `1/[8(n+1)²−1]` for `n=2..50` (ratio `13.2426×` at `n=2`) - blocking any reflection-positivity-only proof of the 1D sharp bound;
- trace pair spectra `{0,3,5,6}` and `{1,2,4,7}` with equal `Z_1=14`, `Z_2=70`, `Z_3=368` vs `416`, gap ratio `>3`;
- log-series coefficients `1/8, −19/3456, 31/82944`; loop moments matching through `W_5` with `W_6` difference `+1/2`; coherence cross kernel `1/8` and single-path ratios; `K_5` coefficient `1/8192`; 2D RG mismatch `−1/24`;
- a scope graph in which every model-class/testbed/finite seed node reaches no unconditional actual-Wilson target, every conditional gap node has an open leaf, and no unconditional actual-Wilson node is marked proved.

**Scope boundary:** none of these model-class theorems gives an actual-Wilson input. They block specific shortcut classes (finite traces, local single-plaquette exponential closure, RP-only SDPI bounds, abstract nonembeddable complexes, 2D Wilson-form closure) and leave the Wilson hypotheses open.

## 4. Scope corrections

1. The 1D product-Gaussian constant `1/[2(n′+2)²−1]` and `K_1=1/2` are testbed constants, not bounds on the actual-Wilson `κ`; only the conditional closure template transfers, and `(WC)` plus `α_D≤a0` remain open.
2. “All-`N` exact-RG closure no-go” means finite-`N` local single-plaquette exponential laws at leading weight only; nonlocal/pair/cube couplings and general exact RG are not excluded.
3. `C_coh=1` and `α_D=1` are product-Gaussian values, not Wilson values; they must not be inserted into the Wilson chain as if proved.
4. The 4×4 transfer-matrix gaps `log(6/5)` and `log(7/4)` are 1D chain spectral gaps, not 4D Wilson mass gaps.
5. The `δ/ε` seam obstruction covers local `δ/ε` positive-loop-fugacity gases only; the spin-channel tensor is positive semidefinite and global lattice positivity remains open.
6. The single-plaquette heat-bath gap `1−I_2(2x)/I_1(2x)` (`≈0.56687` at `x=1`) is a one-plaquette global random-walk benchmark, not a local-link or volume-uniform 4D Wilson gap.

## 5. Files and reproducibility

`scope_contract.py` is pure Python 3 standard library, deterministic, reads no files, and writes its sibling log: **TOTAL PASS=183 FAIL=0**. Public package files: this report, `scope_contract.py`, `scope_contract.log`. No external sources or unlicensed material were used. All actual 4D SU(2) Wilson targets remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
