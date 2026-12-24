# Exact rational 2+1D Z2 certificate: fibre/OS coarse transfer operator, minimal boundary memory, and exact fibre-summed coarse action `A_1`

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims and labels** | **PROVED / CERTIFIED EXACT (rational arithmetic, finite-group 2+1D Z2 testbed).** (1) At the rational coupling `e^beta = 4` (`u = 2`), the gauge-reduced 32-dimensional electric-basis transfer matrix `T` on spatial `2x2` is symmetric positive definite with entries in `2^{-27} Z`; it splits into four `8x8` flux blocks. The exact minimal polynomials over Q of `K := T^2` on the four flux blocks have degrees `(5, 5, 5, 3)` (integer coefficients), and their exact least common multiple `L_K` is monic of degree `11`. (2) The integer blocked trace sequence `Tr(K^M)` (`M >= 0`) satisfies the exact recurrence from `L_K`; its `11x11` Hankel determinant is nonzero over Q and its `12x12` Hankel determinant is zero over Q, certifying exact total recurrence order `11`. The blocked partition sequence `s_M = 2^{8M} Tr(T^{2M})` has an exact nonzero `5x5` Hankel determinant over Q (residue `62542 mod 1000003`, matching the prior mod-p witness); the four sector `2x2` Hankel determinants are exact nonzero with residues `851736, 941573, 941573, 164135 mod 1000003`. (3) The explicit fibre/OS boundary-memory transfer operator `K = T_fine^2` acts on a 32-dimensional gauge-reduced space (8 states over each coarse spatial fibre), is symmetric positive definite, and satisfies `Tr(K^M) = Tr(T_fine^{2M})` for all `M >= 0`, i.e. `Z_coarse(M) = Z_fine(2M)`. The naive coarse spatial-link operator has dimension `4` (1 per flux sector), so the exact minimal linear-realization dimension is `11` total (`5,5,5,3` per flux sector), ruling out every order-1 coarse spatial-link transfer operator, including over Q, not only modulo a prime. (4) The exact pushed-forward coarse kernel `A_1 = B_2 A` on the coarse `1^3` torus (full fibre summation over `2^{21}` fine configurations per coarse configuration, via exact two-slab transfer) has identical positive weight on all 8 coarse link configurations: `e^{-A_1(V)} = H = Tr(T^2)/2^{16} = 79280024063494321294298185729/4611686018427387904` for every `V in Z_2^3`; `sum_V e^{-A_1(V)} = 8H = 2^{-13} Tr(T^2)` and `sum_V Z_raw(V) = 4^{24} 2^8 Tr(T^2)`. Equality of the 8 weights is forced exactly by an explicit flat Z_2 connection `a_x` (zero plaquette parity, holonomies `(1,0,0)`). The same constant-weight and partition-sum identities are re-verified at the second rational coupling `e^beta = 9` (`u = 3`). **COUNTEREXAMPLE (inherited, re-certified):** the naive all-`L` coarse spatial-link transfer-operator identity fails dimensionally (`131072` vs `8` in 4D Z2 `L=2,S=1`; `32` vs `4` in 2+1D Z2). **OPEN:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, and Clay. |
| **Scope** | Exact finite-group 2+1D Z2 lattice-gauge computations at two rational couplings (`e^beta=4, 9`), plus inherited dimension/floor arithmetic. These are finite-group/adjacent-dimension testbeds for the coarse-action/fibre-OS interpretation of `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K`; no actual 4D SU(2) Wilson theorem, proof, or counterexample is claimed. |
| **Exact constants** | `c = 1/8192 = 2^{-13} = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `log(1/delta) = 9.010852311502157306...`; `log 2 > c`; rational point `u=e^{beta/2}=2`: `cosh(beta/2)=5/4`, `sinh(beta/2)=3/4`, `2cosh beta=17/4`, `2sinh beta=15/4`; `T` entries in `2^{-27} Z`; `Tr(T) = 288102715688449/4194304`; `Tr(T^2) = 79280024063494321294298185729/70368744177664`; `H = e^{-A_1(V)} = 79280024063494321294298185729/4611686018427387904 = 2^{-16} Tr(T^2)`; `A_1(V) = -log H = -23.5676585...` (constant additive normalization); GF(2) dimensions: 4D Z2 fine `131072` (`24` links, rank `7`) vs coarse `8` (`3` links, rank `0`), ratio `16384`; 2+1D Z2 fine `32` (`8` links, rank `3`) vs naive coarse `4` (`2` links, rank `0`); blocked trace order `11`; sector orders `(5,5,5,3)`; exact sector `2x2` Hankel residues `(851736,941573,941573,164135) mod 1000003`; exact total `5x5` Hankel residue `62542 mod 1000003`; flat connection holonomies `(1,0,0)`; floor witness `L=3,s=7/10,m=2`: `T_6=4 != 3 T_2=3`; `L=6,s=1/2,N_0=1` exact chain (denominator `2` is `6`-smooth). |
| **Files** | `REPORT.md` (this note); `checks.py` (pure Python 3 standard library, deterministic, no file reads, no network); `checks.log` (**SUMMARY PASS=44 FAIL=0; ALL CHECKS PASSED**). |
| **One-line public summary** | Exact rational 2+1D Z2 computations turn the mod-p coarse-operator counterexample into an exact-Q fibre/OS and minimal-boundary-memory certificate at order 11 and compute the exact constant fibre-summed coarse action `A_1` on the `1^3` torus. |
| **Opening exploited** | The certified 2+1D Z2 coarse-operator counterexample (fine dim `32` vs naive coarse dim `4`; mod-p recurrence order `11`, sector orders `(5,5,5,3)`, `5x5` Hankel determinant `62542 mod 1000003`), the adjudication that the literal spatial-link operator identity is false in `d>=2` while the partition-function/fibre-OS identity and aligned-plane twist equivariance survive for all `L>=2`, the all-`L` anisotropic sectorwise equivariance theorem, and the exact 2D finite-group/ray coarse-action tests. |
| **Ledger item moved** | Principal-box limit ledger item `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance: moves the computation/certification side from a mod-p recurrence witness to (i) exact-Q spectral/minimal-polynomial and Hankel-rank certificates for the fibre/OS operator `K=T^2`, (ii) exact minimal boundary-memory dimension `11` (`5,5,5,3`) vs naive `4`, and (iii) an exact fibre-summed pushed-forward coarse action `A_1` on the coarse `1^3` torus with flat-connection invariance. Actual 4D SU(2) Wilson targets remain **OPEN**. |

---

## 1. Setting and exact definitions

We work on the 2+1D Z2 lattice-gauge model on a periodic spatial `2x2` torus with one-step transfer in Euclidean time. The spatial links are the `8` bits `(U_x(x,y), U_y(x,y))`, `x,y in Z_2`; the gauge-invariant electric basis is the set of divergence-free `F_2` link configurations `E` (`div E = 0` at every site), of dimension `2^{8-3} = 32`. For inverse coupling `beta` and `u = e^{beta/2}`, the plaquette weight is `e^{beta P}` (`P = +1` weight `u^2`, `P=-1` weight `u^{-2}`; in particular `e^beta = 4` at `u = 2`). Following the standard electric-basis construction, the one-step positive transfer matrix is

\[
T = D\,W\,D \quad\text{(in the exact electric-basis construction below)},\qquad
D=\prod_{p=1}^{4}\bigl(\cosh(\beta/2)\,I+\sinh(\beta/2)\,F_p\bigr),
\quad W_{EE'}=\delta_{EE'}\,(2\cosh\beta)^{8-|E|}(2\sinh\beta)^{|E|},
\]

where `F_p` is the plaquette-flip involution on the electric configuration. All four `F_p` are commuting translations by linearly independent boundary masks, so `D` is symmetric with eigenvalues `(cosh(beta/2) +- sinh(beta/2))^{...} > 0`; `W` is positive diagonal; hence `T` is symmetric positive definite. The exact entries are rational at `e^beta = 4` (`cosh = 5/4`, `sinh = 3/4`, `2cosh beta = 17/4`, `2sinh beta = 15/4`) and lie in `2^{-27} Z`.

The spatial electric flux `(f_x, f_y) in Z_2^2` splits the `32`-dimensional space into four orthogonal blocks of dimension `8`; `T` is block diagonal in this grading.

For the straight-path `L=2` block map `Q_b` (fine spatial `2x2`, coarse spatial `1x1`, fine time `2M`, coarse time `M`), the exact partition-function identity is

\[
Z_{\rm coarse}(M; \mathcal B_2 A) = Z_{\rm fine}(2M; A) = 2^{8M}\operatorname{Tr}\bigl(T^{2M}\bigr)
\quad(M\ge 1)
\]

in the raw (unnormalized) convention used below; the normalized convention divides by `2^{24M}` on both sides. The **fibre/OS boundary-memory transfer operator** is

\[
K := T^2,
\]

acting on the same `32`-dimensional fine spatial boundary Hilbert space (`8` states per flux sector). Its positive power traces are `Tr(K^M) = Tr(T^{2M})`, so `Z_coarse(M) = 2^{8M} Tr(K^M)`. The **naive coarse spatial-link Hilbert space** on the coarse `1x1` spatial torus has only `2^2 = 4` states (the incidence rank vanishes on a one-site torus), one per flux sector.

---

## 2. Exact-Q spectral, minimal-polynomial, and Hankel certificate

All computations are exact integer/rational arithmetic (`fractions.Fraction`), no modular arithmetic in the primary certificate. The mod-`1000003` residues are computed only as a cross-check against the inherited mod-p witness.

1. **Exact matrix and positivity.** `T` is symmetric (`T_{ij}=T_{ji}`), `2^{27} T` is integral, and all leading principal minors of each `8x8` flux block of `T` and of `K=T^2` are strictly positive (exact Bareiss determinants). Hence `T` and `K` are symmetric positive definite; in particular all `32` eigenvalues are positive and real, so each block is diagonalisable over R.

2. **Exact minimal polynomials.** For each `8x8` flux block `K_e`, the characteristic polynomial is computed by the Faddeev-LeVerrier recursion over Q; the matrix is diagonalisable (SPD), so its minimal polynomial is the squarefree part `charpoly / gcd(charpoly, charpoly')`. The exact results are:

   | flux `(f_x,f_y)` | `deg charpoly` | `deg minpoly` | coefficients |
   |---|---|---|---|
   | `(0,0)` | 8 | **5** | monic integer polynomial printed in `checks.log` |
   | `(0,1)` | 8 | **5** | monic integer polynomial printed in `checks.log` |
   | `(1,0)` | 8 | **5** | identical to `(0,1)` |
   | `(1,1)` | 8 | **3** | monic integer polynomial printed in `checks.log` |

   Each minimal polynomial is verified to annihilate its block exactly (`p(K_e)=0`). The monic least common multiple `L_K` of the four distinct minimal polynomials has degree `11` (integer coefficients; printed in `checks.log`). The sum of sector degrees is `5+5+5+3 = 18`; the degree drop `18 -> 11` is exact and explains why the total trace recurrence has order `11` while the sector spaces each have dimension `8`.

3. **Exact recurrence and Hankel rank over Q.** Let `a_M := Tr(K^M)` for `M >= 0`. Exact block integer powers give `a_M` through `M=24`. The monic degree-`11` polynomial `L_K` gives the exact recurrence `a_{M+11} + c_{10} a_{M+10} + ... + c_0 a_M = 0` verified for all available `M=0..13`. Exact Hankel determinants over Q give

   \[
   \det H_{11} = \det(a_{i+j})_{0\le i,j\le 10} \ne 0\ \ (\text{10166-bit numerator}),\qquad
   \det H_{12} = 0.
   \]

   Hence the block-trace sequence has exact linear complexity (Hankel rank) `11`: no recurrence of order `<=10` holds and the degree-`11` recurrence is minimal. This is an exact-Q replacement of the earlier mod-p Hankel certificate.

4. **Blocked partition sequence (cross-check).** Define `s_M := 2^{8M} a_M / 2^{54M} = 2^{8M} Tr(T^{2M})` (the factor `2^{54}` is the exact denominator from `T = A/2^{27}`). Exact `5x5` and sector `2x2` Hankel determinants are all nonzero over Q; modulo `p=1000003` they reduce to `62542` (total `5x5`) and `851736, 941573, 941573, 164135` (sector `2x2`), matching the inherited mod-p witness exactly. Thus the earlier mod-p proof is confirmed and strictly strengthened to exact Q for these sequences.

5. **Consequence for coarse actions.** Any transfer operator on the naive coarse spatial-link space (`dim 4`, and `1` state per flux sector) has a trace sequence of recurrence order at most `1` per sector (a geometric sequence) and at most `4` total. The blocked coarse traces have exact orders `(5,5,5,3)` per sector (`>1` each) and `11` total (`>4`). Therefore no such order-1 coarse spatial-link operator can reproduce the exact blocked partition functions. The **fibre/OS** operator `K=T^2` on the `32`-dimensional boundary space (8 states per flux sector) reproduces them exactly by construction.

---

## 3. Explicit fibre/OS boundary memory and coarse spatial fibres

The fine spatial configurations (`256` link configurations on `2x2`) modulo fine gauge transformations (rank `3`, orbit size `2^3=8`) form exactly `32` gauge orbits. The two coarse spatial link products on the coarse `1x1` torus,

\[
V_x = U_x(0,0)\,U_x(1,0),\qquad V_y = U_y(0,0)\,U_y(0,1)\quad\text{(Z2 sums)},
\]

are gauge invariant and partition the `32` gauge orbits into `4` classes of exactly `8` orbits each. Thus the fibre/OS boundary memory is a rank-`8` fibre over each of the `4` coarse spatial-link configurations (`4 x 8 = 32`), whereas the naive coarse spatial-link operator keeps only the `4` base configurations. The exact gauge-orbit counts and coarse-product classes are certified in `checks.py` §S3.

The fibre/OS transfer operator `K=T^2` is symmetric positive definite on this `32`-dimensional boundary memory, has exact minimal-polynomial degrees `(5,5,5,3)`, and satisfies `Tr(K^M)=Tr(T^{2M})` for every `M >= 0`; hence it gives the exact coarse traces of the pushed-forward action `A_1 = B_2 A` for all integer time extents `M`. This is the explicit operator realization required when the blocked action is not Markov of order one in coarse time; the naive `4`-dimensional spatial-link transfer matrix is quantitatively insufficient.

---

## 4. Exact fibre-summed pushed-forward coarse action `A_1` on the coarse `1^3` torus

At `L=2` on the fine `2x2x2` torus (`24` link bits, `24` plaquettes), the straight-path block map `Q_b` maps to the coarse `1^3` torus (`3` coarse link bits `V=(V_x,V_y,V_t)`). The linear map on `F_2` link bits has rank `3`; each coarse configuration therefore has a fibre of exactly `2^{24-3} = 2^{21}` fine configurations (`8 * 2^{21} = 2^{24}`). The pushforward action with conditional Haar probability is

\[
e^{-A_1(V)} = 2^{-21} \sum_{U\in Q_b^{-1}(V)} e^{-A(U)}.
\]

We computed the fibre sums exactly by a two-slab transfer over the four fine time slices (`z=0,1,2,3`), summing the `2^8` remaining temporal-link configurations per slab analytically and keeping all spatial configurations (`256` states) and the site-`0` temporal-link bits needed for `V_t`. The raw scaled sums `Z_{\rm raw}(V)` (scaled by `4^{24}`) are all equal:

\[
Z_{\rm raw}(V) = 10147843080127273125670167773312 \qquad \text{for all } 8\ V\in Z_2^3,
\]

and their sum satisfies the exact identity

\[
\sum_{V\in Z_2^3} \frac{Z_{\rm raw}(V)}{4^{24}}
= \frac{79280024063494321294298185729}{274877906944}
= 2^8\,\operatorname{Tr}(T^2).
\]

Hence the normalized coarse kernel weight is the same for all 8 configurations:

\[
e^{-A_1(V)} = H = \frac{Z_{\rm raw}(V)}{4^{24}\,2^{21}}
= \frac{\operatorname{Tr}(T^2)}{2^{16}}
= \frac{79280024063494321294298185729}{4611686018427387904},
\]

with the exact partition identities `8H = 2^{-13} Tr(T^2)` and `sum_V e^{-A_1(V)} = 8H`. Numerically `H = 17191114864.86872...`, `A_1(V) = -log H = -23.5676585...` (the constant reflects the unnormalized Haar convention; only differences matter).

**Exact symmetry forcing equality (for every `beta` on the `1^3` torus).** On the fine `2x2x2` torus, multiply the `x`-links by the flat Z2 connection `a_x` supported on all `x`-links at `x=1` (`4` links). Every plaquette has even intersection with `a_x` (plaquettes in the `x-y` and `x-z` planes contain either `0` or `2` such links; `y-z` plaquettes contain none), so `U -> U + a_x` preserves every plaquette parity and every Boltzmann weight and is a bijection of the fibre over `V`. Its holonomy along the coarse `x`-path (which traverses links at `x=0` and `x=1` once each) is `1`, while its holonomies along the coarse `y`- and `z`-paths are `0`; hence it maps the fibre over `(V_x,V_y,V_t)` bijectively to the fibre over `(V_x+1,V_y,V_t)`. Repeating in `y` and `z` proves `e^{-A_1(V)}` is independent of `V` exactly. This is certified directly in `checks.py` §S4 (`flat_ok` and holonomies `[1,0,0]`).

**Second rational coupling cross-check.** The same exact computation at `u=3` (`e^beta = 9`) gives all 8 `Z_raw(V)` equal and

\[
\sum_V \frac{Z_{\rm raw}(V)}{(u^2)^{24}} = 2^8\,\operatorname{Tr}(T_{u=3}^2),
\]

so neither the constant-weight property nor the partition identity is an artifact of `e^beta = 4`.

**Interpretation and scope.** On the coarse `1^3` torus the exact pushed-forward Z2 action is constant (a pure additive normalization; every coarse Wilson single-plaquette term is trivial there anyway), even though the underlying blocked action is not Markov of order one in coarse time. All nontrivial coarse structure appears in the transfer operator `K=T^2` and in longer coarse time cycles (`M >= 2`), where the exact blocked traces have recurrence order `11`, not `4`. No conclusion about nonconstant coarse couplings on larger tori or in 4D is inferred here; that remains a computation for larger coarse boxes.

---

## 5. All-`L`, twist, and `A_K` scope; relation to sibling work and overclaim audit

- **All-`L` block-spin identity.** The partition-function and twisted-sector partition-function identities `Z_{S^3 x M}(B_L A) = Z_{(LS)^3 x LM}(A)` and aligned-plane centre-twist intertwining for every integer `L >= 2` (even or odd) are inherited general theorems for positive gauge-invariant actions on any lattice dimension; the `L=2` instance is independently certified here at the operator/fibre-sum level in 2+1D Z2 (`Z_coarse(M)=Z_fine(2M)`, fibre sums, twist-consistent flux-block decomposition). No new general all-`L` proof is claimed in this computation note.
- **Naive spatial-link operator failure.** The literal nonzero-spectrum identity for the coarse spatial-link transfer operator is false in `d>=2`: exact dimensions `131072` vs `8` in 4D Z2 `L=2,S=1` (ratio `16384`) and `32` vs `4` in 2+1D Z2, re-certified in `checks.py` §S0/S5. `(RG-LIM)` coarse traces must be defined through the fibre/OS operator (as `K=T^2` here) or through twisted torus partition functions, not through an order-1 coarse spatial-link matrix.
- **Exact `A_K` composition.** `A_K = B_L^K A_{W,beta_{N_K}} = B_{L^K} A_{W,beta_{N_K}}`; the exact `A_1` computed in §4 is the first nontrivial kernel of this sequence on the coarse `1^3` torus. The composition law `B_M B_L = B_{LM}` is an exact identity on actions; the explicit `A_1` kernel and its `K`-block spectrum provide an exact finite-group instance. No claim is made that `A_K` are orbits of a fixed-coupling map (they are moving-coupling kernels).
- **Distinctness from sibling lanes and overclaim flags.** The proof/formalization lanes develop the general operator-algebraic fibre/OS theorem, a general dimension/memory ceiling, and an independent real-space minimal-recurrence computation at another rational coupling; this note is the computation/certification lane and supplies (i) an independent exact-Q electric-basis spectral/minimal-polynomial certificate at `e^beta=4`, (ii) the exact-Q Hankel-rank proof of order `11` (strengthening the inherited mod-p `62542` witness), and (iii) the exact fibre-summed pushed-forward coarse kernel `A_1` on the coarse `1^3` torus with flat-connection invariance and a second-coupling cross-check. All results above are **finite-group 2+1D Z2 testbed results**; none proves or refutes actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, or Clay. Finite spatial dimension (`4` or `32`) cannot supply actual-Wilson UV-tail/no-escape bounds, and no toy-to-Wilson promotion is made.
- **Inherited constants and errata re-checked.** `c=1/8192`, `delta=e^c-1` digits, `log 2 > c`; floor witness `L=3,s=7/10,m=2` (`T_6=4 != 3 T_2=3`); L-smooth witness `L=6,s=1/2,N_0=1` exact chain (denominator `2` is `6`-smooth, not a power of `6`). No erratum to the inherited 2+1D coarse-operator counterexample was found; its mod-p numbers reproduce exactly.

---

## 6. Reproducibility and check summary

From the working slot directory:

```sh
python3 checks.py > checks.log
```

Pure Python 3 standard library (`fractions`, `decimal`, `math`, `time`, `itertools`), deterministic, no file reads, no network. `checks.log` ends with `SUMMARY PASS=44 FAIL=0` and `ALL CHECKS PASSED` (runtime about `8 s` on one core). Sections:

- **S0** constants, rational point `e^beta=4`, GF(2) torus dimensions, floor witnesses;
- **S1** exact `32x32` transfer matrix `T`, symmetry, `2^{27}` integrality, four `8x8` flux blocks, exact SPD leading minors of `T` and `K`, direct `2x2x1` enumeration `Z = 2^4 Tr T`;
- **S2** exact characteristic/minimal polynomials over Q, degrees `(5,5,5,3)`, integer coefficients, exact lcm degree `11`, exact recurrence on `Tr(K^M)`, exact Hankel `det H11 != 0` and `det H12 = 0`, exact `5x5`/sector `2x2` blocked Hankel determinants over Q plus mod-p cross-checks (`62542; 851736,941573,941573,164135`);
- **S3** fibre/OS operator `K=T^2`, exact trace identity `Tr(K^M)=Tr(T^{2M})` through `M=10`, exact `32` gauge orbits with `8` per coarse spatial fibre;
- **S4** exact two-slab fibre sums for `A_1` on `1^3` (all `8` weights equal), exact partition-sum identities, exact flat-connection invariance, and the second coupling `e^beta=9` cross-check;
- **S5** scope locks and naive-operator dimension obstruction.

**Final status.** Exact finite-group 2+1D Z2 computation/certification for the `(FV-LIM)/(RG-LIM)` / exact coarse-action / all-`L` block-spin ledger item: fibre/OS transfer operator, exact minimal boundary memory, exact-Q Hankel rank, and exact coarse kernel `A_1` certified. Actual 4D SU(2) Wilson principal-box targets remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
