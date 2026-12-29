# Strong-Coupling Constructive Route and Exact Kotecký-Preiss Ceiling for 4D SU(2) Wilson Theory

**Scope.** Actual 4D SU(2) Wilson lattice gauge theory on finite 4D tori and in the infinite-volume limit at fixed strong coupling; exact classical cluster-expansion obstruction; exact finite-dimensional rational model. No unconditional continuum limit, weak-coupling mass gap, or Clay claim is made.

## 1. Character expansion

With Wilson action `V_β(U) = β Σ_p (1 − ½ tr_f U_p)` and `x = β/2`, the Peter-Weyl expansion of the plaquette weight is `e^{x tr_f U} = Σ_{j} a_j(β) χ_j(U)` with `a_j = 2(2j+1) I_{2j+1}(β)/β`, so the normalized coefficients are

```
w_j(β) = (2j+1) I_{2j+1}(β)/I_1(β) > 0  (j>0),   w_0 = 1,
t_{1/2}(β) := w_{1/2}(β) = 2 I_2(β)/I_1(β) = β/2 − β³/48 + O(β⁵).
```

Define the reduced and multiplicity-safe activity norms

```
W(β) = Σ_{j>0} w_j = Σ_{n≥2} n I_n/I_1,
A(β) = Σ_{j>0} (2j+1)^4 w_j = Σ_{n≥2} n^5 I_n/I_1.
```

Exact rational-interval series enclosures give `1/(81e) = 0.00454172149…`, `W(9/1000) = 0.00451012… < 1/(81e) < W(1/100) = 0.00501250…`, and `A(7/12500) = 0.00448318… < 1/(81e) < A(57/100000) = 0.00456329…`. A crude closed-form bound `W(β) ≤ e^{(β/2)²}(e^{β/2} − 1)` certifies the reduced window at `β = 9/1000`.

## 2. Strong-coupling constructive theorem

In the Osterwalder-Seiler polymer representation, link integration produces at each link the trivial-representation multiplicity `N_e ≤ ∏_{p∋e}(2j_p+1)` (at most six incident plaquettes in 4D), so the total weight of polymers supported on `S` is bounded by `A(β)^{|S|}`. A fixed plaquette has at most `20` adjacent plaquettes, so connected supports of size `n` containing it number at most `80^{n−1}`. With the Kotecký-Preiss majorant `a(P)=|P|`, the criterion reduces to `Ae/(1−80Ae) ≤ 1 ⇔ A ≤ 1/(81e)`.

**Theorem 1 (`PROVED-CONDITIONAL` on quoted Osterwalder-Seiler plus Kotecký-Preiss).** For every `0 < β ≤ 7/12500` (root in `(7/12500, 57/100000)`; reduced-norm window `0 < β ≤ 9/1000`, root in `(9/1000, 1/100)`), the actual 4D SU(2) Wilson theory on every finite torus and in the infinite-volume limit has a convergent polymer expansion with linear majorant `|P|`, exponential decay of connected correlations of local gauge-invariant observables at rate at least one lattice unit uniformly in the volume, and - via reflection positivity and the standard spectral theorem - transfer gap at least one lattice unit with massive lattice Osterwalder-Schrader reconstruction.

## 3. Exact first failing lemma: the cube-polymer ceiling

A unit 3-cube boundary carries six spin-½ plaquettes with weight exactly `w_{1/2}^6`; each fixed plaquette is a face of four unit 3-cubes. The Kotecký-Preiss condition with linear majorant `a(P)=a|P|` therefore requires `4 w_{1/2}^6 e^{6a} ≤ a` for some `a>0`. Since `max_{a>0} a e^{−6a} = 1/(6e)`, necessarily

```
w_{1/2}(β)^6 ≤ 1/(24e),   i.e.   w_{1/2}(β) ≤ (1/(24e))^{1/6} ∈ (0.498, 0.499).
```

The exact root lies in `β_KP ∈ (26/25, 21/20) = (1.04, 1.05)` (`t_{1/2}(26/25) = 0.498043… < w_* < 0.502431… = t_{1/2}(21/20)`). For every `β ≥ 2`, `t_{1/2}(β) ≥ √8 − 2 = 0.828427… > 0.82 > w_*` (using the standard Bessel ratio lower bound and exact enclosure at `β=2`), and `t_{1/2}(β) → 2` as `β→∞`. Hence no linear-majorant Kotecký-Preiss expansion of this form can reach the weak-coupling/UV scaling regime.

## 4. Quantifier incompatibility with the UV mass gap

The continuum target needs a scaling sequence `β_k→∞`, `a_k→0` with uniform physical gap `m_lat(β_k)/a_k ≥ c>0`; a uniform positive lattice-unit gap instead forces the physical gap to diverge. Exact rational two-state witness: for `N≥2`, the symmetric reversible chain with `p=q=1/(2N)` has gap `γ_N = −log(1−1/N) ∈ [1/N, 1/(N−1)] → 0`, while the physical gap `Nγ_N ∈ [1, N/(N−1)] → 1`. Thus the first failing leaf of this route is the weak-coupling `β`-uniform physical-scale estimate; all actual-Wilson UV-OS continuum existence and mass-gap statements remain OPEN. The Balaban-Smith weak-coupling `(O4c)` row-sum lock is distinct from reflection positivity O4 and is not discharged here.

## 5. Verification

All load-bearing inequalities are certified in exact rational interval arithmetic by a deterministic pure-Python standard-library checker (positive modified-Bessel power series with geometric tail enclosures, SU(2) tensor-product multiplicity enumeration, cube combinatorics, and six tamper controls): **66 PASS / 0 FAIL**, exit 0.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
