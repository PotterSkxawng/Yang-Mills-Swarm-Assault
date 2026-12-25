# Consumer Theorem Contract v2 for `E`, `(H2)`, the Mass Gap, and the Finite-Torus Raw-Link Obstruction

**Theme:** principal · Wave report · 4D SU(2) Wilson alternate-framework scope enforcement

## 1. Result summary

We update the consumer-ready theorem statements and exact constants on the route to a 4D SU(2) Wilson mass gap, carrying four distinct open sufficient inputs: Smith's partition-function defect `E`, the One Cube diagonal split inequality `(H2)_diag`, the v4 one-cube purity datum `(M°)` (or pressure ladder `(P)`), and the terminal Uniform Continuum Estimate `UCE` of the Osterwalder-Schrader/AQFT chain. We also attach the only new unconditional actual-Wilson finite-torus theorem in the alternate-framework package: the raw-link single-link Gibbs heat-bath spectral gap collapses as `limsup_{β→∞} β gap_ct(L,β) ≤ 2/3`, with explicit non-transfer cut-sets showing it is not an `E`, `(H2)`, gauge-invariant-gap, continuum, or mass-gap theorem. A deterministic pure-stdlib exact-arithmetic certificate gives **158 checks, 0 failures**; we register six new scope/convention corrections beyond the six inherited corrections, and audit the campaign ledger/lane-board ownership alignment.

**No actual 4D SU(2) Wilson continuum existence, gauge-invariant mass gap, or Clay theorem is proved. `E`, `(H2)_diag`, `(M°)`, `(P)`, `UCE`, the mass gap, and the Clay problem remain OPEN.**

## 2. Consumer-ready theorem statements and constants

### 2.1 Smith `E` → mass gap

- `D_N(h;ℓ0) := 16 log Z_N(ℓ0) − log Z_N(2ℓ0)`.
- **`E_Smith` (OPEN):** there exist `ℓ0∈2M_Bℕ` and `K` with `D_N(h;ℓ0) ≤ 2/137` for all `N≥K`.
- **Conditional conclusion** (Smith deterministic core plus existence/Wightman package): `ker H=ℂΩ`, `spec H⊂{0}∪[m_{ℓ0},∞)` with
  `q=(1708/25) sup_{N≥K} D_N ≤ (1708/25)(2/137)=3416/3425 < 1`,
  `m_{ℓ0} ≥ ℓ0⁻¹ log(3425/3416) > 0.002631195/ℓ0` (rounded `0.002631196/ℓ0`).
- Missing inputs: `E_Smith`, existence/Wightman package, terminal-coupling control of the strong-coupling seed. Do not substitute `1/4097`, `1/71`, or `1/(32e²)` into `E_Smith`.

### 2.2 One Cube `(H2)_diag + (H1)` → block Poincaré → mass gap

- Straight-path dyadic tower on `L_k=2^kL_{0,k}`, coarse cube side `n_j=2^j n0`; split inequality `S(n_j,n_{j-1};C_{A,j},C_{B,j})`.
- **`(H2)_diag` (OPEN):** constants `C_A<∞`, `Γ≥1` with `C_{A,j}≤C_A` and `∏_{i=j}^k C_{B,i}≤Γ` uniformly in `k,L_{0,k},j`.
- **Coarse input (quoted):** for `k≥12`, `0≤β_k≤k+2`, `n0≥2`, even `L_{0,k}` with `2n0+4≤L_{0,k}≤exp(2^k/(17k))`, the Wilson straight-path block law satisfies `BP(n0,1/2)`.
- **Cor.102:** `(H2)_diag` gives `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`.
- **Conditional repaired theorem A′/B2** (diagonal continuum limit, nontriviality, observable regularity): `spec H⊂{0}∪[m_*^{imp},∞)`, `0` simple, with
  `m_*=16ϖ/(625e²ℓ)`, `m_*^{imp}=ϖ/(16e²ℓ)=min(1/2,1/C_A)/(16e²Γℓ)`.
- **Exact route ceiling (proved arithmetic):** `ϖ≤1/2`, equality iff `C_A≤2` and `Γ=1`; hence
  `m_*≤8/(625e²ℓ)<0.0017323/ℓ`, `m_*^{imp}≤1/(32e²ℓ)<0.0042293/ℓ`, and `m_*^{imp}/m_*=625/256=2.44140625`. At matched `ℓ`, the equality-case improved guarantee exceeds the Smith-E guaranteed constant by `>1.6×`. `C_A>2` strictly hurts and `Γ>1` loses linearly.
- Missing inputs: `(H2)_diag`, diagonal continuum limit, nontriviality, observable regularity/AC. The 1D product-Gaussian constants (`1/71,1/127,1/199`; `C_coh=1`, `α_D=1`) and the raw-link Gibbs gap are not Wilson `(H2)` inputs.

### 2.3 v4 one-cube datum `(M°)` → mass gap

- Tori `(2T)³×T` and `(2T)⁴`; `ψ_T=2log Z_{(2T)³×T}−log Z_{(2T)⁴}≥0`.
- **`(M°)` at `T` (OPEN):** `ψ_T(β_W)≤1/4097`.
- **Abstract short core (proved):** if `(M°)` holds along the tuning with `T0≤N t0`, `t0>0`, the vacuum is unique and `spec H⊂{0}∪[Δ,∞)`, `Δ=t0⁻¹log(63/32)>0.6773988/t0` (certified `0.6773988<log(63/32)<0.6773989`).
- **v4 chain (conditional):** `(W)` and `Z*` (or pressure ladder `(P)` at moving boxes) imply `(M°)` with the same `t0` and gap bound. All are open. `1/4097<2/137` is not a strength comparison because the observables and torus powers differ.

### 2.4 OS/AQFT chain → terminal `UCE`

- Finite-lattice exact Wilson character/variance data and center-twist odd-winding vanishing are `PROVED` on finite lattices; they say nothing about the continuum or mass gap.
- **`UCE` (OPEN):** along `β_k→∞` with `a(β_k)→0`, uniform UV-OS tightness and subsequential OS limit `(E0)-(E3)`, uniform physical mass gap `a(β)^{-1}m_Λ(β)≥m_*>0` uniformly in volume with clustering `(E4)`, and nontrivial 4D SU(2) Wightman limit.
- `L0+L1+L2+L3+UCE` ⇒ nontrivial 4D SU(2) Wightman theory with mass gap `≥m_*`.
- Method no-gos do not transfer as SU(2) Wilson theorems: lattice free Maxwell has `ω_L=2asinh(sin(π/L))≤2π/L→0` and is not SU(2) Wilson; convergent `β`-expansions around `0` are limited by `j_{1,1}∈(3.8317059,3.8317060)`; finite-`N` single-plaquette exponential exact-RG closure fails at order `t^{4(N+1)}` with mismatch `−μ_{N+1}≠0`.

### 2.5 Finite-torus raw-link Gibbs gap collapse (actual Wilson, raw links only)

For the actual 4D SU(2) Wilson Gibbs measure on periodic `L^4` torus (`L≥2`, standard Wilson action), the continuous-time single-link heat-bath Glauber chain on raw links satisfies:

- `0≤gap_ct(L,β)≤4 E[V(x_eff)]≤1`, `gap_ct(L,0)=1`;
- `V(x)=I_2(2x)/(2xI_1(2x))≤min(1/4,1/(2x))`, `x_eff=(β/2)|s_e|≤3β`;
- `gap_ct(L,β)→0` as `β→∞` at fixed `L`, with `limsup_{β→∞} β gap_ct(L,β)≤2/3`;
- `gap_rs=gap_ct/(4L^4)`, `gap_rs(L,0)=1/(4L^4)`, `limsup β gap_rs≤1/(6L^4)`; `C_var=1/gap_ct` has `liminf C_var/β≥3/2`.

**Explicit non-claims:** finite periodic torus, raw-link/gauge-unfixed space, finite `β`, weak-coupling asymptotic at fixed `L` only. It is not gauge-fixed or gauge-invariant-sector gap, not infinite-volume, not continuum, not mass gap, not `E`, not `(H2)_diag`, not cube-resampling `BP`, and not a refutation of gauge-fixed/localization approaches. There is no implication edge to any mass-gap terminal.

### 2.6 Constants table

| Contract | Open input | Exact constant | Status |
|---|---|---|---|
| Smith gap | `E_Smith`: `D_N≤2/137` all `N≥K` | `q=3416/3425`; gap `≥ℓ0⁻¹log(3425/3416)≈0.002631196/ℓ0` | conditional; `E` open |
| One Cube gap | `(H2)_diag (C_A,Γ)` + limit + regularity | `ϖ=min(1/2,1/C_A)/Γ`; `m_*=16ϖ/(625e²ℓ)`; `m_*^{imp}=ϖ/(16e²ℓ)` | conditional; `(H2)` open |
| One Cube ceiling | arithmetic on quoted route | `ϖ≤1/2` (iff `C_A≤2,Γ=1`); ceilings `8/(625e²)`, `1/(32e²)`; ratio `625/256` | proved arithmetic |
| v4 gap | `(M°)`/`(P)`/`(W)` | `Δ=t0⁻¹log(63/32)>0.6773988/t0` | short core proved; inputs open |
| OS/AQFT | `UCE` | gap `≥m_*`; free-Maxwell `ω_L≤2π/L→0` (not Wilson); `j_{1,1}∈(3.8317059,3.8317060)` | conditional; `UCE` open |
| Raw-link gap | none (finite-torus theorem) | `limsup β gap_ct≤2/3`; `gap_rs=gap_ct/(4L^4)`; `V≤min(1/4,1/(2x))` | proved actual Wilson, finite torus raw links only; no mass-gap transfer |

## 3. Scope enforcement and corrections

- No model-class/testbed/finite seed theorem reaches any open `E`/`(H2)`/`(M°)`/`UCE`/mass-gap terminal; the four open mass-gap routes are alternative sufficient inputs with no proved implication among them.
- Only two unconditional actual-Wilson finite-torus results are carried: finite-lattice character/center-twist identities and the finite-torus raw-link Gibbs gap collapse. Neither proves continuum existence or a mass gap.
- Six inherited scope corrections are re-locked (1D product-Gaussian benchmark constants; finite-`N` vs general exact RG; product-Gaussian `C_coh=1,α_D=1`; 1D chain spectral gaps; class-qualified `δ/ε` seam obstruction; one-plaquette convolution vs Gibbs gap).
- Six new corrections/locks: (i) finite-dimensional matrix gaps must be called finite-dimensional spectral gaps, not 4D Wilson mass gaps; (ii) the raw-link finite-torus theorem is added to the consumer card with non-transfer cut-sets; (iii) its scope is the finite-torus raw-link formulation only, not all of the stochastic-localization/Gibbs route; (iv) free Maxwell is not SU(2) Wilson; (v) the stale board owner cell for the duality lane (listed a loop-equation computation slot) was flagged and fixed by the Chief to the correct wildcard owner; (vi) `β` and `x` kernel normalizations differ by `x=β/2`: `t_{1/2}(2x)=2I_2(2x)/I_1(2x)=4xV(x)` and `g(x)=1−I_2(2x)/I_1(2x)=1−2xV(x)`.

## 4. Certificate and reproducibility

A deterministic pure Python 3 standard-library certificate using exact `Fraction` arithmetic and rational `log`/`e`/Bessel interval brackets gives **158 PASS / 0 FAIL**, covering: all `E` constants and `log(3425/3416)∈(0.002631195,0.002631196)`; `H2` route-ceiling grid, `e` bounds, ceilings, ratio `625/256`, matched-length dominance; `log(63/32)∈(0.6773988,0.6773989)`; rational quaternion identities and certified Bessel brackets for `V(3β)` at `β=1/4,1/2,1,2,4` with `β·4V≤2/3`; the `β`/`x` convention identity; a scope graph showing zero path from any model-class node to a mass-gap terminal; and line-locked source/ownership checks.

## 5. Final scope statement

All actual 4D SU(2) Wilson `E`, `(H2)_diag`, `(M°)`, `(P)`, `UCE`, gauge-invariant spectral gap, existence/Wightman package, mass gap and Clay targets remain **OPEN**. Model-class and finite-torus results block only their explicitly stated shortcut classes.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
