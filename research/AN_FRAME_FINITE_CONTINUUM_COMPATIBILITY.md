# Finite-torus versus continuum annularity for frame-list Schwinger functions

**Scope.** This note analyses one open input of the 4D SU(2) Wilson programme: the annular condition `(AN)` on lists with one frame insertion and scalar spectators, as used in the Euclidean-covariance theorem of Smith's Yang-Mills mass-gap manuscript (Zenodo 24094979, CC-BY-4.0, sec. 8, definition `s08:def-AN`, theorem `s08:annulus`, theorem `thm:euclidean(iii)`, remark `s08:rem:singleT`). It proves finite-torus algebra, a conditional continuum bridge, a pure quantifier counterexample showing a uniformity gap, and a conditional reduction to a frame-sector spectral gap. It proves nothing unconditional about actual 4D SU(2) Wilson theory; the actual-Wilson leaf remains **OPEN**.

## 1. Exact source statement

For a finite dictionary with a symmetric stress tensor `T` and for a test `f` on `n` fields, with `g` a bounded family of smooth `Sym²R⁴`-valued tests supported in the closed unit ball, define

```
E_{f,𝔅}(R) = sup_{|z|≥R} sup_{g∈𝔅} |S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f)|,
```

where `τ_z g` sits in the slot of `T`. Condition `(AN)` holds when `liminf_{R→∞} R⁴ E_{f,𝔅}(R) = 0` for all `f` and `𝔅`. Theorem `s08:annulus` states that translation invariance, the local Ward identity `(W_{K,Q})`, and `(AN)` imply the twisted rotation identity `S_n((L_X − K^{(n)}(X))f)=0` for every `X∈so(4)`. Theorem `thm:euclidean(iii)` assumes, in addition to two-frame reflection positivity `(SD)`, the Ward identity and `(AN)` on lists consisting of one frame insertion and copies of the scalar field `S`, and concludes `SO(4)` covariance of normalized-frame lists (up to a hypercubic intertwiner, with the `N=0` all-list extension requiring the same conditions on all frame lists). Remark `s08:rem:singleT` notes that scalar-sector clustering does not give `(AN)` on these frame lists because both correlation slots contain non-scalar insertions; under `(SD)`, `(AN)` there follows if the reconstruction from words with at most one frame insertion has a spectral gap.

Two wording corrections are worth recording. First, this leaf is an annular correlation-decay condition; it contains no chiral or 't Hooft anomaly equation, anomaly coefficient, or quantization condition. Second, "two-frame annulus input" is imprecise: the annular condition is on lists with one frame insertion plus scalars (the `T` slot adds a second non-scalar test), while `(SD)` on two-frame lists is a separate reflection-positivity hypothesis.

## 2. Finite torus: exact facts and the shell identity

On a finite periodic box the exact facts for the Wilson measure are discrete translation invariance, exact hypercubic `B_4` covariance (equal periods), the local Ward identity with lattice contact, reflection positivity, and a finite-box spectral gap `m(L,a)>0` that is not uniform in `(L,a)`. There is no continuous `SO(4)` rotation symmetry and no global rotation field: every smooth periodic vector field `χ` on a torus has `∫ ∂_μ χ_ν = 0`, so its gradient cannot equal a fixed nonzero skew matrix `X` everywhere.

For a test `f` supported in radius `s` and `χ^R(y)=ω(y/R)Xy` with `ω=1` near `0` and `0` outside radius `2`, the local Ward identity yields the exact finite-`R` shell identity

```
S_n((L_X − K^{(n)}(X))f) = −[ S_{1+n}(h^R ⊗ f) − S_1(h^R) S_n(f) ],   h^R_{μν}(y)=∂_μω(y/R)(Xy)_ν,
```

supported in the annulus `R≤|y|≤2R`. Decomposing the annulus into unit-ball pieces on `(1/2)Z⁴` gives

```
| S_n((L_X − K^{(n)}(X))f) | ≤ c₀ (1+R)⁴ E_{f,𝔅_X}(R−1),      c₀ = 4096.
```

The value `4096 = 8⁴` follows from the exact shell point count `(8R+5)⁴ < 4096(1+R)⁴` (exact counts for `R=1,2,3` are `6577, 49624, 188864`). The vacuum term of the shell vanishes because `Tr(tX)=0` for symmetric `t` and skew `X`.

Consequently there is no exact twisted rotational identity on a finite torus without controlling the shell defect: the radius `R` cannot tend to infinity on a fixed torus, and on a chart the identity only holds up to the bound above. Moreover literal `(AN)` fails on any fixed periodic torus with nonzero connected correlator: periodic wrapping gives `C(z+ℓ e_0)=C(z)`, so `E(R) ≥ |C(z_0)|>0` for all `R`, and `R⁴E(R)→+∞`. Literal `(AN)` holds on a fixed torus only if the connected correlator vanishes identically. The correct finite-box input is therefore a chart-restricted uniform bound, not literal torus `(AN)`.

## 3. Continuum bridge theorem

Let `S^{(N)}` be the cutoff Schwinger functionals along the common extraction of boxes with spacing `a_N→0` and physical side `ℓ_N→∞`, and `S` the limiting family. For frame lists `f` (one frame insertion plus copies of `S`), define the no-wrap defect on the chart `R≤|z|≤ρ_N := ℓ_N/2 − 4`:

```
E^{(N),T}_{f,𝔅}(R) = sup_{R≤|z|≤ρ_N} sup_{g∈𝔅} |S^{(N)}_{1+n}(τ_z g⊗f_N) − S^{(N)}_1(τ_z g) S^{(N)}_n(f_N)|.
```

Fixed-test convergence along the extraction gives `C^{(N)}_{g,f}(z) → C_{g,f}(z)` for each fixed `z,g,f`.

**Uniform bridge.** If for every `f,𝔅` there is a sequence `R_j→∞` (eventually inside the charts) with

```
lim_{j→∞} limsup_{N∈I} R_j⁴ E^{(N),T}_{f,𝔅}(R_j) = 0,        (U-AN)
```

then the limit satisfies `(AN)` on those frame lists. Indeed, for any `z` with `|z|≥R_j` and large `N` with `|z|≤ρ_N`, the cutoff bound gives `R_j⁴|C^{(N)}_{g,f}(z)|≤B_j+o(1)`; passing to the limit and taking suprema gives `R_j⁴E_{f,𝔅}(R_j)≤B_j→0`. In particular the stronger uniform power bound `E^{(N),T}_{f,𝔅}(R) ≤ C_{f,𝔅}(1+R)^{-4-ε}` with `ε>0` and constants independent of cutoff and volume implies `(AN)`; exponential decay uniform in cutoff does too. At the critical exponent `p=4`, `E(R)=C(1+R)^{-4}` fails (`R⁴E→C>0`), while `C R^{-4}/(1+\log_2 R)` along `R=2^m` passes. The implication is one-way: limit `(AN)` plus fixed-test convergence does not imply the uniform bound.

## 4. The uniformity gap is exact

The missing uniformity is not a technicality. Define `E_k(R)=R^{-4}` for `R≤k` and `E_k(R)=R^{-5}` for `R>k` (`k,R` positive integers). For every fixed `k`, `liminf_R R⁴E_k(R)=0`; but the pointwise limit is `E_∞(R)=R^{-4}`, for which `R⁴E_∞(R)=1`. In fact

```
sup_k liminf_R R⁴E_k(R) = 0  <  1 = liminf_R sup_k R⁴E_k(R).
```

For every finite truncation `k≤K`, `liminf_R sup_{k≤K} R⁴E_k(R)=0`, so the failure only appears after `K→∞`. Conversely a uniform bound `liminf_R sup_k R⁴E_k(R)=0` does pass to a pointwise limit. Thus a finite-cutoff proof of `(AN)` at every cutoff, even together with convergence of fixed-test pairings, cannot yield `(AN)` for the limit without a uniform estimate of the form `(U-AN)`. The witness is a pure quantifier counterexample, not a claim about an Osterwalder-Schrader or Wilson model.

## 5. Reduction to a frame-sector gap and missing lemmas

Under `(SD)`, translation invariance, hypercubic covariance, and reflection positivity, suppose the Osterwalder-Schrader reconstruction `H'` from words with at most one frame insertion has a spectral gap `m_frame>0`. Applying the proof of Smith's clustering proposition to `H'` gives, for frame lists `f` of support radius `s`,

```
|C_{g,f}(z)| ≤ C_{f,𝔅} e^{-m_frame|z|/2}  for |z|≥2(s+3),
```

with `C_{f,𝔅}=e^{m_frame(s+3)} c_𝔅 ||[F]||`. Hence `(AN)` holds on the frame lists of `thm:euclidean(iii)`. Combined with the Ward identity and translation invariance, the annulus theorem gives the twisted identity and then frame covariance. This is exactly the conditional route stated in `s08:rem:singleT`.

For actual 4D SU(2) Wilson theory the following three sufficient/defining statements are open:

1. **Literal annular condition** `L_AN-frame`: `liminf_R R⁴E_{f,𝔅}(R)=0` for the frame lists of the common-extraction limit (and all frame lists for the `N=0` extension).
2. **Uniform lattice bound** `L_UAN-exp`: `E^{(N),T}_{f,𝔅}(R) ≤ C_{f,𝔅}(1+R)^{-4-ε}` uniformly in cutoff and volume on the no-wrap chart. It implies `L_AN-frame` by the bridge above; no such actual-Wilson bound is known.
3. **Frame-sector gap** `L_FRAME-GAP`: spectral gap `m_frame>0` of the reconstruction from words with at most one frame insertion under `(SD)`. It implies `L_AN-frame`; it is stronger than `(AN)`, and is not implied by the scalar sector gap.

None follows from the existing scalar Hypothesis `E`/`F4`, `(I2)`, or finite-box gaps: scalar clustering applies only to scalar-sector lists, the uniformity gap blocks limit arguments without uniform control, and finite-box gaps are not volume-uniform. All remain open for actual 4D SU(2) Wilson theory.

## 6. Determinism and reproduction

All finite algebra, shell counts (`c₀=4096`), exponent tables (`p=3,4,5`), the uniformity witness, the periodic no-go, and corruption controls (flipped symmetry, exponent `4→3`, critical `p=4`, nonuniform truncation) are checked by a pure-standard-library deterministic script with 72 checks and 0 failures. The script reads the published manuscript files read-only and uses no network; all rational identities are exact.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
