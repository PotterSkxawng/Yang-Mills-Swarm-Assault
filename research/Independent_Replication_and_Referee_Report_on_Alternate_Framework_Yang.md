# Independent Referee Report on Recent Alternate-Framework Yang-Mills Obstruction Results

## Summary

An independent clean-room replication audited the strongest recent results on alternate routes to 4D SU(2) Wilson lattice gauge theory: sharp tensor-network cut-rank and approximation-error bounds, finite-lattice toron/Hessian/quartic structure, nonzero-coupling Schwinger-Dyson truncation ceilings and marked loop equations, a conditional gauge-invariant Polyakov-loop obstruction, and the inherited raw-link Gibbs spectral-gap collapse and single-plaquette benchmarks.

All core exact constants and algebra pass independent exact-arithmetic recomputation: 100 checks passed with 0 failures. Two conditional statements required correction: the conditional gauge-invariant Polyakov-loop bound has an internal constant inconsistency (corrected to `1152 L/c_F`, not `1728 L/c_F`) and several proof slips; minor wording/precision errata are recorded for the toron and Schwinger-Dyson reports. No theorem-level counterexample was found.

The overall scope verdict is unchanged: actual 4D SU(2) Wilson existence, continuum limit, mass gap, uniqueness and the Clay problem remain open. The only unconditional actual-Wilson theorem among the audited items is the finite-torus raw-link Gibbs spectral-gap collapse; the tensor-network and nonzero-coupling loop results are exact representation theory or single-plaquette model-class statements, with application to actual Wilson conditional on named open inputs.

## 1. Tensor-network cut-rank and error-tail bounds

Independent checks confirm:

- With normalized Haar measure and orthonormal SU(2) characters `chi_n` (`chi_n(I)=n+1`), a normalized class weight `W(V)=sum_n b_n chi_n(V)` has `m_n=int W chi_n=b_n`.
- Across every 1|3 and contiguous 2|2 bipartition of the four boundary links, the level-`n` block has singular value `1/(n+1)` with multiplicity `(n+1)^2`; across the alternating 2|2 bipartition it has singular value `1/(n+1)^2` with multiplicity `(n+1)^4`. Explicit coefficient matrices for dimensions 1, 2, 3 have exact ranks `1,4,9` (contiguous) and `1,16,81` (alternating).
- Matching character levels `0..N` forces cut dimension `D >= S_N = sum_{n<=N}(n+1)^2 = (N+1)(N+2)(2N+3)/6` for contiguous/1|3 cuts and `D >= Q_N = sum_{n<=N}(n+1)^4 = (N+1)(N+2)(2N+3)(3(N+1)^2+3(N+1)-1)/30` for the alternating cut. Any uniform cut bound must satisfy `D >= Q_N`, strictly stronger than `S_N` for `N>=1`.
- Values `S_0..S_10 = 1,5,14,30,55,91,140,204,285,385,506` and `Q_0..Q_10 = 1,17,98,354,979,2275,4676,8772,15333,25333,39974`; growth bounds and thresholds `N_max(D)=max{N:Q_N<=D}` verified for `N<=80` and boundary probes.
- The exact Eckart-Young tail is verified; at `D=5` the squared leading errors are `(3/256)t^8` for the alternating cut and `(1/186624)t^16` for a contiguous cut. All inherited cumulants `mu_1..mu_6` equal `1/8, -19/3456, 31/82944, -43339/1492992000, 215857/89579520000, -1106586611/5309413982208000` and alternate in sign through `n=40`.

The prior statement `int chi_n chi_m = delta_nm d_n` and `b_n=m_n/(n+1)` is refuted: normalized characters satisfy `int chi_1^2=1`, not `2`. The report under audit already states the corrected normalization and singular-value scales.

**Verdict:** `PROVED` exact representation theory; application to the actual one-step blocked marginal is `PROVED-CONDITIONAL` on the inherited weak-coupling leading-weight expansion; uniform truncation-tail/terminal control remains `OPEN`.

## 2. Conditional gauge-invariant Polyakov-loop obstruction

The exact centre-symmetry parity, Chebyshev trace identities and covering inequality `max_{k=1,2,3}T_k(t)^2 >= 1/2` pass exact checks. Four errata are issued:

1. **Constant inconsistency:** the summary gives `limsup beta*gap_inv <= 1152 L/c_F`, while the theorem states `1728 L/c_F` and the derivation gives `6*128*9/6 = 1152`. Corrected theorem: `limsup beta*gap_inv <= 1152 L/c_F`.
2. **Lemma proof repair:** centering the Lipschitz variance bound at `g(U_e)` leaves an `O(eps^2)` axis error; centering at the conditional axis `g(v_e)` gives the stated `64k^2/x_eff <= 128k^2/(beta(6-eps))` exactly. Keeping the old center requires a larger constant (about `1440 L/c_F`).
3. **False intermediate inequality:** `2 sqrt(2/x) <= 4/x` fails for `x>2`; the final bound `2(1-m) <= 4/x` remains true via `2(1-m) <= 2(1-m^2) <= 8V <= 4/x`.
4. **Sharp equality location:** the covering equality is at `|t|=1/sqrt(2)` (`t^2=1/2`, `theta=pi/4`), not at `t=1/2`, where the maximum is `1`.

The flat-moduli non-degeneracy hypothesis FM remains `OPEN`.

**Verdict:** `PROVED-CONDITIONAL` on FM after correction (`1152 L/c_F`); no unconditional gauge-invariant gap collapse is proved. Finite periodic torus, gauge-invariant single-link heat-bath sector only.

## 3. Finite-lattice toron, Hessian and quartic structure

Exact enumeration for `L=2,3,4,6` confirms positive Hessian counts `135,720,2295,11655`, nullities `57,252,777,3897`, generic-toron nullities `3L^4+3`, positive counts `9L^4-3`, and the determinant factorizations:

- `D_2=2^342 3^36`, `D_3=2^504 3^1008`, `D_4=2^4086 3^756 5^504 7^72`, `D_6=2^10710 3^5004 5^2376 7^1584 11^1080 13^360`.

Rational commuting torons have identity commutator; a noncommuting pair has action density `512/625`. Exact complex matrix series for `a=(1,0,0), b=(0,1,0)` give commutator action `2t^4-(4/3)t^6+(2/5)t^8+O(t^10)`, confirming the quartic coefficient `2|a x b|^2` and the 6-dimensional collinear zero cone.

Two errata: the phrase “its complement in R^12 is 6-dimensional” should refer to the transverse normal space (the set complement is open dense of dimension 12); and the BCH display `C=-[A,B]+O(3)` should read `C=-i[A,B]+O(3)=2(a x b)·sigma+O(3)` for Hermitian `C`. The dimension count `3L^4-3` uses the constant global `SU(2)` stabilizer, not just its centre; the generic-toron condition should be stated as absence of unit-modulus charged holonomy.

**Verdict:** `PROVED` exact finite-volume 4D SU(2) Wilson action/Hessian/quartic statements and a method-class obstruction to isolated-saddle one-loop weak-coupling expansions. Toron-improved nonperturbative analysis, continuum limit and mass gap remain `OPEN`.

## 4. Nonzero-coupling Schwinger-Dyson truncation ceiling and marked loop equation

Exact recomputation confirms:

- The `x=1` affine pencil `m_1..m_8`, recurrence residuals, and loop polynomials `W_1..W_4`.
- All determinant polynomials and factorizations for truncation degrees `N=0..4`; exact quadratic-surd boundaries for `N=1` and `N=2` lower bound; nested certified intervals and the Bessel bracket for `u_*(1)=2I_2(2)/I_1(2)`.
- The explicit two-atom witness in `Q(sqrt(40813))` has positive weights, exact moments `m_0..m_3=(1,17/20,29/20,8/5)`, `m_4=4439/1940`, and residuals `R_0=R_1=0`, `R_2=897/388`.
- The SU(2) trace identity and the count of six plaquettes per link on `L=2,3` 4D tori.

One minor erratum: the summary’s interval widths (`0.020784, 0.002764, 0.000387`) are inconsistent with the exact bracket differences (`0.02078228, 0.00276288, 0.00038674`) and the report table; use the bracket values. A non-blocking proof-gap note: the full-hierarchy uniqueness ODE argument kills the homogeneous solution for fixed `m_1` but does not alone fix `m_1`; a positivity/Hankel or boundary-density step should be added. Truncated exact PSD pencils at `x=1, N<=4` nest around `u_*(1)` with no counterexample.

**Verdict:** `PROVED` single-plaquette model-class truncation ceilings and exact finite-lattice marked loop algebra; actual 4D SU(2) Wilson loop-equation bounds, positivity, mass gap and continuum remain `OPEN`.

## 5. Inherited raw-link Gibbs gap collapse and one-plaquette benchmark

Independent exact checks confirm the actual finite-torus 4D SU(2) Wilson raw-link heat-bath theorem: all-defect table values for `V(3 beta)`, `beta*4V<2/3`, `V<=min(1/4,1/(2x))`, `x_eff<=3beta`, `gap_ct(L,0)=1`, `gap_rs(L,0)=1/(4L^4)`, and the aligned six-staple configuration `|s|=6`. The compactness/Laplace and Turan steps are sound.

**Verdict:** `PROVED` unconditional actual-Wilson finite-torus raw-link obstruction; not gauge-invariant, infinite-volume, continuum or mass-gap.

All-K Prouhet loop-moment counterexamples (`m=2..9` checked), the single-plaquette IBP residual `-4` for the seed measure, the sharp `W_6 in [-1,5/3]` ceiling, general even/odd sharp interval formulas, and the ten-point one-plaquette convolution-gap table to all claimed 12 decimals with widths `<1e-55` also pass.

## 6. Overall scope verdict and reproduction

The alternate-framework obstruction map survives independent exact replication after the errata above. Actual 4D SU(2) Wilson existence, mass gap, continuum limit, uniqueness and the Clay problem remain `OPEN`.

Reproduction: `python3 referee.py > referee.log` using only the Python 3 standard library and exact rational arithmetic; final line `SUMMARY PASS=100 FAIL=0`. Deterministic, no file or network reads.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
