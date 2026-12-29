# Multiplicity-aware spin-network weighted norms: an exact `Q8` open-edge counterexample and corrected thresholds

**Scope.** Exact finite-group Hilbert-space coefficient norms and finite arithmetic only. The counterexample lives on the single open-edge boundary space `L^2(Q8)` of a finite-group model; it refutes a class-function-to-matrix-value transfer and corrects finite-model weighted-norm thresholds. It does not address or refute actual four-dimensional `SU(2)` lattice Yang-Mills estimates, constructive-RG maps, continuum limits, or mass-gap statements. All constants are exact rationals/algebraic numbers verified by a deterministic pure-standard-library script.

## 1. Multiplicity-aware weighted coefficient theorem

Let `H` be a finite-dimensional Hilbert space with orthonormal basis indexed by `(rho, alpha)`, where `rho` runs over nontrivial irreps or spin sectors and `alpha = 1,...,m_rho` runs over the multiplicity space (edge, intertwiner, or boundary indices). For `psi = sum_{rho,alpha} c_{rho,alpha} e_{rho,alpha}` and weights `w_rho >= 0`, define

```
||psi||_w := sum_{rho != 1} w_rho sum_{alpha=1}^{m_rho} |c_{rho,alpha}|.
```

**Theorem 1.** For every `psi in H`,

```
||psi||_w <= C_2(w) ||psi||_2,     C_2(w) := ( sum_{rho != 1} w_rho^2 m_rho )^{1/2}.
```

Equality holds if and only if there is `lambda >= 0` with `|c_{rho,alpha}| = lambda w_rho` for all `rho != 1` and all `alpha` (the trivial-sector coefficient is outside the norm). Hence `C_2(w)` is the exact operator constant on the `L^2` unit sphere.

**Proof.** Apply Cauchy-Schwarz twice:

```
sum_rho w_rho sum_alpha |c_{rho,alpha}|
  <= sum_rho w_rho sqrt(m_rho) (sum_alpha |c_{rho,alpha}|^2)^{1/2}
  <= (sum_rho w_rho^2 m_rho)^{1/2} (sum_{rho,alpha} |c_{rho,alpha}|^2)^{1/2}.
```

The first step is equality iff `|c_{rho,alpha}|` is constant in `alpha` for each `rho`; the second iff `||c_rho||_2` is proportional to `w_rho sqrt(m_rho)`. Together they give `|c_{rho,alpha}| = lambda w_rho`, attained by equal phases. ∎

Since normalized counting/Haar measure gives `||psi||_2 <= ||psi||_infinity`, `C_2(w) <= 1` is a sufficient contraction criterion for `||psi||_w <= ||psi||_infinity`. It is multiplicity-aware: it grows with `sum w_rho^2 m_rho`, not with the irrep count.

For `H = L^2(G)` (one open edge between two external boundary endpoints, no internal vertices to gauge), the orthonormal Peter-Weyl basis is `phi^rho_{ij}(x) = sqrt(d_rho) rho_{ij}(x)`, `1 <= i,j <= d_rho`, so `m_rho = d_rho^2` and `sum_{rho != 1} d_rho^2 = |G| - 1`. For class functions only one coefficient per irrep survives (`m_rho = 1`), recovering the classical character-basis setting.

## 2. Exact `Q8` class-function constants

Let `Q8 = {+1,-1,+i,-i,+j,-j,+k,-k}`. It has four 1D irreps and one 2D irrep. In the character basis, the two-sided dual formula is

```
C_G(w) = max_{epsilon in {+1,-1}^{cl(G)-1}} (1/|G|) sum_{g in G} | sum_{rho != 1} epsilon_rho w_rho chi_rho(g) |.
```

Exact enumeration of all `2^4 = 16` sign vectors for `Q8` gives `C_Q8(1) = 7/4` (attained at one sign pattern), not the Hilbert-Schmidt value `2`. For equal weight `c` on all four nontrivial irreps,

```
C_Q8(c) = 7c/4,    C_Q8(c) <= 1 <=> c <= 4/7 = 0.571428571...,
Omega C_Q8(c) <= 1 <=> c <= 4/(7 Omega) = 0.5698137868...,
```

where `Omega = atanh(1/(4e))/(1/(4e)) = 1.002833881185041178...`. At `c = 1/2`, `C_Q8(1/2) = 7/8 = 0.875 < 1` and `Omega * 7/8 = 0.877479646... < 1`. Indeed `t = 1/(4e) < 1/10` (using `e > 5/2`) gives `Omega = atanh(t)/t < 1/(1-t^2) < 100/99`, so `Omega * 7/8 < 175/198 < 1`.

## 3. Explicit open-edge `Q8` tensor and failure at `c = 1/2`

Order the elements as `(1,-1,i,-i,j,-j,k,-k)` and define

```
F = (1, 1, 1, -1, 1, -1, 1, -1) : Q8 -> {+1,-1}.
```

Then `||F||_infinity = 1` and `||F||_2 = 1`. Expanding in the orthonormal nontrivial basis (three 1D characters and the four entries of `sqrt(2) rho_2D` in order `(1,1),(1,2),(2,1),(2,2)`) gives exactly

```
c_a = c_b = c_c = 1/4,
c^{2D} = [ -i sqrt(2)/4,        sqrt(2)/4 (1 - i) ;
           -sqrt(2)/4 (1 + i),  i sqrt(2)/4       ].
```

The seven nontrivial coefficient magnitudes are

```
(1/4, 1/4, 1/4, sqrt(2)/4, 1/2, 1/2, sqrt(2)/4),
```

whose sum is `7/4 + 1/sqrt(2) = 2.457106781...`. Plancherel holds exactly: the trivial (mean) coefficient is `1/4`, and `1/16 + 15/16 = 1`.

With uniform weight `c` on every nontrivial matrix coefficient, `||F||_{w,c} = c(7/4 + 1/sqrt(2))`. At `c = 1/2`,

```
||F||_{w,1/2} = 7/8 + 1/(2 sqrt(2)) = 7/8 + sqrt(2)/4 = 1.228553390... > 1 = ||F||_infinity.
```

The inequality is exact: `7/8 + 1/(2 sqrt(2)) > 1` iff `4 > sqrt(2)` iff `16 > 2`. Thus the weighted contraction fails on `L^2(Q8)` at `c = 1/2`, even though both class-basis certificates pass (`7/8 < 1` and `Omega * 7/8 < 1`). In particular the class-function threshold `4/7` and same-budget threshold `4/(7 Omega)` do not extend to general matrix-valued/open-edge tensors at the same weights.

**Exact full-space thresholds.** For uniform `c`, Theorem 1 gives `C_2(Q8,c) = c sqrt(7)` (sharp on the `L^2` sphere), hence

```
C_2 <= 1       <=> c <= 1/sqrt(7) = 0.3779644730...,
Omega C_2 <= 1 <=> c <= 1/(Omega sqrt(7)) = 0.3768963934... .
```

The interval `1/sqrt(7) < c <= 4/7` is where the class-function certificate passes but the full Plancherel constant exceeds one; `c = 1/2` lies in this gap and is settled as an actual `L^infinity` violation by the explicit witness above. At `c=1/2`, `C_2 = sqrt(7)/2 = 1.322875655... > 1` and `Omega C_2 = 1.326624528... > 1`.

**Exact `L^infinity` bracket.** The sharp full-space `L^infinity` operator constant at unit uniform weight, `C_inf^mat(Q8,1) = sup_{||psi||_infinity <= 1} ||psi||_{w,1}`, satisfies the exact bracket

```
7/4 + 1/sqrt(2) = 2.457106781... <= C_inf^mat(Q8,1) <= sqrt(7) = 2.645751311... .
```

The lower bound is the explicit tensor `F`; the upper bound is `||psi||_2 <= ||psi||_infinity` and Theorem 1. The exact `L^infinity` value is left open.

## 4. Finite-group table and canonical `w = 1/d`

For uniform unit weight, `sum_{rho != 1} d_rho^2 = |G| - 1` gives the following exact multiplicity data:

| Group `G` | `|G|` | irrep dims | `sum_{rho != 1} d_rho^2` | `C_class(1)` | class threshold | `C_2(1)` | `L^2` threshold |
|---|---:|---|---:|---:|---:|---:|---:|
| `Q8`, `D4` | 8 | `1,1,1,1,2` | 7 | `7/4` | `4/7` | `sqrt(7)` | `1/sqrt(7)` |
| `S3` | 6 | `1,1,2` | 5 | `4/3` | `3/4` | `sqrt(5)` | `1/sqrt(5)` |
| `Z3` | 3 | `1,1,1` | 2 | `4/3` | `3/4` | `sqrt(2)` | `1/sqrt(2)` |
| `Z4` | 4 | `1,1,1,1` | 3 | `3/2` | `2/3` | `sqrt(3)` | `1/sqrt(3)` |
| `Z2` | 2 | `1,1` | 1 | `1` | `1` | `1` | `1` |

For the nonabelian groups `Q8/D4/S3`, `C_class^2 < sum_{rho != 1} d_rho^2` strictly (`49/16 < 7`; `16/9 < 5`), so the class gap is genuine. For abelian groups class functions exhaust `L^2(G)` (`m_rho = 1`) and the `C_2` column is only a non-sharp Hilbert-Schmidt sufficient bound.

For canonical weights `w_rho = 1/d_rho` on `Q8`, the class-function Cauchy-Schwarz square is `sum (1/d)^2 = 3 + 1/4 = 13/4`, while the full `L^2(Q8)` multiplicity square is `sum (1/d)^2 d^2 = 4`; the finite-group penalty is finite. For `SU(2)` with one open edge, `m_d = d^2` gives `sum_{d=2}^K (1/d)^2 d^2 = K-1 -> infinity`, and edge-index multiplicity `m_d = d` gives the divergent harmonic sum. Both confirm the infinite-group failure side of the class-to-matrix scope guard.

## 5. Verification and scope lock

A deterministic pure-Python standard-library script using exact `Fraction` arithmetic in `Q(sqrt(2))` and `Q(sqrt(2))[i]` verifies: the `Q8` group and representation laws; orthonormality of all eight Peter-Weyl basis functions; character orthogonality; the exact 16-vertex class maximum `7/4`; the sharp `L^2` constant `sqrt(7)`; all coefficients, moduli, Plancherel identities, and weighted norms of `F`; the exact thresholds and `Omega` inequality; the group-dimension table; canonical-weight finite/infinite behavior; and corruption controls (a flipped value or corrupted character is detected). It performs 53 exact checks with zero failures.

These are finite-group single-open-edge model statements. They refute a class-function-only weighted-norm generalization and correct finite-model thresholds; they do not assert any actual four-dimensional `SU(2)` Wilson, constructive-RG, continuum, or mass-gap theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
