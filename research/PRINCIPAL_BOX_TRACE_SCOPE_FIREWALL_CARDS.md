# Scope Firewall, Errata, and Consumer Theorem Cards for the Principal-Box Trace Bound

**One-line summary.** An exact-arithmetic scope and consumer audit of the 4D SU(2) Wilson principal-box trace criterion certifies the two-sided class witnesses (including the class-boost upper witnesses giving `X_T >= log 3`, `X_T >= log 15`, and `X_T >= log(24 T^3)` on moving principal boxes), records corrected single-link constants and source errata, enforces a machine-checked promotion firewall that only a direct actual-Wilson theorem or counterexample can pass, and maps the still-open atom conditionally to Smith `E`, the tuned-box mass-gap floor, `(H2)/H1/BP_loc` and ultraviolet-OS existence with every missing hypothesis named open.

## Scope statement

No actual 4D SU(2) Wilson existence, ultraviolet-OS, uniqueness, continuum mass-gap, `(H2)`, `(H1)`, `BP_loc`, Smith `E`, or Clay target is proved or refuted here. All statements below are either exact finite-dimensional operator algebra, exact rational interval arithmetic, source-constant audits, quantifier/floor logic, or conditional consumer cards. The principal-box trace atom along the asymptotic-freedom tuning remains **open**.

## 1. Canonical pinned target

Let `c = 1/8192`, `delta = e^c - 1`, and `a_* = log(1/delta)`. Fix `c_1 = 11/(3 pi^2)` and an asymptotic-freedom tuning sequence `beta_N -> infinity` satisfying

`ell(beta_N) = beta_N/c_1 - (51/121) log(1 + beta_N/4) = log N + C(h) + o(1)`.

For `s > 0`, set `T_N = floor(N s)`, spatial side `L_N = 2 T_N`, and let `T_D = D^{1/2} K D^{1/2}` be the actual Wilson transfer operator on `(Z/L_N Z)^3 x T_N` at coupling `beta_N`, with `K = prod_p omega(U_p)`, `omega(g) = exp(beta cos theta)`, and `D` diagonal in the link representation basis (`c_n(beta) = 2 I_{n+1}(beta)/beta`, spin `n/2`, dimension `n+1`). Define

`X_N(s) = log Tr(R_{N,s}^{T_N}) = log(Tr T_D^{T_N} / lambda_max(T_D)^{T_N}) = log(1 + theta_{T_N})`.

The pinned atom is: for an admissible tuning, `exists s > 0 exists N0 forall N >= N0: X_N(s) <= c`. The campaign target is sequence-wise: for every tuning in the class, `exists s > 0 exists N0 forall N >= N0: X_N(s) <= c`. Its single-tuning negation is `forall s > 0 forall N0 exists N >= N0: X_N(s) > c`; the campaign-target negation (a refuting kill witness) is `exists tuning in the class such that forall s > 0 forall N0 exists N >= N0: X_N(s) > c`, i.e. one admissible actual-Wilson sequence failing at every `s > 0`. Failure at a single fixed `s` is not a refutation. With `T_N = floor(N s)`, `s_N = T_N/N` lies in `(s - 1/N, s]`; floor and ceiling conventions differ at a boundary `X_cont(s) = c`, so every actual-Wilson statement must state the floor side or a strict margin.

## 2. Exact two-sided class witnesses and the time-dependent `K = mI` threshold

For a finite box with `P = 3 L^3` spatial plaquettes, `m = e^{-beta P}`, `M = e^{beta P}`, and `D` eigenvalues `d_0 > d_1 >= ...`, let `Q_T = sum_{i>=1} (d_i/d_0)^T`. Over the operator class `mI <= K <= MI` (not actual Wilson):

- **Class minimum.** `K_* = mI + (M-m) P_0` attains `min_K X_T = log(1 + e^{-2 beta P T} Q_T)`. With corrected single-link weights `(n+1)^2` at `beta = 1`: `S_1 = 2.404881925511`, `S_2 = 1.245000694077`, `S_3 = 1.055974999215`; `A_1 = 0.031997050276`, `A_2 = 5.7127925046e-6 = 0.046796 delta < delta`, `A_3 = 2.703321102e-9 = 2.2144e-5 delta < delta`. Hence the class infimum is below `c` for every `T >= 2` (at `L=1,beta=1`), while at `T=1` the low-sector bound gives `e^{-6} Q_1 / delta = 23.07 > 1`.

- **Class-boost upper witness.** `K' = m P_0 + M (I - P_0)` is admissible, with `m=e^{-beta P}`, `M=e^{beta P}`, `P=3L^3`; at `beta=1,L=1`, `P=3`, `m=e^{-3}`, `M=e^3`, `M/m=e^6`. Its transfer matrix has eigenvalues `m d_0` on the vacuum and `M d_i` (`i >= 1`). Whenever `e^{2 beta P} r_1 > 1` (at `beta=1,L=1`, `e^6 r_1 = 96.901`), the largest eigenvalue is `M d_1`, so

  `X_T(K') = log((e^{-2 beta P T} + Q_T) / r_1^T) >= log(Q_T / r_1^T) = log(sum_{i>=1} (d_i/d_1)^T) >= log 3 > c`

  for every `T >= 1` at `L=1, beta=1` (multiplicity 3 of `d_1`); on general boxes where the lowest excited level has multiplicity at least 2 the same line gives `X_T(K') >= log 2 > c`. A previous draft expression `X_T(K') = log(1 + e^{2 beta P T} Q_T)` is withdrawn because it kept `lambda_max = m d_0` instead of `M d_1`.

- **Exact `K = mI` threshold.** `K = mI` gives `X_T = log(1 + Q_T)`. At `L=1, beta=1`, certified exact intervals give `Q_7 in [1.38386e-4, 1.38390e-4] = 1.1336 delta > delta` and `Q_8 in [3.32371e-5, 3.32374e-5] = 0.2723 delta < delta`; `Q_T` is non-increasing, so `K = mI` certifies `X_T > c` only for `T in {1,...,7}` and actually gives `X_T < c` for every `T >= 8`. On principal boxes `L = 2T` at `beta = 1`: at `T = 2`, `Q_2 >= 192 r_1^8 = 2.1271e-3 = 17.42 delta > delta` (192 plaquette loops); at `T = 3`, the lower bound `648 r_1^12 = 2.3895e-5 = 0.1957 delta < delta` no longer certifies `> c`.

- **T-uniform class-boost upper witnesses (not claimed to attain the class supremum; only the `K_*` class infimum attainment is proved).** Besides `K'`, the class admits `K_boost = m d_0 D^{-1} P_+ + m(I-P_+)` where `P_+` projects onto `{d_i/d_0 >= m/M = e^{-6}}` (at `beta=1,L=1`, `P=3`: `m=e^{-3}`, `M=e^3`, so `K_boost` has eigenvalues in `[m,M]=[e^{-3},e^3]`). Because `r_1^3 = 0.013858 > e^{-6} = 0.002479`, all 15 low-sector gauge-invariant states lie in `P_+`, so `dim P_+ >= 15`, the largest eigenvalue of the corresponding transfer matrix is `m d_0`, and `X_T(K_boost) >= log 15 = 2.70805 > c` for every `T >= 1` at `L=1, beta=1`. On moving principal boxes `L = 2T`, the single-plaquette-loop eigenspace witness `K_A = mI + (M-m) P_A` (dimension at least `P_N = 24 T^3`) gives `X_T(K_A) >= log P_N -> infinity` at `beta=1, L>=4`. All three (`K'`, `K_boost`, `K_A`) are class elements only, never the actual Wilson multiplication operator.

Corrected class-only kill test: a class-only proof of `X_T > c` at `T >= 2` is refuted by `K_*`; a class-only proof of `X_T <= c` is refuted by `K_boost` (or `K'`, or `K_A` on principal boxes), not by `K = mI`; the class straddles `c` at `T >= 2` and decides neither actual-Wilson inequality. An explicit admissible actual-Wilson violating sequence at every `s > 0` is the single kill event (`KILLED / COUNTEREXAMPLE`); a direct actual-Wilson proof of the pinned bound is `CLOSED by proof`, not a kill; neither exists in the corpus, so the atom is `OPEN`.

## 3. Source-constant audits and errata intake

- **Corrected single-link weights.** The `(n+1)^2` convention replaces the conservative `(2n+1)^2` overcount in earlier reports. Stale values `S_1 = 4.423925318`, `S_2 = 1.558870650`, `S_3 = 1.126231900`, `A_2 = 1.713115041e-5`, `A_3 = 6.526208059e-9` are not exact; the corrected `A_2, A_3 < delta` strengthen the qualitative class kill. The retracted gauge-invariant table `1,3,9,15` (28 states) is replaced by the exact `1,3,6,5` (15 states) in the seed convention `n = 2j`.
- **Fixed-slice and fixed-box actual-Wilson ceilings.** On the fixed `(1,1,1)` slice at `beta = 1, T = 1`: `X(1) > 0.699862173... = 5733.27 c` (from `L_lo = 12.643831475 > e^c U_hi = 6.279606331`). On the fixed one-site slice `L = 1`: `X_1 > c` for `beta in [1/5000, 8/5]` and `X_2 > c` for `beta in [1/30, 12/25]`, with independently reproduced endpoint lower bounds `1.227`, `1.176`, `408.65` (T=1) and `1.144`, `1.125`, `5.781` (T=2) in units of `delta`. On the fixed principal-aspect box `L = 2, T = 1`: `X_1 >= log(1 + 12 r_1^2 e^{-48 beta})`; at `beta = 1/25`, the exponent is `1.7590490057e-4 = 1.440925 delta`, hence `X_1 > 1.4408 c > c` on `beta in [3/100, 11/200]`. On the next principal box `L = 4, T = 2`, the two-sided-range exponent `e^{-768}(S_2^192 - 1)` is `< delta` for every `beta > 0`. A weak-coupling off-tuning pass holds on principal boxes `L = 2T` at `beta_T = 2^{-T^2}` for `T >= 10`: `X_T <= 24 T^4 2^{-T^2} + 24 T^3 2^{-T^3} C_0 < c`, with the `T = 10` bound `1.893266e-25`.
- **Constants (class endpoints, E-270-01):** at `beta=1, L=1`, `P=3` so the two-sided class is `[m,M]=[e^{-3},e^3]`, ratio `M/m=e^6`, threshold `m/M=e^{-6}`. `K'=mP_0+M(I-P_0)` gives `X_T(K')=log((e^{-6T}+Q_T)/r_1^T)>=log 3>c`; `K_boost=m d_0 D^{-1}P_+ + m(I-P_+)` with `P_+={d_i/d_0>=e^{-6}}` has eigenvalues in `[e^{-3},e^3]`, `dim P_+>=15`, and `X_T(K_boost)>=log 15>c`; `K_A` on principal boxes gives `>=log P_N`, `P_N=24T^3`.

- **Display errata.** The fixed-slice report prints `c_3 = 0.005823` where the exact value is `2 I_4(1) = 0.00547424`; its printed `X_lower = 0.699862173314` versus direct recomputation from the printed nine-digit endpoints `0.699862173440` differs by rounding only; both exceed `0.6998621733` and `5733.27 c`. A draft direction stating the principal-floor bound as `X_N(s) > c` is corrected to the uniform upper bound `X_N(s) <= c`.
- **Non-promotion.** Fixed-slice ceilings, fixed beta windows, the fixed `T = 1` principal-aspect ceiling, the off-tuning weak-coupling pass, two-sided-range method no-gos, class witnesses, abstract positive-transfer majorants, conditional continuum limits, equivalence chains, toy/2D models and synthesis bookkeeping never promote the actual-Wilson moving-box atom.

## 4. Scope firewall and label discipline

The accompanying machine-readable scope firewall encodes:

1. the pinned definitions and quantifier order above;
2. thirteen consumer cards with allowed labels, scope classes (`actual-Wilson moving target`, `actual-Wilson fixed-slice/fixed-box`, `two-sided/abstract class`, `conditional`, `exact finite-box algebra`, `toy`, `graph`, `erratum`), actual-Wilson status, and `promotion = false` on every card;
3. a promotion matrix with exactly two promoting rows: a direct actual-Wilson proof closing the pinned uniform bound with explicit constants, or an explicit admissible actual-Wilson box sequence `beta_N -> infinity` violating it at every `s > 0`; neither exists in the corpus;
4. 26 forbidden non-implication edges, including `X_N(s) <= c` does not imply `(H2)_diag`, `(H1)_all_tori`, `BP_loc`, Smith `E` or mass gap; fixed-slice, fixed-`T=1`, off-tuning, class, method-no-go, abstract, conditional or toy results never promote the moving atom; and the atom is not itself in the eight-leaf existence bundle, so closing it does not reduce the eight-leaf cut set without the named bridge proofs;
5. fourteen missing hypotheses `M1..M8` and six C14-specific hypotheses `H1..H6` (including the seven residual existence-bundle leaves and the atom-to-`E_WILSON` bridge proof), all open;
6. a denylist of stale constants and withdrawn formulas.

A deterministic pure-standard-library validator checks structure, label/scope rules, nonempty hypotheses on conditional cards, the denylist, the direct-only promotion rule and forbidden edges. Fourteen in-memory corruption controls (scope relabels, premature proofs, empty hypotheses, stale constants, promoted fixed-box cards, invalid labels, deleted verdict card, denylisted prose, removed forbidden edge) are all rejected. Check totals: exact-arithmetic audit 69/69 pass; scope validator 22/22 pass with 14/14 corruption controls rejected.

## 5. Consumer-ready theorem cards and missing hypotheses

Every edge below is conditional on the listed open hypotheses; none is an unconditional implication.

- **Atom to Smith `E`.** If `X_N(s) <= c` holds along the pinned trajectory at an admissible box, then the Smith defect obeys `D <= Phi_*(c) = 2.7942523523224949e-5 < 2/137`, and `E` follows through the quoted Smith/OS chain. Required open hypotheses: the atom itself, trajectory/side matching and pinning, the pinned-box criterion, and the quoted Smith/OS chain.
- **Atom to tuned-box mass-gap floor.** A pinned pass at scale `t0` gives `Delta >= L/t0` with `L = (1/2) log(63/32) = 0.338699411795903` (and a finite-`R` schedule `g(R)/t0`; `R_* = -2 log(64 x_*)/log(63/32) ~ 5.17079`, `x_* = 2.7115718183e-3`, `C_* = 1708/25`, `q = 3416/3425`). The floor side `T_N = floor(N t0)` needs floor smoothing / exact side matching.
- **Atom to the gap target.** Conditional through the Wall-I gap rule and the same Smith/OS chain.
- **Atom to `(H2)_diag`, `(H1)_all_tori`, `BP_loc`.** No implication in either direction. Explicit abstract separators show `X <= c` can hold with `(H2)+BP_loc`, and `X = 0` can hold with `BP_loc` failing. Wall-II inputs (diagonal limit, uniform regularity, gap/density control) remain separate and open.
- **Atom to ultraviolet-OS existence and Wightman fields.** Only as one leaf of the balanced eight-leaf bundle `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, SHARP_TIME, WARD_FRAME}`; the other seven leaves are open.
- **Atom to the Clay target.** Conditional through that eight-leaf bundle only; no unconditional existence, mass-gap, or Clay claim is made.

## 6. Verdict

The principal-box trace atom remains **open**. No direct actual 4D SU(2) Wilson proof or counterexample is present in the corpus. On the shortest chain the exact minimal missing lemma is the uniform shell/floor bound `exists s > 0 exists N0 forall N >= N0: q_{T,N}(s) - log M_eff,N(s) >= a_*`, equivalently `m_{1,N} + s_N int_0^infinity e^{-s_N u} G_N(s,u) du <= e^{-(q_{T,N}(s) - a_*)}` eventually, a uniform actual-Wilson upper bound on the rescaled Laplace-Stieltjes transform of the excited-state counting function at one fixed slope. Only a direct actual-Wilson theorem closing this bound or an explicit admissible violating sequence can change the atom's status.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
