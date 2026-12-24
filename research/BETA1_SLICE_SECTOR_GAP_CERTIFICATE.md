# Certified beta=1 sector-gap brackets and flux/neutral level ordering on the 4D SU(2) Wilson 1^3 slice

**Scope:** finite 4D SU(2) Wilson transfer operator on the spatial `1^3` torus with link representation labels `n_i<=4` (sector dimensions `285,3x192,3x134,96`), Euclidean `beta=1`, stored processed eigenvalue block on the `N5` quadrature grid. All interval and ordering checks use exact rational/integer arithmetic (`Q=10^70`, relative entry padding `1e-10` covering eigensolver rounding); quadrature entries are floating/N5 and are not interval-certified. No principal-box, continuum, thermodynamic, mass-gap, or Clay claim is made.

**Certified files:** `beta1_slice_certificate.json` (machine-checkable exact certificate), `certlib.py` (exact rational interval/Bessel/PSD/Sturm primitives), `verify_certificate.py` (independent exact recomputation), `corruption_tests.py` (13 tamper families), `checks.py` (auxiliary checks; 16 PASS / 0 FAIL).

---

## 1. Result

Using the PSD compression bound `lambda_max(T) <= lambda_max(PTP)+min(||QTQ||,Tr QTQ)` sectorwise, exact Bessel/exponential power-series enclosures with geometric tails, and exact rational ratio comparisons, the beta=1 truncated `1^3` slice certificate proves:

| sector(s) | `lambda_e^P` padded interval | tail upper | certified gap bracket `E_{e,0}` |
|---|---:|---:|---:|
| `(1,0,0)` | `[1.781166385675, 1.781166386031]` | `1.154e-3` | `[1.077920791089, 1.078584251194]` |
| `(0,1,0)` | `[1.781055853947, 1.781055854303]` | `1.154e-3` | `[1.077982808639, 1.078646308932]` |
| `(0,0,1)` | `[1.781055853947, 1.781055854303]` | `1.154e-3` | `[1.077982808639, 1.078646308932]` |
| `(1,1,0)` | `[0.578387442624, 0.578387442740]` | `2.772e-4` | `[2.202869120736, 2.203363992664]` |
| `(1,0,1)` | `[0.578387442624, 0.578387442740]` | `2.772e-4` | `[2.202869120736, 2.203363992664]` |
| `(0,1,1)` | `[0.578378389554, 0.578378389670]` | `2.772e-4` | `[2.202884765619, 2.203379645046]` |
| `neutral first excitation` | `lambda_1^P=[0.290061147128, 0.290061147186]` | `1.4e-3` | `[2.893217603262, 2.893516199915]` |
| `(1,1,1)` | `[0.178215748386, 0.178215748421]` | `6.659e-5` | `[3.380223823117, 3.380613066823]` |

Vacuum top lies in `[5.237461857229, 5.237461862917]`. Exact comparisons certify:

- **Unique vacuum ground state:** `lambda_e^F < lambda_0^F` strictly for all seven nonzero-flux sectors.
- **Strict level ordering:** 14 exact pair claims certify `E_weight1 < E_weight2 < E_neutral_exc < E_weight3` (all 9 weight-1/weight-2 pairs, all 3 weight-2/neutral pairs, `E_110<E_111`, and `E_neutral<E_111`). Orbit envelopes are disjoint; within-orbit cubic spread of order `1e-4` is a quadrature artifact and no exact intra-orbit equality is claimed.
- **Finite-time vacuum dominance:** at `n=1`, the padded vacuum trace (`6.1601548893` plus tail) strictly exceeds every flux-sector trace (`<=2.1551` plus tail).
- **All-time trace gate:** `theta_1^hi=2.110235336159`, `theta_2^hi=0.408389594300`, `r_star_hi=0.340302350251`; the exact gate `theta_2^hi * (r_star_hi)^8 <= delta_lo` holds, certifying `X_10 <= 1/8192` and `T_cert=10`.

**Labels.** `PROVED-CONDITIONAL` (on the stored truncated spectrum entries; quadrature excluded): all gap brackets, ordering claims, vacuum-ground and trace-dominance claims, and `T_cert=10`. `PROVED`: exact rational Bessel/exp enclosures, PSD compression application, ratio-ordering logic, PSD/Sylvester and Sturm engine witnesses. `NUMERICAL`: high-precision display decimals and reduced free-rotor calibration (`theta_w^exc` values and `tau_0<tau_1<tau_2<tau_3` reproduced). `OPEN`: certified quadrature/exact truncated matrix entries, truncation/principal-box extrapolation, actual 4D SU(2) Wilson continuum sector data, `(P_sec)/(B_tun)`, and the mass gap.

## 2. Method, verification, and interpretation

1. **Exact interval engine:** `c_n(beta)=2 I_{n+1}(beta)/beta` and `e^{3 beta}` are enclosed by exact rational power series with geometric tail majorants at scale `Q=10^70`; printed spectrum decimals are converted exactly to fractions and padded by relative `1e-10`. Sector trace tails `tau_e` use exact multiplicities for labels `<=16` outside the `n_i<=4` cube plus a union bound with `(n+1)`-weighted geometric tails covering all labels `>32` with no truncation omission.
2. **Sector top bounds:** `lambda_e^F in [lambda_e^P, lambda_e^P + min(mu_e, e^{3 beta} tau_e)]`, where `mu_e=e^{3 beta} max_i c_{n_i^next(e_i)} prod_{j!=i} c_{e_j}` is the operator-norm complement bound. Neutral first excitation uses the second truncated vacuum eigenvalue plus the same tail and compression interlacing for its lower bound.
3. **Ordering without floating point:** exact scaled-integer ratios `r_e=lambda_e^F/lambda_0^F`; `E_a<E_b` is certified by `r_a.lo > r_b.hi`. Decimal gap strings in the certificate are display only and never enter a proof.
4. **PSD/Sturm witnesses:** exact Sylvester/all-principal-minor tests certify `M=[[4,1,0],[1,4,1],[0,1,4]]` positive definite; exact Sturm chains certify its characteristic polynomial has 1 root in `(0,3)`, 2 in `(3,6)`, 3 in `(0,10)`, and `(x-1)(x-2)(x-3)` has counts `2,1,3` on `(0,5/2)`, `(5/2,4)`, `(0,10)`.
5. **Independent verification and corruption tests:** `verify_certificate.py` independently recomputes every tail, `mu`, `lambda`, ratio, ordering pair, `T_cert` gate, and PSD/Sturm witness from the embedded raw tokens and source hash (`VERIFY PASS errors=0`). `corruption_tests.py` rejects 13/13 tampered certificates (bad hash, raw top mutation, zero tail, inflated `mu`, dropped ordering pair, flipped vacuum claim, delta change, `T_cert` change, PSD sign flip, Sturm coefficient/count tamper, ratio endpoint tamper).
6. **Interpretation:** at `beta=1` on this finite slice the vacuum is the unique ground state; the three weight-1 flux sectors are the lightest excitations (`~1.078`), followed by weight-2 flux (`~2.203`), the first neutral excitation (`~2.893`), and weight-3 flux (`~3.380`). Weight-1 and weight-2 flux modes therefore lie below the first neutral excitation, while the `n=1` trace remains vacuum-dominated. The reduced free rotor at `beta_eff=1` has `tau_0<tau_1<tau_2<tau_3` and spacings `w1=0.25<w2=0.50<w3=0.75<neutral=1.00`; the actual slice places the neutral excitation between weight-2 and weight-3, so reduced-model threshold orderings must not be transported to finite Wilson sector budgets without sector-resolved data.
7. **Reproduce:** `python3 make_certificate.py > make.log`; `python3 verify_certificate.py beta1_slice_certificate.json <archived beta=1 N5 block>`; `python3 corruption_tests.py`; `python3 checks.py > checks.log`. Pure Python 3 stdlib, deterministic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
