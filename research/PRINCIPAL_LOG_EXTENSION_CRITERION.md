# Principal-log extension criterion and degree-4 obstruction classification for lift-derived SO(3) observables on the compact holonomy quotient

**Date:** 2026-12-24

**Labels:** `PROVED`, `COUNTEREXAMPLE`, `OPEN`. All statements concern the reduced constant-holonomy/adjoint model on the compact quotient `M = SU(2)^3 / SO(3)_Ad` and its principal-log stratum, or exact polynomial algebra on the closed tube `|A_i| <= pi`. **Actual 4D SU(2) Wilson `(B^o)/(B_tun)/E`, the nonperturbative continuum determinant, the mass gap and the Clay problem remain `OPEN`; no actual-Wilson claim is made.**

---

## Integrator card

- **Ledger item moved:** C03-L3 - canonical SO(3) extension uniqueness/obstruction and lift-dependent noncommuting one-loop determinants (the principal-lift extension/uniqueness component; secondary scope note to C03-L5 principal-holonomy reductions).
- **Opening exploited:** the accepted principal-lift theorem on the dense stratum `M° = {(g_1,g_2,g_3) in M : g_i != -I}` (unique smooth principal logarithm `A^0`; no continuous global lift), and its exact cluster-interval obstructions for the two observables `W_*(g)=sum_{i<j}|A^0_i x A^0_j|^2` and `D_0^*(g)=det L_0(A^0)` at the `-I` strata; the no-`C^1` extension / row-norm extension non-uniqueness and invariant-ring algebra `R[A]^{SO(3)} = R[G] ⊕ det(A) R[G]` (equivalently `R[G] ⊕ det(V)R[G]`); the exact range `[-Omega_nz,0]` of the row-norm extension; and the canonical compact lift `W_c` showing that centre-invariant compact lifts need not be lift-derived.
- **Exact claims and labels:**
  1. **`PROVED` - Principal-log Extension Criterion.** Let `Phi` be a continuous SO(3)-invariant real function on the closed tube `\bar B_pi^3 = {|A_i| <= pi}`. Then `Phi∘(A^0)^3` on `M°` extends continuously to `M` iff for every `i` and every admissible pair of other vectors, `n -> Phi(..., pi n, ...)` is constant on `S^2`. The general cluster set at any `-I` stratum is the compact connected image `Phi({A_i = pi n_i : i in I, n_i in S^2; A_j = A^0_j : j not in I})`, an exact closed interval.
  2. **`PROVED` - Degree `<= 4` polynomial classification.** The SO(3)-invariant polynomials in the three principal logs of total degree `<= 4` form a 29-dimensional space spanned by `1`, the six `G_ij=A_i·A_j`, `D=det(A_1,A_2,A_3)`, and the 21 quadratic monomials in the `G_ij`. Exactly the 10-dimensional subspace `R[s_1,s_2,s_3]` with `s_i=|A_i|^2` and `s`-degree `<= 2` consists of extendable polynomials. Equivalently, **every degree `<= 4` SO(3)-invariant polynomial lift observable that depends on relative orientation (any off-diagonal `G_ij`, any `(A_i·A_j)` term, or `D`) fails to extend continuously to `M`; only polynomials in the three individual squared norms extend.**
  3. **`PROVED` - New nonextendable lift observables.** `D=det(A_1,A_2,A_3)` (degree 3) has all-central cluster set `[-pi^3, pi^3]` and one-central witness values `0` and `pi/6`; `Q_*=sum_{i<j}|A_i x A_j|^4` (degree 8) has all-central cluster set `[0,3 pi^8]` and distinct one-central values; `(A_1·A_2)^2` has boundary values `pi^2` and `0`. All are `COUNTEREXAMPLE`s to continuous lift-derived extension. The inherited `W_*` values `5 pi^4/16` and `9 pi^4/16`, and all-central range `[0,3 pi^4]` (hence `a_2^*=-(16/3)W_*` range `[-16 pi^4,0]`), are reproduced exactly.
  4. **`PROVED` - Orientation-dependent extenders exist at higher degree.** `E_8=(G_23)^2(pi^2-s_2)(pi^2-s_3)` (degree 8) extends continuously to `M`, is independent of the `A_1` direction at `|A_1|=pi`, has nonzero boundary value `(pi^4-2pi^2+1)` at one-central sample `A_2=A_3=e_1`, and vanishes on every boundary face with `|A_2|=pi` or `|A_3|=pi`. `E_9=D(pi^2-s_1)(pi^2-s_2)(pi^2-s_3)` (degree 9, odd sector) extends by zero on every centre stratum and is nonzero in the interior. Thus orientation dependence alone is not an obstruction; exact boundary-vanishing/cancellation is.
- **Constants:** `5 pi^4/16 > 1` (exact rational `pi` bracket); cluster values `5 pi^4/16`, `9 pi^4/16`, `3 pi^4`, `[-pi^3,pi^3]`, `[0,3 pi^8]`, `pi/6`, and exact `pi`-polynomials as displayed in `checks.log`; `dim` norm algebra `=10`, `dim` degree-`<=4` invariant space `=29`, constraint rank `19=29-10`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (**27 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, exact `Fraction` arithmetic with a formal symbol `pi`, reads no files).
- **One-line public summary:** Every continuous SO(3)-invariant observable of the principal logarithms extends to the compact holonomy quotient iff its boundary values ignore the free directions at the `-I` strata; among degree `<= 4` polynomial lift observables only the individual-norm algebra extends, with explicit higher-degree orientation-dependent extenders.
- **Ledger status change:** C03-L3 moves from two explicit cluster obstructions (`W_*`, `D_0^*`) to a complete principal-log extension criterion, a sharp degree-`<= 4` classification (only norm polynomials extend), new obstructed observables (`det A`, `Q_*`, off-diagonal Gram terms), and exact higher-degree extenders distinguishing boundary vanishing from orientation dependence. This rules out any canonical continuous degree-`<= 4` lift-derived extension that retains relative noncommuting orientation; the genuinely group-theoretic nonperturbative determinant and all actual 4D Wilson targets remain `OPEN`.

---

## 1. Setup and conventions

Let `su(2) ~ R^3` with `A = theta n`, `theta=|A| in [0,pi]`, `n in S^2`. On `SU(2)\{-I}` the principal logarithm
`A^0(g) = theta n` for `g = exp(A) = cos(theta) I + i sin(theta) n·sigma`, `0 <= theta < pi`,
is a smooth SO(3)-equivariant diffeomorphism onto the open ball `B_pi = {|A|<pi}`. On
`M = SU(2)^3 / SO(3)_Ad`, with `SO(3)` acting simultaneously by adjoint rotations of the three logarithms, the dense open stratum is `M° = (SU(2)\{-I})^3 / SO(3)`. The complement is the union of the `-I` strata indexed by nonempty subsets `I subset {1,2,3}` (exactly the factors equal to `-I`).

For a vector triple `A = (A_1,A_2,A_3)` put `G_ij = A_i·A_j` and `D = det(A_1,A_2,A_3) = A_1·(A_2 x A_3)`. On `M°` define `W_* = sum_{i<j}|A^0_i x A^0_j|^2` and `D_0^* = det L_0(A^0)` with `L_0(A)=-sum_j ad_{A_j}^2`; inherited results give `a_2^* = -(16/3) W_*`, `W_*` all-central cluster `[0,3 pi^4]`, one-central example `(-I, (pi/2)e_1, (pi/2)e_2)` cluster `[5 pi^4/16, 9 pi^4/16]`, and non-extendability of `W_*`, `a_2^*`, `D_0^*`. In this report `pi` is a positive transcendental symbol; all identities are exact identities in `Q[pi]`.

## 2. Principal-log Extension Criterion (`PROVED`)

**Theorem 2.1 (Extension Criterion).** Let `Phi : \bar B_pi^3 -> R` be continuous and SO(3)-invariant (diagonal rotation of the three vectors). Define `F = Phi∘(A^0)^3` on `M°`. Then `F` extends continuously to `M` iff:

`(B)` for every `i in {1,2,3}` and every choice of `(A_j)_{j != i}` in `\bar B_pi`, the function `S^2 -> R`, `n -> Phi(A_1,...,A_{i-1}, pi n, A_{i+1},...,A_3)`, is constant.

**Proof.** Necessity: fix `i` and `A_j` with `|A_j|<pi` (`j != i`), set `g_j=exp(A_j)` and let `g_{i,m}=exp(pi(1-1/m) n)` for any `n in S^2`. Then `g_{i,m} in SU(2)\{-I}` converges to `-I`, and their images in `M°` converge to the stratum point with `g_i=-I`. If `F` has a continuous extension, the values `F(g_{i,m},g_j) = Phi(pi(1-1/m)n, A_j)` converge to the same boundary value for every `n`; letting `m->infinity` and using continuity of `Phi` gives independence of `n`. The case of other `A_j` on the boundary follows by continuity (or by the same argument with multiple free directions).

Sufficiency: take any sequence `p_m in M°` converging to `p in M`. Represent `p` by `(g_1,g_2,g_3) in SU(2)^3`, and choose representatives `(g_{1,m},g_{2,m},g_{3,m})` converging to it. For `j` with `g_j != -I`, `A^0(g_{j,m}) -> A^0(g_j)` because `A^0` is continuous near `g_j`. For `i` in the central set `I(p)={i:g_i=-I}`, write `A^0(g_{i,m}) = theta_{i,m} n_{i,m}` with `theta_{i,m}->pi` and `n_{i,m} in S^2`; after a subsequence `n_{i,m}->n_i`. Then `Phi(A^0(g_{1,m}),...) -> Phi(A^*)`, where `A^*_i=pi n_i` for `i in I(p)` and `A^*_j=A^0(g_j)` otherwise. By `(B)` applied successively to each central index, this limit is independent of the choices `n_i` and of the SO(3) representative (by SO(3) invariance of `Phi`); hence every convergent subsequence has the same limit, so the limit exists along the full sequence. Defining the extension by this limit gives a continuous function on the compact space `M`. `square`

**Theorem 2.2 (General cluster-image formula).** At a boundary point `p` with central set `I(p)=I != empty` and fixed noncentral principal logs `A_j` (`j not in I`), the cluster set of `F=Phi∘(A^0)^3` is exactly
`C_I(p) = { Phi(A_1,A_2,A_3) : A_i = pi n_i, n_i in S^2 (i in I), A_j = A^0_j (j not in I) }`.
Since `(S^2)^{|I|}` is connected and compact and `Phi` continuous, `C_I(p)` is a closed interval `[min,max]`. In particular `F` extends continuously at `p` iff `C_I(p)` is a singleton; Theorem 2.1 is the assertion that this holds at every stratum point.

**Proof.** Every value in `C_I(p)` is attained as a limit along `g_i=exp(pi(1-1/m)n_i)`; conversely every sequence to `p` yields a subsequence of directions `n_i in S^2`, hence limit in `C_I(p)`. Connectedness gives the interval statement. `square`

**Corollary 2.3 (Recovered and new obstructions).** `W_*`, `a_2^*`, `D_0^*`, `D=det A`, `Q_*=sum|A_i x A_j|^4`, and every degree-`<=4` invariant involving an off-diagonal `G_ij` fail condition `(B)`. For `W_*` the one-central example `(A_2,A_3)=((pi/2)e_1,(pi/2)e_2)` gives values `5 pi^4/16` at `n=e_1` and `9 pi^4/16` at `n=e_3`; for `D`, `A_1=pi n` with `A_2=(1/2)e_1, A_3=(1/3)e_2` gives `pi/6` at `n=e_3` and `0` at `n=e_1`; for `Q_*`, `A_2=(1/2)e_1, A_3=(1/3)e_2` gives `(1/81)pi^4+1/1296` at `n=e_1` versus `(1/16)pi^4+1/1296` at `n=e_2`. `D` has all-central range `[-pi^3,pi^3]` (attained with `n_1=e_1,n_2=e_2,n_3=+-e_3`); `Q_*` has all-central range `[0,3 pi^8]` (parallel versus orthonormal frames).

## 3. Degree `<= 4` polynomial classification (`PROVED`)

By the first fundamental theorem for SO(3), the SO(3)-invariant polynomial ring on three vectors `A_1,A_2,A_3` is generated by the six `G_ij` (degree 2) and `D` (degree 3), with the single relation `D^2 = det G` of degree 6. Up to total degree 4 the monomials
`1` (1), `G_ij` (6), `D` (1), and `G_ij G_kl` (21 unordered pairs with repetition) are linearly independent, giving a 29-dimensional space (verified by exact evaluation rank 29 in `checks.log` S1.2).

**Theorem 3.1 (`PROVED`).** A degree-`<=4` SO(3)-invariant polynomial `P(A_1,A_2,A_3)` yields a continuously extendable `P∘(A^0)^3` on `M` iff it belongs to the 10-dimensional subspace
`{ c + sum_i a_i s_i + sum_{i<=j} b_ij s_i s_j : s_i=|A_i|^2 }`,
i.e. iff it is a polynomial in the three individual squared norms of `s`-degree `<= 2`.

**Proof.** Write `P = c + L(G) + c_D D + Q(G)` with `L` linear and `Q` homogeneous quadratic in the six `G_ij`. Apply condition `(B)` at `|A_1|=pi`, with `A_2,A_3` linearly independent fixed and `A_1=pi n`.

1. The `L` term is `a_11 pi^2 + a_22 s_2 + a_33 s_3 + 2 a_12 pi n·A_2 + 2 a_13 pi n·A_3 + 2 a_23 G_23`. Constancy on `S^2` forces `a_12=a_13=0`. Repeating at `|A_2|=pi` then forces `a_23=0`; hence `L` is diagonal in the norms.
2. The `D` term is `c_D pi n·(A_2 x A_3)`, nonconstant on `S^2` whenever `A_2 x A_3 != 0`; hence `c_D=0`.
3. For `Q`, put `u=G_12=pi n·A_2`, `v=G_13=pi n·A_3`. As `n` ranges over `S^2`, `(u,v)` ranges over a filled ellipse with nonempty interior (for independent `A_2,A_3`). The polynomial `Q` restricted to `|A_1|=pi` is a polynomial in `u,v` with coefficients polynomial in `A_2,A_3`; constancy on an open set forces every coefficient of every monomial containing `u` or `v` to vanish. Since `Q` has constant coefficients and the other data are generic, every quadratic monomial in the six `G_ij` containing `G_12` or `G_13` has coefficient zero. Repeating at `|A_2|=pi` kills every monomial containing `G_12` or `G_23`; at `|A_3|=pi` kills every monomial containing `G_13` or `G_23`. Every monomial involving any off-diagonal `G_ij` is hit by at least one boundary, so only `G_11=s_1`, `G_22=s_2`, `G_33=s_3` monomials survive. Conversely every polynomial in `s_1,s_2,s_3` of `s`-degree `<=2` clearly satisfies `(B)` and extends continuously by replacing `s_i` with `pi^2` whenever `g_i=-I` (`|A_i|->pi` as `g_i->-I`, independent of direction). `square`

Machine check: imposing condition `(B)` on the 29-dimensional basis at rational unit directions and generic rational other vectors gives exactly 225 exact rational equations over `Q[pi]`; the constraint matrix restricted to the 19 non-norm basis columns has rank 19, its norm columns are identically zero, and the exact nullspace has dimension 10 supported only on the norm monomials (`checks.log` S1-S2, 8 PASS).

## 4. Orientation-dependent extenders at degree 8 and 9 (`PROVED`)

The degree-`<=4` classification does not say orientation dependence is always obstructed; exact boundary vanishing produces extenders.

**Proposition 4.1.** `E_8(A)=(G_23)^2 (pi^2-s_2)(pi^2-s_3)` is a degree-8 SO(3)-invariant polynomial; `E_8∘(A^0)^3` extends continuously to `M`. The extension is nonzero at the one-central stratum point with `g_1=-I, A_2=A_3=e_1` (value `(pi^4-2 pi^2+1)`), depends on the relative orientation `A_2·A_3` of the two noncentral factors, and vanishes whenever `g_2=-I` or `g_3=-I` (in particular at all `>=2`-central strata and at all-central). It is independent of the `A_1` direction.

**Proof.** On `M°`, `E_8=(A^0_2·A^0_3)^2(pi^2-|A^0_2|^2)(pi^2-|A^0_3|^2)`. If `g_2 -> -I`, the factor `pi^2-|A^0_2|^2 -> 0` while `(A^0_2·A^0_3)^2` stays bounded (`|A^0_2|,|A^0_3|<=pi` for noncentral third factors; if both approach central, the product still tends to `0`). The same holds for `g_3 -> -I`. If `g_2,g_3` are noncentral, the expression is continuous in `(g_2,g_3)` and independent of `g_1`, hence continuous also as `g_1 -> -I`. Combining these limits defines a continuous extension with value `0` on every numerator where `g_2=-I` or `g_3=-I`, and value `(A^0_2·A^0_3)^2(pi^2-|A^0_2|^2)(pi^2-|A^0_3|^2)` otherwise. `square`

**Proposition 4.2.** `E_9(A)=D (pi^2-s_1)(pi^2-s_2)(pi^2-s_3)` is a degree-9 SO(3)-invariant odd polynomial; `E_9∘(A^0)^3` extends continuously by zero on every centre stratum, while `E_9(e_1,e_2,e_3)=(pi^2-1)^3 != 0` in the interior.

**Proof.** Whenever any `g_i=-I`, the corresponding factor `pi^2-s_i` tends to `0` and `D` stays bounded on the tube (`|D|<=pi^3`), so the limit is `0`, independent of all free boundary directions and compatible across strata. `square`

## 5. Checks and reproducibility

`python3 checks.py > checks.log` (pure Python 3 standard library, deterministic, exact `Fraction` arithmetic in `Q[pi]`, no external inputs) gives **27 PASS / 0 FAIL**:

- S0: 31 rational unit directions on `S^2`.
- S1: 29-dimensional degree-`<=4` invariant basis, exact evaluation rank 29, 10-dimensional norm subspace.
- S2: boundary-independence constraints from Theorem 2.1; rank 19 on the 19 non-norm directions, norm columns identically zero, exact elimination nullspace dimension 10 supported only on norm monomials.
- S3: exact nonextension witnesses for `D`, `(A_1·A_2)^2`, `W_*`; reproduced earlier report values `5 pi^4/16`, `9 pi^4/16`, all-central `0` and `3 pi^4`.
- S4: exact new cluster witnesses and all-central ranges for `D` (`+pi^3/-pi^3`) and `Q_*` (`0,3 pi^8`), and one-central variation of `Q_*`.
- S5: exact extenders `E_8` and `E_9`: independence of `A_1`, vanishing on boundary faces, orientation dependence of `E_8`, nonzero interior of `E_9`.
- S6: inherited arithmetic displays (`5 pi^4/16>1`, `3 pi^4<300`, `16 pi^4>6.5473`, `delta` bracket); the `16 pi^4` line is informational for `a_2^*`, not a Wilson-budget claim.

No external sources are used; internal inputs are the accepted principal-lift, extension, compact-lift and Ritz reports cited in the Integrator card. Scope firewall: every result is exact algebra/topology on the reduced compact holonomy quotient `SU(2)^3/SO(3)_Ad` or its lift tube; none is a finite-beta 4D SU(2) Wilson theorem. The nonperturbative continuum/group-theoretic Ad-invariant determinant remains `OPEN`; actual 4D SU(2) Wilson `(B^o)/(B_tun)/E`, flux gaps, continuum mass gap and Clay remain `OPEN`.

**Opening exploited -> result -> ledger change.** Principal-lift cluster obstruction on the two observables `W_*` and `D_0^*` (plus the no-`C^1`/invariant-ring background) -> general Principal-log Extension Criterion and exact degree-`<=4` classification (only the 10-dimensional individual-norm algebra extends), new obstructed observables `D`, `Q_*` and off-diagonal Gram terms, and explicit degree-8/9 orientation-dependent extenders -> C03-L3 moves from isolated cluster examples to a complete low-degree obstruction/classification theorem for canonical lift-derived continuous extensions, leaving only genuinely non-lift/group-theoretic constructions and actual-Wilson transfer `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
