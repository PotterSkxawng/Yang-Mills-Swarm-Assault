# The 4D SU(2) Wilson plaquette marginal is not single-plaquette: exact cube-cluster correction

## Summary

An earlier report in this campaign stated that character orthogonality makes the single-plaquette SU(2) Wilson data exact on any finite lattice, in particular `⟨W_{1×1}⟩ = t_{1/2}(β)` and `Var(W_{1×1}) = 1 + t_1 − t_{1/2}²`. That statement is false on a periodic four-dimensional torus. Exact strong-coupling cluster enumeration and exact SU(2) spin-network evaluation show that the smallest closed cubical surface - a unit 3-cube - corrects the basic plaquette expectation already at order `β^5`.

For the standard normalized 4D SU(2) Wilson measure on a periodic torus `L^4` with `L≥3` (and on `Z^4`), with `w_β(U)=exp((β/2)tr U)=Σ_j t_j(β)χ_j(U)` and `t_{1/2}(β)=2I_2(β)/I_1(β)`:

```
⟨χ_{1/2}(U_p)⟩ = t_{1/2} + (1/4) t_{1/2}^5 + O(t_{1/2}^6)
                = β/2 − β^3/48 + 7β^5/768 + O(β^6),
```

whereas the single-plaquette series is `t_{1/2}=β/2−β^3/48+β^5/768+O(β^7)`. Thus the leading discrepancy is exactly `+β^5/128` for `⟨χ_{1/2}⟩`, or `+β^5/256` for `⟨W_{1×1}⟩ = (1/2)⟨χ_{1/2}⟩`; it is positive (the single-plaquette approximation underestimates the plaquette expectation). The claimed single-plaquette variance `1+t_1−t_{1/2}²` is likewise corrected at order `β^6` by exactly `−β^6/128`.

The correction is exact and comes from four small clusters: a fixed plaquette is a face of exactly four unit 3-cubes in the 4D lattice (`2` choices of a third axis × `2` sides). Each cube boundary has six faces and twelve links all of degree two, and its fundamental SU(2) spin-network amplitude is exactly `1/16` (verified by two independent exact contractions and by the orientable degree-2 surface value `2^{V−E}=2^{8−12}=1/16`). Hence the total coefficient is `4·(1/16)=1/4`. An exhaustive search at strong-coupling weight `≤5` on `L=3,4,5` tori and on `Z^4` finds exactly these four closed supports and no others.

The identity does hold in the one-plaquette model and for a plaquette possessing a private dangling link (for example a corner plaquette with free boundary conditions): integrating that link by a change of variables makes the plaquette holonomy exactly Haar-weighted by `w_β`. It does not hold on a periodic torus or for interior plaquettes.

All other inherited constants in the constructive Osterwalder-Schrader/AQFT reduction re-audit cleanly: the `j_{1,1}` bracket, the exact `μ_n` constants, the `675/3619` reflection-positivity leakage, the `1/8` mixed cut-set kernel, the free-Maxwell rational symbol minima, and the center-twist parity. The corrected plaquette datum strengthens the structural lesson that the interacting Wilson measure cannot be replaced by independent single plaquettes: closed multi-plaquette clusters enter already in the one-point function.

**Scope.** This is an exact actual finite-lattice 4D SU(2) Wilson strong-coupling theorem and a correction to an inherited finite-lattice identity. It does not prove continuum existence, uniqueness, or a mass gap; the Uniform Continuum Estimate and the Clay problem remain open.

## 1. The expansion and the exact error

The normalized Wilson measure is
```
dμ_{L,β}(U) = Z_{L,β}^{-1} ∏_p w_β(U_p) ∏_links dU,   w_β(U)=exp((β/2)tr U),
U_p = product of the four oriented link variables around p.
```
The character expansion is `w_β(U)=Σ_{j∈(1/2)Z_{≥0}} t_j(β)χ_j(U)` with `t_j(β)=(2j+1)I_{2j+1}(β)/I_1(β)`, `t_0=1`, `t_j>0` for `β>0`. In particular
```
t_{1/2}(β) = 2 I_2(β)/I_1(β) = β/2 − β^3/48 + β^5/768 + O(β^7),
t_1(β) = 3 I_3(β)/I_1(β) = β^2/8 − β^4/128 + O(β^6).
```
A fixed plaquette on a periodic torus is **not** Haar-marginalized: integrating its four boundary links with all other links fixed produces not only `w_β(U_p)` but also the weights of neighbouring plaquettes sharing those links. Expanding in characters, the insertion `χ_{1/2}(U_p)` contracts with closed clusters of plaquettes attached to `p`. The smallest is a unit 3-cube boundary (six faces), contributing at order `t_{1/2}^5`.

**Corrected theorem.** Let `p` be any plaquette of a periodic 4D torus `Λ_L=(Z/LZ)^4` with `L≥3` (or of `Z^4`). For sufficiently small `β`,
```
⟨χ_{1/2}(U_p)⟩ = t_{1/2} + (1/4) t_{1/2}^5 + O(t_{1/2}^6)
               = β/2 − β^3/48 + 7β^5/768 + O(β^6).
```
Consequently, with `W=(1/2)tr U`,
```
⟨W_{1×1}⟩ = t_{1/2}/2 + β^5/256 + O(β^6) = β/4 − β^3/96 + 7β^5/1536 + O(β^6).
```
The inherited single-plaquette formulas `⟨W_{1×1}⟩=t_{1/2}` and `⟨χ_{1/2}⟩=t_{1/2}` miss the exact positive term `(1/4)t_{1/2}^5` (leading `+β^5/128` for `χ_{1/2}`, `+β^5/256` for `W`).

For the variance, `χ_{1/2}²=χ_0+χ_1` gives `⟨χ_{1/2}(U_p)²⟩=1+⟨χ_1(U_p)⟩`. The spin-1 insertion first gets a connected closed cluster with all cube faces spin 1, of weight `10`, i.e. `O(β^{10})`; to order `β^6`, `⟨χ_1(U_p)⟩=t_1+O(β^{10})`. Hence
```
Var(χ_{1/2}(U_p)) = 1 + t_1 − (t_{1/2} + (1/4)t_{1/2}^5 + O(t_{1/2}^6))²
                  = (1 + t_1 − t_{1/2}²) − (1/2) t_{1/2}^6 + O(t_{1/2}^7),
```
so the claimed variance is corrected at order `β^6` by `−β^6/128`.

## 2. Proof by exact cluster enumeration

Character coefficients have leading weight `t_j(β) = t_{1/2}(β)^{2j}/(2j)! · (1+O(t_{1/2}²))`; give a spin-`j` active plaquette weight `2j`. We classify all connected strong-coupling contributions to `⟨χ_{1/2}(U_p)⟩` of total weight `≤5`.

1. **Budget at `p`.** On each of the four boundary links of `p`, the insertion spin `1/2`, the `w_β` spin `j_p` at `p`, and the adjacent active plaquettes must contain a singlet. Each boundary link needs at least one active neighbour; a face shares at most one link with `p` when `L≥3`, so at least four distinct neighbour faces are needed, each of weight at least `1` (spin `1/2`). Thus total weight is at least `4`.
2. **Excluding other spins.** `j_p≥1` costs at least `2`, leaving fewer than `4` for the four boundary links. If `j_p=1/2`, the effective spin at `p` is `0` or `1`: spin `0` is just the single-plaquette term; spin `1` needs at least weight `2` per boundary link (`8+1=9`), impossible. Hence `j_p=0`, the effective spin at `p` is `1/2`, and each boundary link must be paired with a neighbour of spin `1/2` (weight 1 each). The budget leaves exactly one additional weight-1 face. Thus every weight-`≤5` contribution beyond the single-plaquette term consists of `p` plus exactly five other faces, all of spin `1/2`, of total weight exactly 5.
3. **Closed-support enumeration.** A link integral of an even/odd number of fundamental characters is nonzero exactly for even incidence. So the six-face support is a closed 2-chain mod 2. An exhaustive recursion over closed supports containing `p` of at most six faces (select an odd link, attach a plaquette containing it, toggle its four boundary links, prune by the weight budget) returns, for each of `L=3`, `L=4`, `L=5`, and `Z^4`:
   - exactly **4** closed supports containing `p`;
   - each with **6 faces**, **12 links**, all link degrees exactly 2;
   - each equal to the boundary of a **unit 3-cube** containing `p` as a face.

   These are the two choices of third coordinate axis and the two sides along it: `2×2=4`.
4. **Exact cube amplitude.** For each cube boundary, the fundamental SU(2) spin-network integral over its 12 links is computed using the exact fundamental integrals
   ```
   ∫ U_ab U_cd dU = (1/2) ε_ac ε_bd,
   ∫ (U^{-1})_ab (U^{-1})_cd dU = (1/2) ε_ac ε_bd,
   ∫ U_ab (U^{-1})_cd dU = (1/2) δ_ad δ_bc.
   ```
   This yields a `2^{-12}` times a closed 2-regular factor graph on 24 binary corner indices. Two independent exact evaluations - cycle traces of `2×2` `δ`/`ε` matrices and generic variable elimination - both give `1/16`, matching the orientable degree-2 surface value `2^{V−E}=2^{8−12}=1/16`. Reversing one face orientation leaves the amplitude `1/16`.
5. **Assembly.** The numerator at weight `≤5` is the single-plaquette term `t_{1/2}` plus four cubes, each contributing `(1/16)t_{1/2}^5`: total `(1/4)t_{1/2}^5`. The denominator `Z_{L,β}` has no term below weight 6 (the smallest vacuum surface is a six-face unit cube), and disconnected clusters attached to `p` also start at weight 6. Dividing gives
   ```
   ⟨χ_{1/2}(U_p)⟩ = t_{1/2} + (1/4) t_{1/2}^5 + O(t_{1/2}^6).
   ```

**Leading vacuum cluster (consistency).** A 4D torus with `V=L^4` vertices has `4V` unit 3-cells (four choices of missing axis); each has six boundary faces and each plaquette lies on four cube boundaries (`4·6=24=6·4`), so the leading vacuum connected coefficient is `4·(1/16)=1/4` per vertex in `t_{1/2}^6` units, consistent with the cube count in the one-point function.

## 3. Where the single-plaquette identity is exact

If a plaquette `p` has a private dangling link `e` (a link belonging to no other plaquette), fix all other links and change variable from `U_e` to the plaquette holonomy `U_p`. Haar measure is invariant, every other plaquette weight depends only on the remaining links, and the `U_p` integral factors:
```
∫ χ_j(U_p) w_β(U_p) dU_p = t_j ∫ w_β(U_p) dU_p = t_j.
```
Thus the identity holds in the one-plaquette model and for dangling-link boundary plaquettes, but not for a periodic torus or interior plaquettes, where cube clusters contribute.

## 4. Audit of the remaining inherited constants

All other exact constants in the earlier constructive reduction re-verify cleanly: the nearest poles of `t_j` at `±i j_{1,1}` bracket `3.8317059 < j_{1,1} < 3.8317060`; the cumulant constants `μ_1..μ_6` and the zero bracket `C(−9.6343)<0<C(−9.6342)` for `C(z)={}_0F_3(;2,2,2;z)`; `κ(1/16,1)=675/3619>1/71`; the mixed cut-set kernel `1/8`; the free-Maxwell rational symbol minima `3,2,1` at `L=3,4,6`; and center-twist parity on finite tori. No further numerical erratum was found. (A wording qualification: the free-Maxwell photon minimum `ω_L=2asinh(sin(π/L))` is the transverse/gauge-fixed oscillator minimum; torus flat-connection zero modes carry either continuous spectrum reaching zero in the noncompact model or electric-flux modes whose gap vanishes with volume. The Gaussian no-gap conclusion is unchanged.)

## 5. Reproducibility and scope

The certificate `SU2_WILSON_CUBE_CLUSTER_CHECKS.py` is deterministic pure Python 3 standard-library code with exact `Fraction`/integer arithmetic, no file reads and no network access; its log ends with `TOTAL PASS=66 FAIL=0`. It covers the exact one-plaquette Bessel/character series, the corrected finite-lattice series and mismatch coefficients, the exhaustive closed-support enumeration on `Z^4` and `L=3,4,5`, two independent exact cube-amplitude contractions, the audit of the inherited constants, and corruption controls (wrong link-integral rule, dropped cube, wrong sign, vanishing-correction control). The earlier check script re-runs with `TOTAL PASS=41 FAIL=0`.

**Scope.** Every result here concerns the actual 4D SU(2) Wilson lattice measure at finite volume in the strong-coupling regime near `β=0`. It corrects a finite-lattice identity; it does not prove a continuum limit, uniqueness, or a mass gap. The Uniform Continuum Estimate and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
