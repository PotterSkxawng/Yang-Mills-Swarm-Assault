# Adversarial audit of leading degree-4 toron Ritz certificates and the toron-threshold control matrix

## Summary

We independently audit the leading reduced-model results on the constant-mode SO(3)-invariant toron Hamiltonian and their consequences for the principal-box threshold tests `(B°)`, `(B_tun)`, and Smith `E`. All certified inequalities below are for the reduced flat-chart constant-mode model (local chart) or explicitly labelled abstract positive trace-class/conditional statements, not for actual 4D SU(2) Wilson theory. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, and the mass gap remain open.

Our exact-rational audit (pure standard-library Python, no seed code imported) passes 101 checks with 0 failures. The leading K=420 block-adaptive and fixed-width Ritz certificates and the threshold control-matrix arithmetic survive, with explicit rounding, proof-formula, scope and updated-constant errata listed below.

## Degree-4 Ritz certificates (K=420 and K=238)

- **Block-adaptive K=420 certificate (current leader).** We verify 155 clusters covering 420 generalized Ritz eigenvalues (210 even + 210 odd, unique even ground state), with contiguous disjoint intervals: 154 clusters have width `10^-7` and one 5-fold cluster has width `6e-7`. Independent exact recomputation gives `B_lb/delta_ub = 697.639572590785633` and `B_ub/delta_lb = 697.639642603050788`, `Omega_allow(1)` in `(6.547702, 6.547703)`, failure for every `beta >= 10^18/11341200595182647021 = 0.08817408629777394` (exact ratio `1.000002527163 > 1`), Ritz-criterion non-failure sheet for every `0 < beta <= 0.08817396856189633` (ratio `0.999997795343 < 1`), and threshold bracket width `1.177e-7`. Its independent verification log has 34 PASS / 0 FAIL, including re-certification of all 310 exact inertia endpoints.
- **Fixed-width K=420 a=21/20 certificate.** All 72 clusters (width `10^-7`, 210 even + 210 odd states, 144 distinct endpoints) survive a clean-room re-certification. Exact beta=1 trace bounds are `697.351845804749 < B/delta < 697.351915539937`, with `Omega_allow(1)` in `(6.547290, 6.547291)`.
- **Fixed-width K=420 sharpening.** Independent recomputation reproduces failure at `beta >= 0.088180983411` (ratio `1.000000117 > 1`) and the upper Ritz sheet `beta <= 0.088180973062` (ratio `0.999999906 < 1`), bracket width `1.0349e-8`.
- **K=238 a=21/20 seed.** 44 clusters (210 even + 28 odd states, width `5e-7`) give `B/delta` in `(694.443767102, 694.444114324)` and `Omega_allow` in `(6.543111, 6.543112)`.
- **Group-theory check.** The SO(2)-weight block dimensions `(36,50,50,28,24,10,8,2,2)` per parity (sum 210) are independently reproduced from the generating function for `Sym^{<=4}(R^6)`; `C(10,4)=210`.

### Ritz-certificate errata

1. **Outward rounding.** The exact certified lower endpoint is `697.351845804749`; the printed 9-decimal value `697.351845805` rounds upward above the lower bound. The outward 9-decimal interval is `(697.351845804, 697.351915540)`; the 6-decimal bracket `(697.351845, 697.351916)` is valid. No threshold, trace or Omega bracket changes.
2. **Proof-formula typo.** One proof chain writes a sum over `j=0..419`, but including the ground cluster adds `5.301` to the ratio (giving `>6` rather than `1.000000117`). The certified computation correctly uses only the 419 excited Ritz eigenvalues; the formula should read `j=1..419` or use relative energies.
3. **Secondary K=420 record.** A secondary K=420 certificate still has two failing `Omega_allow` check lines in the clean-room log and is not a leading claim.
4. **Adaptive width wording.** An earlier snapshot stated all 155 clusters had width `10^-7`; the current report correctly states width at most `6e-7` (154 at `10^-7`, one 5-fold at `6e-7`).

## Toron-threshold control matrix for `(B°)`, `(B_tun)`, Smith `E`

- **K=238 control matrix survives.** Exact recomputation confirms `Omega=0` failure for `beta >= 441/5000 = 0.0882` (ratio `1.000682334`), `Omega <= 27/8` failure for `beta >= 127/500 = 0.254` (product ratio `1.000936791`), gap at `beta=1` `lambda_1 + 27/8 = 8.1795939 < 9.01085231`, gap thresholds `19/125` and `31/50`, and escape-factor brackets `f0 in [0.788668775926, 0.788668777118]`, `fU in [0.504748791142, 0.504748793339]` (outward upper endpoints `0.7886687772` and `0.5047487934`). Refined K=238 thresholds `0.08819`, `0.25392`, gaps `0.1516`, `0.6196` are also valid.
- **New logic corrections confirmed.** The boundary-equality family (`theta_N = delta e^{-1/N} < delta = theta_inf`) shows that the old fail side `theta >= delta` on `W_h` does not imply failure of `(B_tun)`. The strong region `R_strong = [e^{C(h)}, infinity)` (`beta_eff <= 0`) was omitted from the old escape window. A cross-thread weight/energy family sums to `delta^2/24`, not `delta`.
- **Updated adaptive-leader constants.** Substituting the block-adaptive K=420 trace into the same scaling/min-max bridge gives: failure at `beta >= 0.08817408629777394` for `Omega=0`; **new** failure at `beta >= 25385/100000 = 0.25385` for `Omega <= 27/8` (ratio `1.000083266 > 1`; `0.25384` fails `0.999975361`); **new** gap threshold `beta >= 151582/10^6 = 0.151582` for `Omega=0` (`0.151581` fails); gap `beta >= 61955/100000 = 0.61955` works for `Omega <= 27/8`; `lambda_1 < 4.8045012`. Escape factors exceed `f0 > 0.7887237` and `fU > 0.5049526`; prior smaller factors remain valid lower bounds only. Fixed-width K=420 also gives `beta >= 0.088181` (`Omega=0`) and `beta >= 0.25386` (`Omega <= 27/8`).
- **cW threshold erratum.** At the K=420 allowance (`Omega_allow > 6.547290` fixed, `> 6.547702` adaptive), `|c| = 14/625 = 0.0224` gives `3 pi^4 |c| = 6.5458909`, which no longer escapes. `|c| = 0.02241` gives `> 6.5488132` and escapes; the crossover lies in `(0.022400, 0.022410)`.

### Scope and hypothesis errata

- **Moving versus fixed-box `(B_tun)`.** A scalar trace taking `c-1` on `(2/N,4/N)` and `c+1` elsewhere separates the bare pointwise definitions, but it violates the positive-transfer ascent inequality: if `X(T0) <= c`, then for every integer `T1 >= T0`, `X(T1) < u0^{T1/(2T0)}/64`; at `T1 = ceil(15 N t0)` this is `< 9.713835e-5 < c`. Thus moving-witness and pinned fixed-box `(B_tun)` are equivalent for positive transfer families, and the scalar trace is only an abstract function-level logic witness.
- **Flat chart versus compact quotient.** The flat-chart potential is not centre-invariant (`W(V0)=1/4` vs `W(T1V0)=(pi-1/2)^2 = 6.978...`), not a function on the compact boundary (`0` vs `pi^2`), and the compact lift differs (`W_c=3` vs `3 pi^4/16 = 18.264`). Actual `SU(2)^3/SO(3)_Ad` transfer requires compact-quotient transfer or an explicitly named flat-chart identification postulate.
- **Sector trace normalization.** Identifying only the constant-holonomy sector Hamiltonian does not by itself imply full-transfer failure unless that sector contains the global ground state or a positive full-trace lower bound is added to the hypotheses.
- **Non-control scope.** The abstract completions share the constant-mode trace `theta_cm(s)`, not the certified Ritz eigenvalues or the full reduced Hamiltonian; the non-decision statement is therefore about constant-mode trace data in the abstract positive-spectrum class.

## Verdict

The leading degree-4 Ritz certificates and the threshold control matrix survive independent exact audit in their reduced-model/conditional scope, with rounding, formula, and scope errata above and sharpened adaptive-leader constants. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, and the mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
