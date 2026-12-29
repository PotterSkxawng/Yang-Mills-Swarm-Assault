# Reversed flux-weight hierarchy in the beta_eff=1 holonomy rotor: an exact cubic-symmetric counterexample

## Integrator card

- **Exact claims and labels:**
  1. **Model-class counterexample at `beta_eff = 1` (`COUNTEREXAMPLE`, holonomy-rotor model on `M = T^3/Z_2`, exact-arithmetic certified).** At `x = 1/(4 beta_eff) = 1/4`, the potential
     `U_c(theta) = c (cos 2theta_1 + cos 2theta_2 + cos 2theta_3)`, `c > 0`,
     is bounded, `pi`-periodic, Weyl-even and invariant under the full cubic group (coordinate permutations and independent coordinate sign flips). Its Weyl-even flux-sector bottoms satisfy, at `c = 1/2` and `c = 2`, the strict ordering
     `E_{0,0} < E_{w=2,0} < E_{w=1,0} < E_{w=3,0}`,
     with certified margins `E_{w=1,0} - E_{w=2,0} >= 0.406` at `c = 1/2` and `>= 1.639` at `c = 2`. In particular the flux weight hierarchy `E_{w=1,0} < E_{w=2,0} < E_{w=3,0}` is false in this model class at `beta_eff = 1`. The zero-flux vacuum ordering `E_{0,0} < E_{e,0}` (`e != 0`) is preserved.
  2. **Exact Weyl-even reduction theorem (`PROVED`, finite-volume algebra).** For separable `U_c`, the Weyl-even sector bottoms are exact minima of sums of four one-dimensional tridiagonal block bottoms `lambda_{c0}, lambda_{s0}, lambda_{c1}, lambda_{s1}`:
     `E_{000} = min(3 lambda_{c0}, lambda_{c0} + 2 lambda_{s0})`,
     `E_{w1} = min(lambda_{c1} + 2 lambda_{c0}, lambda_{c1} + 2 lambda_{s0}, lambda_{s1} + lambda_{s0} + lambda_{c0})`,
     `E_{w2} = min(2 lambda_{c1} + lambda_{c0}, 2 lambda_{s1} + lambda_{c0}, lambda_{s1} + lambda_{c1} + lambda_{s0})`,
     `E_{w3} = min(3 lambda_{c1}, 2 lambda_{s1} + lambda_{c1})`.
     The mechanism is the global Weyl projection: for `c > 0` the one-dimensional odd-momentum ground state is the W-odd `sin`-like state (`lambda_{s1} < lambda_{c1}`), which cannot appear alone in a globally W-even function; weight-1 sectors must pay either the excited W-even state `lambda_{c1}` or the expensive even-momentum W-odd state `lambda_{s0}`, while weight-2 sectors can use two W-odd `lambda_{s1}` factors together with `lambda_{c0}`.
  3. **Exact rational certification (`PROVED`, exact `Fraction` Sturm sequences + tail bounds).** Truncating each one-dimensional block at `K = 120` and using `lambda_min(infinite) >= lambda_min(T_K) - e_{K-1}^2 / (d_K - c)` gives rigorous closed intervals (tail budget `< 7e-5` at `c=2`, `< 5e-6` at `c <= 1/2`). At `c = 2`: `E_0 in [-3.2105975, -3.2103891]`, `E_{w2} in [-3.1999284, -3.1997212]`, `E_{w1} in [-1.5609652, -1.5607574]`, `E_{w3} in [-1.5502960, -1.5500894]`. At `c = 1/2`: `E_0 in [-0.3413670, -0.3413540]`, `E_{w2} in [-0.1689220, -0.1689091]`, `E_{w1} in [0.2371947, 0.2372077]`, `E_{w3} in [0.4096397, 0.4096526]`.
  4. **Sharp phase boundary for the separable family (`NUMERICAL` constant; sign certified at rational points).** `E_{w2} = E_{w1}` at `c_* = 0.174475179212...` (oscillation `Omega_* = 6 c_* = 1.046851075272...`). For `0 < c < c_*` the hierarchy `E_{w1} < E_{w2} < E_{w3}` holds (certified at `c = 1/10`, `17/100`); for `c > c_*` the reversal `E_{w2} < E_{w1}` holds (certified at `c = 9/50`, `1/5`, `1/2`, `2`).
  5. **Consequence for the flux/twist sector programme (`OBSTRUCTION`, sharp, route-level).** The inherited `beta_eff = 1` min-max obstruction showed only that a *sufficient certificate* (interval separation) needs `Omega < x/2 = 1/8`, whereas `X <= c` forces `Omega >= L + log 3 - x = 9.85946460017...`. The present counterexample shows that the model-level implication itself fails: admissible Weyl-even cubic-symmetric rotor potentials at `x = 1/4` violate the weight hierarchy both below (`c = 1/2`, `Omega = 3`) and above (`c = 2`, `Omega = 12 > 9.8594646`) the trace-forced oscillation ceiling. Hence no argument using only boundedness, `pi`-periodicity, Weyl-evenness, cubic symmetry and finite oscillation of a holonomy-rotor potential can establish the actual-Wilson weight hierarchy at `beta_eff = 1`; a holonomy-reduction proof needs additional Wilson-specific structure of the effective potential (excluding reversed-hierarchy Fourier profiles) or must bypass the rotor model.
  6. **Additional non-separable S3-symmetric witnesses (`NUMERICAL`, Fourier convergence cross-check).** `U_diag = -2 cos 2(theta_1+theta_2+theta_3)` gives `E_0 < E_{w3} < E_{w1} < E_{w2}` (`E_{w3} - E_{w2} = -0.1146`); `U_wave = -2 cos 2(theta_1+theta_2)` gives `E_0 < E_{w2} < E_{w1} < E_{w3}` (`E_{w2} - E_{w1} = -0.0929`); `U_pairs = -(3/2) sum_{i<j} cos 2(theta_i+theta_j)` gives `E_0 < E_{w2} < E_{w1} < E_{w3}` (`E_{w2} - E_{w1} = -0.0113`). All values are stable from Fourier cutoff `K^2 = 45` to `85`.
- **Scope:** every claim above concerns the reduced holonomy-rotor model on `M = T^3/Z_2` at `x = 1/4`; items 1-3 are exact statements about that model with exact rational certificates, items 4 and 6 carry their stated numerical labels. Nothing here is an actual 4D SU(2) Wilson theorem, value, or counterexample. Actual-Wilson principal-box gaps `E_{e,0}` and flux-vacuum weight ordering at `beta ~ 1` remain `OPEN`.
- **Constants:** inherited `c_tuned = 1/8192`, `delta = e^{1/8192} - 1 = 1.2207776338377107e-4`, `L = log(1/delta) = 9.010852311502157`, `L + log 3 = 10.109464600170267`, `x = 1/4`, `x/2 = 1/8`, `Omega_forced = L + log 3 - x = 9.859464600170267`, `beta_* = 3/(8(L+log3)) = 0.03709395253173785`. New constants: `c_* = 0.174475179212...`, `Omega_* = 6 c_* = 1.046851075272...`; certified interval tables in §3 and `checks.log`.
- **Files:** `REPORT.md` (this file), `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log` (`SUMMARY PASS=52 FAIL=0`, `ALL CHECKS PASSED`), `CLAIM.md`.
- **One-line public summary:** At `beta_eff = 1` the holonomy rotor with the cubic-symmetric potential `c sum_j cos 2theta_j` reverses the flux weight hierarchy (`E_{w=2,0} < E_{w=1,0}`), certified in exact rational arithmetic, obstructing the holonomy-reduction route to Wilson sector-gap ordering.
- **Opening exploited:** the inherited holonomy-rotor model and its `beta_eff = 1` min-max obstruction; the Weyl-even sector dictionary on `T^3/Z_2`. New opening: separable cubic-symmetric rotor potentials, where the global Weyl projection is not a tensor product of per-coordinate projections and therefore forbids a single odd-momentum W-odd factor in weight-1 sectors while allowing a pair of them in weight-2 sectors.
- **Ledger item moved:** C04-L2 (actual-Wilson sector gaps `E_{e,0}` and flux-vacuum ordering at `beta ~ 1`). Status change: the holonomy-rotor model at `beta_eff = 1` is shown to admit reversed flux-weight ordering for an explicit bounded `pi`-periodic Weyl-even cubic-symmetric potential, so the holonomy-reduction route is obstructed at the model level (not only at the level of the inherited sufficient min-max certificate). Actual-Wilson `E_{e,0}` and weight ordering stay `OPEN` with a sharpened missing-input statement.

---

## 1. Setting, conventions and inherited state

Let `M = T^3/Z_2` be the Weyl-orbit holonomy torus with coordinates `theta in [0,2pi)^3` modulo global inversion `theta -> -theta` (Weyl-even functions) and centre shifts `theta_j -> theta_j + pi` (`pi`-periodic potentials). At `beta_eff = 1` the rotor Hamiltonian is

  `H = -x Delta + U`,   `x = 1/(4 beta_eff) = 1/4`,

with `U` bounded, `pi`-periodic and Weyl-even. Its flux sectors are indexed by `e in K = Z_2^3`: in the Fourier basis on the cube `[0,2pi)^3`, sector `e` consists of momenta `m in Z^3` with `m_j == e_j (mod 2)`, one Weyl-even cosine state per orbit `{m,-m}` (and the singleton `m=0` for `e=0`). Let `E_{e,0}` be the absolute bottom of `H` in sector `e`, and for cubic-symmetric `U` let

  `E_{w,0} := E_{e,0}` for any `e` of Hamming weight `w in {1,2,3}`

(the three weight-1 sectors are isospectral, as are the three weight-2 sectors). For `U = 0`, `E_{e,0} = x |e| = h(e) x`, i.e. `0, 0.25, 0.25, 0.50, 0.75` for weights `0,1,2,3`.

The inherited finite-N ordering result (positivity-improving Wilson kernel and Perron-Frobenius) proves `E_{e,0} > E_{0,0}` for actual finite-N Wilson. The inherited holonomy-min-max obstruction at `beta_eff = 1` shows that certifying the strict weight hierarchy `E_{w=1,0} < E_{w=2,0} < E_{w=3,0}` through the two-sided bound `|(E_{e,0}-E_{0,0}) - h(e) x| <= Omega` needs `Omega < x/2 = 0.125`; with `X <= c` the orbit budget forces `E_{w=1,0} >= L + log 3` and hence `Omega >= L + log 3 - x = 9.85946460017...`. The question left open was whether the rotor model itself still forces the hierarchy at `x = 1/4` once the min-max certificate is abandoned. The counterexample below answers this negatively.

**Important convention remark (Weyl projection).** The physical holonomy Hilbert space consists of W-even functions. For a separable potential, the W-even subspace is *not* the tensor product of the per-coordinate W-even subspaces: a product of an even number of per-coordinate W-odd states is globally W-even, while a single W-odd factor is not. This is the mechanism behind the reversal; computations in the full momentum-parity blocks of `T^3` (without the global Weyl projection) miss it.

---

## 2. Exact Weyl-even reduction for `U_c(theta) = c sum_j cos 2theta_j`

Let `c > 0` and `U_c(theta) = c (cos 2theta_1 + cos 2theta_2 + cos 2theta_3)`. Then `U_c` is bounded (`|U_c| <= 3c`), `pi`-periodic in every coordinate, Weyl-even, invariant under all coordinate permutations and under independent sign flips `theta_j -> -theta_j`; its oscillation is exactly `Omega = osc U_c = 6c` (maximum `3c` at `theta = 0`, minimum `-3c` at `theta = (pi/2, pi/2, pi/2)`).

Since `U_c` is a sum of one-coordinate potentials,

  `H = h (x) I (x) I + I (x) h (x) I + I (x) I (x) h`,   `h = -(1/4) d^2/dtheta^2 + c cos 2theta` on `[0,2pi)`

and the global inversion is `W = W_1 W_2 W_3` (product of the one-dimensional inversions). Therefore `H` is diagonal in the tensor products of the four one-dimensional blocks labelled by momentum parity `p in {0,1}` (`m == p mod 2`) and inversion parity `c` (cosine, W-even) or `s` (sine, W-odd):

  `lambda_{c0}` = bottom of `h` on even-momentum cosine states `1, cos 2theta, cos 4theta, ...`;
  `lambda_{s0}` = bottom of `h` on even-momentum sine states `sin 2theta, sin 4theta, ...`;
  `lambda_{c1}` = bottom of `h` on odd-momentum cosine states `cos theta, cos 3theta, ...`;
  `lambda_{s1}` = bottom of `h` on odd-momentum sine states `sin theta, sin 3theta, ...`.

**Theorem 2.1 (reduction; `PROVED`).** For `H = -x Delta + U_c` at `x = 1/4` on the Weyl-even space, the sector bottoms are

  `E_{000} = min(3 lambda_{c0}, lambda_{c0} + 2 lambda_{s0})`,
  `E_{w1} = min(lambda_{c1} + 2 lambda_{c0}, lambda_{c1} + 2 lambda_{s0}, lambda_{s1} + lambda_{s0} + lambda_{c0})`,
  `E_{w2} = min(2 lambda_{c1} + lambda_{c0}, 2 lambda_{s1} + lambda_{c0}, lambda_{s1} + lambda_{c1} + lambda_{s0})`,
  `E_{w3} = min(3 lambda_{c1}, 2 lambda_{s1} + lambda_{c1})`.

**Proof.** A product of three one-dimensional block states is globally W-even iff the number of W-odd (sine) factors is even; the parity sector `e` fixes the momentum parity `e_j` in coordinate `j`; energy is additive. Enumerating the tuples with even sine count gives the displayed minima. The set of all such products is a complete basis of the Weyl-even space (the Fourier cosine basis on `T^3/Z_2` splits into these tensor products). QED.

**Mechanism.** For `c > 0` the minima of `c cos 2theta` sit at `theta = pi/2, 3pi/2`. On odd-momentum cosine states (`cos((2j+1)theta)`) the function vanishes at both minima, whereas odd-momentum sine states (`sin((2j+1)theta)`) can be nonzero there; hence `lambda_{s1} < lambda_{c1}` while `lambda_{c1}` is pushed up. Weight-1 sectors (one odd-momentum coordinate, two even-momentum coordinates) cannot use a single sine factor (globally W-odd); they must pay either `lambda_{c1} + 2 lambda_{c0}` or `lambda_{s1} + lambda_{s0} + lambda_{c0}` with the expensive even-momentum sine bottom `lambda_{s0}`. Weight-2 sectors (two odd-momentum coordinates, one even-momentum coordinate) can use two sine factors `2 lambda_{s1} + lambda_{c0}`, which is globally W-even. As soon as `2 lambda_{s1} + lambda_{c0} < lambda_{c1} + 2 lambda_{c0}` (and the other two weight-1 expressions), the hierarchy reverses. At `c = 2`: `lambda_{c0} = -1.070129...`, `lambda_{s0} = 0.686720...`, `lambda_{c1} = 0.579502...`, `lambda_{s1} = -1.064796...`, so `E_{w2} = 2 lambda_{s1} + lambda_{c0} = -3.199721... < E_{w1} = lambda_{c1} + 2 lambda_{c0} = -1.560757...`.

**Block matrices.** In the orthonormal real bases (`1/sqrt(2pi)`, `cos(m theta)/sqrt(pi)`, `sin(m theta)/sqrt(pi)`) the four one-dimensional operators are symmetric tridiagonal:

- `c0` (indices `j >= 0`, functions `1, cos 2theta, cos 4theta, ...`): diagonal `d_0 = 0`, `d_j = j^2` (`j >= 1`); off-diagonal `e_0 = c/sqrt(2)`, `e_j = c/2` (`j >= 1`).
- `c1` (indices `j >= 0`, functions `cos((2j+1)theta)`): `d_j = (2j+1)^2/4 + (c/2 if j=0 else 0)`; `e_j = c/2`.
- `s0` (indices `j >= 0`, functions `sin((2j+2)theta)`): `d_j = (j+1)^2`; `e_j = c/2`.
- `s1` (indices `j >= 0`, functions `sin((2j+1)theta)`): `d_j = (2j+1)^2/4 - (c/2 if j=0 else 0)`; `e_j = c/2`.

(The only irrational off-diagonal is `e_0 = c/sqrt(2)` in `c0`; its square is rational, and the characteristic polynomials and Sturm sequences depend only on `e_j^2`.)

---

## 3. Exact rational certification of the reversal

**Truncation and tail bound.** For a symmetric tridiagonal matrix with diagonal `d_j` and off-diagonal squares `e_j^2`, let `T_K` be the principal `K x K` compression (`j = 0,...,K-1`). Then:

1. `lambda_min(T_K) >= lambda_min(T_infinite)` (compression minimum is an upper bound).
2. For the tail block (`j >= K`): `Q H Q >= mu_C I` with `mu_C = d_K - c`. Indeed for vectors supported on `j >= K`, the quadratic form is `sum_j d_j x_j^2 + 2 sum_j e_j x_j x_{j+1} >= sum_j (d_j - |e_{j-1}| - |e_j|) x_j^2`; for `j >= K >= 1` one has `|e_j| <= c/2`, the diagonals are nondecreasing, so `d_j - |e_{j-1}| - |e_j| >= d_K - c`.
3. Schur-complement bound: `lambda_min(H_infinite) >= lambda_min(T_K) - e_{K-1}^2 / mu_C`.

For each block, `lambda_min(T_K)` is bracketed by exact rational bisection using the Sturm/LDL sign count of `T_K - q I`: the count of negative pivots of `d_1 - q`, `d_i - q - e_{i-1}^2/(...)` equals the number of eigenvalues strictly below `q`. All arithmetic uses `fractions.Fraction`; no floating point or rounding error enters the enclosures. `checks.py` uses `K = 120` (tail budgets `< 5e-6` for `c <= 1/2` and `< 7e-5` for `c = 2`).

**Certified results** (`checks.log`; intervals are outward enclosures; `E2-E1` means `E_{w2} - E_{w1}`):

| `c` | `E_0` | `E_{w1}` | `E_{w2}` | `E_{w3}` | `E_{w2} - E_{w1}` |
|---:|---|---|---|---|---|
| `1/10` | `[-0.0149355, -0.0149350]` | `[0.2887613, 0.2887619]` | `[0.3925831, 0.3925836]` | `[0.6962799, 0.6962804]` | `[+0.1038212, +0.1038223]` |
| `17/100` | `[-0.0428175, -0.0428160]` | `[0.3026867, 0.3026882]` | `[0.3088036, 0.3088051]` | `[0.6543078, 0.6543093]` | `[+0.0061154, +0.0061184]` |
| `9/50` | `[-0.0479326, -0.0479309]` | `[0.3038099, 0.3038116]` | `[0.2962796, 0.2962813]` | `[0.6480221, 0.6480237]` | `[-0.0075320, -0.0075286]` |
| `1/5` | `[-0.0589890, -0.0589870]` | `[0.3054200, 0.3054220]` | `[0.2708259, 0.2708280]` | `[0.6352349, 0.6352370]` | `[-0.0345961, -0.0345920]` |
| `1/2` | `[-0.3413670, -0.3413540]` | `[0.2371947, 0.2372077]` | `[-0.1689220, -0.1689091]` | `[0.4096397, 0.4096526]` | `[-0.4061297, -0.4061038]` |
| `2` | `[-3.2105975, -3.2103891]` | `[-1.5609652, -1.5607574]` | `[-3.1999284, -3.1997212]` | `[-1.5502960, -1.5500894]` | `[-1.6391710, -1.6387560]` |

From the table:

- `c = 1/10` and `c = 17/100`: `E_0 < E_{w1} < E_{w2} < E_{w3}` rigorously (hierarchy holds below threshold).
- `c = 9/50`, `1/5`, `1/2`, `2`: `E_{w2} < E_{w1}` rigorously (hierarchy reversed).
- `c = 1/2`: `E_0 < E_{w2} < E_{w1} < E_{w3}` (`E_{w1} - E_{w2} >= 0.4061037`).
- `c = 2`: `E_0 < E_{w2} < E_{w1} < E_{w3}` (`E_{w1} - E_{w2} >= 1.6387560`).

In particular, at both `c = 1/2` and `c = 2` the vacuum sector is still strictly lowest, while the weight-2 sector is strictly below the weight-1 sector. The `c = 1/2` and `c = 2` certified orderings are exact consequences of rational arithmetic, not numerical estimates.

**Critical coupling (`NUMERICAL` constant, sign certified at rationals).** A float implementation of the same four blocks (bisection on the Sturm count) gives the unique root of `E_{w2}(c) = E_{w1}(c)`:

  `c_* = 0.174475179212...`,   `Omega_* = 6 c_* = 1.046851075272...`.

At `c_*`, the blocks are `(lambda_{c0}, lambda_{s0}, lambda_{c1}, lambda_{s1}) = (-0.015023569, 0.997464540, 0.333264424, 0.159120427)` and `E = (-0.045070708, 0.303217285, 0.303217285, 0.651505278)`. The rational brackets `c = 17/100 < c_* < 9/50` are certified in exact arithmetic by the table above.

---

## 4. Relation to the inherited `beta_eff = 1` obstruction

1. **Inherited min-max certificate.** The inherited two-sided bound `|(E_{e,0} - E_{0,0}) - h(e)x| <= Omega` certifies the strict weight hierarchy when `Omega < x/2 = 0.125`; both `Omega = 3` (`c = 1/2`) and `Omega = 12` (`c = 2`) lie far outside this window. So the counterexample does not contradict the inherited positive statement; it shows that the positive statement is only a small-oscillation result and that the model class contains reversed-hierarchy potentials at large oscillation.
2. **Compatibility with the `X <= c` forced oscillation.** The inherited trace-budget argument shows that under `X <= c` at `beta_eff = 1`, any effective potential must have `Omega >= L + log 3 - x = 9.85946460017...`. The `c = 2` counterexample has `Omega = 12 > 9.8594646`, i.e. it lies in the oscillation range that the `X <= c` hypothesis forces (and at `c = 2` it satisfies the inherited two-sided bound: `|(E_{w1}-E_0)-x| = 1.3996`, `|(E_{w2}-E_0)-2x| = 0.4893`, `|(E_{w3}-E_0)-3x| = 0.9103`, all `<= 12`). Thus the failure is not an artifact of an "impossibly large" or disallowed oscillation. The `c = 1/2` witness shows the reversal already occurs below the forced ceiling (`Omega = 3`).
3. **Sharpened obstruction to the holonomy-reduction route.** The inherited obstruction was certificate-level: at `beta_eff = 1` the sufficient min-max inequality cannot hold under `X <= c`. The present result is model-level: *no* statement of the form "every bounded `pi`-periodic Weyl-even (even fully cubic-symmetric) potential on `T^3/Z_2` at `x = 1/4` yields `E_{w=1,0} < E_{w=2,0} < E_{w=3,0}`" is true. Therefore any holonomy-reduction proof of the Wilson weight hierarchy must supply Wilson-specific information about the effective potential `V_eff` at `beta_eff = O(1)` that excludes the reversed-hierarchy class (for example, control of its Fourier profile/sign structure), or it must use a non-holonomy Wilson-specific spectral route.
4. **What is not claimed.** The zero-flux vacuum ordering `E_{0,0} < E_{e,0}` (on `T^3/Z_2` the global ground state is W-even and lies in `e = 0`) is not violated by any witness here; the reversed part is the ordering among nonzero flux weights. No statement is made about actual 4D SU(2) Wilson dynamics, where `E_{e,0}` and the weight hierarchy remain `OPEN`.

---

## 5. Independent three-dimensional Fourier cross-check

To verify the reduction and the Weyl-projection identification independently of the one-dimensional derivation, `checks.py` also constructs the Weyl-even sector Hamiltonian directly in the three-dimensional Fourier orbit basis `{(|m> + |-m>)/sqrt(2)}` (one state per orbit `{m,-m}`, momentum parity `m == e mod 2`, kinetic cutoff `|m|^2 <= K^2`) and computes the lowest eigenvalue by deterministic Lanczos. The matrix elements used are

  `<cos m|U|cos m'> = Uhat_{m-m'} + Uhat_{m+m'}` (`m,m' != 0`),
  `<cos m|U|cos m> = Uhat_0 + Uhat_{2m}`, `<1|U|cos m> = sqrt(2) Uhat_m`,

with `Uhat_{+-2e_j} = c/2`. For `c = 1/2` and `c = 2` the direct three-dimensional values at cutoffs `K^2 = 45` and `K^2 = 85` coincide with the exact one-dimensional reduction at the four cubic representatives:

| `c` | sector | 3D `K^2=45` | 3D `K^2=85` | 1D reduction |
|---:|---|---:|---:|---:|
| `1/2` | `(0,0,0)` | `-0.341354` | `-0.341354` | `-0.341360` |
| `1/2` | `(1,0,0)` | `+0.237208` | `+0.237208` | `+0.237201` |
| `1/2` | `(1,1,0)` | `-0.168909` | `-0.168909` | `-0.168916` |
| `1/2` | `(1,1,1)` | `+0.409653` | `+0.409653` | `+0.409646` |
| `2` | `(0,0,0)` | `-3.210140` | `-3.210389` | `-3.210493` |
| `2` | `(1,0,0)` | `-1.559379` | `-1.560756` | `-1.560861` |
| `2` | `(1,1,0)` | `-3.199034` | `-3.199721` | `-3.199825` |
| `2` | `(1,1,1)` | `-1.548552` | `-1.550088` | `-1.550193` |

(1D reduction entries are the midpoints of the outward rational intervals; agreement is within `2e-3`, the residual being the `K^2` truncation of the 3D check.) This independently confirms the sector assignment and the Weyl-even projection.

---

## 6. Additional non-separable S3-symmetric witnesses (`NUMERICAL`)

The reversal is not tied to separability or to the particular one-dimensional mechanism. Using the same three-dimensional Weyl-even Fourier engine at `K^2 = 45` and `85` (values stable to `< 5e-3`), three non-separable S3-symmetric potentials also reverse the hierarchy:

| potential | `K^2=85` `(E_0, E_{w1}, E_{w2}, E_{w3})` | gaps `(w1-w0, w2-w1, w3-w2)` | reversed ordering |
|---|---|---|---|
| `-2 cos 2(theta_1+theta_2+theta_3)` | `(-0.572569, -0.366364, -0.276430, -0.391067)` | `(+0.206205, +0.089933, -0.114637)` | `E_0 < E_{w3} < E_{w1} < E_{w2}` |
| `-2 cos 2(theta_1+theta_2)` | `(-0.756978, -0.602428, -0.695330, -0.445330)` | `(+0.154550, -0.092902, +0.250000)` | `E_0 < E_{w2} < E_{w1} < E_{w3}` |
| `-(3/2) sum_{i<j} cos 2(theta_i+theta_j)` | `(-1.488501, -1.421041, -1.432345, -1.406939)` | `(+0.067460, -0.011304, +0.025406)` | `E_0 < E_{w2} < E_{w1} < E_{w3}` |

These witnesses are numerical cross-checks only; the rigorous theorem and exact rational certificates are those of Sections 2-3. Their role is to show that the obstruction is robust across separable and non-separable S3-symmetric families.

---

## 7. Ledger status and exact missing Wilson input

- **C04-L2 (actual-Wilson sector gaps `E_{e,0}` and flux-vacuum ordering at `beta ~ 1`):** the actual-Wilson target stays `OPEN`. The route status changes sharply:
  - inherited finite-N spectral ordering (`E_{0,0} < E_{e,0}`) remains `PROVED` for actual finite-N Wilson;
  - the holonomy-reduction route to the strict weight hierarchy `E_{w=1,0} < E_{w=2,0} < E_{w=3,0}` at `beta_eff = 1` is now obstructed at the model level by an exact cubic-symmetric counterexample in the bounded `pi`-periodic Weyl-even rotor (`COUNTEREXAMPLE`, model class), not only at the level of the inherited sufficient min-max certificate.
- **Exact missing Wilson input:** to prove the actual-Wilson weight hierarchy at `beta ~ 1` one now needs either (a) Wilson-specific structural control of the nonperturbative effective holonomy potential `V_eff` at `beta_eff = O(1)` that excludes reversed-hierarchy Fourier profiles (or a derivation of its exact form), or (b) a direct Wilson-specific spectral/transfer-matrix input not routed through the bounded-potential holonomy-rotor model at `x = 1/4`. Neither is proved here.
- **Scope guard:** no actual 4D SU(2) Wilson value, gap, ordering, or counterexample is claimed; all counterexamples are in the reduced holonomy-rotor model on `T^3/Z_2` at `x = 1/4`.

---

## 8. Labels (stated once)

- `PROVED`: exact Weyl-even reduction Theorem 2.1 for `U_c = c sum_j cos 2theta_j` at `x = 1/4`; exact rational block enclosures (Sturm sequences plus tail bound) and the certified orderings at `c = 1/10, 17/100, 9/50, 1/5, 1/2, 2`; oscillation identity `osc U_c = 6c`; constants `x = 1/4`, `x/2 = 1/8`, `Omega_forced = 9.85946460017...`, `beta_* = 0.0370939525...`.
- `COUNTEREXAMPLE` (holonomy-rotor model at `beta_eff = 1`, exact-arithmetic certified; not actual Wilson): the Weyl-even cubic-symmetric potential `U_c` with `c = 1/2` or `c = 2` violates `E_{w=1,0} < E_{w=2,0} < E_{w=3,0}`; `E_{w=2,0} < E_{w=1,0}` with margins `>= 0.406` and `>= 1.639`.
- `NUMERICAL`: critical coupling `c_* = 0.174475179212...`, `Omega_* = 1.046851075272...`; 3D Fourier cross-check values; additional non-separable S3-symmetric witnesses.
- `OBSTRUCTION` (route-level, follows from the counterexample): the bounded `pi`-periodic Weyl-even holonomy-rotor model at `x = 1/4` does not imply the flux weight hierarchy; holonomy-reduction proofs need additional Wilson-specific structure of `V_eff`.
- `OPEN`: actual 4D SU(2) Wilson sector bottoms `E_{e,0}`, flux-vacuum weight ordering, principal-box/continuum values, and the nonperturbative `V_eff` at `beta_eff = O(1)`.

---

## 9. Reproducibility

From the report directory, pure Python 3 standard library, deterministic, reads no files:

```
python3 checks.py > checks.log
```

Output sections of `checks.py` (`checks.log`: `SUMMARY PASS=52 FAIL=0`, `ALL CHECKS PASSED`):

- `S0`: inherited constants `c_tuned = 1/8192`, `delta`, `L`, `L + log 3`, `x = 1/4`, `x/2`, `Omega_forced`, `beta_*`.
- `S1/S2`: exact rational block enclosures at `c = 1/10, 17/100, 9/50, 1/5, 1/2, 2` and all certified orderings.
- `S3`: critical coupling `c_*` by float bisection and sign checks.
- `S4`: direct 3D Weyl-even Fourier Lanczos cross-check at `c = 1/2, 2`.
- `S5`: oscillation constants, inherited min-max consistency, vacuum ordering, small-`c` expansion sanity check.
- `S6`: additional non-separable S3-symmetric witnesses at `K^2 = 45, 85`.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
