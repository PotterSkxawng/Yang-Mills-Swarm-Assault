# Referee verdict: nonperturbative holonomy and toron potential at beta_eff = O(1)

**Deliverables:** this verdict card, `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log`.

**Labels used:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, `OPEN`.

---

## 0. Verdict card (at a glance)

1. **Exact target window (`PROVED` theta algebra; `NUMERICAL` roots).** At beta_eff = 1 the free-rotor thresholds are
   `Omega_crit^0(1) = 9.837231` (zero-flux) and `Omega_crit(1) = 12.091537` (all sectors).
   The exact window is **9.84-12.09**: `Omega_crit(1) = 12.091537` rounds to 12.09, not 12.12.
2. **Independent replication: PASS (`NUMERICAL`; all assertions in `checks.py` pass).** Re-derived independently from the free-rotor theta functions and a variable-split Ewald representation:
   - theta/free-rotor table and crossings: `x* = 10.1095459776`, `beta_eff* = 0.0247291026`; `Omega_crit = 12.091537 (9.837231 zero-flux)` at beta_eff = 1; `10.64688 (7.76980)` at 0.4; `13.14599 (11.00892)` at 2; `15.56741 (13.48298)` at 10.
   - oscillator thresholds: `omega_F = 5.4013313223`, `K_F/beta = 58.348760`; `omega_G = 10.1095459809`, `K_G/beta = 204.405840` (note `omega_G - x* = 3.3e-9` from first-shell dominance).
   - Cube thresholds recomputed from the earlier criterion: `K_cube(B0) = 8.522612` at beta = 1; `K_cube(E) = 3.019663` at beta = 1; `y* = 0.007353207196`.
   - exact one-loop continuum holonomy potential `U_1l(d) = (1/pi^2) sum_{m!=0}(1-cos 2pi m.d)/|m|^4`:
     `U_1l(1/2,1/2,1/2) = 2.066494151`, `U_1l(0) = 0`; `Omega_1l = 2.066494151`; `U_1l <= 2 Z_3(2)/pi^2 = 3.35015` (`Z_3(2)=16.532316`); cusp ratio `U_1l(eps,0,0)/(2 pi eps) -> 0.99991` at eps=1e-4; crossings `Omega_1l = Omega_crit` at beta_eff = 0.031081 (all) and 0.124322 (zero-flux).
   - sector/model tables and budget: all entries of `TORON_POTENTIAL.md` reproduced (instanton, thin vortex, massive K_2 Casimir, glueball exchange, residual targets `10.0250` all / `7.7707` zero-flux at beta = 1; `sum_all = 6.5864 < 12.0915` at beta = 1).
3. **Verdict on the target (`OPEN` for actual 4D SU(2) Wilson).** Independent replication **confirms the reduced-model obstruction** and **does not produce a lift**. No controlled calculation derives the full Wilson holonomy potential `V_eff^(s)` at beta_eff = O(1); the obstruction in `TORON_POTENTIAL.md` is `PROVED-CONDITIONAL` on the principal holonomy reduction and stated model forms. The free rotor is a `COUNTEREXAMPLE` to `(B0)` only in the reduced model (`QUOTE` `TORON_POTENTIAL.md`). No unconditional counterexample to actual Wilson `(B_tun)`/`(B0)`/`E` and no breakthrough claim is made.
4. **What a lift would require (sharp residual; `PROVED-CONDITIONAL` on the reduction).** At beta_eff = 1 any nonperturbative remainder `V_X` must supply `osc(V_X) >= 10.0250` (all sectors) or `>= 7.7707` (zero-flux), on top of `Omega_1l = 2.0665`; a localized harmonic well needs curvature `k >= 58.35 beta_eff` at an inversion-fixed point (`204.4 beta_eff` generic). The controlled one-loop + instanton + thin-vortex + glueball model budget stays below threshold on beta_eff in [0.1,2] (shortfall factors 1.6-3.9; at beta = 0.05 the model sum exceeds threshold only where every semiclassical model is invalid and the free rotor still fails).
5. **No route kill, no breach.** The question remains `OPEN` on the actual-Wilson side; the surviving statement is the conditional budget obstruction plus the constant-mode obstruction recorded in the companion working report. No new theorem about actual Wilson follows from this verdict card.

---

## 1. Independent replication detail

All computations are in the accompanying deterministic check script (pure Python 3 stdlib; exit 0, all assertions pass; ~12 s CPU in this run). The method deliberately differs from `TORON_POTENTIAL.md` where possible:

- **Theta functions.** `theta3(x)` uses the direct sum for `x >= pi` and modular transform for `x < pi`; `theta_free = (theta3^3 - 1)/2` is cross-checked against brute-force 3D orbit sums at `x = 0.1, 0.25, 1.0, 2.5` (relative differences `<= 2.3e-14`). The zero-flux identity `theta_free^0(x) = theta_free(4x)` holds to machine precision. The threshold root is solved in `log1p(theta_free)` against `1/8192` (so `theta_free = delta = expm1(1/8192)`), giving `x* = 10.1095459776`.
- **One-loop potential.** The variable-split Ewald representation is derived from scratch:
  `U_T(d) = (1/pi^2) sum_{m!=0}(1-cos 2pi m.d) Gamma(2, pi^2|m|^2/T)/|m|^4 - sqrt(pi/T) sum_n [g(T|n+d|^2) - g(T n^2)]`,
  with `g(a) = 2 e^(-a) - 2 sqrt(pi a) erfc(sqrt(a))`. At `T=1` it reduces to the Poisson form used in `TORON_POTENTIAL.md`. Evaluations at `T=0.75, 1.0, 1.5` with different cutoffs agree to `< 5e-9` at all test points (`(1/2,1/2,1/2)`, `(1/2,1/4,0)`, `(1/4,1/4,1/4)`, `(0.37,0.19,0.43)`, etc.). Periodicity `d -> d + e_i` and evenness `d -> -d` hold to `<1e-10`; `U(0)=0` to `<1e-14`.
- **Direct winding cross-check.** At `d=(1/2,1/2,1/2)` only odd `m1+m2+m3` contribute; partial cube sums up to `R=80` plus the continuum tail `4/(pi R)` approach the Ewald value `2.066494151`. `Z_3(2)` direct cube sums extrapolate to `16.5318` (reported `16.532316`), confirming the rigorous upper bound `2 Z_3(2)/pi^2`.
- **Global maximum.** Scan over `[0,1/2]^3` (`N=10`), local refinement on `[0.4,0.5]^3`, and boundary-face scans all give maximum `2.066494151` at `(1/2,1/2,1/2)` and minimum `0` at `(0,0,0)`. The coordinate-reflection symmetry used to restrict to `[0,1/2]^3` was checked numerically (`U(0.7,0.2,0.1)=U(0.3,0.2,0.1)`). Lipschitz bound `U(d) <= 2 pi |d|` and interior alpha-gradient `< 2` sampled and passed.
- **Sector models.** Instanton `6 exp(-2 pi^2 beta)`, thin vortex `6 exp(-2 beta n_s^2)`, massive scalar `(mu^2/2) sum (1-cos)/|m|^2 K_2(2 pi mu |m|)`, glueball exchange `6 exp(-2 s m_g)` and the budget table are recomputed. `K_2` uses an independent trapezoid integral (`K_2(0.5)=7.550184`, `K_2(1)=1.624839`, `K_2(2)=0.253760`).

Key numbers reproduced (reference values in `TORON_POTENTIAL.md` and the earlier toron and constant-mode reports):

| Quantity | Independent value | Reference | Status |
|---|---:|---:|---|
| `delta = expm1(1/8192)` | `1.2207776338e-4` | same | PASS |
| `Omega_crit(1)` (all) | `12.091537` | `12.0915` | PASS |
| `Omega_crit^0(1)` (zero-flux) | `9.837231` | `9.8372` | PASS |
| `Omega_crit(0.4) / ^0(0.4)` | `10.64688 / 7.76980` | `10.6469 / 7.7698` | PASS |
| `Omega_crit(2) / ^0(2)` | `13.14599 / 11.00892` | `13.1460 / 11.0089` | PASS |
| `omega_F, omega_G` | `5.4013313223, 10.1095459809` | same | PASS |
| `K_F/beta, K_G/beta` | `58.348760, 204.405840` | same | PASS |
| `K_cube(B0), K_cube(E)` at beta=1 | `8.522612, 3.019663` | `8.52261, 3.01966` | PASS |
| `U_1l(1/2,1/2,1/2)` | `2.066494151` | `2.066494151` | PASS |
| `Omega_1l` | `2.066494151` | `2.0665` | PASS |
| `U_shift` min/max (earlier toron report) | `-1.6750738, +0.3914204` | `-1.6750738, +0.3914203` | PASS |
| crossings `Omega_1l = Omega_crit / ^0` | `0.031081, 0.124322` | same | PASS |
| instanton `Omega_inst(1), C_Om_req(1)` | `1.6052e-8, 7.533e8` | `1.61e-8, 7.53e8` | PASS |
| vortex `Omega_vort(1, n_s=3), C_req` | `9.138e-8, 1.323e8` | `9.14e-8, 1.32e8` | PASS |
| massive scalar `mu=0 / 0.1 / 1 / 2.868` | `0.516624 / 0.375429 / 7.408e-3 / 2.403e-7` | same | PASS |
| glueball `Omega_glue(1)` | `4.5200` | `4.520` | PASS |
| residual `osc(V_X)` at beta=1 (all / 0) | `10.0250 / 7.7707` | same | PASS |
| budget `sum_all` at beta=1 | `6.5864` | `6.59` | PASS |

---

## 2. Referee findings, corrections, and reconciliation

**F1. Target-window typo (minor).** An earlier planning note wrote the window as `9.84-12.12`. The exact beta_eff = 1 thresholds are `9.837231` (zero-flux necessary) and `12.091537` (all-sector necessary); the upper endpoint reads `12.09`. No result changes.

**F2. The two toron-potential reports are consistent (`PROVED`/`NUMERICAL` reconciliation).** The detailed budget report (`TORON_POTENTIAL.md`) did not cite an earlier independent one-loop computation. The earlier report writes `U_shift = -(1/pi^2) sum cos(2pi m.d)/|m|^4` with min `-Z_3(2)/pi^2 = -1.6750738` at `d=0` and max `+0.3914203` at `d=(1/2,1/2,1/2)`; `TORON_POTENTIAL.md`'s nonnegative `U_1l = U_shift + Z_3(2)/pi^2` has min 0 and max `2.066494151`. The shifts agree (`Z_3(2)/pi^2 = 1.67507`), and the oscillation is identical. The two reports differ only in bookkeeping of non-one-loop contributions: the earlier report gives a generous envelope `6.31` at beta = 1 (band `1+alpha_s`, instanton, vortex, glueball), while `TORON_POTENTIAL.md` sums model pieces to `7.95` at beta = 2 / `6.59` at beta = 1. Both are below `Omega_crit`. No contradiction; `TORON_POTENTIAL.md` is the newer detailed budget.

**F3. The comparison to the old homogeneous estimate `3 sqrt(6) pi/8 = 2.885737` is stale in light of the constant-mode report (`PROVED` correction in the constant-mode model; does not affect `Omega_1l`).** The constant-mode report corrects the harmonic transverse zero-point analysis: the physical normal frequency is `2|alpha|/L` and the invariant 4D oscillator ground energy gives `s E_harm = 2|alpha|` (not `3|alpha|/(2 sqrt2)`), with oscillation `2 sqrt(3) pi = 10.882796` on its compact constant-mode domain `alpha in [-pi,pi]^3`. My checks confirm `2|alpha|` is exactly the `n=0` spatial-momentum term of `U_1l`: `2 pi |d| = 2|alpha|`; the nonzero-momentum remainder `V_nz(d) = U_1l(d) - 2 pi |d|` is negative in the small-holonomy chart and has chart-level oscillation `3.374904` at `(1/2,1/2,1/2)`. Adding all momenta reduces the full periodic one-loop oscillation to `2.066494151`. report's corrected harmonic `2 sqrt(3) pi` crosses `Omega_crit` at beta = 0.462289 and `Omega_crit^0` at beta = 1.849156 (independently reproduced). Crucially, report also proves variationally that the full non-adiabatic constant-mode model itself fails `(B0)` for all beta >= 0.21 (K=4 certificate; K=2 analytic for beta >= 0.263904), so the corrected `n=0` oscillation does **not** open a lift at beta_eff = 1. Warning: the `n=0` piece and `U_1l` must not be added; they are parts of one determinant/zero-mode treatment.

**F4. Small-mu truncation bias in the massive-scalar table of `TORON_POTENTIAL.md` (`NUMERICAL`, minor).** Its `checks.py` builds shells only for `|m_i| <= 16`. At `mu = 0.02` and `0.05`, `K_2(2 pi mu |m|)` decays slowly enough that this cutoff is low by ~0.3-0.4%: with shells to `|m_i| <= 30` I get `4 U_1 = 1.94273` (vs report `1.93561`) at `mu=0.02`, and `1.76829` (vs `1.76800`) at `mu=0.05`. For `mu >= 0.1` agreement is better than `1e-4` relative; the massless value `0.516624` (`N_dof = 23.40`) and thermal-threshold value `2.403e-7` are unchanged. No conclusion depends on the small-mu entries.

**F5. Chart-level consistency with the constant-mode report's added-potential allowance (`PROOF SKETCH WITH GAPS`).** At beta = 1, the constant-mode report's K=4/K=7 Ritz bounds allow an added bounded oscillation up to `log(B_4/delta)=3.7281` / `log(B_7/delta)=3.9682` before `(B0)` can be saved. The one-loop nonzero-momentum piece `V_nz` has chart oscillation `3.3749`, below both allowances. This is consistent with the constant-mode-QM + one-loop-nonzero-momentum picture failing `(B0)` at beta = 1. It is only a `PROOF SKETCH WITH GAPS`, because `V_nz` is naturally defined on the commuting holonomy torus and extending it as an `SO(3)`-invariant potential on the full nine-dimensional constant-mode space requires a choice and a bound; I do not claim a theorem here.

**F6. Centre-cell degeneracy structural point (reconciliation with the earlier toron report).** `U_1l(d)` is periodic with period 1 in each `d_j` (verified `U(d+e_i)=U(d)`), i.e. `pi`-periodic in the holonomy `alpha`; the earlier report's observation that a deep periodic potential alone has degenerate minima in all centre cells, and therefore cannot suppress the all-sector trace without a centre-symmetry-breaking flux gap, is consistent with the potential's exact symmetry. I did not independently compute the flux-gap numbers (`z^2/2 ~ 0.0077` at beta = 1); treat that part as `QUOTE`/`PROOF SKETCH WITH GAPS`, not replicated here.

---

## 3. Statement fidelity and quantifiers

- **Threshold meaning.** `Omega_crit = 12.091537` (all sectors) and `Omega_crit^0 = 9.837231` (zero-flux) are the necessary oscillation bounds for the pinned one-box trace `(B0)` at the principal box aspect `2:2:2:1` via the exact min-max trace inequality `theta(s) >= exp(-Omega) theta_free(x)`. They are not by themselves bounds for `E` or `S1_5`; `(B0)` is the one-box input along the principal/Smith tuning. Passing even zero-flux requires `Omega >= 9.8372`; the true all-sector trace is larger and needs `>= 12.0915`.
- **Wilson vs reduced model.** The continuum one-loop expression `U_1l` is a `PROVED` continuum determinant calculation (Gaussian charged modes on `T^3`, zeta-regularised); its identification with the full Wilson effective potential at `beta_eff = O(1)` is `PROOF SKETCH WITH GAPS`; the instanton/vortex/glueball forms are `CONJECTURE`/model inputs; the budget obstruction is `PROVED-CONDITIONAL` on those inputs. The free rotor and the full non-adiabatic constant-mode model are `COUNTEREXAMPLE`s only in the reduced models. Actual 4D SU(2) Wilson `(B_tun)`, `(B0)`, `E`, and the full nonperturbative `V_eff^(s)` remain `OPEN`.
- **Regime caveat.** At beta_eff = 0.05 the sum of unit-prefactor models (`6.8975`) formally exceeds `Omega_crit = 5.1229`, but all three nonperturbative models are invalid there, the instanton gas overlaps, and the free rotor still fails; this is not a lift. The controlled statement is for `beta_eff in [0.1, 2]` (and `0.4-10` for the generous envelope).
- **No a breakthrough claim.** Nothing here closes a Clay-problem step. The correct public label is a conditional obstruction plus an independent numerical replication.

---

## 4. Verdict

| Item | Label | Statement |
|---|---|---|
| Free-rotor thresholds, identities, roots | `PROVED` (model) + `NUMERICAL` | `Omega_crit(1)=12.091537`, `Omega_crit^0(1)=9.837231`; window is 9.84-12.09. |
| One-loop continuum determinant `U_1l` | `PROVED` formula + `NUMERICAL` | `Omega_1l = 2.066494151`; cusp slope 2; crossings 0.031081 / 0.124322. |
| `TORON_POTENTIAL.md` budget obstruction | `PROVED-CONDITIONAL` | On principal holonomy reduction + stated model forms: controlled model sum `< Omega_crit` on `[0.1,2]`; residual `>= 10.0250` (all) / `>= 7.7707` (zero-flux) at beta = 1. |
| Constant-mode model obstruction | `PROVED`/`NUMERICAL` in model (not re-derived here) | Full non-adiabatic constant-mode model fails `(B0)` for beta >= 0.21; corrected harmonic crossings 0.462289 / 1.849156 verified. |
| Independent replication of key computation | `NUMERICAL` PASS | All assertions in `checks.py` pass; variable-split Ewald, direct orbit sums, cube sums, K_2 quadrature agree. |
| Corrections | `NUMERICAL`/`PROOF SKETCH` | F1 target typo; F2 reconciliation of the two toron reports; F3 stale 2.8857 comparison superseded; F4 small-mu shell bias 0.3-0.4%; F5 chart-level consistency with the constant-mode report; F6 centre degeneracy quoted. |
| Actual 4D SU(2) Wilson lift / failure | `OPEN` | No lift mechanism found; no unconditional failure proof; no counterexample to actual Wilson. |

**One-line verdict.** The key toron-potential computation replicates exactly and the conditional obstruction stands; the exact window is 9.84-12.09 (not 12.12), the old 2.8857 comparison is superseded by the corrected zero-point analysis of the constant-mode report without creating a lift, and the actual-Wilson question remains `OPEN`.

---

## 5. Reproducibility

```
cd the working archive
python3 checks.py > checks.log
```

`checks.py` is pure Python 3 stdlib, deterministic, reads no files; exit code 0; all assertions pass. Sections: 0 thresholds/theta, 1 oscillator and cube thresholds, 2 variable-split Ewald one-loop potential and scans, 3 instanton/vortex/glueball/budget tables, 4 combined budget, 5 referee cross-checks (n=0/nonzero split, threshold crossings, target-window audit). `checks.log` contains the full captured output.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
