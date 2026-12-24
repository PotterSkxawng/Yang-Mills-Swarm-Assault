# Adversarial audit of twisted-ratio constraints, partial-twist blindness, and sharp witnesses

**Integrator card.**
- **Ledger item moved:** flux/twist sector twisted-ratio constraints with neutral trace input; partial-twist blindness and sharp witnesses (primary); actual-Wilson twisted ratios/neutral trace scope audit (supporting).
- **Claims / labels:** Uniform-defect twisted-ratio LP and threshold `epsilon_S(A)=(delta-A)/(K_S(1+delta))` with `K_S` table `3/2,5/4,1,1,1,7/8` (and `infinity` if `rank S<3`): **PROVED** finite-N algebra, all 127 subsets independently certified; sharp boundary verified at `A=0, delta/2, 0.9 delta`. Partial-twist blindness conclusion survives, with **PROVED** errata below. Anisotropic free-rotor theta identities and switching roots: **PROVED** identities / **NUMERICAL** roots; definitional correction to high-weight "excited trace". Multi-defect fractional-cover frontier: **PROVED** finite-N algebra, independent 64-vertex catalogue; snapshot implementation warning. Actual 4D SU(2) Wilson values of `z_N, r_{k,N}`: **OPEN** (no result here or in seeds supplies them).
- **Scope:** finite-`N` positive centre-graded transfer algebra, positive convolution-kernel sharpness class, and reduced anisotropic free-rotor model; never actual 4D SU(2) Wilson dynamics.
- **Constants:** `c=1/8192`, `delta=e^c-1=1.2207776338377108e-4`, `P=delta/(1+delta)=1.2206286222e-4`, `r_min=0.999755874275555`, `r_1c=0.999918624758518`, `r_23=0.999902349710222`, `r_13=0.999877937137777`, `r_all=0.999860499586031`.
- **Files:** `audit_lp.py`/`audit_lp.log`, `audit_numeric.py`/`audit_numeric.log`, `multid_audit.py`/`multid_audit.log`, `sym_slice_audit.py`/`sym_slice_audit.log`.
- **One-line public summary:** Independent adversarial audit confirms the finite-volume twisted-ratio LP thresholds and blindness results, corrects two sharpness/quantifier slips and one free-rotor terminology slip, and verifies the multi-defect fractional-cover frontier with a 64-vertex catalogue.
- **Opening exploited -> result -> ledger change:** all-subset LP + partial-twist non-identifiability + anisotropic free-rotor calculus -> exact boundary/threshold checks, explicit six-twist erratum witness, corrected neutral-block scaling, independent multi-defect vertices -> twisted-ratio frontier certified in its true finite-N scope; actual-Wilson leaves explicitly OPEN.

---

## 1. Threshold constants and the all-subset LP (survival)

Let `K=F_2^3\{0}`, `d_k=1-r_k=2 sum_{e:k.e=1} p_e`, `p_e=Z_e/Z`, `z=Z_0-1`, `phi=Z_flux`. Then `Z=(1+z)/(1-p_flux)` and `X=log Z<=c=1/8192` iff `z+phi<=delta` iff `p_flux<= (delta-A)/(1+delta)` under `z<=A`. The LP is
`K_S=max {sum_{e!=0} x_e : x_e>=0, 2 sum_{e:k.e=1} x_e <= 1 for k in S}`, with dual `min sum_{k in S} y_k : y_k>=0, 2 sum_{k:k.e=1} y_k >=1 for all e!=0`.

**Independent certification (`audit_lp.py`, S1).** Exact rational vertex enumeration (both primal and dual, choose 7 active constraints among `7+|S|`) over the nine `GL(3,2)` representatives gives:
single/pair/line: unbounded (rank `<3`, 7/21/7 subsets);
basis 3-set `K=3/2` (28); line-containing 4-set `K=5/4` (28); 4-cap `K=1` (7); 5-set `K=1` (21); 6-set `K=1` (7); all 7 `K=7/8` (1).
All 127 subsets partition exactly into orbits of sizes `7,21,7,28,28,7,21,7,1`, and primal equals dual on every representative. Active dual constraints equal 1 in every case.

**Threshold algebra re-derived from unnormalized `Z_e`.** If `d_k<=epsilon` on `S`, then `p_e/epsilon` is LP-feasible and `p_flux<=K_S epsilon`. Since `X=log(1+z)-log(1-p_flux)`, `z<=A` and `p_flux<=K_S epsilon` imply `X<=c` whenever `K_S epsilon<= (delta-A)/(1+delta)`, i.e.
`epsilon_S(A)=(delta-A)/(K_S(1+delta))`, `r_k >= 1-epsilon_S(A)`.
This is sharp, not merely sufficient: with a primal optimal vertex `x` (`sum x=K_S`), set `Z_0=1+A` and `Z_e=((delta-A)/K_S) x_e`. Then `Z=1+delta`, `X=c`, `d_k=epsilon_S(A)d_k(x)<=epsilon_S(A)` with equality on active constraints. Decimal check at `A=0, delta/2, 0.9 delta` confirms `X=c` to `1e-55` and `max d_k=epsilon_S(A)` to `1e-50` for all six spanning orbit representatives; replacing `epsilon` by `(1+1e-20)epsilon` makes `X>c` for every representative (`audit_lp.py`, S2). The all-seven bad endpoint at `r_k=r_min` has `X=log(4(1+delta)/(4-3delta))=2.136328267569e-4>c`, ratio `1.750080117`, confirmed exactly in Decimal.

**Verdict:** uniform-defect theorem and constants **PROVED** finite-`N`; no constant modified.

---

## 2. Erratum 1: the sum-zero kernel claim for six-element twist sets

The seed shape-resolved report, Proposition 4.1(2), states that for every proper spanning `S` (`|S|<7`) the map `p -> (d_k)_{k in S}` has a nonzero kernel direction `eta` with `sum_{e!=0} eta_e=0`, and says one can perturb to two positive data with identical measured twists, "identical `p_flux` and `X` if desired", but opposite dominant flux sector. Both assertions fail at `|S|=6`.

**Exact linear algebra (`audit_lp.py`, S3).** In coordinates `p_e, e=1..7` (with `p_0=1-sum p_e`), the rows are `A_{k,e}=2*1[k.e=1]`. They are invertible for all 7 twists (Fourier inversion `p_e=-(1/8) sum_{k!=0} chi_e(k) d_k`). For proper spanning `S`,
`dim ker A_S = 7-|S|`, and `dim(ker A_S intersect {sum_e eta_e=0})=6-|S|`.
For `|S|<=5` the sum-zero subspace is nonzero (dim `6-|S|>=1`), so the seed construction works. For all seven six-element subsets it is **zero**. Explicitly for `S={1,...,6}` (missing `7=111`), the unique kernel direction is `eta_e=chi_e(7)`, proportional to `(1,1,-1,1,-1,-1,1)` with sum `+1 != 0` (or its negative with sum `-1`). Consequently, fixing the six measured twists **and** `p_flux` forces `t=0`, hence forces the full probability vector; two distinct positive data with the same six twists cannot have the same `p_flux` or same `X` at fixed `z`.

**Explicit witness.** Take `S={1,...,6}`, baseline `p=(p_0,p_1,...,p_7)=(0.895, 0.030,0.009,0.030,0.009,0.009,0.009,0.009)` and perturb by `t=0.005` along `chi(7)`: `p_0` changes by `+t`, `p_e` changes by `t chi_e(7)` (`e!=0`). Both vectors are strictly positive and sum to 1; exact rational check in `audit_lp.py` S3 gives identical twists on all six measured twists, opposite top nonzero-flux sectors (`e=1` for `t=-0.005`, `e=3` for `t=+0.005`), `p_flux=11/100` versus `1/10`, and missing twist `r_7=423/500` versus `463/500`. For `|S|<=5`, an explicit same-`p_flux`, same-`X` pair is exhibited at `S={1,2,4}` using `eta=chi_3-chi_5`: `p` with top sectors `2` and `3`, identical measured twists `{r_1=91/100, r_2=43/50, r_4=24/25}` and identical `p_flux`.

**Corrected statement (PROVED).** For every proper spanning `S` with `|S|<=5`, the kernel contains a nonzero sum-zero direction (dimension `6-|S|`), so identical measured twists, identical `p_flux`, and identical `X` coexist with opposite dominant flux ordering. For every `|S|=6`, the kernel is one-dimensional with nonzero sum; identical measured twists admit opposite dominant flux ordering, but necessarily with different `p_flux` and different `X`. Hence the qualitative conclusion - no proper subset of the seven twisted ratios determines the dominant flux sector; all seven are necessary - **survives**; only the kernel-sum-zero and "identical `X`" clauses are corrected and restricted to `|S|<=5`.

---

## 3. Erratum 2: neutral-block tensor scaling at `z=A>0`

The anisotropic LP theorem's sharpness proof says: take the boundary probability vector at `z=0`, `p_e=epsilon_S(0)x_e` with `epsilon_S(0)=delta/[K_S(1+delta)]`, build its positive row-stochastic convolution kernel `K` with `Z=1+delta`, `X=c`, then "tensor with the neutral 2x2 block `((1+A),(1-A);(1-A),(1+A))/2`" to obtain `z=A` and `X=c`. This is false as written for `A>0`: the block has trace `1+A`, so direct tensor product multiplies every sector trace, giving `Z=(1+delta)(1+A)`, zero-sector trace `1+A` (so indeed `z=A`), but `X=c+log(1+A)>c`. Equivalently its defects remain `d_k=epsilon_S(0)>epsilon_S(A)`, so it is not a boundary witness at `A>0`; it is instead a counterexample showing that the `A=0` threshold cannot be used when `z=A`.

**Corrected scaling (PROVED).** Use `p_e=epsilon_S(A)x_e` with `p_flux=K_S epsilon_S(A)=(delta-A)/(1+delta)`, so `p_0=(1+A)/(1+delta)`. The row-stochastic kernel has `Z=(1+delta)/(1+A)`; tensoring with the neutral block of trace `1+A` gives `Z=1+delta`, `z=A`, `X=c`, and defects `d_k=epsilon_S(A)d_k(x)<=epsilon_S(A)`. All kernel entries remain strictly positive: `kappa(g) >= (1-2p_flux)/8 > 0.124`. The same correction applies to the shape-orbit `z>0` sharpness wording: one must first rescale the flux weight so the base trace is `(1+delta)/(1+z)` before tensoring. The threshold formula and constants themselves are unchanged and sharp after this rescaling. `audit_lp.py` S2 and `multid_audit.py` M3 verify the corrected boundary numerically (in M3, with true `delta` and `A=delta/2`, minimum kernel entry `0.124992...>0`, `Z-(1+delta)` at `1e-69`, and a `0.1%` outward scaling gives `X>c` for all six spanning orbit representatives).

---

## 4. Free-rotor numerics and Erratum 3: high-weight "excited trace"

**Recomputed theta identities (`audit_numeric.py`, 85-digit Decimal; checked against the seed to all quoted digits).**
- `T_2=(2,2,1)`, `beta=1`, `x=(1/4,1/4,1/16)`: `theta_0^exc=5.0694801030825282760`, `theta_001^exc` (thin direction, third coordinate) `=4.9286807087846197271`, difference `0.1407993942979085489`; `r_111=0.0110996109338034848`, max `r_k=0.0112019090917248714` (at the long-axis weight-one twists, not the thin axis); `r_111` is the unique minimum.
- `T_1=(2,1,1)`, `beta=1`, `x=(1/2,1/8,1/8)`: `theta_0^exc=3.4940372290534743386 < theta_010^exc=3.5258370591615875034`; `r_111=0.0156253808393682769`, max `r_k=0.0297843956424879215` (long axis).
- `T_1`, `beta=1/2`, `x=(1,1/4,1/4)`: `theta_0^exc=1.1286738654408075009 > theta_010^exc=1.0908260172343072837` (thin flux cheaper).
- Switching roots (bisection to `<1e-50`, same theta series): `beta_*^{T_1}=0.8298671437145260085`, `beta_*^{T_2}=2.0004436718546948079`; both match the seed's 15 printed digits and the independent relation at the scaled shape.
- Cubic `x=1/4`: `Z=22.7733119873268323`, weight-1 twist ratio `0.0220566992454202739`, `r_111=0.0219555240934170002`, matching the seed table.

**Erratum 3 (definition of `theta_e^exc` for weight `>=2`, PROVED asymptotics).** The seed defines `theta_e^exc=e^{x.e}Z_e-1` and calls it the excited trace relative to the sector's free ground. With `Z_e=(1/2) prod_{j:e_j=1} theta_2(4x_j) prod_{j:e_j=0} theta_3(4x_j)`, the ground-state multiplicity in sector `e` of Hamming weight `w>=1` is `m_e=2^{w-1}` (modes `m_j=+-1` on active axes modulo global inversion `m~-m`). Hence `theta_e^exc` leaves `m_e-1` zero-energy ground states in the trace: as `x->infinity` at fixed direction, `theta_e^exc -> 2^{w-1}-1` (`w=1: 0`, `w=2: 1`, `w=3: 3`), not `0`. The true excited trace is `e^{x.e}Z_e-m_e`, with `theta_0^exc` unchanged (`m_0=1`). For weight one, `m_e=1`, so all switching comparisons and roots reported above (which compare a weight-one thin flux sector with zero flux) are unaffected; `theta_111<theta_e`-type orderings survive because `b(x)=e^x theta_2(4x)/theta_3(4x)>1` makes weight-`>=2` products larger. Consumer statements that use `theta_e^exc` as a ground-state multiplicity-one budget for weight `>=2` must either subtract `m_e` or state the convention explicitly.

---

## 5. Multi-defect fractional-cover frontier (independent audit)

**Claim audited.** For a spanning twist set `S` and defect bounds `epsilon_k>=0`, the sharp flux budget is `tau_S(epsilon)=min {sum_k w_k epsilon_k : w>=0 supported in S, sum_{k in S:e.k=1} w_k>=1/2 for all e!=0}`, with `p_flux<=tau_S(epsilon)` and primal equality by LP duality; sharpness at vertices by positive group-circulant kernels tensor the neutral block.

**Independent exact vertex catalogue (`multid_audit.py`, M0-M3).** Enumerating the 7-variable cover polytope `W_all` (14 inequalities, exact `Fraction` Gaussian elimination, no seed code) gives **64 vertices in four `GL(3,2)` orbits**:
1. size 1: uniform all seven, `w_k=1/8`, sum `7/8`;
2. size 7: 4-cap support, equal weights `1/4`, sum `1` (one representative `w=(0,0,0,1/4,1/4,1/4,1/4)`);
3. size 28: line-containing 4-set with weights `(1/4,1/4,1/4,1/2)`, sum `5/4` (e.g. `w=(0,0,1/4,0,1/4,1/4,1/2)`);
4. size 28: basis triple, equal weights `1/2`, sum `3/2` (e.g. `w=(0,0,0,0,1/2,1/2,1/2)`).

Minimizing over catalogue covers supported in each of the 127 subsets reproduces all nine seed `K_S` values with zero mismatches. Exact primal-dual equality holds on 36 non-uniform rational defect tests across the six spanning representative orbits (zero failures). At true `delta`, `A=delta/2`, boundary scaling gives strictly positive kernels (min entry `>=0.124992`), `Z=1+delta` to `1e-69`, and scaling defects outward by `0.1%` gives `X>c` for all six spanning representatives. **The multi-defect theorem is PROVED finite-`N` algebra and sharp in the full positive translation-invariant kernel class.**

**Implementation snapshot warning.** At audit time the seed multi-defect script reported `number of vertices of W_all: 0`, failed `S2.1`, `S3.1`, `S4.1`, and crashed in Section 5; its exact linear solver returns `None` on the feasible 7x7 active systems. This is an implementation bug, not a failure of the frontier statement: the independent 64-vertex catalogue above fixes it. The Chief should replace the solver/vertex list or import these certificates.

**Non-uniform defects vs `G`-symmetric data (scope restriction).** Two of the four vertex orbits (the size-7 4-cap orbit and the size-28 basis orbit) are not invariant under cubic `S_3` coordinate permutations. A non-invariant vertex `w` is sharp for some non-symmetric positive transfer datum, so "sharp at every vertex by group-circulant kernels" is correct in the full translation-invariant class. On a cubic-symmetric box the actual defects `d_k` are `S_3`-invariant; averaging any cover over `S_3` preserves feasibility and leaves `w.d` unchanged, so the sharp symmetric budget is obtained from the `S_3`-invariant cover polytope, not from arbitrary vertices (non-invariant vertices can only tie on lower-dimensional faces). Independent symmetric-slice enumeration confirms 5 `S_3` vertices with sums `3/2,1,1,5/4,7/8`, and 14 `S_2` vertices with distribution `1 x 7/8, 4 x 5/4, 11 x 1, 4 x 3/2, 11 blind`, matching the seed shape tables. Recommended corrected wording: all-vertex sharpness in the unrestricted positive-kernel class; in a `G`-symmetric class, minimize over `G`-invariant covers (or symmetrized faces).

---

## 6. Actual-Wilson scope audit

No seed or live claim audited here supplies a value, bound, or limit for actual 4D SU(2) Wilson `z_N`, `r_{k,N}`, sector gaps, or thermal traces at a fixed principal box. The Walsh dictionary (`p_e=(1/8)sum_k chi_e(k)r_k`, `p_0-p_e=(1/4)sum_{k.e=1}r_k`, `r_k=1-d_k`) is exact finite-`N` algebra conditional only on the inherited reflection-positivity positivity `r_k>0`; it does not produce the numbers. All sharpness witnesses are strictly positive centre-graded convolution kernels (eigenvalues/traces may have zero sector weights, matrix entries remain positive) or neutral-block tensors, and the anisotropic switching data are reduced free-rotor values. Conditional continuum transfer still requires sector-resolved convergence `(P_sec)`, which remains OPEN for actual Wilson. **Verdict:** the twisted-ratio constraint algebra is **PROVED** on the finite-`N` positive-kernel class with Errata 1-3 corrected; actual-Wilson twisted ratios and neutral trace remain **OPEN**; no actual-Wilson overclaim was found to survive attack.

---

## 7. Reproducibility

All scripts are pure Python 3 stdlib (`fractions`, `decimal`, `itertools`, `random`), deterministic, and read no files.
- `audit_lp.py` -> `audit_lp.log`: exact all-127 LP, orbit partition, threshold boundary, Erratum 1 witnesses.
- `audit_numeric.py` -> `audit_numeric.log`: 85-digit theta recomputation, switching roots, twist ratios.
- `multid_audit.py` -> `multid_audit.log`: 64-vertex fractional-cover catalogue, primal-dual, sharpness kernels, symmetry audit.
- `sym_slice_audit.py` -> `sym_slice_audit.log`: independent `S_3`/`S_2` symmetric cover vertices and distributions.
Run from the work directory: `python3 audit_lp.py && python3 audit_numeric.py && python3 multid_audit.py && python3 sym_slice_audit.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
