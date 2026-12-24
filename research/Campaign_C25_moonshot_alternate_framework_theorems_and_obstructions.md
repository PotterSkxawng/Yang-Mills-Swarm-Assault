# Campaign C25 Moonshot: Four Exact Alternate-Framework Theorems and Obstructions

**Scope labels (once):** Campaign C25 attacks the Clay problem from independent frameworks. This report contains exact model-class theorems, explicit counterexamples, and a certified pure-stdlib computation. **Actual 4D SU(2) Wilson lattice gauge theory / Clay remains OPEN; no result below is an actual 4D Wilson existence or mass-gap proof.** The four main labels are: C25-01 `PROVED` (general trace theorem) and `COUNTEREXAMPLE` (explicit positive 4x4 pair); C25-02 `PROVED` (2D SU(2) exact-RG theorem, 4D analog `OPEN`); C25-03 `COUNTEREXAMPLE` (single-plaquette loop-moment measure); C25-04 `PROVED` plus certified rational intervals (single-plaquette heat-bath dynamics).

All claims are independently rechecked in `certify.py`: **141 PASS / 0 FAIL** (`certify.log`), deterministic, pure Python 3 standard library, no network or file reads.

---

## 1. Headline results

| ID | Result | Label | Evidence |
|---|---|---|---|
| C25-01 | **Transfer-matrix bootstrap non-identifiability.** For every K>=1 there are two reflection-positive (Hermitian PSD, rational) transfer matrices T_A,T_B of dimension 2^(K+1) with Tr(T_A^n)=Tr(T_B^n) for n=1,...,K, different at n=K+1 by the exact amount (-1)^(K+1)(K+1)! 2^((K+1)K/2) / D_(K+1)^(K+1), and different mass gaps -log(lambda_2/lambda_1). For K=2 there is an explicit pair of **strictly positive rational symmetric 4x4** transfer matrices with spectra {0,3,5,6} and {1,2,4,7}: Tr=14, Tr^2=70 both, Tr^3=368 vs 416, gaps log(6/5) vs log(7/4). | `PROVED` / `COUNTEREXAMPLE` | certify.py section A; Prouhet generating identity; exact rational orthogonal conjugation |
| C25-02 | **Exact real-space RG does not close on Wilson form (2D SU(2)).** For x near 0, integrating the shared link of two adjacent 2D SU(2) Wilson plaquettes produces the single-loop weight W_x(V)=sum_j b_j(x) chi_j(V), b_j=c_j(x)^2/(2j+1), with c_j(x)=(2j+1) I_(2j+1)(2x)/x. It is **not** of Wilson form A exp(y chi_(1/2)(V)) for any real y: matching the j=1/2 coefficient forces a unique formal y(x)=x^2/2 - x^4/6 + 11x^6/144 - 7x^8/180 + ..., and the j=1 coefficient then disagrees first at order x^4 with exact coefficient **-1/24**. | `PROVED` (2D model-class; 4D analog `OPEN`) | certify.py section B; character expansion and Schur orthogonality; exact series through degree 20 |
| C25-03 | **Finite loop-moment data do not determine the next Wilson loop.** In the single-plaquette SU(2) model at x=0 (Haar), the positive atomic class measure nu=(1/10)(delta_{sqrt3}+delta_{-sqrt3})+(2/5)(delta_{1/sqrt2}+delta_{-1/sqrt2}) has Wilson-loop expectations W_n=integral chi_(1/2)(U^n) equal to Haar for n=1,...,5 (values 0,-1,0,0,0) and differs at n=6 by exactly **+1/2** (0 vs 1/2). | `COUNTEREXAMPLE` (single plaquette) | certify.py section C; exact moments m_{2k}=Catalan(k) vs (1/5)3^k+(4/5)(1/2)^k |
| C25-04 | **Exact heat-bath spectral gap on one SU(2) plaquette.** For the central heat-bath random walk U -> UV with V drawn from the single-plaquette Gibbs measure dmu_x ∝ exp(x chi_(1/2)(V)) dV, Peter-Weyl diagonalizes the walk with eigenvalues I_(2j+1)(2x)/I_1(2x); the spectral gap is exactly 1-I_2(2x)/I_1(2x). Certified rational brackets: x=1 gap in [0.566872573278,0.566872573278] (width <2e-70) and x=1/2 gap in [0.759806276130,0.759806276130]. Small x: gap = 1 - x/2 + x^3/12 + O(x^5). | `PROVED` + certified computation (single plaquette) | certify.py section D; positive Bessel series interval bounds |

---

## 2. Proofs and exact constructions

### 2.1 C25-01: trace-only transfer-matrix bootstrap is not identifiable

A finite-dimensional reflection-positive transfer matrix is a Hermitian positive-semidefinite operator T on a Hilbert space; the periodic time-n partition function is Z_n=Tr(T^n), and if T has eigenvalues lambda_1 >= lambda_2 >= ... >= 0 with simple top eigenvalue, the mass gap is m(T)=-log(lambda_2/lambda_1) (infinite if lambda_2=0). Any symmetric nonnegative matrix T is also the nearest-neighbor Boltzmann transfer matrix of a 1D classical chain with state space {1,...,d} and weight T_{ij}; the diagonal examples below are the degenerate nearest-neighbor interaction T_{ij}=lambda_i delta_{ij}.

Let m=K+1 >= 1 and partition {0,1,...,2^m-1} by parity of binary digit sum:
A_m = {a: popcount(a) even}, B_m = {a: popcount(a) odd}.
Define the generating difference
F_m(t) = sum_{a in A_m} e^{a t} - sum_{b in B_m} e^{b t} = product_{j=0}^{m-1} (1 - e^{2^j t}).
Each element is a subset sum of {1,2,...,2^(m-1)}; the sign of the subset is its cardinality parity, proving the product identity. Near t=0 each factor is -2^j t + O(t^2), hence F_m(t)=(-1)^m 2^{m(m-1)/2} t^m + O(t^(m+1)). Comparing coefficients:
- sum_{a in A_m} a^r = sum_{b in B_m} b^r for 0 <= r < m;
- sum_{a in A_m} a^m - sum_{b in B_m} b^m = (-1)^m m! 2^{m(m-1)/2} != 0.

**Theorem C25-01.** Let T_A=diag(a: a in A_m), T_B=diag(b: b in B_m). Then T_A,T_B are rational PSD (reflection-positive), dimension 2^m, with Tr(T_A^n)=Tr(T_B^n) for 1 <= n <= K and
Tr(T_A^m)-Tr(T_B^m)=(-1)^m m! 2^{m(m-1)/2}.
Writing D_m=sum A_m=sum B_m=2^{m-2}(2^m-1) for m>=2, the normalized partition functions Z_n=Tr(T^n)/D_m^n agree for n=1,...,K and differ at n=K+1 by (-1)^m m! 2^{m(m-1)/2}/D_m^m. Their gap ratios differ: for m=2, gaps are infinity (spectrum {0,3}) vs log 2 (spectrum {1,2}); for m=3, gaps are log(6/5) vs log(7/4); for m=4, gaps are log(5/4) vs log(14/13).

**Explicit strictly positive K=2 pair.** Let D_A=diag(0,3,5,6), D_B=diag(1,2,4,7). Conjugating by rational orthogonal matrices built from the random products recorded in `certify.py` (four rational Givens rotations from the pairs (3/5,4/5), (5/13,12/13), (8/17,15/17) with seeds 7521 and 930) yields T_A=H_A D_A H_A^T and T_B=H_B D_B H_B^T with rational entries. Exact Fraction arithmetic verifies H^T H=I, symmetry, all 16 entries strictly positive (minima 0.064703616820 and 0.281003062759), Tr=14, Tr^2=70 for both, and Tr^3=368 vs 416. Hence their eigenvalues are exactly {0,3,5,6} and {1,2,4,7}; both are irreducible entrywise-positive (Perron-Frobenius), reflection-positive, and have mass gaps log(6/5)=0.182322 and log(7/4)=0.559616.

**Consequence.** Exact knowledge of all vacuum traces Z_1,...,Z_K does not determine the transfer-matrix mass gap: two strictly positive reflection-positive nearest-neighbor chains with the same data have gaps differing by a factor >3 at K=2. Any bootstrap using only traces needs additional assumptions (dimension bound, locality structure, off-diagonal loop correlators, or independent positivity constraints).

### 2.2 C25-02: exact 2D SU(2) RG leaves the Wilson family

Use normalized Haar measure on G=SU(2), characters chi_j with j in (1/2)Z_{>=0}, dimension d_j=2j+1, chi_(1/2)(U)=tr_f(U), and Wilson single-plaquette weight exp(x chi_(1/2)(U)). The character expansion is
exp(x chi_(1/2)(U)) = sum_j c_j(x) chi_j(U),  c_j(x) = (2j+1) I_(2j+1)(2x) / x,
where c_j(0)=delta_{j0} and the formula follows from the class-angle integral c_j=(2/pi) integral_0^pi sin(theta) sin((2j+1)theta) exp(2x cos theta) dtheta.

**Fusion lemma.** For two plaquettes sharing a link g, with outer holonomies a,b (holonomies U_1=g a and U_2=g^{-1} b),
integral_G dg exp(x chi_(1/2)(g a)) exp(x chi_(1/2)(g^{-1} b)) = sum_j [c_j(x)^2/d_j] chi_j(a b).
Proof: expand both exponentials, use integral_G dg chi_{j1}(g a) chi_{j2}(g^{-1} b) = delta_{j1 j2} chi_{j1}(a b)/d_{j1} (Schur orthogonality), and sum.

Define b_j(x)=c_j(x)^2/d_j. The induced effective weight on the outer loop holonomy V=ab is W_x(V)=sum_j b_j(x) chi_j(V). If W_x were a Wilson single-plaquette weight A exp(y chi_(1/2)(V)), comparing character coefficients gives b_j/b_0 = c_j(y)/c_0(y) for every j. For j=1/2 this determines y uniquely as a formal series because q(y):=c_(1/2)(y)/c_0(y)=2 I_2(2y)/I_1(2y)=y - y^3/6 + O(y^5) has q'(0)=1. Exact rational series through degree 20 give:
- b_(1/2)/b_0 = x^2/2 - x^4/6 + x^6/18 - 13x^8/720 + ...;
- y(x) = x^2/2 - x^4/6 + 11x^6/144 - 7x^8/180 + 241x^10/11520 - 2809x^12/241920 + O(x^14);
- b_1/b_0 - c_1(y)/c_0(y) = **-x^4/24** + x^6/24 - 161x^8/5760 + 23x^10/1440 - ...;
- b_(3/2)/b_0 - c_(3/2)(y)/c_0(y) = **-x^6/72** + x^8/60 - 71x^10/5400 + ... .

**Theorem C25-02.** There is epsilon>0 such that for every 0<|x|<epsilon, W_x(V) is not of Wilson form A exp(y chi_(1/2)(V)) for any real y and A. Moreover no analytic coupling flow y(x) can represent the exact decimation. Proof: if equality held for all small x>0, y(x)=q^{-1}(b_(1/2)/b_0) would be analytic near 0 (q'(0)=1, b_(1/2)/b_0=O(x^2)), but substituting into the j=1 ratio contradicts the nonzero x^4 coefficient -1/24.

As consistency checks, certify.py verifies the Peter-Weyl identity sum_j c_j(x)^2=c_0(2x) through degree 20 and the exact series c_0=1+x^2/2+x^4/12+x^6/144+..., c_(1/2)=x+x^3/3+x^5/24+..., c_1=x^2/2+x^4/8+x^6/80+....

**Consequence and 4D bridge.** In 2D the exact RG step already generates a long-loop (6-link rectangle) interaction outside the single-coupling Wilson family; in 4D a link lies in 2(d-1)=6 plaquettes, so local link integration produces multi-plaquette/multi-loop couplings, not a Wilson-only flow. The 4D assertion is not proved here (`OPEN`); the theorem is an exact 2D no-go for finite-dimensional Wilson closure of exact RG.

### 2.3 C25-03: finite loop expectations admit spurious positive measures

On SU(2) with Haar measure, t=chi_(1/2)(U)=2 cos(theta) has Wigner semicircle law density sqrt(4-t^2)/(2pi) on [-2,2], with even moments m_(2k)=E[t^(2k)]=Catalan(k): m_0=1, m_2=1, m_4=2, m_6=5, m_8=14, m_10=42. For a loop winding n times around the single plaquette, W_n=integral chi_(1/2)(U^n) dmu = E[P_n(t)] with P_n(t)=2T_n(t/2): P_1=t, P_2=t^2-2, P_3=t^3-3t, P_4=t^4-4t^2+2, P_5=t^5-5t^3+5t, P_6=t^6-6t^4+9t^2-2.

At x=0 (Haar), W_1=0, W_2=-1, W_3=W_4=W_5=W_6=0. Define the positive probability measure nu on t in [-2,2] (hence a positive class measure on SU(2) via theta=arccos(t/2)):
nu = (1/10)(delta_{sqrt3}+delta_{-sqrt3}) + (2/5)(delta_{1/sqrt2}+delta_{-1/sqrt2}).
Its moments are m_(2k)= (1/5) 3^k + (4/5) (1/2)^k: 1, 1, 2 for k=0,1,2 (matching Haar) and 11/2, 65/4, 389/8 for k=3,4,5 (not matching). All odd moments vanish. Therefore every Wilson-loop expectation W_1,...,W_5 coincides with Haar, while W_6(nu)-W_6(Haar)=11/2-5=1/2.

**Consequence.** Truncated loop/moment equations retaining winding <=5 admit a positive spurious solution with different physics at winding 6. Determining the next loop requires extra structure (full Schwinger-Dyson/IBP identities, analyticity, infinite hierarchy, or a lattice gauge-invariant consistency condition).

### 2.4 C25-04: exact spectral gap of the single-plaquette heat-bath walk

Let dmu_x(V)=Z(x)^{-1} exp(x chi_(1/2)(V)) dV, Z(x)=c_0(x)=I_1(2x)/x. The central heat-bath random walk P on L^2(SU(2),mu_x) is P f(U)=integral f(U V) dmu_x(V). Because mu_x is central and inversion-invariant, P is self-adjoint and Markov. On the matrix coefficients D^j_{mn}(U) of the spin-j representation, P acts by the scalar
lambda_j = (1/d_j) integral chi_j(V) dmu_x(V) = c_j(x)/(d_j c_0(x)) = I_(2j+1)(2x)/I_1(2x),
with multiplicity d_j^2. The trivial representation has lambda_0=1. Since I_n(2x)/I_1(2x) is maximized among n>=2 at n=2 (Bessel ratio monotonicity; checked rigorously at x=1 and x=1/2 in certify.py via interval bounds plus the parity recurrence I_{n+1}<I_{n-1}), the exact spectral gap is
gap(x) = 1 - I_2(2x)/I_1(2x) = 1 - x/2 + x^3/12 - x^5/48 + O(x^7).
Positive-term rational Bessel bounds give certified brackets: gap(1) in [0.566872573278,0.566872573278] with interval width 1.348e-70, and gap(1/2) in [0.759806276130,0.759806276130].

**Consequence.** Exact single-plaquette dynamics is solvable, but this is a global central heat-bath walk, not the local single-link heat bath of a 4D lattice; no volume-uniform gap is implied.

---

## 3. Certified computation

`certify.py` is deterministic pure Python 3 stdlib with exact `fractions.Fraction` arithmetic and no file/network access. It verifies:
- **A:** Thue-Morse power-sum equalities for m=1..8, the exact first-difference formula, trace equalities and gap ratios; exact orthogonality, symmetry, positivity, traces and eigenvalues of the two rational 4x4 positive matrices (with H^T H=I check).
- **B:** exact power series c_j through degree 20, fusion sum identity to degree 20, formal inverse y(x), mismatch coefficients -1/24 at x^4 (j=1) and -1/72 at x^6 (j=3/2).
- **C:** exact Catalan/Haar and atomic-measure moments, Chebyshev loop polynomials, W_n match for n=1..5 and difference 1/2 at n=6.
- **D:** exact rational interval bounds for I_1,I_2,I_3 at z=2 and z=1, gap brackets and widths, I_2>I_3 checks.

Output: **SUMMARY PASS=141 FAIL=0** (`certify.log`).

---

## 4. Adversarial red-team audit

- **X1 (bootstrap scope):** The general C25-01 theorem uses diagonal PSD transfer matrices; these are legitimate reflection-positive nearest-neighbor 1D chain transfer matrices, but the strictly positive realization is given only for K=2 (4x4). No claim is made that *local 3D/4D transfer matrices* or additional locality/reflection-positivity beyond PSD can be fooled at fixed dimension. The no-go is only for trace-only bootstrap data. The K=2 positive pair is exact rational and irreducible.
- **X2 (RG convention):** Character expansion, dimension factors d_j=2j+1, and fusion factor 1/d_j were re-derived and checked by the identity sum_j c_j^2=c_0(2x). The comparison allows arbitrary overall constant A and arbitrary real coupling y; y is forced uniquely by the fundamental ratio and still fails at order x^4. Orientation changes replace ab by a conjugate/cyclic product, leaving character coefficients unchanged. Scope is 2D SU(2) two-plaquette decimation; the 4D multi-plaquette statement is only a bridge, not proved.
- **X3 (loop moments):** nu matches finitely many loop expectations but is not proposed as a solution of the full Schwinger-Dyson/IBP hierarchy (which involves non-polynomial functions of t); it is an exact counterexample to determinacy from finitely many loop moments. Only x=0 is certified; nonzero-x quadrature is not claimed.
- **X4 (dynamics):** The walk is a global central heat-bath kernel, not local link heat bath; the computation is single-plaquette only. No inference to 4D mass gap or volume-uniform Poincare inequality is made.
- **Errata/credit:** No inherited constant was contradicted. The Prouhet trace-equality phenomenon is related to the earlier PTE(4,3) pair in the report synthesis (equal traces through order 3, different order 4); C25-01 supplies the general Thue-Morse family and an explicit strictly positive 4x4 realization. External work not used.

---

## 5. Consumer bridges

| Result | Alternate framework | Direct consumer | What remains missing |
|---|---|---|---|
| C25-01 | transfer-matrix bootstrap / finite-volume traces | fixed-box transfer spectra, trace criteria, principal-box limits | off-diagonal loop correlators or locality/dimension constraints; finite traces alone cannot fix the gap |
| C25-02 | exact real-space RG / character fusion | constructive RG, truncation engine, RG closure questions | 4D link-in-six-plaquettes fusion and controlled infinite loop-coupling tail; Wilson-only closure is false already in 2D |
| C25-03 | loop equations / moment problems | loop/cluster and polymer approaches | full infinite loop equations or analytic/positivity constraints; finite loop data underdetermine next loop |
| C25-04 | Glauber/dynamics / heat-bath mixing | dynamics-based mass-gap routes and stochastic-localization analogues | volume-uniform Poincare/log-Sobolev or block-factorization; single-plaquette benchmark only |

No conflict with toron/principal-box, coherence, constructive RG, or existence-side constants; actual 4D SU(2) Wilson mass gap and existence remain `OPEN`.

---

## 6. Files

- `REPORT.md` (this report), `certify.py`, `certify.log` (141 PASS / 0 FAIL).
- Campaign dossier: `campaigns/report/C25/DOSSIER.md`.
- Public submission via `the release process/submit_public.py --wave report --slot earlier report`.

**Final status line:** C25-01 `PROVED`/`COUNTEREXAMPLE`; C25-02 `PROVED` (2D model-class; 4D `OPEN`); C25-03 `COUNTEREXAMPLE` (single plaquette); C25-04 `PROVED` + certified intervals (single plaquette); actual 4D SU(2) Wilson / Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
