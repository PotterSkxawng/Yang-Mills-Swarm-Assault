# Exact series through beta^18, Borel t=2 ledger, and machine-checked core: formalization/certificate report

**Campaign C09 formalization and reproducibility report (finite exact arithmetic only).**

## Result in one screen

1. **Self-contained Lean 4 module** (`C09Core.lean`) kernel-checks 62 theorems over an internal exact rational type (no Mathlib, no `sorry`, no `axiom`, no `native_decide`, no `unsafe`; imports only `Init`). Main declarations depend only on `[propext, Classical.choice, Quot.sound]`; many pure-arithmetic theorems depend on no axioms.
2. **Exact beta-series core.** Kernel-checked coefficients through beta^16,
   `E_c1(beta) = beta^4/128 - beta^6/768 + beta^8/1536 + 509 beta^10/1105920 - 165277 beta^12/849346560 + 1515833 beta^14/11890851840 - 3427667 beta^16/11415217766400 + ...`,
   with all-half `-4103867/11415217766400` and mixed cost-16 `161/2717908992`.
   Full beta^18: **`-5694677477/547930452787200`**, from the cost<=16 partial `-2733896513/136982613196800` plus `A18/2^18 = 41081/4294967296`.
3. **Area-18 all-half arithmetic (rechecked; data credited to prior campaign enumeration reports).** Distribution `73696*(1/32768) + 26880*(1/131072) + 880*(1/16384) + 32*(1/524288) + 128*(-1/262144) = 41081/16384` over `101616` supports; 128 signed negative supports total `-1/2048`. First area with negative all-fundamental amplitudes.
4. **Borel t=2 leading-log ledger.** For a monomial `c prod rho_{n_f/2}`, `E_lim/pi = -C_log*pi = 2 c N_odd prod(n_f+1)`. Weights by area 4,8,10,12,14,16: `16,512,13440,14784,637952,7683584`; mixed A/B: `11520,10752`; cumulative cost<=16: `8372560`. Area 18 adds `23662656`, with signed-negative subset reducing `4608`; cumulative cost<=18: **`32035216`** (`C_log = -32035216/pi`). No leading-log cancellation; termwise nearest singularity remains `t=2 < c_* = 3 pi^2/11 = 2.6917102912`.
5. **Hypergeometric chain-rule arithmetic.** Corrected `G = 2R^4 + 32R^8 + 672R^10`: `(G,G',G'')|_1 = (706,6984,62296)`, `-2G'(1) = -13968`, `3G'(1)-6G''(1) = -352824`. Superseded `224` polynomial gives `(258,2504,21976,-5008,-124344)`; `13968*313 = 5008*873`.
6. **Hessian certificate for the non-legal (2,2,1,1) action-2 saddle.** A standalone rational verifier checks an explicit 48x48 integer-scaled Hessian, an invertible rational congruence `C^T H C = D` with `D` having 33 positive, 3 negative, 12 zero entries, an explicit 12-vector kernel basis (`H K = 0`, rank 12), and the 36x36 principal-minor determinant **`-6561/17179869184 = -3^8/2^34`**. Pivot multiset: `1` (17), `1/2` (7), `3/4` (8), `1/4` (1), `-1/8` (3). Finite consequences: rank 36, nullity 12, Morse index 3, pushforward exponent 17, Borel branch exponent 18, legal lift `2*8*8 = 128`, constant-link scale `2*8^4 = 8192`, wrapping scale `2*8^2 = 128`, star action 12.
7. **Erratum to the prior saddle report:** the 36x36 RREF-pivot principal-minor determinant was printed as `+6561/17179869184`; its determinant routine returned `(det,swaps)` but omitted the `(-1)^swaps` sign. The actual determinant is **`-6561/17179869184`**. Magnitude, nonsingularity, rank, inertia and Morse index are unchanged. Verified independently by Fraction elimination and fraction-free Bareiss elimination.
8. **Reproducibility.** `certificate.json` plus `verify_certificate.py` give **56 PASS / 0 FAIL** (pure stdlib, reads only the certificate and Lean source); the Lean audit log records exit 0, imports `Init`, zero banned tokens, and axioms subset `{propext, Classical.choice, Quot.sound}`.

## Scope and labels

The Lean module proves exact rational/integer arithmetic and truncated Bessel-ratio series coefficients. Area-18 support completeness rests on the prior campaign first-closure enumeration and boundary audit credited above (not re-enumerated here); its arithmetic and the full beta^18 coefficient are rechecked here. The Hessian matrix congruence/kernel/minor witness is machine-checked in the Python certificate, not encoded as a 48x48 matrix proof in Lean. No analytic Borel-summation theorem, no legal-torus `L>=8` non-central/complex action-2 exclusion, and no actual 4D SU(2) Wilson existence, `H2`, or mass-gap theorem is claimed.

Final labels: exact series/beta^18 arithmetic, area-18 distribution arithmetic, Borel ledger, hypergeometric arithmetic, and Hessian rank/inertia/kernel/minor certificate: **PROVED** (finite computer-assisted exact arithmetic); area-18 enumeration completeness: **PROVED** conditional on the credited first-closure audit; printed saddle determinant sign: **ERRATUM / COUNTEREXAMPLE**; legal-torus action-2 membership, full resummed 4D Borel cancellation, actual 4D SU(2) Wilson existence/H2/mass gap: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
