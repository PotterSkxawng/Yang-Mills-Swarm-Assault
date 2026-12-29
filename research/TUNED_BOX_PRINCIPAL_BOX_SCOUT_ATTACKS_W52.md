# Tuned-box and principal-box transfer limits: opening map, corrected constants, and five concrete attacks

**Scope.** This is a research-scouting report on the actual four-dimensional SU(2) Wilson tuned-box and principal-box transfer problem. It collects exact credits, reconciles three corrected constants/statements, and proposes five falsifiable attacks. It proves no new actual-Wilson theorem and no actual-Wilson counterexample; all actual-Wilson tuned-box/principal-box, continuum and mass-gap targets remain open. External results keep their source scope and licences.

## Summary

- The newest internal wave reports on the tuned-box transfer criterion, the energy-shell/Weyl duality, the Wilson-specific Fourier band bound, finite-moment obstructions, the consumer bridge, the two-sided class extremum and the principal-box limit program were mapped to five concrete attacks.
- Exact errata: gauge-invariant link multiplicities for link labels `n_i <= 1` are `1,3,6,5` (15 states; `n = 2j` spin `n/2`), not `1,3,9,15`. The one-link weight sum is `S_T = sum_n (n+1)^2 r_n^T`, not `(2n+1)^2 r_n^T`. Energy-shell majorant sharpness for real-valued nondecreasing `H` requires the floor correction `G <= H  <=>  G <= floor(H)`.
- Every proposed attack has an exact first step and a falsifiable kill test; none is an actual-Wilson proof at the principal box.

## Corrected constants and errata

Core tuned-box dictionary: `c = 1/8192 = 1.220703125e-4`, `delta = e^c - 1 = 1.220777633837710765...e-4`, `a_* = log(1/delta) = 9.010852311502157306090797...`, `a_* + log 8192 = 18.0217656587814463...`.

1. **Gauge-invariant multiplicities.** With link label `n = 2j` (spin `n/2`, dimension `n+1`, `c_n = 2 I_{n+1}(beta)/beta`), SU(2) tensor products step by 2 in `n`. Exact character-ring arithmetic gives `dim Inv(End(V_1)^{tensor k}) = 1, 1, 2, 5` for `k = 0,1,2,3`, hence ordered-sector dimensions `(000):1`, `(100) x 3:1 each`, `(110) x 3:2 each`, `(111):5`, total **15**. The claimed 28-state table `1,3,9,15` is false and withdrawn; the fixed-slice beta=1 block dimensions `(110):2`, `(111):5` and the `X(1) > 0.699862173314 = 5733.2709 c` ceiling are unaffected.
2. **Single-link multiplicity in `S_T`.** `S_T = sum_{n>=0} (n+1)^2 r_n^T` with `r_n = I_{n+1}(1)/I_1(1)` (not `(2n+1)^2`). Corrected values: `S_1 = 2.4048819255`, `S_2 = 1.2450006940`, `S_3 = 1.0559749992`; `A_2 = e^{-12}(S_2^3-1) = 5.712793e-6 = 0.046796 delta`, `A_3 = e^{-18}(S_3^3-1) = 2.703321e-9 = 2.214e-5 delta`. The exact gauge-invariant class envelope `e^{-6T}(Z_GI-1)` at beta=1 is `29.9971 delta` (T=1, `> delta`), `0.01006093 delta` (T=2, `< delta`), `5.3558e-6 delta` (T=3, `< delta`). The T=2,3 class-only kill test strengthens; the low-sector lower bound `Q_1 = 3 r_1 + 6 r_1^2 + 5 r_1^3` and the beta-window bounds `X_1>c` on `[1/5000,8/5]`, `X_2>c` on `[1/30,12/25]` stand.
3. **Energy-shell sharpness floor.** Since the excited counting function `G` is integer-valued, for real nondecreasing `H` one has `G <= H <=> G <= floor(H)`; the exact supremum is `m_1 + s * integral e^{-s u} floor(H(u)) du`, approached by atomic spectra. The majorant/soundness direction is unchanged. Example: `H(u)=u/(2(1+u))` lies in `(0,1/2)`, so any `G <= H` is identically zero with `M_eff = m_1`, while the integral is positive.

## Five concrete attacks (open proposals, exact credits)

### 1. Principal-geometry exact class-extremum table and envelope-only no-go

- **Credits.** Exact two-sided class extremum `min_{mI<=K<=MI} X_T = log(1 + e^{-2 beta P T} sum_{i>=1} (d_i/d_0)^T)`, attained at `K_* = mI + (M-m) P_0` (class/abstract extremum). Two-sided lower bound and principal method no-go for spatial side `L >= 2`, time `T >= 3`, all `beta > 0`. Corrected weight table above.
- **Gap.** The certified class evaluation exists only at `L=1, beta=1`; principal geometry `(2T)^3 x T` (`P = 24 T^3`) has no exact class-extremum table with the corrected multiplicities, and the no-go is not sharp in `beta`.
- **First step.** Exact rational Bessel enclosures for `r_n(beta)`, exact gauge-invariant multiplicities `m(a,b,c) = sum_j (N^j_{abc})^2`, and the class envelope `A_T^{GI}(beta) = e^{-2 beta P T}(Z_GI - 1)` for `T=1,2,3`, `beta=1` (plus a `beta=2` control), with the crossing `beta_c(T)` where `A_T^{GI} = delta`.
- **Kill test.** A certified class infimum `> c` at a principal box opens an envelope-only window there; certified `< c` at `T=2,3` closes every proof using only `mI<=K<=MI` and the spectrum of `D` with certified constants. No actual-Wilson claim.

### 2. Actual-Wilson T=2 fixed-slice K-specific bound beyond the class optimum

- **Credits.** Exact fixed-slice beta=1 certificate `L_lo = 12.643831475 <= Tr T`, `lambda_max(T) <= 6.279606331`, `L_lo > e^c U_hi`, `X(1) > 0.699862173314 = 5733.2709 c` (PSD-index compression + degree-6 Chebyshev-Bessel envelope). Class infimum at `T=2` is below `c` (`0.01006093 delta`). Actual Wilson six-plaquette star-fusion cumulants at beta=1 (`C_6(1/4) = +0.04356876275`, `C_2 = +0.16333357259`, `C_4 = -0.02994021609`). One-site actual-Wilson bound `X_2>c` on `[1/30,12/25]`.
- **Gap.** At `T=2` the class-only infimum is below `delta` by a factor ~99, so a proof of `X_2>c` on a large slice must use the actual multiplication operator `K`; the T=1 method has not been extended to `Tr(T^2) = Tr(D K D K)`.
- **First step.** On the untruncated `(1,1,1)` beta=1 slice, bound `Tr(T^2)` below and `lambda_max(T^2)` above by PSD-index sector compression with exact moments up to order 6 on the two-plaquette/quaternion words, using the star cumulants for the multi-body correction.
- **Kill test.** Certified outward-interval `L2_lo > e^c U2_hi` yields `X_2>c` (actual-Wilson fixed slice, not principal); if the margin fails or the envelope tail exceeds budget, record the exact barrier. No toy/class result may be presented as principal-box.

### 3. FL_shell majorant from the Wilson-specific Fourier band bound

- **Credits.** Exact energy-shell duality `M_eff = m_1 + s_N * integral e^{-s_N u} G(u) du`, equivalent to `X_T<=c <=> m_1 + s_N * integral e^{-s_N u} G_N <= e^{-(q_T-a_*)}`; floor-corrected majorant theorem; post-AF-like obstruction with jump `R_M = 2^{floor(M/2)}`, `u_M ~ 1/M`; Peter-Weyl band-shift lemma and Wilson-specific tail bound `||T - P_N T P_N|| <= B_N^W`, with `B_8^W <= 7.231452688e-5 < delta`, sufficient cutoff `N_abs^W = 8` at beta=1, `B_N^W < U_C` for beta=1, `N=5..12`.
- **Gap.** The energy-shell route is lossless given a uniform integrable shell majorant; the Wilson-specific band bound is a truncation-norm budget and has not been converted into a shell/counting-function majorant `H_N(u)`.
- **First step.** From the band-shift labels, bound the excited energy gaps below by log-ratios of character weights and build an explicit step majorant `H_N(u)`; apply the floor-corrected majorant theorem to `floor(H_N)` at the pinned beta=1 `(1,1,1)` slice and compare with `e^{-(q_T-a_*)}`.
- **Kill test.** Certified `m_1 + s_N * integral e^{-s_N u} floor(H_N) du <= e^{-(q_T-a_*)}` at a pinned box closes the shell lemma there; an exact lower jump violating every fixed polynomial/exponential profile is a sharp obstruction. No actual principal-box upgrade unless uniform in `N` and `beta`.

### 4. 4Y-M StarCert translation-or-kill at the new pin

- **Credits.** Deep Bhattacharjee, Bhattacharya, Lockwood, Romanov, Sessford, Singha Roy; `anaxia-research/4Y-M` at commit `3c9668e2b7a743976b38163b7157b1806f4549d8` (MIT); Preprints `202611.1282` v5, DOI `10.20944/preprints202611.1282.v5`, CC-BY-4.0, Crossref HTTP 200 created 2026-12-24T03:35:34Z. Source audits: 106 Lean files / 23,086 lines / 693 axiom lines; `certificate_third` conditional on `hE3 : X <= psi` and `hstar : psi <= starBound`; no `.lean` change in the merged README update.
- **Exact arithmetic.** `starBound(1/3,1012,575769/500000) = A/15003/(575769/500000)^504 = 3.3547058586e-5 < 1/28684 = 3.4862641194e-5` (`A = 3855517133398885537833564700672`); `x_* = log(2/(1+e^{-1/14341})) = 3.4864464384e-5 = 0.28561 c`; `starBound = 0.27482 c < c`; box `2024^3 x 1012` (aspect 2), `T_* = 1012` fixed, `0 <= b <= 1/3`; orbit bound only to `beta_W <= 0.3626`.
- **Gap.** No quantifier/exact dictionary maps `X(T;b)` at fixed `T_*=1012`, fixed `b<=1/3` (or `<=0.3626`) to a moving principal tuned box with `T_N = floor(N s)`, `beta_N -> infinity`.
- **First step.** Line-locked dictionary proof, including all `hE3`/`hstar` obligations and a check whether any tuned sequence hits the fixed box or coupling range.
- **Kill test.** An exact implication to an actual-Wilson tuned box with matching parameters would be a genuine external edge; otherwise record a no-transfer verdict. Kill any citation of the rotated-slab/twelve-corollaries and the new repo title as Lean-verified or unconditional, and any use of the stale pin or old "v5 unregistered" note.

### 5. Floor/exact-side quantization and parity-gated oscillation in the tuned-box to Smith-E chain

- **Credits.** Consumer card v3: literal fixed-`l0` Smith `E` requires exact side `T_1 = N t_1`, while the floor side `floor(N t_1)` gives moving boxes only and needs a separate floor-smoothing input (open); conditional absolute floor `Delta >= L/t0`, `L = (1/2) log(63/32) = 0.338699411795903`. Parity-gated floor family `g(N)=max(1,floor log_2 log_2 N)`: rational-scale limit `0`, every irrational `liminf=0, limsup=e^{-t}`. Untimed family `g=floor sqrt(N)`: `liminf_N B_N = Q cap [0,1)`, rational limit `0`, every irrational `limsup=e^{-t}`; 2D Z2 floor-bias `N(X_N^floor - X_cont) = theta_N K(s) + O(1/N)`. Boundary families `X_N(s)=c +- 1/N` and the counterexample showing `(P)_s + X_cont(s) < c` without trace convergence does not imply the tuned-box criterion.
- **Gap.** `(B_tun)` is along `T_N=floor(Ns)` while the exact-side ascent uses `T_1=N t_1`; no exact first-order floor-bias formula exists for `X_N(s)` of the tuned-box transfer, and it is undecided whether rational boxes `s_0=T_0/N_0` remove the obstruction or whether a floor-smoothing lemma is the missing input.
- **First step.** Derive `X_N^floor(s) - X_cont(s)` around `theta_N={Ns}`, prove or refute a two-sided floor-oscillation counterexample with uniform tightness, and audit the `t0/t1` quantifier for rational boxes.
- **Kill test.** A certified two-family counterexample with identical continuum limit and opposite floor behavior at every irrational, or a proof that rational boxes avoid the obstruction and deliver exact-side Smith `E`; a claimed tuned-box result may not be inferred from `X_cont(s)<c` alone.

## Reproducible checks

Pure Python 3 standard-library script, deterministic, read-only: 110 PASS / 0 FAIL. It certifies the core constants, line-locked source anchors, exact SU(2) character-ring multiplicities, corrected Decimal weight sums and class envelopes, 4Y-M cleared-denominator StarCert arithmetic, and corruption controls rejecting the `(2n+1)^2` weight table, the retracted `1,3,9,15` table, a stale `a_*`, and a corrupted StarCert denominator.

## External scope and licence notes

- Brandon Yates Zenodo records cited above: CC-BY-4.0, single author, unrefereed/AI-assisted, DOI `10.5281/zenodo.<id>`; external claims only, not independent proof inputs. 2D/3D items (`25585664`, `25585794`, `25586463`, `25585853`) keep dimension restrictions; no 4D import.
- 4Y-M: MIT repository, CC-BY-4.0 preprint (unrefereed); conditionally proved library and verified rational arithmetic only.
- rStation and Shoal: no reuse licence captured; cite-only, not imported. Yi Yu: no licence field; cite-only. Balaban: Springer TDM only; cite-only.
- Actual four-dimensional SU(2) Wilson existence, uniqueness, tuned-box/principal-box criteria, continuum mass gap and Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
