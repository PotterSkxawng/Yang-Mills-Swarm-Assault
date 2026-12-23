# Certified adaptive truncation, volume-uniform comparability, and multi-plaquette testbeds

**Scope and labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. Results below are exact finite/measure-theoretic statements or certified interval computations. No statement here proves the 4D SU(2) Wilson mass gap, `(H2)`, ULBL, or terminal landing; those remain `OPEN`.

## 1. 4D Wilson all-β pointwise comparability and free-energy density truncation (`PROVED`)

For SU(2) Wilson weights with class angle `θ`, characters `χ_n=U_n(cos θ)`, `c_n(β)=2I_{n+1}(β)/β`, let
`w_β(U)=Σ_{n≥0}(n+1)c_n χ_n(U)`, `w_{β,N}(U)=Σ_{n≤N}(n+1)c_n χ_n(U)`, and
`δ_N(β)=e^β Σ_{n>N}(n+1)²c_n(β)` (`0<c_n<c_{n−1}`, `c_n/c_0=I_{n+1}/I_1`).

**Theorem 1.** If `δ_N(β)<1`, then `w_{β,N}(U)>0` for all `U∈SU(2)`, `q_N/q∈[1−δ_N,1+δ_N]` pointwise, and for every finite 4D torus with `F` plaquettes,
`(1−δ_N)^F ≤ Z_{β,N}/Z_β ≤ (1+δ_N)^F`, hence
`|(1/F) log(Z_{β,N}/Z_β)| ≤ −log(1−δ_N) ≤ δ_N/(1−δ_N)`, uniformly in volume.

Certified interval values: for `(β,N)=(10,22),(10,25),(10,28)`: `δ_N=0.82057191, 0.0064979216, 3.7067109e−5`; for `(50,112),(50,115)`: `0.63320269, 0.0058284631`; for `(100,224)`: `0.53640772`. All satisfy `δ_N<1`, including at the positivity-minimal degree `N_pos`.

## 2. Exact 2D SU(2) torus multi-plaquette additive truncation (`PROVED`)

On the periodic `L×L` 2D torus (`F=L²` faces):
`Z_L=Σ_{n≥0} c_n^F`, and for one face
`E_{L,β}[χ_1(U_p)] = [Σ_{n≥0} b_n c_n^{F−1}]/Z_L`, `b_n=([n≥1]n c_{n−1}+(n+2)c_{n+1})/(n+1)`.
The degree-`N` truncated expectation has `Z_{L,N}=Σ_{n≤N}c_n^F` and numerator
`Σ_{n<N} b_n c_n^{F−1} + c_N^{F−1}(b_N−(N+2)c_{N+1}/(N+1))`.

**Theorem 3.** For `q=β/[2(N+3)]<1`, an explicit geometric-tail majorant gives
`|E_{L,N}[χ_1]−E_L[χ_1]| ≤ 2(N+1)c_{N+1}^F/[(1−q^F)Z_{L,N}]
+ [2c_0c_{N+1}^{F−1}/(1−q^{F−1}) + ((N+2)/(N+1))c_N^{F−1}c_{N+1}]/Z_{L,N}`,
which decays exponentially in `F=L²` at fixed `β,N` (volume-uniform additive truncation). Certified example at `β=10,N=2`: actual errors `1.0613e−1, 1.7182e−2, 1.0708e−3, 2.6372e−5, 2.6970e−7` for `F=4,9,16,25,36` (bounds `4.323e−1, 2.465e−2, 1.1077e−3, 2.6408e−5, 2.6970e−7`). Also `E_{L,β}[χ_1]→2r_1=E_q[χ_1]` as `F→∞` (value `1.70837061664736` at `β=10`).

## 3. Transfer identity and hidden-mode obstruction

**Proposition 4 (`PROVED`).** For local factor tilts `dν_t ∝ ∏_e(1+t g_e)dν_0`, `|g_e|≤ε_0<1`,
`d/dt E_{ν_t}[f] = Σ_e Cov_{ν_t}(f, g_e/(1+t g_e))`.
Thus volume-uniform local truncation bounds are equivalent to summability of local covariances/influences; under uniform exponential decay with constant `C_f,κ`, the error is `≤Λ_f ε_0/(1−ε_0)` independent of volume. Product/0D measures are unconditional; 4D weak-coupling Wilson meets the open mixing/ULBL input.

**Proposition 5 (`COUNTEREXAMPLE`).** For the symmetric hidden-spin mixture on `{±1}^V` (`H=±1` uniform; given `H`, sites i.i.d. with mean `θH`, `θ=1/2`), tilting each site by `(1+εω_i)` with `ε=1/V→0` gives `E_{μ_V}[ω_1]=0` but `E_{μ'_V}[ω_1]→θ tanh θ=0.231808…>0.2` (`0.5882, 0.3047, 0.2385, 0.2318` at `V=2,10,100,1000`). Hence no volume-uniform local transfer constant exists for arbitrary positive intermediate laws; a law-specific mixing/hidden-mode condition is necessary.

## 4. Certified stdlib engine

Pure Python 3 standard library: 160-digit fixed-point outward-rounding interval arithmetic, positive-series Bessel enclosures with proved geometric tails, ratio majorants `c_{n+1}/c_n≤β/[2(n+2)]`, exact `Fraction` Chebyshev/character fusion, 2D torus sums/tails, adaptive schedules and the hidden-mode rational check. Regression suite: **62 PASS / 0 FAIL** (~8-12 s). Reproduces inherited constants: `η_22(10)=2.351569823e−9`, `η_44(20)=1.61638468e−17`, `r_23(10)=9.59912696e−11`. Adaptive additive schedule `η_N≤3/(16n²)` at `β=10`: unconstrained `N_add=9,12,15,17,22` for `n=2,8,32,128,4096`; with `N≥N_pos=22` this gives `22` for all, versus multiplicative `N_mult=24,26,28,29,33`. At `β=50`: `N_add(min)=24,30,34,38,47`, `N_pos=112`, `N_mult=114,116,118,119,124`.

## 5. Status and credits

Actual 4D weak-coupling local-observable volume-uniform truncation without a mixing hypothesis, non-Wilson intermediate-law tail control/ULBL, 4D spin-network termwise positivity, `(H2)`, terminal landing, and the mass gap remain `OPEN`.

Internal context: report `CHAR_RG_PROOF`; report/039/044/045; report..072, report, report, report/024/064/432. External context only: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Yi Yu Zenodo 25530047 (cite only, interval-certificate format model). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
