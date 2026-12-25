# earlier report REPORT - Sharp dimension bound for class-function response norms: the centre-blind SO(3)/SU(2) sector and layered BP_loc rates

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | Nonabelian layered separators: real class functions / SU(2) classes - specifically the **centre-blind adjoint / SO(3) class-function sector** (primary); class-function `BP_loc` rate constants (secondary). |
| **Exact claims / labels** | **Theorem A (`PROVED`, compact groups, class functions).** Let `G` be a compact group with Haar probability, `g` a real central (class) function with mean zero, variance `v = ∫ g²`, and Peter-Weyl coefficients `c_ρ = ⟨g, χ_ρ⟩` over irreps `ρ` with characters `χ_ρ` normalised in `L²(G)`. Let `Λ(g) = max_ρ |c_ρ| / d_ρ` be the single-link convolution norm and `d_*(g) = min{d_ρ : c_ρ ≠ 0}`. Then `Λ(g)² ≤ v / d_*(g)²`. Equality holds iff `g` is a scalar multiple of a single minimal-dimensional nontrivial irreducible character. **Corollary A1 (`PROVED`, full SU(2) classes).** `d_* ≥ 2`, so `Λ(g)² ≤ v/4`, sharp at the fundamental character `χ_{1/2}` (`Gmax=2, v=1, Λ=1/2`); uniform layered rate `varpi ≥ 1 - m² v/4`, giving `63/64` at legal `m=1/4` and boundary limit `15/16`. **Theorem B (`PROVED`, centre-blind / SO(3) sector).** If `g` is a class function on `SU(2)` with `g(-U) = g(U)` (equivalently a class function on `SO(3)`), then only integer-spin characters `l ≥ 1` (dimensions `3,5,7,...`) occur; hence `d_*(g) ≥ 3` and `Λ(g)² ≤ v/9`, sharp at the adjoint character `χ_1(U) = 4cos²θ - 1` (`Gmax=3, v=1, Λ=1/3`). **Corollary B1 (layered rate).** For every centre-blind real class function and admissible `m Gmax < 1`, `BP_loc(n', 1 - m² Λ² ρ_K) ≥ 1 - m² v/9`; for the adjoint character the rate is `1 - m²/9` (`323/324` at `m=1/6`, `143/144` at `m=1/4`, boundary limit `80/81`). **Corollary B2 (`NO-GO`).** Every centre-blind class function satisfies `Λ(g) ≤ Gmax/3` (normalised `Gmax=1`: `Λ ≤ 1/3`), so no centre-blind class function can be a sign character or attain sign-character strength `Λ=1`; universally over all admissible centre-blind class functions the layered rate obeys `varpi ≥ 1 - m² v/9 > 8/9` (conservative bound from `v < Gmax²`). **Theorem C (`PROVED`, finite analogue).** `A5` has all nontrivial real irreducible dimensions `3,3,4,5 ≥ 3`; hence every real class function on `A5` satisfies `Λ² ≤ v/9`, with equality at either 3-dimensional irrep (`Gmax=3, v=1, Λ=1/3`). **Unchanged (`OPEN`).** Actual finite-`beta` 4D SU(2) Wilson `(H2)`, `(H1)`, `BP_loc`, E, mass gap, Clay; sharp global layered `BP_loc` constant beyond the operator bound; exact `rho_K` for the adjoint class. |
| **Scope** | Constrained full-support latent-`τ` layered pure-link measure of the inherited class theorem (independent time slices, no temporal plaquettes; compact group `G`, real central mean-zero `g`, `0 < m Gmax < 1`), plus exact Peter-Weyl/character algebra for compact `SU(2)`, `SO(3)`, and the finite group `A5`. No actual 4D SU(2) Wilson theorem, no continuum or mass-gap claim; operational bounds inherit the layered-model hypotheses verbatim. |
| **Constants** | General: `Λ² ≤ v/d_*²`. Full SU(2): `d_*=2`, fundamental `Λ=1/2, v=1, Gmax=2`, `m=1/4 → 63/64`, boundary `15/16`. Centre-blind: `d_*=3`, adjoint `χ_1=4cos²θ-1`, `Gmax=3, v=1, Λ=1/3`, `m=1/6 → 323/324`, `m=1/4 → 143/144`, boundary `80/81`; universal floor `8/9`. `A5`: dims `1,3,3,4,5`, `Gmax(3D)=3, v=1, Λ=1/3`, rates `323/324` (`m=1/6`) and `143/144` (`m=1/4`). `A5` order `60=1+15+20+12+12=1²+3²+3²+4²+5²`. |
| **Files** | `REPORT.md` (this report), `CLAIM.md`, `checks.py` (pure Python 3 stdlib; exact `Fraction` and `Q(sqrt5)` arithmetic; deterministic), `checks.log` (**87 PASS / 0 FAIL**, exit 0). |
| **One-line public summary** | The single-link response norm of a class function satisfies the sharp dimension bound `Λ(g)² ≤ Var(g)/d_*²`; centre-blind `SO(3)` classes have `d_*=3`, giving the sharp adjoint layered rate `1 - m²/9`, a no-go for sign-character concentration in that sector, and a universal `8/9` rate floor. |
| **Opening exploited** | Inherited exact class theorem (`Λ(g)=max_ρ |c_ρ|/d_ρ`, layered rate `1 - m²Λ²ρ_K ≥ 1 - m²Λ²`), its full-`SU(2)` corollary `Λ² ≤ v/4` obtained only by a one-line Cauchy bound with `d_min=2`, and the explicitly open ledger target "centre-blind adjoint/SO(3) class functions". Complementary to the capacity/separator lanes: the present result classifies the operator/rate side, not the `C_A` capacity constants. |
| **Ledger status change** | Centre-blind adjoint / `SO(3)` class functions move from `OPEN` to `PROVED`: exact sharp bound `Λ² ≤ v/9`, equality classification at the adjoint character, exact layered `BP_loc` rates (`143/144` at `m=1/4`, `323/324` at `m=1/6`, boundary `80/81`), no-go `Λ ≤ Gmax/3`, universal `8/9` floor, and finite `A5` analogue. The general class response norm gains the conceptual theorem `Λ² ≤ v/d_*²` (recovering the full-`SU(2)` `v/4` bound and fitting all finite closed-group testbeds in one statement). Actual-Wilson targets remain `OPEN`. |

---

## 1. Setting and inherited theorem

Use the full-support latent-`τ` layered pure-link measure on the 4D torus from the inherited class theorem: direction-1 lines carry random hidden signs `τ_t` and group holonomies `σ_{y,t}` with conditional density `(1 + τ_t m g(h)) dHaar(h)`, all other spatial and temporal links are i.i.d. Haar, and there are no temporal plaquettes. Let `G` be a compact group with Haar probability, `g: G → R` a real central (class) function with mean zero, variance `v = ∫_G g² dHaar > 0`, `Gmax = ||g||_∞ < ∞`, and `0 < m Gmax < 1`. Write

```
Λ(g) = max_ρ |c_ρ| / d_ρ,       c_ρ = ⟨g, χ_ρ⟩_{L²(G)},
```

where `ρ` runs over irreducible unitary representations of `G`, `d_ρ` is the dimension and `χ_ρ(U) = Tr ρ(U)` is the character. The inherited class theorem proves `Λ(g) = ||C_g||_{L²(G)→L²(G)}` and, for every cube `V_x` and local function supported in a legal box,

```
||P_x restricted to W_x||² ≤ m² Λ(g)² ρ_K(g,m),
E_{n'}(f) ≥ (1 - m² Λ(g)² ρ_K(g,m)) Var(f) ≥ (1 - m² Λ(g)²) Var(f),
```

so `BP_loc(n', varpi)` holds with `varpi ≥ 1 - m² Λ(g)²`. The input used here is only the character expansion and this rate inequality; the new content is the operator bound and its centre-blind consequences.

## 2. Theorem A - sharp dimension bound (`PROVED`)

**Theorem A.** Let `G` be a compact group and `g ∈ L²(G)` a real class function with mean zero and variance `v`. Then

```
Λ(g)² ≤ v / d_*(g)²,       d_*(g) = min{ d_ρ : c_ρ ≠ 0 }.
```

Equality holds iff `g = c χ_{ρ_0}` for one irreducible `ρ_0` with `d_{ρ_0} = d_*(g)` and a nonzero scalar `c`.

*Proof.* The irreducible characters are orthonormal in `L²(G)` (Peter-Weyl for class functions on a compact group): `⟨χ_ρ, χ_{ρ'}⟩ = δ_{ρρ'}`. Parseval gives

```
v = ||g||² = Σ_ρ |c_ρ|².
```

Hence for every `ρ`, `|c_ρ|² ≤ v`, so `|c_ρ| ≤ √v`. Dividing by `d_ρ ≥ d_*(g)` gives

```
Λ(g) = max_ρ |c_ρ| / d_ρ ≤ √v / d_*(g).
```

Squaring proves the inequality. If `g = c χ_{ρ_0}` then `v = |c|²` and `Λ = |c|/d_{ρ_0}`, so equality holds. Conversely, equality `Λ = √v/d_*` requires some `ρ` with both `|c_ρ| = √v` and `d_ρ = d_*`. Since `v = Σ_{ρ'} |c_{ρ'}|²` and `|c_ρ|² = v`, all other coefficients vanish, so `g = c χ_ρ`. ∎

The same argument applies if `G` has complex-valued characters, with `|c_ρ|` and Parseval unchanged; for all groups used below (`SU(2)`, `SO(3)`, `A5`) characters are real.

## 3. Corollary A1 - full `SU(2)` classes

For `SU(2)`, irreducible characters are `χ_n(θ) = sin(nθ)/sinθ = U_{n-1}(cos θ)` with `n = 2j+1 = d_ρ = 1, 2, 3, ...`. The trivial character has `n=1`, so every mean-zero `g` has `d_*(g) ≥ 2`. Theorem A gives

```
Λ(g)² ≤ v/4,
```

recovering the valid class-function bound used in the operator-norm correction. The bound is sharp at the fundamental character `g = χ_2 = 2 cos θ` (spin `1/2`): `Gmax = 2`, `v = 1`, `Λ = 1/2`, so `Λ² = 1/4 = v/4`. At legal `m = 1/4 < 1/Gmax = 1/2`, the uniform rate is `1 - (1/16)(1/4) = 63/64`; as `m ↑ 1/2` it tends to `1 - (1/4)(1/4) = 15/16`, matching the corrected boundary rate and excluding the withdrawn `127/128` value.

## 4. Theorem B - centre-blind `SU(2)` / `SO(3)` class functions

Write `U = diag(e^{iθ}, e^{-iθ}) ∈ SU(2)`, `θ ∈ [0,π]`. A class function `g` is **centre-blind** if `g(-U) = g(U)`. Since the center of `SU(2)` is `{+I,-I}`, such functions are exactly the pullbacks of class functions on `SO(3)` (conjugation classes of `Ad(U)`).

For `n ≥ 1` the character satisfies `χ_n(π - θ) = (-1)^{n-1} χ_n(θ)`: equivalently `χ_n = U_{n-1}(cos θ)` and `U_{n-1}(-c) = (-1)^{n-1} U_{n-1}(c)`. Thus:

- `n` odd (`n = 3,5,7,...`, integer spin `l = (n-1)/2 ≥ 1`, dimensions `3,5,7,...`) are centre-even;
- `n` even (`n = 2,4,6,...`, half-integer spin, dimensions `2,4,6,...`) are centre-odd.

The trivial character (`n=1`) is excluded by mean zero. Therefore a nonzero centre-blind real class function has Fourier support only on odd `n ≥ 3`, so `d_*(g) ≥ 3`. Theorem A yields

```
Λ(g)² ≤ v/9.
```

*Sharpness.* The adjoint character (spin `1`, `n=3`) is

```
χ_3(θ) = sin(3θ)/sin θ = U_2(cos θ) = 4cos²θ - 1.
```

It is centre-blind and has `Gmax = max_{c∈[-1,1]} |4c²-1| = 3` (values `-1` at `c=0`, `3` at `c=±1`), `v = 1` by character orthogonality, `Λ = |c_ρ|/d_ρ = 1/3`, hence `Λ² = 1/9 = v/9`. It attains equality in Theorem A.

*Layered `BP_loc` rate.* Under the inherited class theorem, every centre-blind `g` with `0 < m Gmax < 1` has

```
varpi = 1 - m² Λ(g)² ρ_K(g,m) ≥ 1 - m² Λ(g)² ≥ 1 - m² v/9.
```

For the adjoint character `v=1, Λ=1/3`, so `varpi ≥ 1 - m²/9`; admissible `m < 1/3` gives exact sample values:

| `m` | `m Gmax` | uniform `varpi = 1 - m²/9` |
|---|---|---|
| `1/6` | `1/2` | `323/324` |
| `1/5` | `3/5` | `224/225` |
| `1/4` | `3/4` | `143/144` |
| `m ↑ 1/3` | `→ 1` | `→ 80/81` |

*No-go for sign-character concentration.* Since `v ≤ Gmax²`, Theorem B gives

```
Λ(g) ≤ Gmax / 3.
```

After normalisation `Gmax = 1` this is `Λ ≤ 1/3`, whereas a sign character has `d=1`, `Gmax=1`, `v=1`, `Λ=1`. Hence no centre-blind class function can act as a sign character, and the strongest sign-character layered rate `1 - m²` is unavailable in the centre-blind sector. Moreover, for a nonconstant continuous centre-blind class function with `Gmax>0`, `v < Gmax²` (equality `|g|=Gmax` a.e. with mean zero would force a constant `±Gmax`), so

```
m² v/9 < (m Gmax)²/9 < 1/9,       varpi ≥ 1 - m² v/9 > 8/9
```

for every admissible `m` and every centre-blind class function. The value `8/9` is a conservative floor of the operator bound, not asserted to be attained by actual `Λ`; sharpness of the bound at fixed `g` is the adjoint equality above.

*Scaling check.* Replacing `g` by `λg` and `m` by `m/λ` leaves `mΛ` and `mGmax` invariant: `g=χ_3/3` has `Gmax=1, v=1/9, Λ=1/9`, legal `m=1/2` gives `1 - (1/4)(1/81) = 323/324`, the same rate as unscaled `m=1/6`.

## 5. Theorem C - `A5` finite analogue (`PROVED`)

`A5` (order 60) has irreducible complex dimensions `1,3,3,4,5` and all its characters are real-valued. The class sizes are `1,15,20,12,12`. In the exact real quadratic field `Q(√5)` with `φ=(1+√5)/2`, `φ²=φ+1`, `φ'=1-φ`, the character table is

| irrep | `1` | `2A (15)` | `3A (20)` | `5A (12)` | `5B (12)` |
|---|---|---|---|---|---|
| `1` | `1` | `1` | `1` | `1` | `1` |
| `3a` | `3` | `-1` | `0` | `φ` | `φ'` |
| `3b` | `3` | `-1` | `0` | `φ'` | `φ` |
| `4` | `4` | `0` | `1` | `-1` | `-1` |
| `5` | `5` | `1` | `-1` | `0` | `0` |

All nontrivial real irreps have dimension at least 3 (there are no nontrivial 1- or 2-dimensional irreps). Hence for every real class function `g` on `A5`, Theorem A gives `Λ(g)² ≤ v/9`. Equality holds at either 3-dimensional irrep: `Gmax = 3`, `v = 1`, `Λ = 1/3`, giving the same legal sample rates `323/324` (`m=1/6`) and `143/144` (`m=1/4`) as the continuous adjoint character. `A5` is the finite real-character analogue of the centre-blind `SO(3)` sector (unlike `A4`, whose complex 1-dimensional characters can pair into real class functions, or `S4`, which has a real 2-dimensional irrep).

## 6. Exact certificate (`checks.py` / `checks.log`, 87 PASS / 0 FAIL)

Pure Python 3 stdlib, deterministic, exact `Fraction` and `Q(√5)` arithmetic, exit 0:

- **`SU(2)` character orthogonality / mean zero:** exact product-to-sum evaluation of `(2/π)∫_0^π sin(nθ)sin(mθ)dθ = δ_{nm}` for `n,m=1..8`; `⟨χ_n, χ_1⟩=0` for `n=2..8`.
- **Parity and adjoint moments:** exact Chebyshev polynomials `U_{n-1}` for `n=1..8` verify `U_{n-1}(-c)=(-1)^{n-1}U_{n-1}(c)`; `χ_3 = U_2 = 4c²-1`, `Gmax=3`, `v=1`, `Λ=1/3`, `Λ²=v/9`; fundamental `χ_2=2c`, `Gmax=2`, `v=1`, `Λ=1/2`, `Λ²=v/4`.
- **Centre-blind sector examples:** five rational mixtures of odd characters `χ_3,χ_5,χ_7,χ_9` satisfy `Λ² ≤ v/9`; odd/even `n` parity and `min nontrivial d=3` certified.
- **Legal-domain rates:** adjoint at `m=1/6,1/5,1/4` (`mGmax<1`), boundary sequence `m_k=k/(3(k+1)) → 1/3` with limit `80/81`; fundamental `63/64` at `m=1/4` and `15/16` boundary; universal floor `1 - m²v/9 > 8/9` on a grid of legal worst-case `(G,m)`.
- **`A5` exact `Q(√5)` certificate:** class sizes and `Σd²=60`; all 25 orthonormality products `<χ_i,χ_j>=δ_{ij}` and mean-zero checks in `Q(√5)`; `3a` variance `v=1`; min nontrivial dimension 3; Parseval and `Λ² ≤ v/9` on all `5^4 - 1 = 624` nonzero integer coefficient tuples `c ∈ {-2,..,2}^4`.
- **Corruption tests:** the false denominators `1/10` and `1/16` both fail at `3a` (`1/9 > 1/10`, `1/9 > 1/16`).
- **Rate table:** four asserted rows (fundamental, adjoint at `m=1/6` and `m=1/4`, `A5` 3D) checked by exact arithmetic.

## 7. What this changes and what remains open

- **Moved:** the centre-blind adjoint / `SO(3)` class-function sector of the layered class theorem now has the sharp operator constant `Λ² ≤ v/9` (equality iff a scalar multiple of the adjoint character, for `SU(2)`/`SO(3)`), the exact adjoint rates `1 - m²/9` (`323/324` at `m=1/6`, `143/144` at `m=1/4`, boundary `80/81`), the no-go `Λ ≤ Gmax/3`, the universal rate floor `8/9`, and the exact `A5` realisation. The general theorem `Λ² ≤ v/d_*²` unifies the full-`SU(2)` `v/4` bound and the centre-blind `v/9` bound and classifies equality.
- **Not claimed:** the capacity/separator `C_A` constants of the centre-blind sector are unchanged in form (the capacity ceiling uses `v` and `Gmax`; centre-blind functions such as `clip(k|Tr U|,-1,1)` still approach `v/Gmax² → 1`). The global sharp layered `BP_loc` constant beyond the operator-norm bound, the exact `rho_K(χ_1,m)` value, and the `C_A` lower-bound witness for the adjoint class are left open.
- **Actual-Wilson frontier unchanged (`OPEN`):** all-`beta`/all-tori `(H2)`, `(H2)_diag`, `(H1)`, `BP(n0,varpi)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing `(GC*)/(CD-poly-W)/(SVG-W)`, E/FVC, mass gap, Clay. Every statement above is a constrained layered-model / compact-algebra result, not a finite-`beta` 4D SU(2) Wilson theorem. The actual-Wilson avoiding property remains the quantitative finite-`beta` isotropic temporal-spatial plaquette curvature control identified in the campaign ledger; centre-blindness is a symmetry restriction on separator class functions, not a Wilson input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
