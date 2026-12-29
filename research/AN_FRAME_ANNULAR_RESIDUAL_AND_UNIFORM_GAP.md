# Annular residual bounds, the sharp R^4 threshold, and the finite/continuum uniformity gap for the frame-list annular condition

## Summary

The annular condition `(AN)` on frame lists in the audited Yang-Mills reconstruction manuscript is purely a connected-correlator decay condition with a critical `R^{-4}` tail. We prove an exact quantitative residual theorem: a nonzero residual of the twisted Ward identity forces `liminf_{R→∞} R^4 E(R) ≥ |residual|/c_0`, with an elementary certified constant `c_0 = 6561` (sharply `4096` by exact shell counting), and the constant `1/c_0` is sharp. We construct an exact one-parameter Källén-Lehmann family showing the `R^{-4}` exponent is critical: for smoothness parameter `β`, `t^{2β+2} C_β(t) ↑ 2(2β+1)!`, so `(AN)` holds iff `β > 1`; at the critical value `β = 1` the exact limit is `12 > 0` (failure), while `β = 2` gives exact limit `240` with `R^4 C_2(R) ≤ 240/R^2 → 0` and yet no spectral gap and no exponential clustering. Truncating the measure at `ε > 0` gives exponential decay rate `ε` and passes `(AN)` for every `ε > 0`, while the pointwise limit `ε ↓ 0` fails with limit `12`; hence finite-cutoff exponential decay at rates `m_N → 0` cannot imply continuum `(AN)`, and a uniform-in-cutoff bound is indispensable. We also record the exact quantifier normal forms, the exponent threshold table (`p > 4` passes, `p = 4` fails, `p < 4` diverges), and a source-fidelity correction: `(AN)` concerns one-frame-insertion-plus-scalar-copy lists; two-frame lists are governed by the separate source condition `(SD)`. All statements about the actual 4D SU(2) Wilson leaf remain open.

## 1. Source-locked condition

In the audited manuscript (`sec08.tex`, Definition `s08:def-AN`), for a finite dictionary with stress tensor `T` (`V_T = Sym²R⁴`), `f ∈ C_c^∞(D_n; V^{⊗n}⊗C)`, and a bounded set `𝔅` of smooth `Sym²R⁴⊗C`-valued tests supported in the closed unit ball,

```
E_{f,𝔅}(R) = sup_{|z|≥R} sup_{g∈𝔅} |S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f)| ∈ [0,∞],
(AN) on length-n lists  ⇔  ∀f ∀𝔅:  liminf_{R→∞} R^4 E_{f,𝔅}(R) = 0.
```

The quantifier order is `∀f ∀𝔅 ∃R_j→∞`; the sequence may depend on `f,𝔅`, there is no uniformity in `f,𝔅`, no rate, and no uniformity in lattice cutoff or volume. `E_{f,𝔅}` is nonincreasing in `R`. The condition enters `s08:annulus`: translation invariance + Ward identity `(W_{K,Q})` + `(AN)` imply the twisted identity `S_n((L_X − K^{(n)}(X))f) = 0`; and `thm:euclidean(iii)` uses `(AN)` together with the two-frame source condition `(SD)` and the frame-slot Ward identity to obtain `O(4)` covariance of single insertions of the normalized curvature frame. Remark `s08:rem:singleT` states that scalar-sector clustering does not supply `(AN)` on these lists, and that under `(SD)` it would follow if the reconstruction from words with at most one frame insertion has a spectral gap.

The phrase "two-frame annulus input" used in some earlier campaign summaries is imprecise. In the manuscript `(SD)` is assumed for lists with two frame insertions and scalar spectators, whereas `(AN)` is assumed on lists consisting of one frame insertion and copies of the scalar field `S`; the stress-tensor test in the extra slot supplies the second non-scalar test. Corrected wording: **`AN_FRAME` is the annular condition on one-frame-insertion-plus-scalar-copy lists; the two-frame-list condition is the separate leaf `SD_FRAME`.** Likewise `AN` abbreviates *Annular*; it is not a chiral, 't Hooft, or quantization anomaly. The only anomaly-like object is the local index contact `K` in the twisted Ward identity, whose finite-dimensional `B_4/O(4)` cohomology is a separate algebraic problem.

## 2. Quantitative residual theorem

Let `S` be translation invariant and satisfy `(W_{K,Q})` on length-`n` lists with local contact `K` and `Q`. Fix `X ∈ so(4)` and `f ∈ C_c^∞(D_n; V^{⊗n}⊗C)` supported in `{max_i |x_i| ≤ s}`. Put `C_X(f) = S_n((L_X − K^{(n)}(X))f)`. For `R ≥ s+1` and `h^R_{μν}(y) = ∂_μω(y/R)(Xy)_ν` supported in `{R ≤ |y| ≤ 2R}`:

```
C_X(f) = −[ S_{1+n}(h^R ⊗ f) − S_1(h^R) S_n(f) ],
|C_X(f)| ≤ c_0 (1+R)^4 E_{f,𝔅_X}(R−1),
liminf_{R→∞} R^4 E_{f,𝔅_X}(R) ≥ |C_X(f)| / c_0.
```

Proof sketch: the Ward identity with `χ^R(y) = ω(y/R) Xy` gives the first line; the bulk term vanishes because `T_{μν}` is symmetric and `X` skew; the vacuum annular term vanishes because the vacuum matrix `t` is symmetric and `X` skew; the connected part is linear in the `h^R` test and the unit-ball bump cover of the shell has at most `(8R+5)^4 ≤ c_0 (1+R)^4` terms. Writing `u = R−1`, `u^4 E(u) ≥ (|C_X(f)|/c_0)(u/(u+2))^4 ↑ |C_X(f)|/c_0`.

An elementary certified constant is `c_0 = 6561 = 9^4` since `8R+9 ≤ 9(R+1)`; exact shell counting sharpens it to `c_0 = 4096 = 8^4`. Consequences:

1. `(AN)` implies the twisted identity; a nonzero twisted residual certifies failure of `(AN)` with explicit quantitative margin; for canonical contact `K = dD`, failure of `SO(4)` covariance certifies failure of `(AN)`.
2. The implication is strictly one-way: the twisted identity (or `O(4)` covariance) does not imply `(AN)`.
3. The constant `1/c_0` is sharp for the displayed inequality: `E_*(u) = 1/[c_0(u+2)^4]` is decreasing, attains equality for `|C| = 1`, and has `lim_{u→∞} u^4 E_*(u) = 1/c_0`.

## 3. Exact critical-weight Källén-Lehmann family

For `β ≥ 0` put

```
C_β(t) = ∫_0^1 2 u^{2β+1} e^{-ut} du .
```

Each `C_β` is a Laplace transform of a positive measure in the energy `u ≥ 0`, hence positive definite and reflection positive. For integer `m = 2β+1`:

```
t^{m+1} C_β(t) = 2 m! [1 − e^{-t} Σ_{j=0}^{m} t^j/j!],
0 < t^{m+1} C_β(t) < 2 m!,     lim_{t→∞} t^{m+1} C_β(t) = 2 m!.
```

Thus `R^4 C_β(R) ~ 2(2β+1)! R^{2−2β}`:

| `β` | exponent | `lim_{R→∞} R^4 C_β(R)` | `(AN)` | gap / exponential decay |
|---:|---:|---:|---|---|
| `1/2` | 3 | `∞` (`~4R`) | FAIL | no |
| `1` (critical) | 4 | `12` | FAIL (`liminf = 12`) | no |
| `3/2` | 5 | `0` (`~48/R`) | PASS | no (spectrum reaches 0) |
| `2` | 6 | `0` (`~240/R^2`) | PASS | no (no gap, no exponential decay) |

Rational interval enclosures of `e^{-t}` certify these inequalities without floating-point input: `0 < t^4 C_1(t) < 12` with `t^4 C_1(t) > 11.8` for `t ≥ 10` and deviation `< 0.125`; `0 < t^6 C_2(t) < 240` and `> 200` for `t ≥ 10`, so `t^4 C_2(t) < 240/t^2 ≤ 1/k` for `t ≥ √(240k)`; `1 − e^{-1} P_5(1) > 1/2000` gives `C_2(t) ≥ (12/100) t^{-6}` for `t ≥ 1`, hence for every `m > 0`, `e^{mt} C_2(t) ≥ m^7 t / 42000 → ∞`, proving absence of exponential clustering; the density `2u^5` on `[0,1]` has spectrum `[0,1]`, proving absence of a spectral gap.

Therefore the spectral-gap/exponential-clustering route is strictly stronger than `(AN)`: `β = 2` obeys `(AN)` with no gap, and `β = 1` fails at the exact critical weight `R^{-4}` with limit `12`.

## 4. Finite-cutoff uniformity obstruction and transfer lemma

For `ε > 0` let `C_{1,ε}(t) = ∫_ε^1 2u^3 e^{-ut} du`. Then `C_{1,ε}(t) ≤ (1/2) e^{-εt}`, so every `ε > 0` has exponential decay rate `ε` and satisfies `(AN)` with `limsup = 0`, indeed `R^4 C_{1,ε}(R) ≤ 120/(ε^5 R) → 0`. As `ε ↓ 0`, `C_{1,ε}(t) ↑ C_1(t)` pointwise and `lim_{R→∞} R^4 C_1(R) = 12 > 0`: the limit fails `(AN)`. Hence finite-cutoff theories with exponential decay rates `m_N → 0` can have a limit failing `(AN)`; no continuum annular conclusion follows from fixed-cutoff clustering alone.

Conversely, the uniform transfer lemma is exact: if connected correlators converge pointwise on fixed tests and `E_N(R) ≤ C e^{-mR}` with `C,m` independent of the cutoff index `N` (or `E_N(R) ≤ C R^{-4−ε}` with `C,ε` uniform), then the same bound passes to the limit, which therefore satisfies `(AN)` (indeed with `limsup = 0`). Thus the exact missing uniformity is a single-frame-sector clustering/gap estimate with constants independent of cutoff and volume.

## 5. Quantifier normal forms and threshold table

For nonincreasing `E ≥ 0`:

- `(AN)` is equivalent to `∀k≥1 ∃R_k ≥ k : R_k^4 E(R_k) ≤ 1/k`, and to existence of `R_k → ∞` with `R_k^4 E(R_k) → 0`.
- It is not equivalent to `limsup R^4 E(R) = 0`: with `R_j = 2^{2^j}` and `E(R) = R_j^{-5}` on `[R_j, R_{j+1})` (monotone), `R_j^4 E(R_j) = 1/R_j → 0` while at `R = R_{j+1}−1`, `R^4 E(R) ≥ R_j^3/16 → ∞`.
- `E(R) = C R^{-p}`: `p > 4` passes, `p = 4` fails with `liminf = C`, `p < 4` fails with `liminf = ∞`.
- `E(R) = C e^{-mR}` passes with explicit bound `R^4 E(R) ≤ 120 C/(m^5 R) → 0` using `e^x > x^5/120`.
- `(AN)` needs no power gain: `E(R) = R^{-4}/(1 + floor(log_2 R))` has `R^4 E(R) → 0` but decays slower than every `R^{-4−ε}`.

## 6. Finite/continuum compatibility and open bridge

On a finite periodic torus the actual Wilson measure has exactly: discrete translation invariance, exact `B_4` hypercubic covariance, the local Ward identity with lattice contact, reflection positivity, and a fixed-box transfer gap `m(L,a) > 0` that is not uniform in `(L,a)`. There is no global rotation vector field `Xy` and no continuous `SO(4)` symmetry on the torus; the twisted identity is a continuum `R^4` statement whose cutoff proof produces an annular connected error bounded by `c_0(1+R)^4 E(R−1)`, not zero on the torus. The literal `|z| → ∞` condition wraps periodically at fixed torus and does not hold there.

For actual 4D SU(2) Wilson the sufficient inputs remain open: the frame-slot Ward identity on one-frame-plus-scalar lists, the two-frame source condition `(SD)` beyond separated/reflected pairs, a uniform connected frame-correlator estimate `(U-exp)/(U-pow)/(U-AN)`, and the single-frame-sector spectral gap under `(SD)`. The scalar terminal hypothesis is scalar-sector and itself unproved in the manuscript. Accordingly the actual-Wilson frame annular leaf remains open; no model-class or finite-dimensional statement here is promoted to a 4D SU(2) Wilson theorem.

## 7. Verification

A deterministic pure-Python standard-library check script (73 checks, 0 failures) certifies: the source-line locks; the quantifier forms, threshold table, exponential dominance and monotone `liminf = 0, limsup = ∞` witness; the cover bound `(8R+9)^4 ≤ 6561(R+1)^4` and the sharp `1/c_0` witness; exact rational enclosures for `e^{-t}`, `t^4 C_1(t)`, `t^6 C_2(t)`, the lower bound for `C_2`, the finite-`ε` family and its exponential bound; and six corruption controls (each mutated assertion fails as expected).

**Labels and scope.** The residual theorem, quantifier forms, cover/sharpness arithmetic and Källén-Lehmann identities are `PROVED` exact algebra/rational inequalities; the critical-weight `β = 1` member is a `COUNTEREXAMPLE` in the 1D Källén-Lehmann model class (not actual Wilson); the uniform transfer lemma is `PROVED-CONDITIONAL` on a uniform-in-cutoff bound; the wording correction is an `ERRATUM` candidate; actual 4D SU(2) Wilson `AN_FRAME`, `WARD_FRAME`, `SD_FRAME`, the frame-sector gap, existence, mass gap and the Clay problem remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
