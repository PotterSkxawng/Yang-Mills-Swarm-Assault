# AN_FRAME consumer cards: the annular condition on frame lists

**Scope:** theorem cards, dependency bounds, and errata for the open input `AN_FRAME` in the Euclidean-covariance proof of the Yang-Mills construction. The actual four-dimensional SU(2) Wilson leaf `AN_FRAME` remains **OPEN**. No model-class or finite-dimensional statement below is presented as an actual-Wilson theorem.

## 1. What the leaf actually says

In the Smith source (`sec08.tex`), `AN_FRAME` is the **annular condition** `(AN)` of Definition `s08:def-AN` (lines 406-417). It is a clustering decay condition on continuum Schwinger distributions, **not** a chiral or 't Hooft anomaly: the terms anomaly/chiral/ABJ do not appear in that section, and no anomaly algebra, anomaly coefficient, or quantization condition enters the leaf.

For a field list `f` of length `n` (in Theorem `thm:euclidean(iii)` this is **one frame insertion plus copies of the scalar field** `S`) and a bounded set `𝔅` of smooth symmetric-tensor tests supported in the closed unit ball,

```
E_{f,𝔅}(R) = sup_{|z|≥R} sup_{g∈𝔅} | S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f) |,
(AN):  liminf_{R→∞} R⁴ E_{f,𝔅}(R) = 0  for every f and 𝔅.
```

The test `τ_z g` occupies a separate stress-tensor slot, so the correlator has `1+n` slots. Condition `(AN)` is nonincreasing in `R` and is a liminf along a sequence that may depend on `(f,𝔅)`.

### Role in the proof

- **Ward annulus (`s08:annulus`, lines 422-473):** translation invariance + the Ward identity `(W_{K,Q})` + `(AN)` imply the twisted rotation identity `S_n((L_X−K^{(n)}(X))f)=0`. The proof bounds the connected annular term by `c₀(1+R)⁴ E_{f,𝔅_X}(R−1)`.
- **Frame covariance (`thm:euclidean(iii)`, lines 998-1014):** `(AN)` is assumed on lists of one frame insertion plus scalar copies, together with separate hypotheses: `(SD)` on two-frame lists, and the Ward identity on those one-frame lists. It yields `O(4)` covariance for the normalized frame plus scalars; an `N=0`/all-lists extension needs `(AN)` and the Ward identity on all frame-plus-scalar lists.
- **Boundary (`s08:rem:singleT`, lines 1031-1062):** scalar-sector clustering from the spectral gap supplies `(AN)` **only on scalar-sector lists**. For frame lists neither side of the correlator is a scalar word, so `(AN)` and the Ward identity there are separate assumptions. They would follow if, under `(SD)`, the reconstruction from words with at most one frame insertion has a spectral gap.

## 2. Consumer theorem cards

The exact open-leaf bundle for full Wightman existence/Clay in the statement-locked reading of the Smith construction has 11 leaves: four Balaban reading leaves, `R47`, the terminal clustering hypothesis, `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, and `SHARP_TIME`.

| Consumer target | Uses `AN_FRAME`? | Exact frontier / note |
|---|---:|---|
| Smith terminal clustering `E_HYP` / numerical mass-gap predicate / `SPECTRAL_GAP` | no | `E_HYP` (one rate `m>0`; equivalent to `Δ_⊥>0`) |
| Wall-II `(H2)_diag`, `H1`, `BP_loc`, `GAP_H2` | no | `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (4 leaves) |
| Scalar `E1` / scalar Wightman reconstruction on `D₀` | no | `OS_BASE + {E_HYP, I2}`; scalar `(AN)` follows from `E_HYP` via clustering only |
| `E1_FRAME` | **yes** | scalar frontier + `{SD_FRAME, WARD_FRAME, AN_FRAME}` (10 leaves) |
| `WIGHTMAN_ALL` / `EXIST_AXIOMATIC_SU2` / `CLAY_SU2` | **yes** | 11-leaf unique bundle, 11 singleton cuts |
| `CLAY_ALL_G` | **yes** | same 12-leaf bundle after adding `ALL_G_LIFT` |

**Exact ablation (finite dependency graph):** removing `AN_FRAME` kills `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2`, and `CLAY_ALL_G`, while preserving `OS_BASE`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `SPECTRAL_GAP`, `GAP_TARGET`, `MASS_GAP_QFTCONTENT`, and (with the independent Wall-II leaves) `GAP_H2`, `WALL2_GAP`, `DIAG_BP`. `AN_FRAME` alone derives nothing; frame leaves do not replace `E_HYP`.

**Missing hypotheses, all OPEN:** `SD_FRAME` (two-frame `(SD)`), `WARD_FRAME` (Ward identity on one-frame-plus-scalar lists), `AN_FRAME` (`(AN)` on those lists), `E_HYP` (terminal clustering), `I2` (stress-tensor/increment-birth input), Balaban reading leaves and `R47`, `SHARP_TIME` (sharp-time fields and spatial coincidences), and `ALL_G_LIFT` for the all-groups bundle. `UV_FEAS` is constructible.

## 3. Exact finite/continuum compatibility

- **Finite box facts:** the Wilson measure on a finite periodic box has exact discrete translation invariance, exact hypercubic `B₄` covariance, a local Ward identity with lattice contact, reflection positivity, and a fixed-box gap `m(L,a)>0` that is not uniform in box size and lattice spacing. There is no continuous rotation field on a torus and no `SO(4)` within the lattice symmetry. A finite torus chart supports only the exact shell identity

  `S_n((L_X−K^{(n)}(X))f) = −[S_{1+n}(h^R⊗f) − S_1(h^R)S_n(f)]`, with error `≤ c₀(1+R)⁴ E_{f,𝔅_X}(R−1)`.

- **Literal periodic `(AN)` fails** on a fixed torus whenever the connected frame correlator is nonzero: periodicity makes `E(R)` bounded below by a positive constant, so `R⁴E(R)→+∞`. The finite-box input must be a chart-restricted uniform bound, not literal `(AN)`.
- **Cell convention and constants:** the proof decomposes the annular test into unit-ball pieces centered at `k∈(1/2ℤ)⁴`; contributing centers lie in the closed shell `R−1≤|k|≤2R+1`. Exact counts for `R=1,2,3` are `6577, 49624, 188864`; the bound is `(8R+5)⁴ < 4096(1+R)⁴`, so `c₀=4096=8⁴`; the asymptotic density is `120π²R⁴`.
- **Continuum bridge (one-way):** a uniform-in-cutoff chart bound `∃R_j→∞: lim_j limsup_N R_j⁴ E^{(N),T}_{f,𝔅}(R_j)=0` implies `(AN)` in the limit. Uniform power decay `≤C(1+R)^{−4−ε}` with `ε>0` or uniform exponential decay implies it. Pointwise cutoff `(AN)` at every cutoff does not: the exact witness `E_k(R)=R^{−4}` (`R≤k`), `E_k(R)=R^{−5}` (`R>k`) has each cutoff `liminf R⁴E_k=0`, while the pointwise limit `R^{−4}` has `liminf R⁴E=1`.
- **Sharp exponent table:** for `E(R)=C R^{−p}`, `p<4` diverges, `p=4` gives constant `C>0` (fails), `p>4` tends to zero. Exponential decay implies `(AN)` via `R⁴e^{−mR/2} ≤ 5!·2⁵/(m⁵R) → 0`.
- **Minimal missing actual-Wilson inputs:** a frame-sector gap in the reconstruction from words with at most one frame insertion (under `(SD)`), or a uniform-in-cutoff chart bound with `R⁴E(R)→0` (power `4+ε` or exponential), or directly `(AN)` on frame lists; all remain **OPEN**.

## 4. Errata

1. **Not an anomaly:** the campaign phrase "anomaly/frame" does not correspond to the source leaf; no anomaly algebra or quantization is involved.
2. **Liminf is not a uniform bound:** `(AN)` is a liminf along a sequence depending on `(f,𝔅)`. It does not imply an `O(R^{−4−ε})` bound or a bounded `R⁴E(R)`. A nonincreasing function with `liminf R⁴E=0` and `limsup R⁴E=∞` exists explicitly (`E(R)=1/(r_j⁴ j)` on `[r_j,r_{j+1})`, `r_j=2^{2^j}`).
3. **Scalar gap does not give frame `(AN)`:** statements that "`E` enters `E1` via `(AN)`" must be read as scalar-sector only; frame `(AN)` is an additional assumption.
4. **"Two-frame annulus" wording:** `(AN)` concerns one frame insertion plus scalar copies (the stress-tensor slot is additional); the two-frame `(SD)` condition is the separate leaf `SD_FRAME`.
5. **No literal finite-torus `(AN)`,** and pointwise cutoff convergence does not pass `(AN)` to the continuum without uniformity.

## 5. Reproducibility

A deterministic pure-standard-library checker verifies the source anchors, exact rational exponent and uniformity witnesses, shell counts `6577/49624/188864`, `c₀=4096`, dependency bundles/cuts/ablation, and corruption controls; the transcript ends `SUMMARY PASS=150 FAIL=0 TOTAL=150`, exit 0. All actual-Wilson leaves remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
