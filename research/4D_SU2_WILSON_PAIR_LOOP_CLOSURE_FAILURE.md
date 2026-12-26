# Exact Order-beta^4 Failure of Pair-Loop Wilson Closure in 4D SU(2) Lattice Gauge Theory

## Summary card

| Claim | Label | Exact scope | Evidence |
|---|---|---|---|
| Theorem 1: exact `x^2`/`x^4` character-series table of the SU(2) single-link marginal `Z_g = \int dg \prod_{p=1}^n exp(x chi_{1/2}(g B_p))`, `x=beta/2`, `n=2(d-1)`, with exact coefficients for pair-loop characters `A_P`, squares, adjacent/disjoint pair products, and four-plaquette 12-link words `W,W'` | `PROVED` (exact algebra + certified computation) | finite-torus SU(2) Wilson single-link marginal, all real `beta` near `0`; `n=2,4,6` physical (`d=2,3,4`) | Sections 1-3; companion checks A1-A5, B1-B8 |
| Theorem 2: extended pair-loop closure failure: on the actual 4D SU(2) Wilson torus `L>=4`, `log W_beta` is not of the form `C(beta)+sum_{P not containing g} b_P(beta) chi_{1/2}(U_P)+sum_{p<q} c_{pq}(beta) chi_{1/2}(B_p B_q^{-1})` for any real coefficient functions, for all sufficiently small real `0<|beta|<epsilon` | `PROVED` / `COUNTEREXAMPLE` (actual finite-torus 4D SU(2) Wilson weight) | actual 4D SU(2) Wilson finite torus `L>=4`, single-link marginal, `0<|beta|<epsilon`; not continuum, thermodynamic limit, mass gap or Clay | Sections 4-5; companion checks C1-C6, D1-D10 |
| Certified Fourier table: exact `x^4` coefficient on the 12-link union `Gamma` has 9216 nonzero Fourier modes with values `+1/12` (3072), `-1/12` (3072), `+1/6` (1536), `-1/6` (1536); explicit witness mode `M*` has channel vector `(0,0,1,-1,0)` and projection `-1/12` | `PROVED` (certified exact table) | 4D SU(2) Wilson torus `L=4` local marginal; geometry independent of `L>=4` | Section 4; companion checks D2-D6 |
| Exact `n=6` (4D) coefficient table: `x^2` coefficient `3+(1/2)sum_{15} A_P`; `x^4` constant `-3/2`, linear `-1/2`, squares `-1/24`, adjacent pair products `-1/12` (60 terms), sorted-quad disjoint matchings `+1/12` (30 terms) and `-1/4` (15 terms), four-plaquette words `-1/6` (30 terms) | `PROVED` (certified exact computation) | same finite-torus local marginal | Section 3; companion checks B5-B8, C2-C5 |
| 2D seed consistency: `n=2` specialisation `log Z_g = x^2(1+A/2)+x^4(-1/6-A/6-A^2/24)+O(x^6)`; relative pair weight `q=(c_{1/2}/c_0)^2/2 = x^2/2-x^4/6+... = beta^2/8-beta^4/96+...` | `PROVED` (exact checks) | model/constant audit only | companion checks B3-B4, B8 |
| Constructive-QFT blueprint failing lemma `(UG-W)` and actual 4D continuum/mass gap/Clay | `OPEN` | unchanged | no actual-Wilson continuum or mass-gap input proved or imported |

- **Exact constants:** `x=beta/2`; `n=2(d-1)`: `n=2,4,6`; `x^4` constant `-n^2/24` (`-3/2` at `n=6`); linear `-n/12` (`-1/2` at `n=6`); square `-1/24`; adjacent pair `-1/12`; sorted-quad disjoint matchings `+1/12` (two) and `-1/4` (third); four-plaquette words `-1/6`; `n=6` counts `15` pair loops, `60` adjacent pair pairs, `15` four-subsets, `30` four-plaquette words, `1530` remaining plaquettes out of `1536`; witness `C*=-1/12`; nonzero mode counts `3072/3072/1536/1536` (total `9216`); `beta^2/8`, `-beta^4/96`.
- **One-line public summary:** Exact rational computation of the SU(2) single-link marginal shows that quadratic pair-loop products and four-plaquette 12-link loops enter `log Z` at order `beta^4` with nonzero Fourier coefficients, so even the extended single-plaquette plus linear pair-loop closure fails for small nonzero coupling.
- **Opening exploited:** the actual 4D SU(2) Wilson single-link no-go at order `beta^2` (which left the extended first-order pair-loop closure open), the exact 2D character-series non-closure, the `(UG-W)` constructive-QFT blueprint and killed-routes table, and the constants/erratum ledger.
- **Ledger item moved:** the local RG closure route "the 4D SU(2) Wilson single-link marginal closes on single-plaquette characters plus linear pair-loop characters through order `beta^4`" is refuted by exact computation; an exact certified `x^2`/`x^4` coefficient table for `n=2(d-1)` is provided. Actual 4D SU(2) Wilson continuum, mass gap and Clay remain `OPEN`.

---

## 1. Setup and character coefficients

Let `G=SU(2)`, `chi_j` the character of spin `j in (1/2)Z_{>=0}`, `d_j=2j+1`, `chi_{1/2}(U)=tr(U)`, and `x=beta/2`. The single-plaquette Boltzmann weight has the absolutely convergent character expansion

    exp(x chi_{1/2}(U)) = sum_j c_j(x) chi_j(U),
    c_j(x) = d_j I_{d_j}(2x)/x = sum_{k>=0} d_j x^{2j+2k} / (k! (k+2j+1)!).

Write `m=2j`. Exact leading series (`x` through degree 4):

    c_0 = 1 + x^2/2 + x^4/12 + O(x^6),
    c_{1/2} = x + x^3/3 + O(x^5),
    c_1 = x^2/2 + x^4/8 + O(x^6),
    c_{3/2} = x^3/6 + O(x^5),
    c_2 = x^4/24 + O(x^6).

Set `r_j=c_j/c_0`. Dividing by `c_0` gives the per-plaquette normalized factors

    r_{1/2} = x - x^3/6 + O(x^5),   r_1 = x^2/2 - x^4/8 + O(x^6),
    r_{3/2} = x^3/6 + O(x^5),        r_2 = x^4/24 + O(x^6).

Let `g` be a decimated link with plaquettes `P_1,...,P_n` incident to it (`n=2(d-1)` in `d` dimensions). Removing `g` from each plaquette boundary (cyclically rotating the boundary word, or its inverse when `g` appears with sign `-1`, and using `chi(U)=chi(U^{-1})`) gives three-link path words `B_p` on the remaining links such that

    chi_{1/2}(U_{P_p}) = chi_{1/2}(g B_p).

For `n=6` (4D), the six `B_p` are three-link paths with pairwise disjoint link sets (verified in the companion checks, C3; see the prior single-link decimation report for incidence counts). The single-link integral is

    Z_g(B_1,...,B_n;x) = \int_G dg \prod_{p=1}^n exp(x chi_{1/2}(g B_p)).

Because `Z_g(-x)=Z_g(x)` by the change of variable `g -> -g` (which flips every `chi_{1/2}(gB_p)`), `Z_g` and `log Z_g` are even in `x` near `0`.

---

## 2. Theorem 1: exact `x^2`/`x^4` coefficient table

For a pair `P={p<q}` define the six-link pair-loop character `A_P = chi_{1/2}(B_p B_q^{-1}) = tr(B_p B_q^{-1})`. For a four-subset written in increasing order `a<b<c<d`, define the two four-plaquette 12-link words

    W_{abcd} = tr(B_a B_b^{-1} B_d B_c^{-1}),     W'_{abcd} = tr(B_a B_c^{-1} B_d B_b^{-1}).

**Theorem 1 (exact table).** For every `n>=2`, every `B_1,...,B_n in SU(2)`, and `x` in a neighborhood of `0`,

    log Z_g(B;x) =
        (n/2) x^2 - (n^2/24) x^4
      + (1/2) x^2 \sum_{P} A_P
      + x^4 [ -(n/12) \sum_{P} A_P
              - (1/24) \sum_{P} A_P^2
              - (1/12) \sum_{\{P,Q\} adjacent} A_P A_Q
              + (1/12) \sum_{a<b<c<d} (A_{ab} A_{cd} + A_{ac} A_{bd})
              - (1/4) \sum_{a<b<c<d} A_{ad} A_{bc}
              - (1/6) \sum_{a<b<c<d} (W_{abcd} + W'_{abcd})
            ] + O(x^6),

where the first pair sum is over all `C(n,2)` unordered pairs `P={p<q}`, the second is over unordered pairs of distinct pair-edges `{P,Q}` sharing exactly one plaquette, and each four-subset sum is over increasing `a<b<c<d`.

**Proof.** Expand each factor as `1 + r_{1/2} chi_{1/2}(gB_p) + r_1 chi_1(gB_p) + r_{3/2} chi_{3/2}(gB_p) + r_2 chi_2(gB_p) + ...`. The terms of total `x`-degree at most 4 that have nonzero `g`-integral are:

1. Four `r_{1/2}` factors on four distinct plaquettes `a<b<c<d`: coefficient `1` at `x^4`; integral `F(B_a,B_b,B_c,B_d) = \int chi_{1/2}(gB_a)chi_{1/2}(gB_b)chi_{1/2}(gB_c)chi_{1/2}(gB_d) dg`.
2. Two `r_{1/2}` factors and one `r_1` factor: coefficient `(1/2)` at `x^4`; integral `T_{pq;r} = \int chi_{1/2}(gB_p)chi_{1/2}(gB_q)chi_1(gB_r) dg`.
3. Two `r_1` factors: coefficient `(1/4)` at `x^4`; integral `\int chi_1(gB_p)chi_1(gB_q) dg`.
4. Two `r_{1/2}` factors using the `x^3` coefficient `-1/6` of `r_{1/2}`: relative to the leading `x^2` term `(1/2)\sum_P A_P`, this contributes `-(1/3)(1/2)\sum_P A_P = -(1/6)\sum_P A_P`.
5. One `r_{3/2}` and one `r_{1/2}`: integral `\int chi_{3/2}(gB_p)chi_{1/2}(gB_q) dg = 0` because `3/2 \otimes 1/2 = 1 \oplus 2` has no singlet.
6. One `r_2`: integral `\int chi_2(gB_p) dg = 0`.
7. No other degree-4 terms; `r_{1/2}^3` starts at `x^3` and its integral vanishes (`V^{⊗3}` has no singlet).

The required SU(2) fusion identities are exact:

    \int chi_{1/2}(gA) chi_{1/2}(gB) dg = (1/2) tr(A B^{-1}),
    \int chi_1(gA) chi_1(gB) dg = (1/3) chi_1(A B^{-1}) = (1/3)(A_{AB}^2 - 1),
    T_{pq;r} = -(1/6) A_{pq} + (1/3) A_{pr} A_{qr},
    F(A,B,C,D) = (1/3)(A_{AB} A_{CD} + A_{AC} A_{BD})
                 - (1/6)(tr(A B^{-1} D C^{-1}) + tr(A C^{-1} D B^{-1})).

Derivation: `chi_1(U) = chi_{1/2}(U)^2 - 1` gives `T_{pq;r} = F(B_p,B_q,B_r,B_r) - (1/2)A_{pq}`, and direct expansion of `F(B_p,B_q,B_r,B_r)` gives the displayed `T` formula. For `F`, expand `tr(gB_1)...tr(gB_4)` in the eight fundamental matrix entries and use the exact SU(2) fourth-moment tensor on the unit sphere `S^3`:

    \int_G g_{a1 b1} g_{a2 b2} g_{a3 b3} g_{a4 b4} dg
      = (1/3)[ e_{12|34}(a) e_{12|34}(b) + e_{13|24}(a) e_{13|24}(b) ]
        - (1/6)[ e_{12|34}(a) e_{13|24}(b) + e_{13|24}(a) e_{12|34}(b) ],

with `e_{12|34}(a)=eps_{a1 a2}eps_{a3 a4}`, `e_{13|24}(a)=eps_{a1 a3}eps_{a2 a4}` (the third pairing is eliminated by the Plucker identity `e_{12|34}-e_{13|24}+e_{14|23}=0`). Contracting this tensor with `B_1,...,B_4` gives the four terms of `F`: `e_{12|34}(a)e_{12|34}(b) -> tr(B_1 B_2^{-1})tr(B_3 B_4^{-1})`, `e_{13|24}(a)e_{13|24}(b) -> tr(B_1 B_3^{-1})tr(B_2 B_4^{-1})`, and the two cross terms give `tr(B_1 B_2^{-1} B_4 B_3^{-1})` and `tr(B_1 B_3^{-1} B_4 B_2^{-1})` (up to cyclic/reality identities of SU(2) traces; verified exactly in companion checks A2-A3).

Now combine:
- `Z_g/c_0^n = 1 + x^2 A_2 + x^4 A_4 + O(x^6)` with `A_2 = (1/2)\sum_P A_P`;
- `log Z_g = n log c_0 + log(Z_g/c_0^n) = n(x^2/2 - x^4/24) + x^2 A_2 + x^4(A_4 - A_2^2/2) + O(x^6)`;
- the terms listed above give `A_4`; expanding `-A_2^2/2 = -(1/8)\sum_{P,Q} A_P A_Q` gives `-1/8` per square `A_P^2`, and `-1/4` per unordered distinct pair `{P,Q}`;
- adding the `T` product `+1/6` to adjacent pairs gives `-1/12`; adding the `F` pair products `+1/3` to the two sorted matchings of each four-subset gives `+1/12` for those two and `-1/4` for the third matching `A_{ad}A_{bc}` (no `F` pair term); adding the `F` cross terms gives `-1/6` for `W` and `W'`.

Collecting constant (`-n/24 - C(n,2)/12 = -n^2/24`), linear (`-1/6-(n-2)/12 = -n/12`), square (`-1/8+1/12=-1/24`), adjacent (`-1/4+1/6=-1/12`), disjoint and `W,W'` terms proves the theorem. QED.

**Independent exact verification.** The companion script implements direct exact character-series integration of `Z_g` to degree 4 using exact S^3 moments (`E[w^{2a}x^{2b}y^{2c}z^{2d}] = prod (2a_i-1)!! / (4*6*...*(4+2A-2))`) and exact polynomial arithmetic in the four real quaternion coordinates, multiplies the `n` per-plaquette truncated series, integrates, and forms the formal logarithm. It compares the result with the closed formula above for deterministic rational unit quaternion `n`-tuples at `n=2,3,4,6` (two tuples each for `n=2,4,6`, one for `n=3`): **all exact differences are zero** (check B5). The `x^1` and `x^3` coefficients of `log Z_g` are exactly zero (parity and direct check).

---

## 3. The 4D (`n=6`) exact table and special cases

For `n=6` (`d=4`), `C(6,2)=15` pair loops `A_P`, `60` unordered adjacent pair-edge pairs, `C(6,4)=15` four-subsets (each contributing two `+1/12` sorted-matching pair products, one `-1/4` third-matching pair product, and two `-1/6` four-plaquette words), hence `30` disjoint positive-matching terms, `15` third-matching terms, and `30` four-plaquette words. The exact table is:

    log Z_g(x) = 3 x^2 - (3/2) x^4 + (1/2) x^2 \sum_{P} A_P
      + x^4 [ -(1/2) \sum_P A_P - (1/24) \sum_P A_P^2
              - (1/12) \sum_{\{P,Q\} adjacent} A_P A_Q
              + (1/12) \sum_{a<b<c<d} (A_{ab}A_{cd} + A_{ac}A_{bd})
              - (1/4) \sum_{a<b<c<d} A_{ad}A_{bc}
              - (1/6) \sum_{a<b<c<d} (W_{abcd}+W'_{abcd}) ] + O(x^6).

Equivalent `beta=2x` reading of the first two levels: `6 log c_0(beta/2) = 3 beta^2/4 - beta^4/64 + ...`; `q=(c_{1/2}/c_0)^2/2 = beta^2/8 - beta^4/96 + ...`; the 15 pair-loop characters each have leading coefficient `beta^2/8`, and the order-`beta^4` correction to the linear pair-loop coefficient in `log(Z_g/c_0^6)` is `-(1/6) x^4` per pair plus `T` contributions (total `-1/2 x^4` per pair in `log Z_g`).

Special cases:
- `n=2` (`d=2`): `log Z_g = x^2(1+A_{12}/2) + x^4(-1/6 - A_{12}/6 - A_{12}^2/24) + O(x^6)`, matching the 2D two-plaquette seed series `q=x^2/2-x^4/6+...` and `r_1^2/3=(A^2-1)/12` (checks B5, B8).
- `n=4` (`d=3`): `3` pairs, `12` adjacent pair-edge pairs, `1` four-subset; constant `-2/3`, linear `-1/3`, square `-1/24`.
- `n=6` (`d=4`): table above.

---

## 4. Theorem 2: failure of the extended pair-loop closure at order `beta^4`

Let `Lambda_L=(Z/LZ)^4`, `L>=4`, `g=U_0(0)` the decimated link, and `W_beta` the exact single-link marginal weight on the remaining links:

    W_beta({U}_{E\{g}}) = exp((beta/2)\sum_{P not containing g} chi_{1/2}(U_P)) * Z_g({B_p}; x),   x=beta/2.

**Extended pair-loop closure ansatz.** There exist a constant `C(beta)` and real functions `b_P(beta)` (over remaining plaquettes `P not containing g`) and `c_{pq}(beta)` (over the 15 unordered pairs of incident plaquettes) such that

    log W_beta({U}_{E\{g}}) = C(beta) + \sum_{P not containing g} b_P(beta) chi_{1/2}(U_P)
                             + \sum_{p<q} c_{pq}(beta) chi_{1/2}(B_p B_q^{-1}).

This is the first natural extension of the single-plaquette Wilson closure (`c_{pq}=0`), and includes the leading order-`beta^2` pair loops of the prior single-link decimation result.

**Theorem 2 (pair-loop closure fails at `x^4`).** There exists `epsilon>0` such that for every real `beta` with `0<|beta|<epsilon` and every `L>=4`, the exact single-link marginal `W_beta` of the actual 4D SU(2) Wilson weight is not of extended pair-loop form for any real functions `C, b_P, c_{pq}`. Equivalently, the exact RG flow must retain quadratic pair-loop products and four-plaquette 12-link loop characters already at order `beta^4`.

**Proof (exact Fourier witness).** Choose the four plaquettes with index subscripts `a<b<c<d` in the fixed ordering of the six incident plaquettes (in the companion checks the indices are `0,1,2,3`; their `B`-paths have pairwise disjoint three-link sets). Let `Gamma` be the 12-link union of the four `B`-paths; every remaining plaquette has only 4 links and every pair-loop character has only 6 links, so neither can cover `Gamma`.

For each link `l in Gamma` choose a matrix entry `(row_l,col_l)` of the positive link matrix `U_l`, and let `Phi_M` be the linear functional extracting the coefficient of the monomial `\prod_{l in Gamma} (U_l)_{row_l col_l}` in the multilinear expansion of a function of the remaining link entries (every factor `U_l^{-1}` is expanded linearly via `(U^{-1})_{ab} = sum_{c,d} eps_{ac} eps_{bd} (U)_{dc}`). By Peter-Weyl orthogonality of SU(2) matrix coefficients, `Phi_M` is a nonzero scalar multiple of the Fourier projection onto that 12-link spin-1/2 matrix-coefficient mode. Consequently:

1. `Phi_M(1)=0` (the mode is nontrivial).
2. `Phi_M(chi_{1/2}(U_P))=0` for every remaining plaquette `P not containing g`: `chi_{1/2}(U_P)` depends on only 4 links, so its expansion has no monomial involving all 12 links of `Gamma`.
3. `Phi_M(chi_{1/2}(B_p B_q^{-1}))=0` for every one of the 15 pair loops: each depends on only 6 links, again missing 6 links of `Gamma`.
4. Therefore `Phi_M` vanishes identically on the entire extended pair-loop ansatz for every choice of `C(beta), b_P(beta), c_{pq}(beta)`, and on the explicit single-plaquette term `(beta/2)\sum_{P not containing g} chi_{1/2}(U_P)` of `log W_beta`.

By Theorem 1, the `x^4` coefficient of `log Z_g` (and hence of `log W_beta`) is

    C_4 = (1/12)(A_{ab}A_{cd}+A_{ac}A_{bd}) - (1/4)A_{ad}A_{bc} - (1/6)(W_{abcd}+W'_{abcd}).

All terms of `C_4` supported on `Gamma` come only from this four-subset: squares and linear pair-loop terms use 6 links; adjacent pair products use 9 links; every other four-subset has a different 12-link union because the six `B_p` link sets are pairwise disjoint (checks D7-D10). Expanding the five functions on the 12 link matrices (checks D2-D4) gives 9216 nonzero Fourier modes on `Gamma` with exact coefficient distribution

    +1/12: 3072 modes,  -1/12: 3072 modes,  +1/6: 1536 modes,  -1/6: 1536 modes.

An explicit witness mode `M*` has channel coefficients

    (Phi(A_{ab}A_{cd}), Phi(A_{ac}A_{bd}), Phi(A_{ad}A_{bc}), Phi(W), Phi(W')) = (0, 0, 1, -1, 0),

so

    Phi_M*(C_4) = (1/12)(0+0) - (1/4)(1) - (1/6)(-1+0) = -1/4 + 1/6 = -1/12 != 0.

The witness `M*` by link label `(site, direction) -> (row,col)` is:

    ((0,0,0,0),1)->(0,0), ((0,0,0,0),2)->(0,0), ((0,0,1,0),0)->(0,0), ((0,0,3,0),0)->(0,0),
    ((0,0,3,0),2)->(1,0), ((0,1,0,0),0)->(0,0), ((0,3,0,0),0)->(0,0), ((0,3,0,0),1)->(1,0),
    ((1,0,0,0),1)->(0,1), ((1,0,0,0),2)->(1,1), ((1,0,3,0),2)->(0,0), ((1,3,0,0),1)->(0,1).

(These are the entries of the positive-oriented link matrices in the sorted link order printed by the companion script, section D1; the same mapping is stored in `MSTAR_BY_LINK`.)

Since `log Z_g(x)` is real-analytic near `x=0` and even in `x`, `Phi_M*(log W_beta) = (-1/12)x^4 + O(x^6)`. Hence there exists `epsilon>0` such that `Phi_M*(log W_beta) != 0` for all real `0<|x|<epsilon` (i.e. `0<|beta|<2 epsilon`), while the extended ansatz always has zero `M*`-projection. Contradiction; QED.

**Quantifier audit.** For every `L>=4` the local incidence and non-cancellation is identical (the six `B_p` paths are local and pairwise link-disjoint; the certificate is run on `L=4`). The statement is `forall L>=4 exists epsilon>0 forall beta with 0<|beta|<epsilon forall C,b_P,c_{pq}:` identity fails. `epsilon` is not claimed explicit; no uniformity in the global volume is claimed; the proof does not assume `c_{pq}` are analytic in `beta` (only real functions), and it does not rule out closure with additional quadratic pair-loop or four-plaquette couplings (indeed those are generated).

---

## 5. Scope, adversarial self-audit, and limitations

1. **Actual Wilson scope.** Theorems 1-2 concern the exact single-link marginal of the actual 4D SU(2) Wilson finite-torus weight (a local finite-torus theorem). They are not a continuum limit, thermodynamic-limit, mass-gap, or Clay theorem; actual 4D SU(2) Wilson existence, uniqueness, continuum and mass gap remain `OPEN`. The constructive-QFT blueprint's failing lemma `(UG-W)` (volume-uniform rescaled transfer gap `N gamma_{N,s}>=c`) is untouched.
2. **What is genuinely new.** The prior single-link decimation result killed single-plaquette Wilson closure at order `x^2` by exhibiting a nonzero six-link pair-loop Fourier coefficient `beta^2/8`. It left open whether retaining linear pair-loop characters (the natural first-order extension) restores closure at order `x^4`. Theorem 2 answers this negatively: the `x^4` coefficient contains quadratic pair-loop products (`A_P^2`, `A_P A_Q`) and 12-link four-plaquette words with nonzero Fourier modes on their 12-link union, and the exact `x^4` table gives the generated couplings. This kills the closure route "track the 15 pair loops linearly and close the flow".
3. **Non-refutation of general-action RG.** The exact marginal remains a positive finite-range local Gibbs weight with extra multi-loop interactions; no no-go is proved for general-action constructive RG, polymer, or truncation schemes that retain those interactions. The obstruction is to the finite-dimensional closure ansatz, not to RG existence.
4. **Irreducible `x^4` combination.** The witness coefficient `-1/12` is not an artifact of a single representation: the full mode distribution is nonzero on all 9216 modes of the union, with exact rational values `±1/12, ±1/6`; all ansatz basis functions have support on at most 6 links and hence zero projection.
5. **Independent direct checks.** The `x^2`/`x^4` formula is checked by direct exact character-series integration for `n=2,3,4,6` (B5) and the fusion identities by exact S^3 integration and the all-entries Weingarten tensor check (A1-A5). The companion script is pure stdlib, deterministic (fixed seed), no file reads/network, 37 PASS / 0 FAIL.
6. **No inherited constant contradicted.** The 2D `q` series, `beta^2/8` leading pair-loop coefficient, `2c>1/4097` and the `g` monotonicity erratum are re-verified. No erratum is issued against the prior single-link decimation or scaling-gap reports.

---

## 6. Companion exact computation

Deterministic pure Python 3 standard library, exact `Fraction`/integer arithmetic, no file reads, no network. Replay with:

    python3 research/4D_SU2_WILSON_PAIR_LOOP_CLOSURE_CHECKS.py

Output: **SUMMARY PASS=37 FAIL=0**. Sections:

- **A (Haar/tensor):** S^3 moments (`A0`), two-point fusion (`A1`), all 256 entries of the four-fundamental Weingarten tensor (`A2`), four-character `F` formula (`A3`), adjoint fusion `T`/`C2` (`A4`), special values (`A5`).
- **B (series):** exact `c_j` coefficients (`B1`), ratios (`B2`), `q=x^2/2-x^4/6` (`B3`), `beta` conversion (`B4`), direct exact series vs closed Theorem 1 for `n=2,3,4,6` (`B5`), `n=6` counts (`B6`) and constants (`B7`), 2D seed formula (`B8`).
- **C (torus):** incidence counts for `d=2,3,4` at `L=4` (`C1`: 16/2, 192/4, 1536/6), 4D counts (`C2`), pairwise disjoint 3-link `B` paths (`C3`), 15 pair loops with 6 distinct links and distinct link sets (`C4`), 1530 remaining plaquettes (`C5`), word identity `chi(U_P)=chi(gB_p)` on exact quaternion links (`C6`).
- **D (Fourier closure):** `Gamma` has 12 links (`D1`), five functions each have 4096 monomials (`D2`), union 9216 (`D3`), exact mode distribution `3072/3072/1536/1536` (`D4`), witness channel vector `(0,0,1,-1,0)` (`D5`), projection `-1/12` (`D6`), pair loops use 6 links (`D7`), remaining plaquettes miss at least 10 of the 12 links (max intersection 2; `D8`), adjacent products use 9 links (`D9`), other four-subsets have different 12-link unions (`D10`).
- **E (inherited constants):** `2/8192 > 1/4097` and `1/4096-1/4097=1/16781312` (`E1`), `g` monotonicity erratum sign using exact rational `e` bounds (`E2`).

---

## 7. Files

- `research/4D_SU2_WILSON_PAIR_LOOP_CLOSURE_FAILURE.md`: this public report.
- `research/4D_SU2_WILSON_PAIR_LOOP_CLOSURE_CHECKS.py`: deterministic pure-stdlib exact certificate script.

**Final status line.** Theorem 1 (`PROVED`, exact finite-torus single-link marginal series and certified table); Theorem 2 (`PROVED` / `COUNTEREXAMPLE` to extended single-plaquette-plus-linear-pair-loop closure on the actual 4D SU(2) Wilson finite torus `L>=4`, `0<|beta|<epsilon`, witness mode projection `-1/12` at order `x^4`); the constructive-QFT failing lemma `(UG-W)` and actual 4D SU(2) Wilson existence, uniqueness, continuum, mass gap and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
