# Character-truncation positivity obstruction and sharp thresholds for small-torus SU(2) Wilson fibre spectra

## Integrator card

- **Claims / labels:**
  1. **No finite literal character truncation is positivity-preserving for all coupling (`PROVED`).** For the SU(2) Wilson heat kernel `e^{beta x} = sum_{j>=0} c_j(beta) chi_j(x)` with `x = cos theta = (1/2) Re Tr U`, `c_j(beta) = 2(2j+1) I_{2j+1}(beta)/beta > 0`, and spin cutoff `J = N/2` (`N >= 0`), let `W_N(x; beta) = sum_{r=0}^{N} c_{r/2}(beta) U_r(x)`. For every `N >= 1` and every `beta > 0`, there are values of `x in [-1,1]` where `W_N(x; beta) < 0` once `beta` exceeds a finite `N`-dependent threshold. Hence no nontrivial literal finite character truncation of the SU(2) Wilson plaquette weight is a positive probability density on all of `beta > 0`.
  2. **Exact classification at `beta_W = 2` (`PROVED`, exact rational intervals).** The literal truncations `J <= 1/2` (`N = 1`) and `J <= 3/2` (`N = 3`) are strictly negative at `theta = pi`: `W_1(-1; 2) in (-1.165157, -1.165156)` and `W_3(-1; 2) in (-0.062155, -0.062154)`. The truncations `J <= 1` (`N = 2`), `J <= 2` (`N = 4`), `J <= 5/2` (`N = 5`), and `J <= 3` (`N = 6`) are strictly positive on all of `[-1,1]`: `N = 2` by an exact quadratic discriminant certificate with `min_{[-1,1]} W_2 > 0.208708 > 1/5`; `N = 4, 5, 6` by exact-rational interval branch-and-bound (`15, 13, 15` boxes). Therefore positive literal truncations at `beta_W = 2` do exist, the minimal nontrivial one is `J <= 1`, and positivity in `J` is **non-monotone**: `J <= 1` is positive, `J <= 3/2` is negative, and `J <= 2` is positive again.
  3. **Certified threshold sign brackets (`PROVED`; numerical roots `NUMERICAL`).** For `N = 1..6`, exact rational intervals `[beta_lo, beta_hi]` with `W_N(.; beta_lo) > 0` on `[-1,1]` and `W_N(theta_0; beta_hi) < 0` at an explicit rational `theta_0` (given as `x = cos theta_0`): `N=1: (1, 11/10]`, `N=2: (12/5, 5/2]`, `N=3: (9/5, 19/10]`, `N=4: (3, 31/10]`, `N=5: (27/10, 14/5]`, `N=6: (19/5, 39/10]`. Numerical first-crossing estimates are `1.044457, 2.433181, 1.879012, 3.038131, 2.732352, 3.808667` (not part of the exact certificate); they are also non-monotone in `J`.
  4. **Boundary and scope audit (`SURVIVES`).** (i) Wrap boundary: `n' >= M` implies `T = c0 (I-E)`, `D_block = c0 I` on `H_v` with `c0 = (M/n')^4`; at `n' = M`, `lambda_min(D_block) = 1` independently of `beta`, gauge group, and truncation; for non-legal `n' > M`, `lambda_min = c0 < 1`. (ii) The exact 4D positive local Gaussian counterexample with Rayleigh quotient `5/7 < 1` survives arithmetic audit (`K` eigenvalue `5`, `Var(f) = 256/5`, `E Var(f | exterior) = 16/7`). (iii) The 4D Z2 Ising ordered-phase witness survives as a finite scalar Gibbs spin model with a direction-0 pair coarse algebra (anisotropic, non-gauge), not a gauge or isotropic `b=2` block-map counterexample.
- **Scope:** finite-dimensional SU(2) character/class-function positivity and small-torus boundary/model-class tests only. **No actual 4D SU(2) Wilson uniform fibre-margin theorem or counterexample is claimed; the full `beta_W > 0` SU(2) character-truncated `D_block` spectrum remains `OPEN`, as does actual-Wilson uniform `lambda_min(D_block) >= lambda_0 > 0`.**
- **Constants:** `c_{r/2}(beta) = 2(r+1) I_{r+1}(beta)/beta`; `W_1(-1;2) = -1.1651569...`, `W_3(-1;2) = -0.0621544...`; `min_{[-1,1]} W_2(x;2) > 0.208708`; threshold brackets above; `c0 = (M/n')^4`; Gaussian Rayleigh `5/7`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (**154 PASS / 0 FAIL**, pure Python 3 stdlib, exact `fractions.Fraction`/integer certificates), exploratory scripts `explore_trunc.py`, `explore_profile.py`, `explore_profile2.py`.
- **One-line public summary:** No finite literal character truncation of the SU(2) Wilson plaquette weight stays positive at all coupling; at `beta_W = 2` the `j <= 1/2` and `j <= 3/2` truncations are certified negative while `j <= 1`, `j <= 2`, `j <= 5/2`, `j <= 3` are certified positive, with exact rational threshold brackets for the first six truncations.
- **Opening exploited:** the prior small-torus boundary audit's exact rational certificate that the literal `j <= 1/2` SU(2) character-truncated plaquette weight is negative at `beta_W = 2` (leaving the positivity threshold, higher truncations, and any positivity-preserving truncation `OPEN`), together with the exact character expansion of the SU(2) Wilson heat kernel and the wrap-boundary/Gaussian/4D-Z2-Ising witnesses in the same line of work.
- **Ledger item moved:** Campaign C06 item **C06-L5** (certified small-torus `beta_W > 0` D-block spectra: 4D Z2 ordered phase, SU(2) character truncation), specifically the open leaf "certified full `beta_W > 0` SU(2) character-truncated spectra or exact positivity obstruction": the truncation-positivity sub-question is moved from a single negative point at `beta_W = 2` to a complete all-`beta` obstruction theorem plus exact `beta_W = 2` classification and exact threshold sign brackets for `N = 1..6`. Actual-Wilson uniform fibre margin remains `OPEN`.

---

## 1. Setting and character expansion

Let `e^{beta x}` be the SU(2) Wilson plaquette weight as a function of the class coordinate `x = cos theta = (1/2) Re Tr U in [-1,1]`, with `beta = beta_W` in the standard convention. The SU(2) character expansion is
\[
e^{\beta x}=\sum_{j\in\frac12\mathbb Z_{\ge0}} c_j(\beta)\,\chi_j(x),\qquad
c_j(\beta)=\frac{2(2j+1)}{\beta}\,I_{2j+1}(\beta)>0,
\]
where `chi_j(cos theta)=sin((2j+1)theta)/sin theta`. Writing `N = 2J` and `r = 0,...,N` (`j = r/2`, `chi_j = U_r` the Chebyshev polynomial of the second kind), the **literal spin-`J` truncation** is
\[
W_N(x;\beta)=\sum_{r=0}^{N} c_{r/2}(\beta)\,U_r(x),\qquad
c_{r/2}(\beta)=\frac{2(r+1)}{\beta}\,I_{r+1}(\beta).
\]
The same convention gives `c_0 = 2 I_1(beta)/beta` and `c_{1/2} = 4 I_2(beta)/beta = 2 c_0'(beta)`; `checks.py` §A verifies the coefficient formula as a formal power series: for `k = 0..10`, `x^k/k!` equals `sum_{r<=k} [beta^k] c_{r/2}(beta) U_r(x)` identically, and the leading term is `c_{r/2}(beta) = beta^r/(2^r r!)+O(beta^{r+2})` for `r = 0..6` (`37` exact checks).

A literal truncated Gibbs weight on any finite lattice is `prod_p W_N(cos theta_p; beta)`. It defines a positive probability measure on every finite torus if and only if `W_N(.; beta) >= 0` on `[-1,1]` (with strict positivity where the product is nonzero). If `W_N` is negative somewhere, the product weight is signed, and the conditional expectations `P'_x`, `Q`, the subspace `H_v = ker Q`, and the orthogonal-projection construction of `D_block = P T P|_{H_v}` are no longer defined by a positive measure. Thus positivity of `W_N` is a genuine prerequisite for a truncation-based small-torus `D_block` spectrum, not a cosmetic normalisation issue.

---

## 2. No finite literal truncation is positive for all coupling (`PROVED`)

**Theorem 2.1.** Fix `N >= 1` (spin cutoff `J = N/2`). There exist `theta_N in (0,pi)` and `beta_N < infinity` such that `W_N(cos theta_N; beta) < 0` for every `beta > beta_N`. Consequently no finite nontrivial literal character truncation of the SU(2) Wilson heat kernel is nonnegative on `[-1,1]` for all `beta > 0`.

*Proof.*

**(i) Large-`beta` profile.** For each fixed integer `m >= 1`, the modified Bessel function satisfies the standard asymptotic `I_m(beta) = e^beta/sqrt(2 pi beta) (1 + O(1/beta))` as `beta -> infinity`. Hence uniformly on `x in [-1,1]`,
\[
W_N(x;\beta)=\frac{2e^\beta}{\beta\sqrt{2\pi\beta}}\Bigl(P_N(x)+O(\beta^{-1})\Bigr),\qquad
P_N(x):=\sum_{r=0}^{N}(r+1)U_r(x).
\]

**(ii) Profile-negativity lemma.** `P_N` attains negative values on `[-1,1]` for every `N >= 1`. Put `x = cos theta`, `theta in (0,pi)`, and let
\[
D_N(\theta):=\sum_{m=1}^{N+1}\cos(m\theta)
=\frac{\sin((N+\tfrac32)\theta)}{2\sin(\theta/2)}-\frac12 .
\]
Since `U_r(cos theta)=sin((r+1)theta)/sin theta`,
\[
P_N(\cos\theta)=\frac{1}{\sin\theta}\sum_{m=1}^{N+1}m\sin(m\theta)=-\frac{D_N'(\theta)}{\sin\theta}.
\]
Choose `theta_* = 3 pi / (2N+3) in (0,pi)`. Then `(N+3/2) theta_* = 3 pi/2`, so `sin((N+3/2) theta_*) = -1` and
\[
D_N(\theta_*)=-\frac{1}{2\sin(\theta_*/2)}-\frac12 < -1,
\]
because `theta_*/2 = 3 pi/(4N+6) in (0, 3pi/10]` gives `0 < sin(theta_*/2) < 1` for `N >= 1`. On the other hand `D_N(pi) = sum_{m=1}^{N+1}(-1)^m` equals `-1` (N even) or `0` (N odd); in both cases `D_N(theta_*) < D_N(pi)`. Since `theta_* < pi`, `D_N` is not nonincreasing on `(0,pi)`: there is `theta_0 in (theta_*, pi)` with `D_N'(theta_0) > 0`, and then `P_N(cos theta_0) = -D_N'(theta_0)/sin theta_0 < 0`.

**(iii) Conclusion.** Take `theta_N = theta_0`. By (i), `W_N(cos theta_N; beta) = [2 e^beta/(beta sqrt(2 pi beta))](P_N(cos theta_N) + O(1/beta))`, and the negative `P_N` term dominates for all large `beta`. ∎

**Remark 2.2 (exact profile values checked).** `checks.py` §D verifies exactly for `r = 0..40`:
\[
P_r(-1)=(-1)^r\frac{(r+1)(r+2)}{2},\qquad
P_r(0)=(-1)^{\lfloor r/2\rfloor}\Bigl(\lfloor r/2\rfloor+1\Bigr);
\]
explicit rational negative points (`x=-1, 0, -1/2`) already cover `37/40` of `r=1..40`, and `P_r(-1/2) < 0` for all `1 <= r < 200` with `3` not dividing `r`. The remaining cases are covered by the general lemma above.

**Consequence.** For every fixed finite `J`, the set of `beta > 0` where `W_{2J}` is nonnegative on `[-1,1]` is bounded above. A "certified `beta_W > 0` SU(2) character-truncated spectrum" cannot rely on a single fixed literal truncation at arbitrarily large coupling; it must either operate inside the positivity window of a chosen truncation, use a positivity-preserving kernel/representation, or keep an exact tail/remainder control outside a signed-truncation regime.

---

## 3. Exact classification at `beta_W = 2` and threshold sign brackets (`PROVED`, exact rational intervals)

### 3.1 Certified coefficients at `beta_W = 2`

At `beta = 2`, `I_m(2) = sum_{k>=0} 1/(k!(k+m)!)` is a positive rational series, and `c_{r/2}(2) = (r+1) I_{r+1}(2)`. `checks.py` §B encloses the Bessel series with a rigorous geometric tail (width ~`10^-152` at 55 terms) and obtains
`c_0(2) in [1.590636854637, 1.590636854637]`, `c_{1/2}(2) in [1.377896895397, 1.377896895397]`,
`c_1(2) in [0.638219877720, 0.638219877720]`, `c_{3/2}(2) in [0.202914279917, 0.202914279917]`,
`c_2(2) in [0.049128396616, 0.049128396616]`, `c_{5/2}(2) in [0.009601040181, 0.009601040181]`,
`c_3(2) in [0.001572473994, 0.001572473994]`.

### 3.2 Certified `beta_W = 2` table

| truncation | `N = 2J` | status at `beta = 2` | exact certificate (`checks.py` §B) |
|---|---:|---|---|
| `J <= 1/2` | 1 | **NEGATIVE** | `W_1(-1;2) in (-1.165157,-1.165156)` (`< 0`; exact value `-1.165156936...`) |
| `J <= 1` | 2 | **POSITIVE on `[-1,1]`** | quadratic `4c_1 x^2 + 2c_{1/2}x + (c_0-c_1)`; exact discriminant upper bound `-2.131223727 < 0`; exact lower bound `min > 0.208708 > 1/5` |
| `J <= 3/2` | 3 | **NEGATIVE** | `W_3(-1;2) in (-0.0622,-0.0621)` (`< 0`; exact value `-0.062154423...`) |
| `J <= 2` | 4 | **POSITIVE on `[-1,1]`** | exact rational interval branch-and-bound, `15` boxes |
| `J <= 5/2` | 5 | **POSITIVE on `[-1,1]`** | exact rational interval branch-and-bound, `13` boxes |
| `J <= 3` | 6 | **POSITIVE on `[-1,1]`** | exact rational interval branch-and-bound, `15` boxes |

The `W_1(-1;2)` certificate reproduces the prior audit's `-1.165157...` value to its quoted six decimals (true bracket `-1.165157 < W_1(-1;2) < -1.165156`; no erratum, only a rounding display). The new sharp facts are: (a) `J <= 3/2` is **also negative** at `beta_W = 2`; (b) positivity is restored at `J <= 1` and again at `J <= 2`, `J <= 5/2`, `J <= 3`; (c) positivity in `J` is non-monotone (`1` positive, `3/2` negative, `2` positive).

**Corollary 3.1.** At `beta_W = 2`, the minimal nontrivial literal character truncation whose plaquette weight is everywhere positive on SU(2) is `J <= 1` (sum over `j = 0, 1/2, 1`). The first truncation `J <= 1/2` is signed, as is `J <= 3/2`.

### 3.3 Threshold sign brackets

`checks.py` §C certifies, by exact rational interval evaluation:
- `W_N(.; beta_lo) > 0` on all of `[-1,1]` (quadratic discriminant for `N=2`; interval branch-and-bound for `N=3..6`), and
- `W_N(x_0; beta_hi) < 0` at an explicit rational `x_0 = cos theta_0`.

| `N = 2J` | `J` | `beta_lo` (positive certified) | `beta_hi` (negative certified) | negative witness `x_0` | numerical first crossing |
|---:|---|---:|---:|---:|---:|
| 1 | `1/2` | `1` | `11/10` | `-1` | `1.044457` |
| 2 | `1` | `12/5` | `5/2` | `-56/125` | `2.433181` |
| 3 | `3/2` | `9/5` | `19/10` | `-1` | `1.879012` |
| 4 | `2` | `3` | `31/10` | `-741/1000` | `3.038131` |
| 5 | `5/2` | `27/10` | `14/5` | `-1` | `2.732352` |
| 6 | `3` | `19/5` | `39/10` | `-17/20` | `3.808667` |

Each row certifies a positivity-loss crossing inside `(beta_lo, beta_hi]`; the numerical first-crossing values are float bisection displays only and are not used in any PASS/FAIL certificate. Note the threshold dependence on `J` is also non-monotone, consistent with the non-monotone positivity pattern at `beta_W = 2`.

---

## 4. Boundary-case and scope audit (`SURVIVES`, with explicit scope caveats)

1. **Universal wrap boundary (`PROVED`, survives).** If `n' >= M` in all four directions, every cube contains all fine links, `P'_x = E`, `T = (M/n')^4 (I-E) = c0(I-E)`, constants lie in `H_c`, so `D_block = c0 I` on `H_v = ker Q`, `lambda_min(D_block) = c0 = (M/n')^4`, `alpha_D = 1/c0`. At `n' = M`, `c0 = 1` and `lambda_min = 1` for every compact gauge group, coupling, and character truncation; at `n' > M` (non-legal wrap) `c0 < 1`. `checks.py` §E verifies the arithmetic for `(M,n') = (2,1),(2,2),(4,2),(4,4),(8,4),(8,8),(16,4),(4,8)`. Consequence: any search for `lambda_min(D_block) < 1` on a small torus must stay in the legal non-boundary regime `n' < M`.
2. **4D positive local Gaussian counterexample (`PROVED`, survives).** For `K = (1+8)I - sum_mu (shift_{e_mu}+shift_{-e_mu})` on `M=4`, `n'=2`, the staggered mode `w_x = (-1)^{x_3}` is a `K`-eigenvector with eigenvalue `5`, so with `f = sum_x w_x phi_x` one has `Var(f) = 256/5`, `E[Var(f | exterior of cube)] = 16/7`, and exact Rayleigh quotient `16*(16/7)/(256/5) = 5/7 < 1`. `checks.py` §E verifies `5/7` and the symbol value `5`. This is a 4D positive local translation-invariant Gaussian counterexample to `lambda_min >= 1`; it is not a Z2 gauge or SU(2) Wilson measure.
3. **4D Z2 Ising ordered-phase witness (`SURVIVES` with scope caveat).** The quoted exact rational `R(x=1/2) = 3089282209/801693566224 < 1/100` is consistent (`checks.py` §E), and the witness is line-locked as a finite 4D local scalar Z2 Gibbs spin model in its ordered regime, not a gauge theory and not actual Wilson. **Scope caveat:** its coarse algebra pairs spins along direction 0 only (eight pair products on the `2^4` torus), i.e. it is an anisotropic direction-0 pair algebra, not the isotropic 4D `b=2` Kadanoff block map. It therefore does not promote any statement about the standard isotropic 4D block map or about gauge theory; no erratum to its stated scope is needed.
4. **Prior quoted `-1.165157` value.** Accurate to six decimal places; the exact rational enclosure at `beta_W = 2` is `-1.165157 < W_1(-1;2) < -1.165156`. No constant errata survive.

---

## 5. Ledger consequence and open items

- **Moved on C06-L5:** the SU(2) character-truncation positivity sub-question moves from "literal `j <= 1/2` truncation is negative at `beta_W = 2`; threshold and higher truncations `OPEN`" to:
  - **Theorem 2.1 (`PROVED`):** every fixed finite nontrivial literal character truncation loses positivity at some finite coupling; no finite literal truncation is positivity-preserving for all `beta_W > 0`.
  - **Exact `beta_W = 2` classification (`PROVED`/certified, exact rational intervals):** `J <= 1/2` and `J <= 3/2` are negative; `J <= 1`, `J <= 2`, `J <= 5/2`, `J <= 3` are positive on `[-1,1]`; the minimal nontrivial positivity-preserving truncation at `beta_W = 2` is `J <= 1`; positivity is non-monotone in `J`.
  - **Exact sign brackets for `N = 1..6`:** certified rational intervals locating a positivity-loss crossing, together with numerical first-crossing values (`NUMERICAL`).
  - **Audit:** wrap-boundary theorem, 4D Gaussian `5/7` counterexample, and 4D Z2 Ising spin witness survive with the stated scope caveat (anisotropic direction-0 pair coarse algebra, non-gauge).
- **Still `OPEN`:** certified full `beta_W > 0` SU(2) character-truncated `D_block` spectra (requiring a positivity-preserving truncation/kernel or tail-controlled construction, now known to be possible at `beta_W = 2` with `J <= 1`), the actual 4D SU(2) Wilson uniform fibre-margin bound `lambda_min(D_block) >= lambda_0 > 0`, curvature-coupled hidden-mode exclusion, actual-Wilson `(F),(W),(S),(B),(H1),(SO)/(CM),(C)`, and the Clay/mass-gap targets. No finite-truncation positivity result is promoted to an actual-Wilson theorem.

---

## 6. Reproducibility and credits

- Run `python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib, deterministic, exact `Fraction`/integer certificates; no external files). Final log: **154 PASS / 0 FAIL**.
- Sections: **A** formal power-series verification of the SU(2) character coefficient formula and `c_{1/2}=2c_0'`; **B** exact `beta_W=2` coefficient enclosures, negativity of `N=1,3`, positivity of `N=2,4,5,6`, discriminant/min lower bound; **C** exact threshold sign brackets for `N=1..6`; **D** exact integer identities for the large-`beta` profile `P_r` at `x=-1,0` and `P_r(-1/2)` checks; **E** wrap-boundary arithmetic, Gaussian `5/7`, and scope consistency checks.
- Inputs credited (read-only): the exact SU(2) character expansion and product-Haar first-order rigidity of the prior small-torus work; the wrap-boundary theorem, exact rational 2D Z2 spectrum, and SU(2) truncation negativity observation of the prior boundary audit; the 4D Z2 Ising ordered-phase witness; the 4D positive local Gaussian counterexample. Standard external mathematics used: modified Bessel function series/asymptotics and Chebyshev polynomials; no external material copied.
- Public-safe: no slot identifiers, private paths, internal tool names, or private ledger paths are used in this report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
