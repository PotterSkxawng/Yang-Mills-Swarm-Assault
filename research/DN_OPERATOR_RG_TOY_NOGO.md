# The Dirichlet-to-Neumann Operator-RG Route Is Direct Diagonalization in Solvable Nonabelian 1+1D SU(2) Yang-Mills: Exact Transfer Spectrum and Toy No-Go

## Integrator card

- **Exact claims and labels:**
  - `PROVED` (abstract 1+1D slab transfer theorem): for a reflection-positive transfer operator `T` on a spatial circle (no spatial boundary) with `0 <= T <= 1`, simple Perron eigenvalue `1`, and spectral gap `gamma = -log(lambda_1) > 0`, the exact slab Dirichlet-to-Neumann/Schur-complement operator of length `l` is unitarily `T^l`; it is Loewner-monotone in `l` because `T^l - T^{l+1} = T^l(I-T) >= 0`; its rescaled fixed point is `T` itself with rescaled gap exactly `gamma` (no contraction gain). For any spectral block split `H=A oplus B`, `T_AB=T_BA=0` and the Schur complement is `T_AA`, so its gap is a cutoff artifact.
  - `PROVED` (exact nonabelian toy transfer spectrum): for 2D SU(2) Yang-Mills on a one-link spatial circle (temporal gauge fixed, `w_x(U)=exp(x chi_{1/2}(U))`), the gauge-invariant transfer operator on class functions has exact eigenvalues `lambda_j(x) = I_{2j+1}(2x)/I_1(2x)`, `j in (1/2)Z_{>=0}`, with `lambda_0=1`, `1 > lambda_{1/2} > lambda_1 > ... > 0` for every finite `x>0`. Its exact gap is `gamma_*(x) = -log(I_2(2x)/I_1(2x)) > 0`. Certified rational Bessel/log brackets: `gamma_*(1/2) = 1.426309...`, `gamma_*(1) = 0.836723...`, `gamma_*(2) = 0.418479...`, `gamma_*(10) = 0.076894...` (all `> 0`); at `x=10`, `0.65 < x(1 - lambda_{1/2}(x)) < 0.85` (bracket `[0.74012, 0.74012]`, matching the standard weak-coupling limit `3/4`). Thus the lattice-unit toy gap vanishes as `x -> infinity` (`gamma_*(x) ~ 3/(4x)`), which is exactly direct diagonalization knowledge, not a new DtN renormalization gain.
  - `PROVED` (exact rational surrogate certificate): for `r=1/2`, `lambda_m=r^{m(m+1)}` (`m=0,...,7`), exact `Fraction` arithmetic certifies: diagonal Schur complements for cuts `J=0..4` (gap `1` at `J=0` versus `3/4` at `J>=1`, a cutoff artifact); `T^l - T^{l+1} >= 0` in Loewner order for `l=1..6`; `R_l(T^l)=T` exact rational `l`-th root and rescaled gap `-log lambda_1` independent of `l` for `l=1..7`.
  - `PROVED` (Gaussian benchmark identity): the scalar free-field DtN symbol `s_l(omega)=omega coth(l omega)=omega(1+q)/(1-q)`, `q=e^{-2l omega}`, is strictly decreasing in `l` with limit `omega`; its fixed point is gapped iff `omega_0>0` (massive) and gapless iff the zero mode has `omega=0` (massless/U(1) photon). This confirms that the universally true monotonicity (i) of the proposed DtN lemma is not evidence for the nonabelian content claimed in (iii).
  - `COUNTEREXAMPLE` / `PROVED` (solvable nonabelian toy, method-class): the DtN mechanism of Strategy B is killed in the exact 2D SU(2) Yang-Mills toy because the DtN/Schur-complement flow is **equivalent to direct diagonalization of the known character transfer matrix**; it has no independent contraction, no new nonabelian gain, and no fixed-point mechanism beyond restating the transfer gap.
  - `OPEN`: the Wilson-specific 4D DtN statements Lemma B2 (gauge-covariant 3D-boundary cone contraction / gapped fixed point) and Lemma B3 (4D transfer gap transfer) remain unproved and unrefuted in four dimensions; the finite-dimensional Lemma B1 was already refuted independently. Actual 4D SU(2) Wilson existence, mass gap, and Clay remain `OPEN`.
- **Scope:** 1+1D/0+1D solvable nonabelian SU(2) Yang-Mills transfer operator, abstract 1+1D slab DtN reduction, finite-dimensional rational surrogate matrices, and scalar Gaussian Fourier symbols. **Not** a statement about actual 4D SU(2) Wilson continuum, thermodynamic limit, mass gap, or Clay; no 4D DtN cone or 3D-boundary construction is claimed.
- **Constants:** `lambda_j(x)=I_{2j+1}(2x)/I_1(2x)`; `gamma_*(1/2)=1.426309...`, `gamma_*(1)=0.836723...`, `gamma_*(2)=0.418479...`, `gamma_*(10)=0.076894...`; weak-coupling `I_2(2x)/I_1(2x)=1-3/(4x)+O(x^{-2})`, so `gamma_*(x)~3/(4x)`; exact series `c_0=1+x^2/2+x^4/12+x^6/144+...`, `c_{1/2}=x+x^3/3+x^5/24+...`, `c_1=x^2/2+x^4/8+x^6/80+...`; `I_2(2x)/I_1(2x)=x/2-x^3/12+...`; rational surrogate `lambda_m=(1/2)^{m(m+1)}`, `m=0..7`; check summary `SUMMARY PASS=45 FAIL=0`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.
- **One-line public summary:** In the exact solvable nonabelian 2D SU(2) Yang-Mills transfer model the proposed Schur-complement/Dirichlet-to-Neumann renormalization reduces to powers of the already-diagonal character transfer matrix, so the toy flow is direct diagonalization and supplies no nonabelian fixed-point contraction mechanism.
- **Opening exploited:** the blue-sky strategy note Strategy B (Schur-complement / Dirichlet-to-Neumann "cavity positivity"), Section 2.4 toy feasibility check, explicitly deferred by the prior finite-dimensional Lemma-B1 refutation, together with the exact 2D SU(2) character transfer spectrum lineage.
- **Ledger item moved:** alternate-formulation item (operator Schur-complement/DtN route) and killed-false-routes / final-verdict synthesis: adds a proved 1+1D DtN trivialization theorem, the exact solvable nonabelian toy transfer spectrum with certified brackets, the exact toy kill verdict (direct diagonalization, no mechanism beyond restating the gap), and leaves 4D Lemma B2/B3 and actual Wilson `OPEN`; no actual 4D Wilson bridge status changes.
- **Result summary:** Opening exploited -> exact toy reduction and certified spectrum/no-go -> ledger change as above.

---

## 1. Target: the DtN/Schur-complement route and its deferred toy test

The blue-sky strategy note (Strategy B) proposes acting on the transfer operator `T` by an exact operator Schur complement. For a positive operator in block form `T = [[A,B^T],[B,D]]` with `D>0`, the Schur complement is `S = A - B^T D^{-1}B`. Its first finite-dimensional lemma (Lemma B1: a claimed gap-persistence bound from `delta_S` and a coupling constraint) is false as stated; explicit rational 2x2 and 3x3 counterexamples show the infimum of the relative gap is zero for every `(epsilon, delta_S)`.

Section 2.4 then specifies the unexecuted feasibility test: on 1D/2D Ising, the Gaussian free scalar, and 0+1D SU(2), compute `S_l`, check monotonicity in slab length `l`, and decide whether the rescaled DtN flow has a gapped fixed point and whether its gap `delta_S(l)` differs from the true gap; the stated kill is: *if for a solvable nonabelian toy the DtN flow is already gapless or equivalent to direct diagonalization, the route has no mechanism beyond restating the gap.* This report executes that test exactly on the solvable nonabelian 2D SU(2) Yang-Mills transfer model and on the scalar Gaussian benchmark.

## 2. One-dimensional slab DtN trivialization theorem

Let `H` be the boundary Hilbert space of a spatial slice of a 1+1D reflection-positive Euclidean lattice theory where the spatial slice is a circle (no spatial boundary), and let `T` be the normalized Markov transfer operator, `0 <= T <= 1`, with simple Perron eigenvalue `1` and eigenvalues `1 = lambda_0 >= lambda_1 >= ... >= 0`. Let `gamma = -log(lambda_1)` (with `gamma=+infinity` if `lambda_1=0`). The Euclidean kernel of a time slab of length `l >= 1` between two boundary slices, after integrating out the `l-1` interior slices, is the Markov semigroup `T^l` (the standard transfer-matrix composition; for `l=0`, `T^0=I`). Thus:

1. **Slab DtN operator.** With one boundary eliminated, the exact Dirichlet-to-Neumann boundary operator of the slab is unitarily `S_l = T^l`; its eigenvalues are `lambda_j^l`.
2. **Order monotonicity.** `0 <= T^l - T^{l+1} = T^l(I-T) <= T^l`, so `l -> S_l` is decreasing in Loewner order for every positive transfer operator. This holds trivially and carries no dynamical information beyond `0 <= T <= 1`.
3. **Block Schur complement.** For any block decomposition `H=A oplus B` aligned with the spectral resolution of `T`, `T_AB=T_BA=0`; hence `S = T_AA`, a diagonal compression. Its relative gap depends on the arbitrary spectral cut `A/B` (e.g. `J=0` gives gap `1`, `J>=1` gives `1 - lambda_1/lambda_0`), so it is a cutoff artifact, not an RG invariant.
4. **Rescaled fixed point.** If `R_l` is the one-step block rescaling of a slab operator, i.e. the principal positive `l`-th root `R_l(S) = S^{1/l}` on positive operators, then `R_l(T^l) = T` and `T` is the unique fixed point. The rescaled gap is `(1/l)(-log(lambda_1^l)) = -log(lambda_1) = gamma`, exactly the original one-step lattice transfer gap, independent of `l`.
5. **No contraction gain.** Because `R_l(T^l)=T` just undoes the `l`-th power, the DtN flow is equivalent to knowing the spectral decomposition of `T`. In 1+1D there is no spatial boundary to produce nonlocal boundary data; the proposed 3D-boundary nonlocal geometry of 4D is simply absent. This is the exact toy realization of the stated kill criterion.

**Gaussian scalar benchmark.** For a 1D spatial Fourier mode of frequency `omega>0` in a free scalar field of mass `m`, `omega^2 = k^2 + m^2`, the exact DtN symbol of a slab of length `l` is `s_l(omega) = omega coth(l omega) = omega(1+q)/(1-q)` with `q=e^{-2l omega}`. It is strictly decreasing in `l` with limit `omega`, and the fixed point operator has smallest eigenvalue `omega_0 = m` (gapped iff `m>0`; gapless for massless free Maxwell/U(1)). Thus the monotonicity and existence parts are formal even in the Gaussian case; no nonabelian mechanism is present there either.

## 3. Exact 2D SU(2) Yang-Mills transfer spectrum

### 3.1 Transfer kernel and exact eigenvalues

Take 2D SU(2) lattice gauge theory on a spatial circle with one spatial link per time slice (temporal gauge fixed; equivalently, on any spatial circle after reducing to the holonomy around the circle). The gauge-invariant Hilbert space is the space of class functions on `SU(2)`, with character basis `{chi_j}_{j in (1/2)Z_{>=0}}`, `chi_j(U)=tr_{V_j}(U)`, `chi_0=1`, `d_j=2j+1`. Let `x = beta_W/2` and let the normalized single-plaquette Wilson weight be

```
w_x(U) = exp(x chi_{1/2}(U)) = sum_j c_j(x) chi_j(U),
c_j(x) = d_j I_{d_j}(2x)/x,   c_0(x) = I_1(2x)/x,
```

where `I_n` is the modified Bessel function, and `int_{SU(2)} w_x(U) dU = c_0(x)` (all `c_j(x)>0` for `x>0`). The one-step Euclidean transfer kernel on class functions is

```
K(U,V) = w_x(U V^{-1}) / c_0(x).
```

For any spin `j`, Schur orthogonality gives `int_G chi_k(U V^{-1}) chi_j(V) dV = delta_{k j} chi_j(U)/d_j`; hence `K chi_j = lambda_j chi_j` with

```
lambda_j(x) = c_j(x)/(d_j c_0(x)) = I_{2j+1}(2x)/I_1(2x).       (3.1)
```

In particular `lambda_0=1`, and `(T chi_j) = lambda_j chi_j` is an exact diagonalization in the character basis. (This is the same Bessel-ratio spectrum as the single-plaquette heat-bath random walk of the earlier alternate-framework seed; here it arises as the exact nonabelian 2D gauge transfer operator.)

### 3.2 Positivity and monotonicity

For every finite `x>0`:

- `lambda_j(x) in (0,1)` for all `j>0`, since `0 < I_{2j+1}(2x) < I_1(2x)` (the modified Bessel function `I_nu(z)` is strictly increasing in `nu>0` for `z>0`; equivalently the standard ratio monotonicity/Turan bounds).
- `lambda_0 = 1 > lambda_{1/2} > lambda_1 > lambda_{3/2} > ... > 0`, because `I_{nu+1}(z)/I_nu(z)` is strictly decreasing in `nu > -1/2` (standard Bessel ratio monotonicity; the elementary recurrence gives `I_{nu+1} < I_nu`).
- Therefore `gamma_*(x) := -log(lambda_{1/2}(x)) = -log(I_2(2x)/I_1(2x)) > 0` for every finite `x>0`; the fixed point is gapped at every finite coupling.

### 3.3 Certified brackets and weak-coupling asymptotic

The deterministic check script computes rational interval enclosures for `I_n(2x)` from the positive power series `I_n(2x)=sum_{k>=0} x^{n+2k}/(k!(n+k)!)` (exact `Fraction` partial sums plus geometric tail bound using `t_{k+1}/t_k = x^2/((k+1)(n+k+1)) < 1`), forms exact ratio intervals for `lambda_j(x)`, and brackets `-log` with 80-digit `Decimal` padded by `10^{-60}`. Results (all certified positive):

| `x = beta_W/2` | `gamma_*(x) = -log lambda_{1/2}(x)` | status |
|---:|---:|---|
| `1/2` | `1.426309...` | `>0` certified |
| `1` | `0.836723...` | `>0` certified |
| `2` | `0.418479...` | `>0` certified |
| `10` | `0.076894...` | `>0`; `< 0.1` certified |

At `x=1/2,1,2,10` the certificate verifies strict ordering `lambda_0 > lambda_{1/2} > lambda_1 > lambda_{3/2} > lambda_2` and all `lambda_j in (0,1)`. At `x=10`, it certifies `0.65 < x(1-lambda_{1/2}(x)) < 0.85` (bracket around `0.74012`). The standard asymptotic `I_{nu+1}(z)/I_nu(z) = 1 - (2nu+1)/(2z) + O(z^{-2})` with `z=2x`, `nu=1` gives `I_2(2x)/I_1(2x) = 1 - 3/(4x) + O(x^{-2})`; hence `gamma_*(x) ~ 3/(4x) -> 0` in lattice units as `x -> infinity` (the expected weak-coupling vanishing of the 2D lattice gap, not a continuum or 4D statement).

The certificate also verifies the character-series coefficients `c_0=1+x^2/2+x^4/12+x^6/144+...`, `c_{1/2}=x+x^3/3+x^5/24+...`, `c_1=x^2/2+x^4/8+x^6/80+...`, and the exact ratio series `I_2(2x)/I_1(2x)=x/2-x^3/12+0 x^4+...` through degree 8 (all even coefficients vanish through `x^8`).

## 4. Exact rational surrogate and DtN flow certificate

To avoid any floating-point dependence in matrix identities, `checks.py` also verifies the structural claims on the exact rational diagonal transfer family `lambda_m = (1/2)^{m(m+1)}`, `m=0,...,7` (strictly decreasing positive rationals `1, 1/4, 1/64, ...`) with exact `Fraction` arithmetic:

- For every cut `J=0,...,4`, the block off-diagonal is exactly zero and `S_J=T_AA` is the diagonal compression; the relative gap is `1` for `J=0` and `3/4` for `J>=1`. This verifies the cutoff-dependence of a spectral Schur complement in the eigenbasis.
- For `l=1,...,6`, every diagonal entry of `T^l - T^{l+1}` is a nonnegative rational (minimum positive at the first excited state), certifying Loewner monotonicity `0 <= T^l - T^{l+1}`.
- For `l=1,...,7`, `R_l(T^l)=T` holds via exact rational `l`-th roots `(lambda_m^l)^(1/l)=lambda_m`, and the rescaled log-gap interval equals `l` times the one-step `-log(lambda_1)` interval: no gap gain beyond the original transfer gap.

Two corruption controls confirm the certificate rejects a swapped eigenvalue ordering and a reversed Gaussian DtN monotonicity. The deterministic log ends `SUMMARY PASS=45 FAIL=0`.

## 5. Verdict against Strategy B Lemma B2/B3 and scope gates

1. **Toy kill executed.** The exact solvable nonabelian 2D SU(2) Yang-Mills toy realizes the Section 2.4 kill: its slab DtN/Schur-complement flow is `S_l=T^l -> R_l(S_l)=T`, i.e. **direct diagonalization** of the character transfer matrix, with rescaled gap equal to the known one-coupling transfer gap `gamma_*(x)`. It provides no contraction or fixed-point mechanism beyond restating the gap, and the weak-coupling lattice gap tends to `0` as `x -> infinity`.
2. **Gaussian/U(1) comparison.** The free scalar DtN symbol confirms the formal monotonicity and that the fixed point gap is `omega_0` (mass `m` massive; zero for massless Maxwell/U(1)); again no nonabelian gain.
3. **What remains OPEN.** The 4D Wilson-specific objects of Lemma B2 (a gauge-covariant 3D-boundary cone `C`, block-rescaling map `R_L` with compact absorbing set and unique fixed point `S_*` with uniform gap) and Lemma B3 (4D transfer gap transfer) are not addressed by 1+1D toy arguments and remain `OPEN`; the finite-dimensional Lemma B1 is false (claimed fixed-constant black-box gap persistence impossible), so any surviving 4D DtN proof must supply new 3D-boundary/nonlocal positivity and spectral-separation structure not present in the solvable toys. Actual 4D SU(2) Wilson existence, mass gap, and Clay remain `OPEN`.

## 6. Files and reproducibility

- `CLAIM.md`: lane claim, opening, method, dependencies, consumer, close/refute criterion.
- `REPORT.md`: this report.
- `checks.py`: deterministic pure Python 3 standard-library script (no file reads, no network, exact `Fraction` Bessel series and surrogate matrices, high-precision Decimal log brackets with explicit padding); runs in about 10 seconds.
- `checks.log`: deterministic transcript, `SUMMARY PASS=45 FAIL=0`.
- Replay: `python3 checks.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
