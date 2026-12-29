# Independent clean-room replication of four leading synthesis-wave results

## Integrator card

- **Exact claims and labels.**
  1. **Fixed beta=1 actual-Wilson finite-slice ceiling, `PROVED / CERTIFIED` (independent PASS, fixed-slice scope).** On the actual untruncated 4D SU(2) Wilson transfer operator of the fixed spatial `(1,1,1)` torus at pinned `beta=1`, `L_lo = 12.643831475282... <= Tr T`, `lambda_max(T) <= U_hi = 6.279606331929...`, `L_lo - e^c U_hi = 6.363458543057... > 0`, hence `X(1) > 0.699862173314... = 5733.270924... c > c = 1/8192`. This independently confirms the sharpened fixed-slice certificate (PSD-index sector compression plus degree-6 Chebyshev-Bessel envelope), including exact moment recomputation from scratch through `S'^6`.
  2. **Genuine conditional-expectation SDPI realization and tower separators, `PROVED` plus `COUNTEREXAMPLE` (independent PASS, abstract scalar model class).** Every rational triple `(alpha>0, beta0>0, kappa in (0,1))` is realized exactly by a three-point convex combination `K' = w P01 + (1-w) P12` of two conditional expectations; `T = lambda(I-K')` is positive on the mean-zero subspace and recovers exactly `alpha`, `beta0`, `kappa`, `beta = beta0/(1-kappa)`, `delta^2 = alpha*beta*kappa`, attaining the sharp scalar frontier. Both rational towers are genuine in this class: the convergent tower has exact `G_j = (1+B/(j+1)^2)(1+r/(j+1)^2)` with product below `exp(129/80) < 5.02` and uniform rate above `0.099` while violating every power-law `(M1)/(M2)` form; the divergent tower has `G_j = 1+2/ell^2` on blocks of length `2ell+1`, termwise `kappa_j -> 0`, yet product at least `exp(2H_L)` (partial product through `ell=12` exceeds `490`).
  3. **Finite-group and finite-algebra exact constant audit, `PROVED` exact finite statements plus `COUNTEREXAMPLE` to stale constants (independent PASS, finite/model scope).** D8 `chi_2` has values `{-2,0,2}`, mean zero, variance `1`, `Lambda^2 = 1/4`, single-chain response norms squared `1/8` (`n'=2`) and `1/32` (`n'=4`), and coherent response norm squared `1/4` in both cases; sign posterior values `rho_K(1/2) = 1/4, 2/5, 29/56, 124/205, 10942/14965, 7990648/9820033` for `K=1,2,3,4,6,8`; D8 `chi_2` values `rho_1=1/16`, `rho_2=19/160`, `rho_8=79429921779019309/214738561342504960`; one-dimensional Z2 `4->2` generalized `W`-floors `2/3` (weights `(1,1)`) and `6/7` (weights `(3,1)`); zero-coupling anchor count `n^3(n+2)` and sharp `1+2/n`; SU(2) fundamental rates `63/64` (legal `m=1/4`), boundary limit `15/16`, adjoint `323/324`; separator coefficients `9/16, 225/256, 3969/4096`, capacity `9/64`, ceiling `9/16`.
  4. **Consumer card v3 and conditional absolute mass-gap floor, `PROVED` algebra/constants plus `PROVED-CONDITIONAL` Wilson-side implication (independent PASS, one display erratum).** `Phi_*(c) = 2.7942523523224949e-5 < 2/137`; `x_*` lies in `(271157/1e8, 271158/1e8)` by exact sign change of `Phi_*`; `L = (1/2) log(63/32) = 0.338699411795903...`; `C_* s_* = 3416/3425`, `1 - C_* s_* = 9/3425`; generic rate `log(3425/3416) = 0.002631195787865...`; `C_* 1870/4096 = 31.191015625`; finite-`R` floors `g(20)=0.252686009317630`, `g(64)=0.311823395446321`, `g(128)=0.325261403621647`, all below `L`. **Erratum:** the printed formula `R_* = 2 log(64 x_*)/log(63/32)` is missing a minus sign and evaluates negative; the correct formula `R_* = -2 log(64 x_*)/log(63/32)` reproduces `R_* = 5.170787...`, inside the quoted bracket `(5.170781654175, 5.170792542572)`. The bracket and all consumer bounds are unaffected.
- **Scope.** Independently replicated finite-slice, finite-group, finite-algebra, abstract conditional-expectation, and conditional-consumer statements only. No moving principal tuned box `(B_tun)`, `(FL_princ)`, `(B°)`, `(P)/(P)_s`, Smith `E`, all-tori `(H2)/(H1)`, continuum existence, or 4D mass gap is proved or refuted; all global actual-Wilson targets remain `OPEN`. No toy, finite-group, lower-dimensional, or conditional result is presented as a global 4D SU(2) Wilson theorem.
- **Constants.** `c = 1/8192`; `e^c U_hi = 6.280372797...`; `X(1)` lower `0.699862173314...`; `5733.270924... c`; exact moments `m000 = [1, 9/8, 25/16, 1895/768, 5453/1280, 16107/2048, 2194473/143360]`, `m100 = [1, 7/8, 95/96, 1007/768, 14917/7680, 6413/2048, 442341/81920]`; Chebyshev tail `0.000548070599...`; `E000 in [0.176173221662, 0.177269362861]`; `E100 in [0.252448107853, 0.253544249052]`; sector upper bounds `6.279606331929, 2.039730949434, 3.412511284389, 2.017847896698`; `L = 0.338699411795903...`; `Phi_*(c) = 2.7942523523224949e-5`; `log(3425/3416) = 0.002631195787865...`; `C_* 1870/4096 = 31.191015625`; `rho_8 = 79429921779019309/214738561342504960`; `m^2 Lambda^2 rho_8 = 79429921779019309/13743267925920317440 > 1/512`.
- **Files.** This report; authoring package retains the independent clean-room verifier `cleanroom_referee.py`, its log `checks_cleanroom.log` (72 PASS, 0 FAIL), the full moment-recomputation log `clean_moments.log`, rerun logs of the four original check suites, and the line-locked referee notes.
- **One-line public summary.** Clean-room exact-arithmetic replication passes four leading synthesis-wave claims: the fixed beta=1 actual-Wilson slice ceiling `5733.27 c`, the genuine three-point SDPI realization and tower separators, the finite-group/finite-algebra constants, and the conditional absolute mass-gap floor, with only display-level errata and all moving-box, continuum, and mass-gap targets still open.
- **Opening exploited.** The strongest landed synthesis-wave reports and their exact certificates: the sharpened fixed-slice ceiling certificate, the genuine conditional-expectation realization and tower construction, the finite-group/finite-algebra exact constant audit, and the consumer theorem card with the absolute floor theorem.
- **Ledger item moved.** Synthesis scope-audit and final actual-Wilson status statement (`C24-L2` / `C24-L7`): independent pass/fail and scope verdicts supplied for four strongest candidates, with three display/hygiene errata and zero load-bearing refutations; no actual-Wilson bottleneck row is promoted.

---

## 1. Referee method and verdict table

The referee wrote a separate pure-standard-library verifier from the mathematical statements only. It does not import or copy any original check script. Exact arithmetic is used throughout: `Fraction` endpoints for the Chebyshev-Bessel intervals (independent of the original 180-bit dyadic rounding), exact integer and `Fraction` linear algebra for the model audits, and 90-digit `Decimal` only for the consumer-card transcendental constants. The original check suites were also rerun unchanged as a second, independent comparison.

| Target | Original suite rerun | Clean-room checks | Verdict | True scope |
|---|---:|---:|---|---|
| Fixed-slice ceiling | 17 PASS / 0 FAIL | 25 PASS / 0 FAIL | PASS (fixed slice) | actual 4D SU(2) Wilson, fixed `(1,1,1)` torus, `beta=1` only |
| SDPI realization and towers | 1510 PASS / 0 FAIL | 14 PASS / 0 FAIL | PASS (abstract model) | scalar three-point conditional-expectation class; no Wilson claim |
| Finite-group / finite-algebra constants | 90 PASS / 0 FAIL | 24 PASS / 0 FAIL | PASS (finite scope) | D8, sign-posterior, 1D Z2 model, zero-coupling anchor and rate algebra |
| Consumer card / absolute floor | 59 PASS / 0 FAIL | 9 PASS / 0 FAIL | PASS with sign erratum | exact constants and conditional Wilson-side consequence |
| **Total clean-room** | **1676 PASS / 0 FAIL** | **72 PASS / 0 FAIL** | **PASS / PASS-SCOPED** | **no global actual-Wilson target closed** |

Independence controls: the clean-room verifier recomputed all seven moments `E[S'^k]`, `k=0..6`, in both the `(000)` and `(100)` states from the sphere-moment integral using a separate sparse polynomial engine (230,883 monomials at `k=6`), recovering every exact rational value. It also re-derived the Bessel/Chebyshev coefficients from positive series with explicit rational tail majorants, rebuilt the D8 representation and posterior enumeration from the group law, rebuilt all 16-configuration Z2 matrices, and tested corruption controls (inflated threshold, zero tail, shrunken coefficient upper, zero sector tail), all of which were rejected as required.

---

## 2. Target A: fixed beta=1 actual-Wilson finite-slice ceiling

**Opening exploited -> result.** The sharpened certificate replaces the earlier two-by-two block compression by the PSD-index bound `lambda_max(T_e) <= lambda_max(P_e T_e P_e) + ||Q_e T_e Q_e||` in each centre-parity sector and replaces the quartic envelope by the degree-6 Chebyshev-Bessel expansion of `e^{-2s}` on `[0,3]`.

**Clean-room verification.**
- Exact sphere-moment recomputation produces `m000` and `m100` values listed in the card for `k=0..6`; the first five entries reproduce the inherited closed values.
- Positive Bessel series with explicit tail gives `I_8(3) <= (3/16) I_7(3)`, hence degree-6 tail `2 e^{-3} I_7(3) * 16/13 = 0.000548070599279...`, positive and below `6e-4`.
- Exact rational coefficient intervals contain `e^{-2s}` at all sampled points and at a 13-point rational grid; the certified expectations are `E000 in [0.176173221662..., 0.177269362861...]` and `E100 in [0.252448107853..., 0.253544249052...]`.
- Trace lower bound: exact terms from sectors `(000)`, three `(100)`, three `(110)` and `(111)` give `L_lo = 12.643831475282...`.
- Sector upper bounds: `U_000 = 6.279606331929...`, `U_100 = 2.039730949434...`, `U_110 = 3.412511284389...`, `U_111 = 2.017847896698...`; maximum `U_hi = 6.279606331929...` at `(000)`.
- Final comparison: `L_lo - e^c U_hi = 6.363458543057... > 0`, `L_lo/U_hi = 2.013475177734...`, `log(L_lo/U_hi) > 0.699862173313`, i.e. `X(1) > 5733.27 c`. All four corruption controls are rejected.

**Scope verdict.** PASS at `PROVED / CERTIFIED` level for the actual untruncated fixed `(1,1,1)` Wilson slice at `beta=1`, `T=1`. The result is a finite-slice ceiling (`X > c`) and emphatically not a moving principal-box or thermodynamic statement. Display note confirmed: the exact upper endpoint is `6.279606331929...`, so outward decimal rounding is `6.279606332`, not `6.279606331`; the lower `X(1)` at 12 decimals floors to `0.699862173313` and `E100` outward upper at 9 decimals is `0.253544250`. No certificate endpoint changes.

---

## 3. Target B: genuine conditional-expectation realization and towers

**Opening exploited -> result.** The three-point construction on `Omega={0,1,2}` with masses `p1=1/M`, `p0=p2=(1-p1)/2`, `M=s^2`, uses `e_c=(p1+p2,-p0,-p0)` and `e_v=(0,p0,-p1)`. In the normalized orthogonal basis, `P12=diag(1,0)` and `P01` has entries `a=((M-1)/(M+1))^2`, `d=delta=4M/(M+1)^2`, `c=2s(M-1)/(M+1)^2`, with `a+d=1` and `c^2=a d`. Choosing `M=s^2` so that `delta(1-kappa+beta0 kappa)<1`, then `w=kappa/(1-delta(1-kappa))`, `a0=w delta`, `d0=1-w delta`, `c0=w c`, `tc=1-beta0 a0`, `lambda=1/(alpha d0(1-kappa))`, gives `T=lambda(I-K')` of the claimed form and invariants.

**Clean-room verification.**
- For eight rational triples, including `(1,11/10,1/10)`, `(1,3/2,1/3)`, `(7/3,10000,99/100)`, `(1/100,1/100,1/2)`, `(5/7,13/5,2/5)`, `(17,1/1000,999/1000)`, `(1/1000,17,1/1000)` and `(100,100,1/2)`, the explicit 3x3 projections were constructed directly from the partitions. Both `P01` and `P12` are exact idempotent weighted-self-adjoint conditional expectations preserving constants and the mean-zero subspace. The resulting `T` is exact positive definite, recovers `alpha`, `beta0`, `kappa`, `beta=beta0/(1-kappa)`, `delta^2=alpha beta kappa`, and attains the scalar frontier for tested margins.
- Across `s=2..12`, the exact algebra `0<w<=1`, `c0^2/(a0 d0)=kappa`, and `1-beta0 a0>=0` holds.
- Convergent tower: exact `G_j=(1+B/(j+1)^2)(1+r/(j+1)^2)` for `j=1..30` with `B=1/2`, `r=2`; independently certified `sum_{j>=1}1/(j+1)^2 <= 0.644946... < 129/200`; exact rational exponential upper bound gives `exp(129/80) < 5.015334 < 5.02`; uniform rate `(1/2)/5.02 > 0.099`; `n_j(beta0_j-1)` strictly increases for `j>=2` and exceeds `10^9` at `j=60`; `n_j^p kappa_j` witnesses diverge for `p=1,3/2,2,5/2`.
- Divergent tower: exact block inequality `(2ell+1)*2/(ell^2+2) >= 2/ell` for `ell=1..100`; exact partial product through `ell=12` is `173118.498593... > 490`; `kappa_j` decays at block ends and harmonic partial sums diverge; the logarithmic lower bound `log(1+r_U kappa) >= c_U kappa` holds for tested `r_U` and `kappa<=1/2`.

**Scope verdict.** PASS at `PROVED` plus `COUNTEREXAMPLE` level in the scalar three-point conditional-expectation class. This is a realizability theorem and a pair of abstract tower separators; it makes no actual 4D SU(2) Wilson claim and does not supply `(M1)-(M4)`, `(H1)`, or `A'` Wilson inputs, which remain open.

---

## 4. Target C: finite-group and finite-algebra exact constants

**Opening exploited -> result.** Exact finite audits of D8 `chi_2` response norms, the sign-posterior `rho_K`, the one-dimensional Z2 `4->2` model with holonomy weights, zero-coupling plaquette anchors, SU(2) class rates, and separator coefficients.

**Clean-room verification.**
- D8: explicit 2x2 matrices satisfy the group law on all 64 products; `chi_2` values are `{-2,0,2}`, mean `0`, variance `1`, `Gmax=2`, central. Single-chain response norms are exactly `1/8` (`n'=2`) and `1/32` (`n'=4`); coherent response norm is exactly `1/4` in both cases; intermediate-index coherent sums reproduce `2^{n'-1}` modes (`2` and `8`).
- Sign posterior: independent enumeration over all `2^K` outcomes gives exactly `rho_1=1/4`, `rho_2=2/5`, `rho_3=29/56`, `rho_4=124/205`, `rho_6=10942/14965`, `rho_8=7990648/9820033`; strictly increasing; `m^2 rho_2=1/10>1/16=m^4` with ratio `8/5`.
- D8 `chi_2` posterior: value-distribution enumeration gives `rho_1=1/16`, `rho_2=19/160`, `rho_8=79429921779019309/214738561342504960`; `m^2 Lambda^2 rho_8 = 79429921779019309/13743267925920317440 > 1/512 = m^2 beta_4^2`.
- Z2 `4->2` model: independently rebuilt 16-configuration weighted matrices for weights `(1,1)` and `(3,1)`. Both satisfy weighted adjointness, `Pi f0=0`, `Q f0=f0`, `P f0=0`, `Tc f0!=0`, `Pi`-commutation, the single-link trial quotient `1`, and the coarse gauge-invariant quotient `E_c/E'=1`. The exact generalized eigenvalues on `W=span{f0,f1}` are `2/3` and `6/7`, checked as the larger root of `det(T-lambda L)=0` (with `det L>0` and nonnegative derivative at the root).
- Zero-coupling anchors: explicit union of plaquette anchors for `n=2,3,4,8` has sizes `32,135,384,5120 = n^3(n+2)`; exact quotient `1+2/n`; overcount over `(1+1/n)^2` is exactly `1/n^2`.
- Rates and separators: `1 - (1/16)(1/4)=63/64`, boundary `1-(1/4)(1/4)=15/16`, adjoint `1-(1/36)(1/9)=323/324`; coefficients `(b^2-1)^2/b^4` reproduce `9/16, 225/256, 3969/4096`; capacity `9/64`; ceiling `9/16`.

**Scope verdict.** PASS for the exact finite-group, finite-algebra, posterior-enumeration and zero-coupling statements; the actual-Wilson `beta_W=0` sharp margin `1+2/n` and finite-volume small-coupling consequences remain restricted to their stated finite-volume/perturbative scope, and no global actual-Wilson `(H2)`, `(H1)`, `BP_loc`, or uniform `lambda_min_perp` statement is closed. Label hygiene note: the headline phrase `CERTIFIED EXACT AUDIT` is outside the canonical seven-label set; map exact finite checks to `PROVED` (and stale-constant refutations to `COUNTEREXAMPLE`/erratum). No mathematical content changes.

---

## 5. Target D: consumer card v3 and conditional absolute floor

**Opening exploited -> result.** The consumer card v3 gives `D(2S)<=Phi_*(X)` with `Phi_*(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)`, locates `x_*` by `Phi_*(x_*)=2/137`, reparameterizes the pinning-ascent rate at fixed `t0` as `Delta >= g(R)/t0` with `g(R)=log(1/(C_* Phi_*(u^{R/2}/64)))/(2R)`, `u=32/63`, and proves the absolute conditional floor `Delta >= L/t0`, `L=(1/2)log(63/32)`.

**Clean-room verification.**
- 90-digit independent evaluation of `Phi_*` gives `Phi_*(c)=2.7942523523224949e-5 < 2/137`; sign change at `271157/1e8` and `271158/1e8` places `x_*` in the stated bracket.
- `L=0.338699411795903...`; `C_* s_* = (1708/25)(2/137)=3416/3425`; `1 - 3416/3425 = 9/3425`; `log(3425/3416)=0.002631195787865...`; `C_* 1870/4096 = 31.191015625`.
- Finite floors reproduce: `g(20)=0.252686009317630`, `g(64)=0.311823395446321`, `g(128)=0.325261403621647`, each strictly below `L`.
- Erratum: the report's displayed expression `R_* = 2 log(64 x_*)/log(63/32)` (without a leading minus) evaluates to about `-5.170787`; the correct `R_* = -2 log(64 x_*)/log(63/32)` gives `+5.170787...`, inside the valid bracket `(5.170781654175, 5.170792542572)`.

**Scope verdict.** PASS at `PROVED` algebra/interval-constant level and `PROVED-CONDITIONAL` for the Wilson-side implication, conditional on the named open tuned-box, exact-side/trajectory matching and quoted Smith inputs. The sign erratum changes only the printed formula; the numerical bracket and every rate/floor bound are unaffected. The earlier note that the prose `~220` factor was a coefficient ratio and that the fixed-`t0` gain is about `189.5x` is consistent with the values checked here.

---

## 6. Errata, scope register, and remaining open leaves

| ID | Finding | Status | Impact |
|---|---|---|---|
| R1 | Fixed-slice report prints `U_hi = 6.279606331...`, `E100` outward upper `0.253544249`, and 12-decimal `X` lower `.314` instead of outward `.313` | Display/rounding erratum confirmed (same as prior audit) | None on exact endpoints or proof |
| R2 | Consumer-card display `R_* = 2 log(64 x_*)/log(63/32)` lacks the minus sign and gives a negative value | Formula/display erratum; corrected `R_* = -2 log(64 x_*)/log(63/32)` | None on quoted bracket `(5.170781654175, 5.170792542572)` or bounds |
| R3 | Finite-group audit uses non-canonical headline label `CERTIFIED EXACT AUDIT` | Label hygiene; map to `PROVED` for exact arithmetic plus `COUNTEREXAMPLE` for stale constants | None on claims |
| R4 | All four reports keep global actual-Wilson targets `OPEN`; no toy/finite/conditional promotion found | Scope audit PASS | No actual-Wilson row promoted |

No load-bearing mathematical refutation, counterexample, or hidden circularity was found in the four targets. The remaining open leaves are unchanged: moving principal tuned box `(B_tun)/(FL_princ)`, `(P)/(P)_s`, all-tori `(H2)_diag/(H1)`, all-f Wilson `(M1)-(M4)`, uniform fibre margin and weighted `M2`, Smith `E`, continuum existence, and the 4D mass gap.

---

## 7. Reproduction inventory

- `cleanroom_referee.py`: pure Python 3 standard library, deterministic; runs targets T1-T4 and prints `CLEANROOM SUMMARY: PASS=72 FAIL=0 TOTAL=72`; supports `--only=T1|T2|T3|T4` and `--recompute-moments`.
- `checks_cleanroom.log`: full 72-check clean-room run, exit 0.
- `clean_moments.log`: independent full recomputation of `E[S'^k]` for `k=0..6` in both parity states (230,883 monomials at `k=6`), exit 0, matching all exact values.
- `rerun_fixed_slice.log`: original fixed-slice suite rerun, 17 PASS / 0 FAIL, exit 0.
- `rerun_realization.log`: original realization/tower suite rerun, 1510 PASS / 0 FAIL, exit 0.
- `rerun_finite_group.log`: original finite-group/finite-algebra suite rerun, 90 PASS / 0 FAIL, exit 0.
- `rerun_consumer_card.log`: original consumer-card suite rerun, 59 PASS / 0 FAIL, exit 0.
- `rerun_threshold_cert.log`: additional independent certification suite rerun during triage, 248 PASS / 0 FAIL, exit 0 (not counted in the 72 clean-room checks).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
