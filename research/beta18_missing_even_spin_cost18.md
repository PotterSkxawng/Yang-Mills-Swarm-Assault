# Integrator card - Full beta^18/area-18 support enumeration and missing even-spin insertions

- **Exact claims/labels:** (1) `COUNTEREXAMPLE`/`PROVED`: the old boundary-`B0` connected-surface series is not the full strong-coupling SU(2) Wilson-loop expansion; the minimal missing configuration at activity cost 10 has exact amplitude `1/128` by four independent exact evaluators, with 16 symmetry images summing to `(1/8) rho_{1/2}^8 rho_1` and shifting `[beta^10]` by `+1/16384`. (2) `PROVED`: exhaustive cost-18 missing even-spin enumeration gives 20,528 labeled configurations in 393 orbits (sizes 16/32/64), in five monomials, reproducing all 4,408 prior cost<=16 missing configs and 80 old-support configs exactly. (3) `PROVED` exact amplitudes for four cost-18 monomials; `OPEN` one monomial: `(1^8,2^5)` amplitude sum `S` (416 fundamental jobs not completed under host load).
- **Scope:** finite exact strong-coupling series on the `8^4` lattice for the one-step `b=2` coarse-plaquette fundamental character; no continuum, actual 4D Wilson `(H2)`, or mass-gap claim.
- **Constants:** old claimed complete `[beta^18] = -5694677477/547930452787200`; cost<=16 missing Bessel-tail correction `-12025021/2283043553280`; evaluated cost-18 leading sum `12187/10871635968`; partial corrected coefficient `-7966457717/547930452787200 + S/2^23`. Corrected Borel numerator through cost<=18: `37951760 + 995328*S` (old 32,035,216 + missing<=16 2,104,704 + four evaluated 3,811,840).
- **Files:** `src/verify_cost10.py` -> `logs/verify_cost10.log`; `src/gen_ocfg18.py`, `src/esearch18.c` -> `data/e_configs_18.txt`, `logs/esearch18.log`; `src/orbit18.c` -> `data/orbits18_missing_reps.txt`, `logs/orbit18.log`; `src/eval18_missing.py`, `src/eval_mono.py` -> `logs/mono_*.log`, `tables/mono_*.json`.
- **One-line public summary:** Exact cost-18 enumeration refutes the old complete beta^18 claim, identifies 20,528 missing even-spin configurations in 393 orbits, and evaluates four of five monomial sums exactly.
- **Opening exploited:** previously flagged missing even-spin faces with nonzero mod-2 boundary were not reconciled with the claimed complete area-18 coefficient.
- **Ledger item moved:** full beta^18 / area-18 support enumeration, exact coefficient, and cost-18 mixed amplitudes updated from "complete" to refuted/classified with one explicit remaining amplitude sum.

## 1. Minimal counterexample at cost 10 (`PROVED`)

Take the area-8 connected odd support `O = {0,384,3072,3457,3459,3504,3841,6531}` (all spin-1/2 faces, boundary `B0`) and the missing block face `Q=3456` carrying spin 1 (`twoj=2`). The full support `O u {Q}` has link multiplicities `2:16, 3:4` and boundary size 8, but mod-2 boundary `!= B0` because `dQ != 0`. Fusion holds at every link, and four independent exact evaluators (oriented-epsilon DSU, Gram projector, Chebyshev pairing, and S^3 quaternion moments) all give amplitude

`A = 1/128`.

There are 16 symmetry images, so the coefficient of `rho_{1/2}^8 rho_1` is `16/128 = 1/8`; its leading beta^10 contribution is `(1/8)(1/2)^8(1/8) = 1/16384`. The old boundary-support series omits this valid term, so the old claimed complete `[beta^10] = 509/1105920` and complete `[beta^18] = -5694677477/547930452787200` are refuted.

## 2. Exhaustive cost-18 missing even-spin enumeration (`PROVED`)

Every valid SU(2) spin network splits uniquely into odd-spin faces `O` (`dO = B0`) and even-spin faces `E` (arbitrary boundary). All connected odd configurations of cost `<=16` were generated from the 20,413 certified supports through area 16; a forced-frontier C search over even-spin insertions with remaining budget `18-cost(O)` produced 25,016 valid insertions. Filtering `dE != 0` gives 24,936 total missing configurations over all costs; restricting to total cost exactly 18 gives **20,528 configurations**.

- Cost<=16 reproduction: 4,408 missing configurations with the identical nine monomial counts and 80 `dE=0` old-support configurations; rerunning the cost-16 search reproduces the 4,488-line output byte-for-byte.
- Cost-18 symmetry reduction under the 64-element stabilizer of `B0`: **393 orbits**, sizes `{16:23, 32:110, 64:260}`, total `23*16+110*32+260*64 = 20,528`.
- Exact cost-18 monomial config counts: `(1^16,2^1):17472`, `(1^14,2^2):2304`, `(1^12,2^3):112`, `(1^10,2^4):192`, `(1^8,2^5):448` (writing `n` for `twoj=n`). All cost-18 missing configurations involve only labels `n=1` and `n=2`.

## 3. Exact cost-18 amplitudes and corrected beta^18 coefficient

Using batched fast exact fundamental evaluation with exact Chebyshev expansion (393 orbit representatives, 1,356 fundamental jobs) gives:

| monomial | configs | amplitude sum | beta^18 leading | Borel `K = pi(-C_log)` |
|---|---:|---:|---:|---:|
| `(1^16,2^1)` | 17,472 | `275/512` | `275/268435456` | 3,379,200 |
| `(1^14,2^2)` | 2,304 | `3/32` | `3/33554432` | 387,072 |
| `(1^12,2^3)` | 112 | `7/1152` | `7/2415919104` | 16,128 |
| `(1^10,2^4)` | 192 | `23/1296` | `23/5435817984` | 29,440 |
| `(1^8,2^5)` | 448 | `S` (OPEN) | `S/2^23` | `995328*S` |

The four evaluated monomials contribute `12187/10871635968` to `[beta^18]` and `3,811,840` to the Borel numerator. Adding the old claimed complete coefficient `-5694677477/547930452787200` and the cost<=16 missing Bessel-tail correction `-12025021/2283043553280` gives the exact partial result

`[beta^18] E_c1 = -7966457717/547930452787200 + S/2^23` (`PROVED-CONDITIONAL` on `S`).

The corrected Borel `t=2` leading-log numerator through cost<=18 is `37951760 + 995328*S`; if `S >= 0` there is no cancellation and the nearest singularity remains `t=2 < c_* = 3*pi^2/11`.

**Precise remaining input / obstruction:** exact evaluation of the 13 orbits (448 configurations, 416 fundamental jobs) of monomial `(1^8,2^5)`. The batch job started but did not complete within the available host budget; no numerical approximation or guessed value is substituted. All other cost-18 missing monomials are closed exactly.

## 4. Checks and scope

- Minimal counterexample verified by 4/4 exact evaluators (`logs/verify_cost10.log`).
- Cost-16 enumeration regression identical to the archived 4,488-line result.
- Orbit counts and monomial totals match direct labeled-config counts exactly; all orbit sizes divide 64 and sum to 20,528.
- No actual 4D SU(2) Wilson existence, `(H2)`, `(BL)`, legal-torus singularity, or mass-gap conclusion is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
