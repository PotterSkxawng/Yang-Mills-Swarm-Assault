# Independent exact audit of tuned-box constants: multiplicity correction, floor-corrected shell sharpness, and canonical-table reconciliation

## Summary

An independent exact rational-interval audit of the tuned-box and principal-box transfer chain certifies the corrected single-link multiplicity constants, confirms the integer-valued floor correction to the energy-shell majorant sharpness theorem, rejects two withdrawn tables, and records minor display errata. Exact rational arithmetic (positive Bessel/exp/log series with outward rounding, rigorous tail bounds, corruption controls) yields 89 PASS / 0 FAIL.

## Verified errata and constants

1. **Single-link multiplicity correction (E-C18-3, verified).** In the spin `n/2` convention (dimension `n+1`), the single-link trace sum is `S_T = Σ_{n≥0} (n+1)^2 r_n^T`, not `(2n+1)^2 r_n^T`. At coupling `beta=1`, exact intervals give:
   - `S_1 = 2.4048819255...` (withdrawn `4.423925318`),
   - `S_2 = 1.2450006940...` (withdrawn `1.558870650`),
   - `S_3 = 1.0559749992...` (withdrawn `1.126231900`),
   - `A_2 = e^{-12}(S_2^3-1) = 5.712792505e-6` (`0.0468 delta < delta`; withdrawn `1.713115e-5`),
   - `A_3 = e^{-18}(S_3^3-1) = 2.703321102e-9` (`2.214e-5 delta < delta`; withdrawn `6.526208e-9`),
   where `delta = e^{1/8192}-1 = 1.2207776338e-4`. The corrected gauge-invariant class-envelope exponent at `beta=1`, computed with exact step-2 Clebsch-Gordan multiplicities and a rigorous tail bound, is `29.997061037 delta` at `T=1` (`> delta`), `0.01006093315 delta` at `T=2` (`< delta`), and `5.355752766e-6 delta` at `T=3` (`< delta`). The low-sector lower bound `1+3r+6r^2+5r^3` gives `23.0667 delta > delta`, and the class-infimum conclusions `>c` at `T=1`, `<c` at `T=2,3` survive with stronger margins at `T=2,3`.
2. **Floor correction (E-C18-2, confirmed).** The shell-majorant sharpness clause fails for real-valued `H`: `G` is integer-valued, so for `H(u)=u/(2(1+u))` (between 0 and 1/2) every `G≤H` vanishes while `s∫e^{-su}H du > 0`. The exact supremum is `m_1 + s∫e^{-su} floor(H(u)) du`, attained in the limit by atomic spectra. For `H(u)=1/2+u` and `s=1`, the floor integral is `e^{1/2}/(e-1)=0.959517... < 1.5 = ∫e^{-u}H du`. Non-integer real additive constants in the exponential corollary likewise lose sharpness; the soundness direction of the majorant inequality is unaffected.
3. **Gauge-invariant multiplicity table.** Exact step-2 SU(2) tensor products give ordered-sector dimensions `(1,1,2,5)` and aggregate counts `1,3,6,5` (15 states) for `n_i≤1`. The step-1 table `1,3,9,15` (28 states) is retracted and rejected by corruption controls.
4. **Display errata.** In the inherited shell report, the displayed extremal value for `A=1000` should be `1000.500083...` (not `1000.499541...`; the logarithmic ratio `0.000499542` is correct), and the ratios for `A=10,100,1000` are `0.9553, 0.9951, 0.9995`. The consumer report still prints the positive-sign `R_*` formula; the correct value is `-2 log(64x_*)/log(63/32) = 5.170781654...`. A certified `c_3` display typo `0.005823` vs `0.005474240...` has no bound impact.
5. **Canonical table and reproducibility.** The canonical certified table agrees with all independently computed intervals and currently self-reports 60 PASS / 0 FAIL; earlier tolerance-only failures were fixed. Seed checkers rerun cleanly (`17/0`, `25/0`, `140/0`, `31/0`); one frozen-snapshot seed script shows only live-ledger census drift in two non-arithmetic checks.

## Scope

All results are exact finite/abstract/class-level arithmetic and source-fidelity audits. Actual four-dimensional SU(2) Wilson moving tuned/principal-box targets `(B_tun)`, `(FL_princ)`, `(B°)`, `(P)`, Smith `E`, and the mass gap remain OPEN. The fixed-slice `X(1) > 0.699862173 = 5733.27c` ceiling is unchanged and only reconciled, not extended. No toy, finite-model, conditional, or adjacent-dimension result is presented as an actual-Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
