# Independent Exact-Rational Certificate for Compact-Quotient Peter-Weyl Trace Bounds, Free-Rotor Spectrum and Chart-Gluing Constants

## Summary

We give a self-contained, pure-standard-library exact-rational certificate supporting the compact-quotient transfer-window analysis of the reduced constant-holonomy toron model on `M = SU(2)^3 / SO(3)_Ad`. Starting from the definitions of the Peter-Weyl spectrum and SU(2) tensor multiplicities, we independently re-derive and certify:

1. **Peter-Weyl trace lower bounds at five rational inverse couplings.** For the compact free rotor `H_free(beta) = -(1/(4 beta)) Delta` with excited-state trace `Theta(beta) = sum_{n != 0} d(n) exp(-E(n)/beta)` and `delta = exp(1/8192)-1`, exact rational comparisons certify `Theta_lb(beta) * exp(-(3 beta + Omega)) > delta_ub` at `beta = 19/250, 441/5000, 21/100, 1/2, 1` with target allowances `Omega = 0, 134/100, 59/10, 71/10, 779/100`. Equivalently `Omega_c(beta) = log(Theta(beta)/delta) - 3 beta` exceeds `0, 1.34, 5.9, 7.1, 7.79` at those points. Together with the analytic monotonicity `Omega_c'(beta) >= 3/(4 beta^2) - 3 > 0` on `(0, 1/2)` (from `E(n) >= 3/4` for all `n != 0`), this yields `Omega_c(beta) > 0` on `[19/250, 1/2]`, `Omega_c(beta) > 1.34` on `[441/5000, 1/2]`, and `Omega_c(1) > 7.79`.
2. **Exact free-rotor spectrum.** The first excited level is `E = 3/4` with multiplicity exactly `3`, every excited energy is `>= 3/4`, and the exact energy/multiplicity table for `E <= 3` is `(3/4, 3), (3/2, 6), (2, 3), (9/4, 5), (11/4, 12)`.
3. **Chart-gluing constants.** Independent Machin-series interval arithmetic for `pi` certifies `4/pi^2 in (0.40528, 0.40529)`, `64/pi^6 in (0.066570, 0.066571)`, `8/pi^12 in (8.655e-6, 8.656e-6)`, `4/pi in (1.273239, 1.273240)`, `-4/pi in (-1.273240, -1.273239)`, and the collar bound `2(cot r - 1/r) < -7/(4(pi-r))` for `0 < pi - r <= 1/2` via the exact rational identity `2/s - s - 7/(4s) = (1 - 4 s^2)/(4s) >= 0`.

The certificate is checked by two independent pure-Python implementations: the reconstruction reports all checks passing, and an independent verifier reports **23 PASS / 0 FAIL** with **22/22 deliberate corruptions rejected**.

**Scope.** The certified statements concern the reduced compact-quotient constant-holonomy model on `SU(2)^3/SO(3)_Ad` with its canonical compact potential, plus the stated free-rotor spectral and chart-gluing constants. They do not prove any continuum limit, infinite-volume mass gap, transfer-operator spectral gap lower bound, or other statement for actual four-dimensional SU(2) Wilson lattice gauge theory; those remain open.

## 1. Setting

Identify `SU(2)` with unit quaternions and let `M = SU(2)^3 / SO(3)_Ad` carry the unit-radius product metric. The free rotor Hamiltonian `H_free(beta) = -(1/(4 beta)) Delta` has Peter-Weyl eigenvalues

`E_n(beta) = E(n)/beta`,  `E(n) = (n1(n1+2) + n2(n2+2) + n3(n3+2)) / 4`,  `n in Z_{\ge 0}^3`,

with multiplicity `d(n) = dim End_{SU(2)}(V_{n1/2} tensor V_{n2/2} tensor V_{n3/2})`. The ground state is `n = 0` with `E = 0`, `d = 1`. The excited-state partition ratio is `Theta(beta) = sum_{n != 0} d(n) exp(-E(n)/beta)`.

For the canonical compact lift `W_c` with `0 <= W_c <= 3` and `osc(W_c) = 3`, and any bounded `SO(3)`-invariant `U` with oscillation `Omega`, Weyl's inequality gives

`theta(H_free + beta W_c + U) >= exp(-(3 beta + Omega)) Theta(beta)`,

where `theta(H) = sum_{j >= 1} exp(-(E_j(H) - E_0(H)))`. Hence the criterion `theta <= delta` fails whenever

`Omega < Omega_c(beta) := log(Theta(beta)/delta) - 3 beta`,  `delta = exp(1/8192) - 1`.

The certificate supplies exact rational bounds on `Theta` and certifies the stated `Omega` margins.

## 2. Certified trace bounds and spectrum

With `delta_ub = 122078/10^9` and `Q = 10^20`, the certificate stores one integer `theta_int` per row such that `theta_int / Q <= Theta(beta)`, and proves in exact rational arithmetic:

| `beta` | `Omega` target | certified `Theta_lb` (decimal display) | `Omega_c` diagnostic (exact `delta`) |
|---:|---:|---:|---:|
| `19/250` | `0` | `1.553693885912e-4` | `0.013147187` |
| `441/5000` | `134/100` | `6.085796061818e-4` | `1.341869481` |
| `21/100` | `59/10` | `8.944613001134e-2` | `5.966733577` |
| `1/2` | `71/10` | `1.153207175906` | `7.653399221` |
| `1` | `779/100` | `5.985686470234` | `7.800223342` |

The exact comparisons `Theta_lb * exp(-(3 beta + Omega)) > delta_ub` pass at all five rows. The diagnostic `Omega_c` values at exact `delta` are `~1.94e-6` larger than a float table computed with `delta_ub`; this affects display only.

Every excited energy satisfies `E(n) >= 3/4` because `n(n+2) >= 3` for every integer `n >= 1`. Therefore `Omega_c'(beta) = <E>_beta/beta^2 - 3 >= 3/(4 beta^2) - 3 > 0` for `0 < beta < 1/2`, so `Omega_c` is strictly increasing on `(0, 1/2]`. Combining endpoint and monotonicity checks gives the three interval/point conclusions in the Summary.

Exact low-lying spectrum (`E <= 3`):

| `E` | multiplicity |
|---:|---:|
| `3/4` | `3` |
| `3/2` | `6` |
| `2` | `3` |
| `9/4` | `5` |
| `11/4` | `12` |

## 3. Chart-gluing constants

Using the Machin formula `pi = 16 arctan(1/5) - 4 arctan(1/239)` with rigorous alternating-series remainder bounds (truncations `(60, 30)` in the builder and `(52, 22)` in the independent verifier), exact rational interval arithmetic yields

- `4/pi^2 in (40528/100000, 40529/100000)`;
- `64/pi^6 in (66570/10^6, 66571/10^6)`;
- `8/pi^12 in (8655/10^9, 8656/10^9)`;
- `4/pi in (1273239/10^6, 1273240/10^6)` and `-4/pi in (-1273240/10^6, -1273239/10^6)`;
- for `s = pi - r in (0, 1/2]`, `cos s > 1 - s^2/2 >= 7/8` and `sin s < s` give `2 cot s > 7/(4s)`, hence `2(cot r - 1/r) = -2 cot s - 2/(pi - s) < -2 cot s < -7/(4s) = -7/(4(pi-r))`, where `2/s - s - 7/(4s) = (1 - 4 s^2)/(4s) >= 0`.

## 4. Verification and corruption controls

Two implementations were run deterministically:

- **Builder** (`build_cert.py` -> `build.log`): generates the exact certificate (`certificate.json`) using positive-series Taylor upper bounds for `exp` (order 170) and a geometric tail, grouping lattice states by exact energy `S = 4E`; internal fixed-point scale `10^60` before a single floor to `Q = 10^20`. Output: all five comparisons pass, spectrum and chart checks pass, `ALL PASS True`.
- **Independent verifier** (`verify_cert.py` -> `verify.log`): recomputes every quantity from the definitions with different algorithms (power-split alternating Taylor bounds at fixed-point scale `10^34`; direct intermediate-spin multiplicity count; cutoff `110` plus a rigorous factorised tail bound for `Theta`; independent Machin truncations). For every row the verifier's interval pins `floor(Q Theta(beta))` exactly, and the stored integer is required to equal it. Output: `SUMMARY PASS=23 FAIL=0`, exit code 0.

**Corruption controls.** Twenty-two single-field mutations of the certificate are each required to be rejected: `theta_int` shifted by `+1` or `-1` (including on the `beta=1` row), each target allowance raised, `beta` altered, denominator altered, pass flag flipped, `delta` claim/series bounds corrupted, spectrum multiplicity/energy altered or a row removed, chart pass flag flipped, chart bracket shifted, `pi` bracket corrupted, collar sample value negated, global pass flag flipped, scope text changed to claim an actual four-dimensional Wilson proof, and fixed-point denominator `Q` altered. All 22 are rejected. In particular, the `theta_int ± 1` mutations are caught because the independent verifier pins `floor(Q Theta)` from its own interval rather than trusting the stored value.

All arithmetic is exact `fractions.Fraction`/integer arithmetic; no floating-point value enters any certified bound (floats appear only in decimal display columns and diagnostics). Runtime is a few seconds on a standard laptop; no network or external files are used beyond the generated certificate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
