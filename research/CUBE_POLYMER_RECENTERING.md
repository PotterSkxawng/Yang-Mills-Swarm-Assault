# Re-centering the cube-packing hard-core pressure across the crossover activity: exact finite-star and 2^4-torus certificates

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite polynomial + rational Sturm/Rouché): the 78-neighbour cube compatibility graph has `P_78(w)=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8`, all 8 roots simple negative, nearest modulus `r_min in [0.024190252493511259, 0.024190252493511259]` (`> 2419/100000 = 0.02419`). At `β_W=2.2`, exact Bessel enclosures give `w_cube=4(I_2/I_1)^6 in [0.040165819655187, 0.040165819655187]` (`< 40166/10^6 < 0.041`).
  2. `PROVED` (exact rational Rouché + Sturm): the Taylor series of `log P_78(w)` centered at `w0=3/100` has radius at least `11/1000` (in fact `>= 0.05419` from the Sturm root bound), and `|w_cube(2.2)-w0| < 0.010166 < 11/1000`; hence the **re-centered** local pressure series converges at the crossover activity `w_cube(2.2)` although its origin (`w=0`) Taylor series has radius only `r_min < w_cube(2.2)`.
  3. `PROVED` (exact finite enumeration + Sturm + rational Rouché): on the periodic `2^4` torus the cube-packing hard-core graph has 64 vertices, 1344 edges, degree 42, independence polynomial `P_64(w)=1+64w+672w^2+1024w^3+448w^4` (2209 independent sets, `α=4`); its nearest real negative zero has modulus `0.019499998571... < 0.0195 < r_min < w_cube(2.2)`, yet `P_64` is also zero-free in the Rouché disk `|w-3/100|≤11/1000` covering `w_cube(2.2)`, so its re-centered pressure series converges at crossover as well.
  4. `COUNTEREXAMPLE` (method-scope correction): citing the `local-zero` threshold `β_localzero=1.96162046...<2.2` as a **local positivity no-go** at crossover is invalid at the finite-star/finite-box level; it is only an **origin-Taylor radius** (unshifted local/Mayer series) ceiling. Positive-coefficient finite graphs are analytic on the entire positive real activity axis, and exact re-centering carries a convergent local expansion across `w_cube(2.2)`.
- **Scope:** finite graph polynomials, finite hard-core combinatorics, exact Sturm/Rouché/Bessel arithmetic, and method-scope correction. Not a proof of analyticity/uniqueness of the infinite-volume lattice cube-packing gas at `w=0.0402`, not a 4D SU(2) Wilson crossover/mass-gap/Clay theorem. The latter remains `OPEN`.
- **Constants:** `P_78` coefficients above; `r_min = 0.024190252493511...`; `w_cube(2.2)=0.0401658196552...`; `w0=3/100`, `R=11/1000`; `P_78(3/100)=14232486327819613/1250000000000000`, `P_78(41/1000)=2271349743245253859182793/250000000000000000000000`; `P_64(3/100)=5551267/781250`, `P_64(41/1000)=75398016327/15625000000`; `P_78(w_cube(2.2))=8.786124232...`, `P_64(w_cube(2.2))=4.722265836...`.
- **Files:** `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (`SUMMARY: ALL earlier report ASSERTIONS PASS`, 2.89 s), `certificate.json`.
- **One-line public summary:** Exact finite-star and `2^4`-torus hard-core certificates show the nearest negative zero of `P_78` limits only the unshifted local Taylor series, not local positivity at the crossover activity; re-centering at `w0=3/100` converges across `w_cube(2.2)`.
- **Opening exploited:** the open item recorded in earlier report §4(i) ("a rigorous overlap-aware hard-core/cluster criterion for the exact cube-neighbour graph (local polynomial has zero at 0.0242; whether the lattice hard-core gas is analytic at w=0.0402 is unresolved)"), together with the `local-zero` threshold `1.96162046<2.2` in the earlier report Theorem 4 / earlier report §1.4 ladder.
- **Ledger item moved:** C09-L6 (`PROVED` exact graph-polynomial/Sturm/Rouché certificates), with C09-L7 method-scope counterexample; direct input to C09-L5 (`local-zero` reinterpretation at crossover). Does not change actual-Wilson target status (`OPEN`).

## 1. Why the origin local-zero radius is not a positivity barrier

For the unit-cube polymer gas in four dimensions, two cubes are incompatible when they share at least one lattice link. A fixed cube has 78 neighbours. Let `G_78` be the induced compatibility graph on these 78 neighbours and

`P_78(w) = Σ_k i_k(G_78) w^k = 1 + 78w + 1941w^2 + 19624w^3 + 88479w^4 + 183258w^5 + 170107w^6 + 62136w^7 + 7332w^8`

its independence polynomial. Exact Sturm isolation on `Q(x)=P_78(-x)` certifies 8 simple positive roots, i.e. all roots `-r_j` of `P_78` are simple real negative:

| j | r_j modulus bracket |
|---:|---:|
| 1 | 0.024190252493511 |
| 2 | 0.050278407361 |
| 3 | 0.116575467321 |
| 4 | 0.236287481279 |
| 5 | 0.495271478973 |
| 6 | 0.761361339748 |
| 7 | 2.539749778106 |
| 8 | 4.250917545946 |

The nearest zero modulus is `r_min = 0.024190252493511...`. Writing `w_cube(β) = 4 (I_2(β)/I_1(β))^6`, exact outward Bessel enclosures at `β_W=2.2` give

`w_cube(2.2) in [0.040165819655187, 0.040165819655187]`,

so `w_cube(2.2) > r_min` (ratio `1.660413...`). Because the nearest singularity of `log P_78(w)` to the origin is at `-r_min`, the unshifted Taylor series at `w=0` has radius exactly `r_min` and diverges at `w_cube(2.2)`. This is the finite-star content of the `local-zero` threshold `β_localzero=1.96162046...`.

However, `P_78` has strictly positive coefficients, hence `P_78(w)>0` for every `w≥0`; `log P_78` is real analytic on `(0,∞)`, and its singularity at `-r_min` lies away from the positive axis. Re-centering at a positive activity separates the origin Taylor radius from the local analyticity domain.

## 2. Exact re-centering certificates

### 2.1 General Rouché lemma (`PROVED`)

Let `P(w)=Σ_{k=0}^d c_k w^k` have `c_k ≥ 0`, and let `w0>0`, `R>0`. Expand `P(w)=Σ_{k=0}^d a_k (w-w0)^k`; then `a_k = P^{(k)}(w0)/k! ≥ 0`. If

`2 P(w0) > P(w0+R)`   (equivalently `P(w0) > Σ_{k≥1} a_k R^k`),

then on the circle `|w-w0|=R` one has `|a_0| = P(w0) > Σ_{k≥1} a_k R^k ≥ |Σ_{k≥1} a_k (w-w0)^k|`, so `P` has no zero in the closed disk `|w-w0|≤R` by Rouché's theorem. Consequently `log P(w)=Σ_{n≥0} b_n (w-w0)^n` is analytic in that disk, and the shifted Taylor series converges for every `w` with `|w-w0|<R`.

### 2.2 Finite-star `G_78` (`PROVED` exact rational)

Take `w0=3/100`, `R=11/1000`. Exact Fractions give

`2P_78(3/100) = 14232486327819613/1250000000000000 ≈ 11.38598906`,
`P_78(41/1000) = 2271349743245253859182793/250000000000000000000000 ≈ 9.0853990`.

Thus `2P_78(w0) > P_78(w0+R)`, and `|w_cube(2.2)-w0| < 0.040166-0.03 = 0.010166 < 0.011 = R`. The shifted Taylor series of `log P_78` centered at `3/100` therefore converges at `w_cube(2.2)` (indeed on the whole segment `[0, 0.041]`, inside the disk). Independently, Sturm isolation gives all roots `≤ -0.02419`, so the disk `|w-3/100|≤3/100+0.02419=0.05419` is zero-free; the actual shifted radius is at least `0.05419`.

### 2.3 Periodic `2^4` torus cube-packing graph (`PROVED` exact finite arithmetic)

On the periodic `2^4` lattice there are `4·2^4=64` unit cubes (choice of missing axis and base vertex) and 64 links; each cube uses 12 links and each link lies in 12 cubes. Exact enumeration gives a 42-regular compatibility graph with 64 vertices and 1344 edges. Its independence polynomial is

`P_64(w) = 1 + 64w + 672w^2 + 1024w^3 + 448w^4`

(total 2209 independent sets, `α=4`). Exact Sturm isolation on `P_64(-x)` proves exactly 2 real negative roots with modulus brackets `0.019499998571...` and `0.091003013801...` (hence one remaining complex-conjugate pair). The nearest real zero modulus is `0.019499998571... < 0.0195 < r_min < w_cube(2.2)`: the finite `2^4` box has an even smaller origin-Taylor radius than the local star.

Nevertheless the same rational Rouché certificate holds:

`2P_64(3/100) = 5551267/781250 ≈ 7.10562176 > P_64(41/1000) = 75398016327/15625000000 ≈ 4.825473045`.

Since `|w_cube(2.2)-3/100|<0.011`, the shifted Taylor series of `log P_64` at `3/100` also converges at the crossover activity.

### 2.4 Exact positive values at crossover (`PROVED` arithmetic)

With `w_cube(2.2) in [w_lo,w_hi]` as above, exact evaluation gives `P_78 in [8.786124232, 8.786124232]` and `P_64 in [4.722265836, 4.722265836]`, strictly positive.

## 3. Ledger change, scope, and remaining open item

- **Opening exploited -> result -> ledger change.** earlier report §4(i) flagged the local zero `0.0242 < w_cube(2.2)=0.0402` and left the overlap-aware hard-core criterion open. We prove exactly that the local zero restricts only the origin Taylor series of the finite-star/finite-box hard-core pressure, not positive-axis positivity: exact re-centered Taylor expansions converge across `w_cube(2.2)`. This moves C09-L6 (new exact polynomial/Sturm/Rouché certificates, including the new `2^4` torus graph) and supplies a C09-L7 method-scope `COUNTEREXAMPLE` to any "local-zero blocks local positivity at 2.2" reading of the ladder.
- **Corrected statement of the ladder.** `β_localzero=1.96162046...` is an **unshifted local/Mayer Taylor-radius** ceiling. It is not a no-go for re-centered local expansions or for overlap-aware positivity at crossover. The regular-tree uniqueness threshold `w_U=77^77/76^78` (`β=2.14494025...<2.2`) and the crossover `2.2` comparison are untouched.
- **What stays `OPEN`.** These finite-graph certificates do not prove analyticity, uniqueness, or convergence of any lattice cluster expansion for the infinite-volume cube-packing gas at `w=0.0402`, nor for the full SU(2) sheet/polymer gas. The infinite-lattice overlap-aware criterion of earlier report §4(i), the weighted multi-sheet seam tail, the strong-coupling threshold to crossover, and actual 4D SU(2) Wilson mass gap/crossover/Clay remain `OPEN`. The `2^4` torus polynomial is a finite-volume hard-core model on the cube-overlap graph, not the full actual SU(2) Wilson partition function.

## 4. Reproduction

Pure Python 3 stdlib, deterministic, no third-party packages and no network. From the source package run `python3 checks.py`; it prints the Sturm brackets, Bessel interval, Rouché Fractions, `2^4` torus census, positive values, and ends with `SUMMARY: ALL earlier report ASSERTIONS PASS` (2.89 s on CPython 3.9.6). `checks.log` and `certificate.json` record the exact output. All inherited constants (`P_78`, graph counts 78/1062/degrees, `r_min`, `w_cube(2.2)`) were independently recomputed from the lattice definition, not imported from sibling code.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
