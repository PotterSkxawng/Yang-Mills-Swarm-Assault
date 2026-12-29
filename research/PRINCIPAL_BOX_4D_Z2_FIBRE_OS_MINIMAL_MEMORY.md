# Exact fibre/OS blocked operator, minimal boundary memory, and centre-sector Hankel rank for the 4D Z2 Wilson transfer matrix on spatial 2x1x1

## Integrator card

- **Exact claims / labels.**
  1. **`PROVED` / CERTIFIED EXACT (4D finite-group Z2 testbed).** On the 4D spatial torus `2x1x1` at the two rational couplings `w=e^{-2 beta} in {1/3, 1/2}` (i.e. `tanh beta = 1/2, 1/3`), the Z2 Wilson transfer operator reduces exactly to a 32-dimensional rational matrix `B=K_red diag(V_rep)` on the 32 gauge orbits of the 64 spatial-link configurations. `K_red` is exactly symmetric with a positive-definite exact rational `LDL^T` factorisation, `V_rep>0`, and `B` is entrywise strictly positive. Hence `B` is similar to a real symmetric positive-definite matrix: its 32 eigenvalues (counted with multiplicity) are real and strictly positive and `B` is diagonalisable; the Perron eigenvalue is simple.
  2. **`PROVED` (exact centre/twist symmetry decomposition).** Three commuting link-shift involutions `T_x, T_y, T_z` on the 32 gauge orbits (shifts of the x, y and z spatial links) commute exactly with `B`; the group `G = Z2^3` has 4 orbits of size 8 on the gauge orbits, and exact character projection decomposes `B` into eight 4x4 rational blocks `M_chi` (`chi in {+-1}^3`). At both couplings every block is diagonalisable (block trace reconstruction is exact), its exact minimal polynomial is squarefree and annihilates the block, and the sector minimal-polynomial degrees are
     `(3, 4, 4, 3, 3, 4, 4, 3)` for `chi = (+++),(++-),(+-+),(+--),(-++),(-+-),(--+),(---)`.
  3. **`PROVED` (exact global minimal polynomial and Hankel rank).** The exact least common multiple `L` of the eight sector minimal polynomials is squarefree of degree **18** and satisfies `L(B)=0`; independently, a Krylov dependence of a deterministic generic integer vector occurs at degree 18 and its polynomial annihilates the integer-scaled matrix `N=den*B` (`den=59049` at `w=1/3`, `den=256` at `w=1/2`). For the L=2 time-blocked fibre/OS operator `K=B^2`, the integer trace sequence `b_n=Tr((N^2)^n)=Tr((den^2 K)^n)` has exact Hankel rank **18**: `det H_18 != 0` (9781 bits at `w=1/3`; 5205 bits at `w=1/2`), `det H_19 = 0`, and `det H_9 != 0`, `det H_17 != 0`. Equivalently, the blocked trace sequence has minimal linear recurrence order 18 at both couplings. Since 32 eigenvalues are counted with multiplicity and exactly 18 are distinct, with one simple vacuum, there are **31 excited atoms counted with multiplicity and 17 distinct excited energy levels** (exact, not numerical).
  4. **`COUNTEREXAMPLE` / OBSTRUCTION (4D finite-group Z2 testbed).** The exact L=2 blocked traces cannot be reproduced by any transfer operator on the naive coarse spatial-link space of the `1x1x1` torus: that space has only `2^3=8` configurations (gauge group trivial), so any operator on it has trace sequence of linear recurrence order at most 8, whereas the blocked trace sequence has order 18 (`det H_9 != 0` already excludes order 8). Sector-resolved, the coarse 8-dimensional space is the regular representation of `G=Z2^3` (one state per character), so a `G`-equivariant coarse operator is scalar on each sector (sector order 1), whereas every exact sector block has order 3 or 4. This is the 4D finite-group L=2 analogue of the 2+1D exact obstruction (order 11 with sector orders (5,5,5,3) versus naive coarse dimension 4).
  5. **`PROVED` (exact volume-growth separator in 4D Z2).** On the `1x1x1` torus at `w=1/3` the transfer matrix equals `2[[1,w],[w,1]]^{tensor 3}` with exact spectrum `{2(1+w)^3 r^k, multiplicity C(3,k)}`, `r=1/2`: 4 distinct eigenvalues, blocked trace order 4 (<= naive coarse dimension 8), all 8 character-sector orders equal to 1, and exact single-time threshold `T_cert=15`. Enlarging the spatial torus from `1x1x1` to `2x1x1` at the same coupling keeps the naive coarse dimension at 8 but raises the blocked trace order from 4 to 18 and the sector orders from `(1,...,1)` to `(3,4,4,3,3,4,4,3)`.
  6. **`PROVED` (independent re-certification of inherited thresholds/constants).** At `w=1/3` (`den=59049`), exact Perron bounds `lam_0(N) in [563861.916153..., 563861.916153...]` (relative width `6.15e-15`) and exact integer trace powers certify `T_cert=37` (`T=36` fails, `T=37` passes `Tr(N^T) <= lo^T e^c`). At `w=1/2` (`den=256`), exact Perron bounds `lam_0(N)=4955.81762244...` certify `T_cert=15`. The `1x1x1` reference reproduces `T_cert=15`. Constants `c=1/8192=2^-13` and the exact rational `e^c` bracket (width `2.146e-61`) are recomputed.
  7. **`OPEN` (scope lock).** Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain **OPEN**. No finite-group, 4D Z2, or toy result below is promoted to an actual 4D SU(2) Wilson theorem or counterexample.
- **Scope.** Exact finite-group 4D Z2 lattice-gauge transfer matrices on spatial `2x1x1` and reference `1x1x1` tori at rational couplings `w=1/3, 1/2`; exact rational certificates and exact polynomial/Hankel/recurrence arithmetic. The blocked object is the exact L=2 fibre/OS time-slice operator `K=B^2` (anisotropic L=2 straight-path block step along the doubled spatial x-direction and Euclidean time, identity along the unit y,z directions); no explicit 4D coarse action kernel on a full `2^4 -> 1^4` torus is computed, and no all-L 4D theorem is claimed beyond the inherited general partition-function/twist identities. Not a 4D SU(2) Wilson theorem, not a continuum construction, not a Clay claim.
- **Constants (exact unless marked numerical display).** `c=1/8192=2^-13=1.220703125e-4`; exact rational `e^c` lower/upper bracket width `2.146e-61`; `w=1/3` (`tanh beta=1/2`): scaling `den=59049`, gauge dimension `32 = 2^5`, fibre/OS memory `32 = 8 x 4`, blocked trace order / Hankel rank `18`, sector orders `(3,4,4,3,3,4,4,3)`, `det H_18` has `9781` bits, `lam_0(N)=563861.916153...` (`lam_0(B)=9.5490510619...`), `T_cert=37`; `w=1/2` (`tanh beta=1/3`): `den=256`, same `32`, `18`, `(3,4,4,3,3,4,4,3)`, `det H_18` has `5205` bits, `lam_0(N)=4955.81762244...` (`lam_0(B)=19.3586625877...`), `T_cert=15`; `1x1x1` at `w=1/3`: dimension `8`, 8 positive eigenvalues (`1` vacuum + `7` excited atoms with multiplicity), 4 distinct, blocked trace order `4`, sector orders `(1,...,1)`, `T_cert=15`; naive coarse `1x1x1` spatial-link dimension `8`; 4D Z2 `2x1x1` has `64` configurations and `32` gauge orbits of size 2.
- **Files.** `REPORT.md` (this note); `attachments/4d_z2_fibre_os_checks/checks.py`; `attachments/4d_z2_fibre_os_checks/checks.log` (pure Python 3 standard library, deterministic, no file reads, no third-party packages; **94 PASS / 0 FAIL**, runtime about 16 s on one core).
- **One-line public summary.** Exact rational certificates on the 4D Z2 Wilson transfer matrix on spatial 2x1x1 give 8 four-dimensional centre-sector blocks with minimal-polynomial degrees (3,4,4,3,3,4,4,3), global minimal-polynomial/Hankel rank 18, 31 excited atoms (17 distinct), and the exact obstruction 18 > 8 against any naive coarse 1x1x1 spatial-link transfer operator.
- **Opening exploited -> result -> ledger status change.** The exact 2+1D Z2 fibre/OS computation (32-dimensional fine boundary memory, minimal recurrence order 11 vs naive coarse dimension 4, constant coarse kernel A_1 on 1^3) explicitly left 4D open; the exact 32-dimensional 4D Z2 `2x1x1` reduction supplied the 4D operator, the fibre/OS reading fixes the correct coarse object, and the Hankel-Prony criterion supplies the exact finite-atom test -> we construct the first exact 4D finite-group Z2 fibre/OS blocked operator certificate with centre-sector decomposition, exact minimal boundary memory 18, exact finite atom data, and exact obstruction to every 8-dimensional naive coarse spatial-link operator -> moves the coarse-action/RG-limit ledger item on its computational/certification side from 2+1D finite-group to genuine 4D finite-group exact data, and supports the no-escape/Hankel ledger item with an exact finite-rank 4D instance; actual 4D SU(2) Wilson targets remain `OPEN`.
- **Opening / prior work credit.** Method and statements are self-contained; the 4D Z2 `2x1x1` transfer construction, its 31 atoms and `T_cert=37/15` are re-derived independently and cross-checked; the 2+1D fibre/OS and coarse-kernel computations, the 4D Z2 `1x1x1` exact tensor transfer, and the Hankel-Prony atom criterion are prior work of this campaign, credited by topic (finite-group 4D Z2 transfer report; 2+1D Z2 fibre/OS coarse-action report; Hankel-Prony no-escape report; fibre/OS blocked-operator theorem).

---

## 1. Exact 4D Z2 Wilson transfer operator on spatial `2x1x1`

Let `Lambda = Z_2 x Z_1 x Z_1` (2 sites along x, 1 along y,z), with `E = 2 * 3 = 6` spatial Z2 link bits `U_i(x)` (`i=0,1,2`). Put `w = e^{-2 beta} > 0`. In temporal gauge the 4D Z2 Wilson transfer operator on spatial-link configurations is similar to `K V`:

- `K[a,b] = sum_{t in {0,1}^{|Lambda|}} w^{N_neg(a,b,t)}`, where `N_neg` counts temporal plaquettes `t(x) + b_i(x) + t(x+e_i) + a_i(x) mod 2`;
- `V[U] = w^{N_sp(U)}`, where `N_sp` counts spatial plaquettes `U_i(x)+U_j(x+e_i)+U_i(x+e_j)+U_j(x) mod 2`.

At `L=(2,1,1)`: `64` spatial configurations, gauge group `2^{|Lambda|}=4` with a size-2 global kernel, hence `32` gauge orbits of size 2. In the orbit-sum basis the restricted operator is `B[alpha,beta] = V_rep(beta) K_red[alpha,beta]`, `K_red[alpha,beta] = sum_{b in orbit(beta)} K[rep(alpha),b]`.

Exact certificates (`checks.py`):

- `K_red` is exactly symmetric and exact rational `LDL^T` has 32 strictly positive pivots (minimum `1.77577...` at `w=1/3`; `0.569531...` at `w=1/2`), so `K_red > 0`; `V_rep>0`; the symmetric representative `S = diag(sqrt(V_rep)) K_red diag(sqrt(V_rep))` is positive definite and `B` is similar to `S`.
- `B` has strictly positive rational entries (Perron-Frobenius: simple top eigenvalue).
- `w=1/3`: `59049 B` is a positive integer matrix; `w=1/2`: `256 B` is a positive integer matrix.
- The three gauge-invariant loop holonomies `(U_x(0)+U_x(1), U_y(0), U_z(0))` partition the 32 orbits into 8 classes of exactly 4 orbits each: the fibre/OS boundary memory is a rank-4 fibre over each of the 8 coarse spatial-link configurations of the coarse `1x1x1` torus (`8 x 4 = 32`), while the naive coarse spatial-link space keeps only the 8 base configurations.

The exact L=2 blocked fibre/OS operator is `K = B^2` on this 32-dimensional boundary space. It carries the exact blocked partition traces `Tr(K^M) = Tr(B^{2M})` for all integer `M >= 0` (the time-blocked identity `Z_fine(2M)=Tr(B^{2M})` up to the fixed normalisation convention). The blocked trace sequence is therefore the power-trace sequence of `K`; its exact linear complexity (minimal recurrence order, equivalently Hankel rank) is computed below.

## 2. Exact centre/twist symmetry decomposition into eight 4x4 blocks

On the 32 gauge orbits define three link-shift permutations:

- `T_x`: flip the x-link at `x=0` (equivalently, on gauge orbits, flip both x-links; the all-x-link shift equals the identity permutation on orbits);
- `T_y`: flip both y-links;
- `T_z`: flip both z-links.

Exact checks at both couplings: each `T` is an involution, the three commute pairwise, and `B[T i, T j] = B[i,j]` for all `i,j` (all three shifts preserve every spatial and temporal plaquette parity, hence commute with `B`). `G=Z2^3` acts with 4 orbits of size 8 on the 32 gauge orbits.

For each character `chi = (s_x,s_y,s_z) in {+1,-1}^3`, form the signed orbit sums `psi_{chi,O}` over the 4 group orbits `O` (each has norm squared 8). Exact reconstruction verifies `B psi_{chi,O} = sum_{O'} M_chi[O',O] psi_{chi,O'}` with rational 4x4 matrices `M_chi`; hence `B` is exactly similar to the direct sum of the eight blocks `M_chi`.

For every block, the exact characteristic polynomial (Faddeev-LeVerrier over Q), its squarefree part `q_chi` (minimal polynomial, since each block inherits diagonalisability), and `q_chi(M_chi)=0` are certified; `gcd(q_chi,q_chi')=1` certifies squarefreeness. The exact degrees at both couplings are:

| character `chi` | `(+++)` | `(++-)` | `(+-+)` | `(+--)` | `(-++)` | `(-+-)` | `(--+)` | `(---)` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| sector minpoly degree `w=1/3` | 3 | 4 | 4 | 3 | 3 | 4 | 4 | 3 |
| sector minpoly degree `w=1/2` | 3 | 4 | 4 | 3 | 3 | 4 | 4 | 3 |
| blocked sector Hankel rank | 3 | 4 | 4 | 3 | 3 | 4 | 4 | 3 |

Primitive integer-scaled minimal-polynomial coefficients for all eight sectors at both couplings are printed in `checks.log`. As a concrete example at `w=1/3`, the `chi=(1,-1,-1)` block is exactly diagonal with entries `4096/729, 4096/6561, 4096/6561, 4096/59049` (3 distinct eigenvalues), and the `chi=(-1,-1,-1)` block is exactly diagonal with entries `1024/729, 1024/6561, 1024/6561, 1024/59049` (3 distinct). The degree-4 sectors have four distinct exact eigenvalues each.

The exact least common multiple `L = lcm_chi q_chi` (monic over Q) has degree **18** at both couplings; `gcd(L,L')=1` (squarefree) and the scaled integer polynomial `p_N(y)=den^{18} L(y/den)` satisfies `p_N(N)=0` exactly (matrix polynomial identity, verified by exact integer matrix multiplication). Independently, for the deterministic generic integer vector `v_i = ((i^2+3i+7) mod 101)+1`, the first rational dependence among `v, Nv, N^2 v, ...` occurs at `k=18`, and the resulting degree-18 monic polynomial annihilates `N` (verified on every basis vector). Because `B` is similar to a real symmetric positive-definite matrix, its minimal polynomial equals `L`; its simple roots are exactly the 18 distinct real positive eigenvalues.

## 3. Exact Hankel rank, recurrence order, and atom counts

Let `den=59049` (`w=1/3`) or `den=256` (`w=1/2`), `N=den*B`, and `C=N^2`. Define the exact integer blocked trace sequence `b_n = Tr(C^n) = den^{2n} Tr(K^n)` (`n >= 0`). Scaling the sequence termwise by `den^{2n} != 0` preserves Hankel rank and recurrence order. Exact Bareiss determinants of the Hankel matrices `H_r = (b_{i+j})_{0<=i,j<r}` give:

| coupling | `det H_9` | `det H_17` | `det H_18` | `det H_19` | exact Hankel rank |
|---|---|---|---|---|---|
| `w=1/3` | nonzero | nonzero | nonzero (9781 bits) | `0` | **18** |
| `w=1/2` | nonzero | nonzero | nonzero (5205 bits) | `0` | **18** |

By the Hankel/linear-recurrence criterion (`H_r` nonzero iff the minimal recurrence order is at least `r`; `H_{d+1}=0` iff order at most `d`), the blocked trace sequence has exact minimal linear recurrence order 18. The same exact Hankel computation on each integer-scaled 4x4 sector block `M_chi^2` gives sector ranks `(3,4,4,3,3,4,4,3)` at both couplings, consistent with the sector minimal-polynomial degrees and with the degree-18 lcm.

Atom count interpretation (exact, using diagonalisability and simplicity of the Perron root):

- 32 eigenvalues counted with algebraic multiplicity (dimension 32), all real strictly positive;
- exactly 18 distinct eigenvalues (`L` squarefree of degree 18);
- the Perron-Frobenius vacuum eigenvalue is simple (one eigenvalue), so 32 - 18 = 14 is the total multiplicity excess;
- **excited atoms counted with multiplicity: `32 - 1 = 31`** (one vacuum + 31 excited); **distinct excited energy levels: `18 - 1 = 17`**.

This is the finite-rank (finite-atom) branch of the Hankel-Prony atom criterion on a genuine 4D finite-group blocked trace sequence: the exact vanishing at `r=19` of the Hankel determinant certifies the finite atom count, while `det H_18 != 0` shows no smaller Hankel rank can carry the same blocked traces.

## 4. Naive coarse spatial-link obstruction and the 4D volume-growth separator

The coarse spatial torus `1x1x1` has 3 links, trivial gauge group (one site), hence 8 spatial-link configurations. Any linear operator on an 8-dimensional space has a trace-power sequence satisfying a linear recurrence of order at most 8 (Cayley-Hamilton), so its Hankel matrix `H_9` vanishes identically. Our exact blocked trace sequence has `det H_9 != 0` (and order 18 > 8), so **no operator on the naive coarse spatial-link space can reproduce the exact L=2 blocked traces**.

The sector version is sharper. The coarse 8-dimensional space is the regular representation of `G=Z2^3` (each of the 8 links configurations is its own group orbit; shifting links acts simply transitively), so its character decomposition has dimension 1 in every sector: a `G`-equivariant coarse spatial-link operator is scalar on each character sector and has sector trace order at most 1. The exact blocked sector orders are `(3,4,4,3,3,4,4,3)`, all greater than 1; no scalar-per-sector operator matches them.

Reference `1x1x1` torus at `w=1/3`: `B_{1^3}` is exactly `2[[1,w],[w,1]]^{tensor 3}`; exact characteristic polynomial equals the product over `{2(1+w)^3 r^k, mult C(3,k)}` with `r=(1-w)/(1+w)=1/2`; 8 positive eigenvalues, 4 distinct; blocked trace exact Hankel rank 4 (`det H_4 != 0`, `det H_5 = 0`); the link-shift `G=Z2^3` acts transitively (one orbit of size 8), so all eight character blocks are 1-dimensional (sector order 1); exact threshold `T_cert=15`.

| 4D Z2 torus (at `w=1/3` unless noted) | spatial configs | gauge-invariant dim | fibre/OS memory | blocked trace order | sector orders | `T_cert` |
|---|---:|---:|---:|---:|---|---:|
| `1x1x1` | 8 | 8 | 8 (naive = fibre) | 4 | `(1,1,1,1,1,1,1,1)` | 15 |
| `2x1x1`, `w=1/3` | 64 | 32 | 8 x 4 | **18** | `(3,4,4,3,3,4,4,3)` | 37 |
| `2x1x1`, `w=1/2` | 64 | 32 | 8 x 4 | **18** | `(3,4,4,3,3,4,4,3)` | 15 |

At fixed coupling `w=1/3`, enlarging the spatial torus from `1x1x1` to `2x1x1` leaves the naive coarse spatial-link dimension at 8 while the exact blocked linear-complexity order jumps from 4 to 18 and every sector order jumps from 1 to 3 or 4. This is an exact finite-group 4D volume-growth separator for the fibre/OS reading of the blocked traces.

## 5. Independent re-certification of inherited constants and thresholds

All certificates are exact integer/rational arithmetic:

- `c = 1/8192 = 2^{-13}`; exact rational Taylor bracket `e^c_lo < e^c < e^c_hi` of width `2.146e-61`.
- `w=1/3`: `N=59049 B`; exact Perron bounds (13 power iterations, relative width `6.15e-15`) `lam_0(N) in [563861.916153..., 563861.916153...]`; `Tr(N^36) > hi^36 e^c_hi` (T=36 fails) and `Tr(N^37) <= lo^37 e^c_lo` (T=37 passes), certifying `T_cert=37`.
- `w=1/2`: `N=256 B`; exact Perron bounds `lam_0(N)=4955.81762244...` (relative width `1.715e-15`); `Tr(N^14) > hi^14 e^c_hi` and `Tr(N^15) <= lo^15 e^c_lo`, certifying `T_cert=15`.
- `1x1x1`, `w=1/3`: `Tr(N^14) > hi^14 e^c_hi`, `Tr(N^15) <= lo^15 e^c_lo`, certifying `T_cert=15`.

Negative controls (all pass): perturbing `B[0][0]` by `+1/1000` is detected by failure of exact `G`-commutation; `det H_9 != 0` rules out any order-8 linear recurrence for the blocked traces; sector `(1,1,-1)` has exact minpoly degree 4, ruling out a scalar coarse sector operator; `T=36` does not pass the `w=1/3` certificate.

## 6. Reproducibility

From the working directory:

```sh
python3 checks.py > checks.log
```

Pure Python 3 standard library (`sys`, `math`, `fractions`, `itertools`), deterministic, no file reads, no network, no imports from any seed code. `checks.log` ends with `SUMMARY PASS=94 FAIL=0` and `ALL CHECKS PASSED` (exit code 0). Sections: constants; exact `2x1x1` operator and positivity at `w=1/3` and `w=1/2`; `G=Z2^3` symmetry decomposition and exact sector minimal polynomials/Hankel ranks; global lcm minimal polynomial, independent Krylov cross-check, exact Hankel determinants `H_9,H_17,H_18,H_19`; Perron/trace-power thresholds; `1x1x1` reference; naive coarse obstruction table; corruption/negative controls; explicit scope lock.

## 7. What this settles and what remains open

- **Settled (exact, finite-group 4D Z2 scope):** the exact L=2 fibre/OS operator `K=B^2` on the 32-dimensional boundary memory over the 8 coarse `1x1x1` spatial-link configurations; the exact 8-sector decomposition with block minimal-polynomial degrees `(3,4,4,3,3,4,4,3)`; exact global minimal polynomial and blocked trace Hankel rank 18; exact atom count (31 excited with multiplicity, 17 distinct excited levels); exact obstruction `18 > 8` (and all sector orders `> 1`) to any naive 8-dimensional coarse spatial-link transfer operator; exact `1x1x1` versus `2x1x1` volume-growth separator in 4D; independent exact re-certification of the thresholds `T_cert=37` (`w=1/3`) and `15` (`w=1/2`, and reference `1x1x1`).
- **Not claimed / OPEN:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay. No continuum, nonabelian, or all-L 4D theorem is proved here; the general all-L partition-function/twist identities are inherited, and the explicit L=2 operator certificate above is a finite-group 4D Z2 testbed computation. The finite-group finite-dimensionality means `(P)` fails and `(CTL)` is trivial in the strict continuum-limit sense for fixed finite tori; the exact data above are separator and structural evidence, not an actual-Wilson limit theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
