# Exact rational and interval certificates for alternative constructive RG steps in four-dimensional SU(2) Wilson UV-OS existence

**Scope:** computation and exact rational/interval certification supporting the analysis of alternative constructive renormalization-group (RG) constructions for the ultraviolet Osterwalder-Schrader (UV-OS) existence problem of the four-dimensional SU(2) Wilson lattice gauge theory. No actual four-dimensional SU(2) Wilson existence theorem, Wightman reconstruction, mass gap, or secondary-tier breakthrough is claimed.

## Summary

An independent pure-standard-library Python 3.9 certificate suite was written and executed deterministically. It consists of:

- **83 exact certificate checks** (`SUMMARY PASS=83 FAIL=0 TOTAL=83`, exit code 0, two runs byte-identical): outward-rounded rational interval arithmetic for π, ln 2, ln 13, the SU(2) one-loop constant `c_G=11/(3π²)` and `A_L=c_G log L`; exact block-map algebra for straight-path versus cube-average RG filters; exact Smith/Balaban UV-transfer and shooting-band algebra; reconciliation of an upstream alternative-RG check log; and exact model-class reflection-positivity/anisotropy witnesses.
- **28 corruption controls** (`CORRUPTION PASS=28 FAIL=0 TOTAL=28`, exit code 0, rerun byte-identical): mutated constants, brackets, filters, coupling sign, PSD matrices, dependency edges and source hashes are each rejected by the same predicates.

The exact certificates are finite rational/interval facts. They do not prove actual 4D SU(2) Wilson UV-OS existence or Wightman axioms; the uniform source-moment bound, O(4) restoration, phase selection, the mass-gap seed, residual OPE input, and the unprinted B5 added-family step remain open. Model-class witnesses are explicitly not actual-Wilson counterexamples.

## Method and reproducibility

Environment: Python 3.9.6 system interpreter, no third-party packages, no network access, deterministic arithmetic only (`fractions.Fraction`, exact integer square root, hashing, itertools). All PASS/FAIL decisions use exact rational arithmetic; floating point is used only for human-readable `INFO` widths.

- `certify_route2.py` reads pinned source files only to print SHA-256 hashes and confirm two literal source strings; it computes all checks with `Fraction`/interval operations.
- Intervals are closed rational intervals with outward-rounded addition, multiplication, division, integer powers and square root. π is bracketed by Machin's formula `16 atan(1/5) − 4 atan(1/239)` using alternating Taylor tail bounds (width `2.49e-70`). `ln` uses `2 atanh(z)` with binary range reduction and a geometric tail bound (`ln 2` width `3.45e-60`, `ln 13` width `6.40e-79`).
- `corruption_controls.py` reuses the same predicates and asserts rejection of corrupted inputs.

Pinned source hashes (recorded in the run log): Smith `sec03.tex` SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142` (238451 bytes, matches the expected source lock); three prior audit documents pinned at `4d530b60721c9b835fdcdea33c4bd01e3c2b3974d547299ccf4359803350805e`, `616f4f257ee08480ddcb62d9a6339d0c82ad833bca7f6c89c04ec59d9b627be9`, and `8ea972b86dfbe3062cb5670beac92e7090d306d23c90c91e33ef6c9863d50076`.

## Exact certified results

### 1. Interval constants and source lock

- `π ∈ (3.14159, 3.14160)`, finer `(3.141592653589793, 3.141592653589794)`, interval width `<10^-30`; `π² ∈ ((3.14159)²,(3.14160)²)`.
- `c_G=11/(3π²) ∈ (0.371510943,0.371511162)` and finer `(0.3715110066885718,0.3715110066885719)`, width `5.89e-71`.
- `A_L(13)=c_G ln 13 ∈ (0.95290691789,0.95290691790)`, width `1.51e-70`; derived `A_L(13)/8`, `/4`, `3/8` brackets.
- Smith source literals confirmed: `c_G=11N_ρC_A/(24π²T_ρ)` and `A_L:=c_G log L`; SU(2) fundamental values `N_ρ=2,C_A=2,T_ρ=1/2` give `c_G=(11/3)/π²`.
- `A_L(2)=c_G ln 2 ∈ (0.2575,0.2576)`; `c_G ln 2/4 ∈ (0.06437,0.06439)`; `B(L=2)=17/(48π⁴) ln 2 = 0.0025201921… ∈ (0.00251,0.00253)`.
- Tuned bare coupling `β(2^20,L0=2)=c_G·19 ln 2 ∈ (4.88,4.91)` and exceeds `20·(3/16)=3.75`; `n0=ceil(8E/A)=4` at `A=1000/1001, E=3/8`.

### 2. Block-map RG algebra (straight path versus cube average)

- Straight-path 4D `b=2` high-alias covariance at zero coarse momentum: `(B_high)_ii = 29/96` exactly; projection defect `V_low/k² = 4B_high = 29/24`.
- With the pinned numerical coefficient `C_2=0.1549810484` (from a prior lattice-Maxwell alias-block audit; numeric input, not an exact theorem): `29/(24π²C_2)=0.789966030`; finite-volume data ratios `C_A/(aL²)` at `L=8,10,12` are `0.933309, 0.953544, 0.966163`.
- Cube-average: `B_high/k²=1/256`, `V_low/k⁴=1/64`, low-momentum Rayleigh limit `1/(64C_2)=0.100818`, with no `L²` divergence at first chaos.
- Among all `2^4` scalar factorized `b=2` nearest-neighbour filters with `f_i(0)=2` and `f_i(π)∈{0,2}`, the unique filter with `B_high(0)=0` is mask `1111`, i.e. `T(k)=∏_i(1+e^{ik_i})` (cube average); straight-path masks and mixed masks leave a positive high-alias term.
- Tensor-square identity `2(u+a)A−B=Σ(u−b)(u+2a−b)≥0` (where `A=Σ(u−b)`, `B=Σ(u²−b²)`) verified on 225 exact rational tuples with `0≤a,b≤u`, giving `R₂(v⊗v)≥R₁(v)/2` for the symmetric square.
- Tower-corner arithmetic: for `α∈{1/5,2/5,3/5}` and `k∈{12,20,40,100}`, `1−c_G ln 2−c_G α>1/2`, `β_eff,1>5`, and `17αk²<2^k` (legality of `L_0≈e^{αk}`) verified with outward intervals.
- Perturbative non-cancellation: if `0<g²<c0/(2M)`, then `c0 L²−Mg² ≥ c0 L²/2` for every `L≥1`.

### 3. UV-transfer and shooting-band algebra

- At `β_B=1/7`: `R1=β(2+β)=15/49`, `R2=R1/(1+β)²=15/64`; at `1/8`: `17/64,17/81`; at `1/10`: `21/100,21/121`.
- `β_B=0`: `R1=R2=0`, while `D'=3A/2+2E>0`, so the first smallness condition `D'γ²≤R1` fails for every `γ>0`.
- First band comparison slack: when `D'γ²=R1`, `(1+β)²t−(1+D'γ²t)=t−1≥0` for `t=n−m≥1`; second comparison holds on samples from `2Eγ²≤R2`.
- Witness `A=1/4,E=1,γ²=120/931`: `D'=19/8`, saturates the first condition `D'γ²=15/49`, and fails the second: `2Eγ²=240/931 > 15/64`, gap `1395/59584`. Repair cap `γ²≤min(120/931,15/128)=15/128` satisfies both (second saturates); the single-cap validity threshold is exactly `A/E≥20/49` at `β=1/7`.
- `C_6=4/A`, `θ_6=(γ²+4/A)γ⁴`: `θ_6(1,1/2)=17/64`, `R1(1/7)θ_6=255/3136<1`; `θ_6(1,1/4)=65/4096`; `661/5184<9/64<17/64` and `R1·9/64=135/3136<1`.
- `n0=ceil(8E/A)` and `m_c(A/2)=ceil(2E/(A/4))=n0` on rational samples; `η`-cap `3A/4−2E>0` iff `E<3A/8`; repaired chain identity `(A−η)m−2E=(A/4)m+[(3A/4−η)m−2E]` exact, with witness `A=8,E=11/4,η=1/4` showing `3A/4−2E=1/2<A/4=2`; window upper/lower arithmetic verified; feasible `γ²=150/833` at `β=1/7,A=1,E=1/10`.

### 4. Model-class OS-interface witnesses (not actual Wilson)

- Rational rotation pair `u=(1,0,0,0)`, `v=(3/5,4/5,0,0)`: equal Euclidean norm (`|u|₂=|v|₂=1`) but `L1` norms `1` and `7/5`; the product-exponential kernel `q^{|x|_1}` is `B4`-invariant but not `O(4)`-invariant.
- Rational orthogonal matrix `R=(1/3)[[1,2,2,0],[2,1,-2,0],[2,-2,1,0],[0,0,0,3]]` (`RRᵀ=I` exact) maps `(3,0,0,0)` to `(1,2,2,0)`, changing `L1` from 3 to 5; `q^{L1}` differs by `1/8−1/32=3/32`; the full signed-permutation group `B4` (384 elements) preserves `L1` exactly.
- `1D AR(1)` `q=1/2` 3×3 Toeplitz matrix is positive definite (symmetric-pivoted LDL pivots `1, 15/16, 3/5`, product `9/16=(1−q²)²`); the 27-point 3D spatial `q^{L1}` Gram matrix is positive definite (27/27 positive pivots), so the half-space reflection kernel `q² q^{L1}` is reflection positive in this finite rational model.
- Rank-one constant kernel `J2=[[1,1],[1,1]]` is positive semidefinite but not definite, `O(4)`-invariant, and non-clustering: connected two-point function equals 1 at every separation.
- Two-sector reflection-positive defect `15 ln 2=10.397207708… > 2/137`, ratio `712.208728… ∈ (712,713)` exact interval enclosures.
- One-plaquette heat-flow identities: `Γ_U(S_p,S_p)=S_p(2−S_p)=1−x²`; residual derivative `R'=3c−2c²S_p+c²S_p²`; exit-time values `4^{q+1}10^{-(2+q)} = 1/25, 2/125, 4/625 > 0` for `q=0,1,2`; `exp(2/5)>37/25>7/5`, hence `exp(-2/5)<5/7<1`.

## Errata in an upstream alternative-RG check log

A companion check script's logged 9 failures were independently reconciled: 7 are check/expectation/script defects (π² constant typo `314159²=98695877281` printed as `98695872881`; monomial-basis formatting of the correct residual formula; exit-time equality factor; a rank-deficient PSD Gram matrix with two identical spatial coordinates treated as a definite failure; `(2−3+1/2)²=1/4` expected as `9/4`; and an implication-direction logic check), while 2 are genuine corrections: the `B(L=2)` bracket should be `(0.00251,0.00253)` rather than `(0.00147,0.00149)`, and the alternative-RG write-up's `A_L=11/(12π²) log L` is `c_G log L/4` relative to the quoted Smith convention `c_G=11/(3π²)`, `A_L=c_G log L`, `β=g_0^{-2}` (its tuned-coupling formula uses `c_G`).

## Limitations

- No actual 4D SU(2) Wilson UV-OS existence, Wightman axiom, mass gap, or secondary-tier result is proved or claimed; all actual-Wilson targets remain open.
- The `C_2`-dependent block-map enclosures are conditional on the pinned decimal numerical coefficient from a prior finite-volume computation, not rigorous bounds on the exact lattice Green coefficient.
- Model-class separation witnesses are finite/rational examples, not actual-Wilson counterexamples.
- Source-reading residuals (line-by-line use of the UV-transfer comparison reading, unprinted added-family step, large-field readings, one-loop chain line audit) are inherited from prior audits and not re-verified here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
