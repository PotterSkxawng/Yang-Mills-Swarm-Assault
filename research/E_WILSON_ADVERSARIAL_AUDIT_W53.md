# Hostile Audit of the Wilson Defect-Seed Target: Quantifiers, Constants, Circularity, and Scope

## Summary

An independent adversarial audit of the Wilson defect-seed leaf `E_WILSON` confirms that the exact one-sided statement, its quantifiers, its acyclic shortest-chain role, and its core constants survive hostile review. The tuned-box kill test is also confirmed but only after correcting superseded numerical illustrations, an overbroad "all `T >= 2`" wording, and a `T`-limited class witness. The actual-Wilson target `E_WILSON = E^+` remains **OPEN**; no actual-Wilson proof, counterexample, or row promotion is present.

All arithmetic below was re-derived independently with pure standard-library exact rational and outward-rounded interval arithmetic; no floating point decides an inequality.

## 1. Source-faithful statement

For `G = SU(2)` in the fundamental representation, odd block factor `L >= 13`, fixed `h >= h_F >= e^{20}`, odd `M_B`, spacing `a_N = L^{-N}`, and exact-shooting coupling `beta_N(h)`:

```
D_N(h;S) = 16 log Z_N(S) - log Z_N(2S)
E_WILSON = E^+ :  exists admissible ell_0 in 2 M_B N, exists K >= 1, forall N >= K:
                  D_N(h; ell_0) <= 2/137.
```

Quantifiers are fixed-data `exists ell_0 exists K forall N >= K`: one-sided, all sufficiently large `N` (not a subsequence), `ell_0` and `K` independent of `N` and of any moving box. `E^{+-}` (`|D_N| <= 2/137`) is strictly stronger (abstract witness `log Z = -1/15` gives `D = -1 <= 2/137` but `|D| = 1 > 2/137`; on reflection-positive Wilson, purity gives `D_N >= 0`). `E_WILSON` is a physical-torus defect bound and is not identical to the spectral tuned-box quantity `X_T = log(Tr T_D^T / lambda_max(T_D)^T)`.

## 2. Independently certified constants

- `c = 1/8192`, `delta = e^c - 1 = 1.22077763383771e-4`.
- Printed constants: `C* = 1708/25`, `s_seed = 2/137`, `q = C* (2/137) = 3416/3425`, `1 - q = 9/3425`, `log(3425/3416) = 0.00263119578786518`.
- Exact-envelope constants: `C_exp in (680041/10000, 6800419/100000)` (central `68.004180688439...`), `q_exp` central `0.992761761875...`, `-log q_exp > 363/50000 = 0.00726`; rounded-majorant `C_opt_rat = 68.1822091741...` has floor `93/20000 = 0.00465`. Ordering: `log(3425/3416) < 93/20000 < 363/50000`, ratio `242/155`. All are conditional on `E^+` plus the deterministic existence/gap chain, not unconditional mass-gap bounds.
- Dyadic repair: `delta_10^max = 9.892662648e-4 > 1/8192 > delta_11^max = 6.686121378e-5`.
- At `beta = 1`, `L = 1`: `r_1 = I_2(1)/I_1(1) = 0.24019372387009`, `r_2 = 0.03922510452`, `r_3 = 0.004843096752`.
- Low-sector sums (excluding the vacuum): `Q_1 = 3r_1 + 6r_1^2 + 5r_1^3 = 1.13602683409404`, `Q_2 = 3r_1^2 + 6r_1^4 + 5r_1^6 = 0.194010137631825`, `Q_3 = 3r_1^3 + 6r_1^6 + 5r_1^9 = 0.0427379951010165`.
- Exact SU(2) Peter-Weyl gauge-invariant class sum `G_T = sum_{n != 0} dim_3(n) prod_i r_{n_i}^T`, with `dim_3(n_1,n_2,n_3) = #{(j_1,j_2,j_3): 0 <= j_i <= n_i, |j_1-j_2| <= j_3 <= j_1+j_2}`. Certified values:
  - `e^{-6} G_1 / delta >= 29.997 > 1` (class infimum above `c` at `T = 1`);
  - `e^{-12} G_2 / delta = 0.010060933149`;
  - `e^{-18} G_3 / delta = 5.355752766e-6`;
  - tight product upper `0.020398502 delta` and full-space corrected upper `0.04679634 delta` at `T = 2`;
  - tight product upper `1.0734776e-5 delta` and full-space corrected upper `2.2144255e-5 delta` at `T = 3`.
- Superseded `(2n+1)^2` full-space overcount: `0.140329819 delta` at `T = 2`, `5.3459433e-5 delta` at `T = 3`; still `< delta`, so the no-go conclusion survives while the exact class infimum is about 14 times smaller at `T = 2` (and about 10 times smaller at `T = 3`).
- At `K = mI`: `X_T = log(1 + G_T) >= log(1 + Q_T)`, giving `log(1+Q_2) = 1452.6 c` and `log(1+Q_3) = 342.8 c`. At `T = 7`, `Q_7/delta = 1.1336 > 1`; at `T = 8`, `Q_8/delta = 0.2723 < 1` and `G_8 <= 3.32373e-5 = 0.2723 delta`, so `K = mI` stops exceeding `c` at `T = 8`.
- `beta = 1/6`, `T = 2`, `L = 1`: class lower exponent `e^{-2} Q_2(r) = 5.7806 delta > delta`, so the class infimum exceeds `c` on this already-known window; "class-only dead at `T >= 2`" is false without box/coupling qualification.
- Witnesses: `15 log 2 = 10.3972077 > 2/137` (ratio `712.21`); `512/35072 = 2/137`; `delta`.

## 3. Errata and clarifications

1. **Superseded class-extremum values.** `A_2 = 0.14033 delta` and `A_3 = 5.346e-5 delta` are `(2n+1)^2` overcounts; canonical exact gauge values are `0.0100609331 delta` (`T = 2`) and `5.35575e-6 delta` (`T = 3`), with tight/full upper bounds as listed above.
2. **Overbroad "class-only dead at `T >= 2`".** The class infimum is `< c` at `beta = 1, L = 1, T = 2, 3`; for `L = 1, T >= 3` all `beta > 0`; for `L >= 2, T >= 3` all `beta > 0`; and on every principal box `L = 2T, T >= 2` for all `beta > 0`. It is **not** below `c` on the `T = 2, L = 1` window `beta in [1/30, 12/25]`, where the class bound itself proves `X_2 > c`. Certified bracket at `L = 1, T = 2`: class infimum `> c` on `[3/32, 15/32]`, `< c` on `[9/16, 3/2]`, crossing in `(15/32, 9/16)`.
3. **Infimum formula.** `K_* = mI + (M-m)P_0` attains `log(1 + e^{-2 beta P T} G_T)`, not `log(1 + A_T)`; the latter is only an upper bound.
4. **`K = mI` is not an all-`T` witness.** It witnesses that class-only `X_T <= c` fails at `T = 2, 3` (and `T <= 7` at `beta = 1, L = 1`), but at `T = 8` it gives `0.2723 c < c`. A `T`-uniform class witness is the admissible equalizing operator `K_eq = diag(m d_0/d_i on the 15 low-sector states, m otherwise)`, valid because `r_1^3 = 0.0138575 > e^{-6} = 0.00247875`; it yields 15 equal top eigenvalues `m d_0` and `X_T(K_eq) = log(15 + tail) >= log 15 > c` for every `T >= 1`. On `L >= 2, beta >= 1`, a two-loop equalization gives `X_T >= log 2 > c`.
5. **Class maximum.** Over the relaxed class `mI <= K <= MI`, the exact maximum is `log Phi_D(T)` with `Phi_D(T) = max_{L in [m d_0, M d_0]} [N_D(L) + (M/L)^T sum_{i: M d_i < L} d_i^T]`, attained at `L = m d_0` or a breakpoint `M d_k` by a `D`-diagonal operator. Both class extrema are `D`-diagonal (Fourier multipliers), whereas the actual Wilson `K = prod_p omega(U_p)` is a multiplication operator; the class relaxation therefore cannot decide actual-Wilson `X_T`.
6. **Floor label.** `93/(20000 ell_0)` is the rounded-majorant `C_opt_rat` floor, not implied by printed `C*`; the exact-envelope floor is `363/(50000 ell_0)`. All conditional.
7. **Notation.** Keep `s_seed = 2/137` (`D_*`) distinct from the tuned-box `s_tun = e^{x_*} - 1 = 0.002715251454...` (`x_* = 0.002711571818...`) and `s_opt_exp = 0.014692268124...`. State `Q_T = 3r_1^T + 6r_1^{2T} + 5r_1^{3T}` (excluding the vacuum) explicitly; no `e^{-6T}` factor multiplies `Q_T` at `K = mI`.
8. **Target fidelity.** Any summary must include `ell_0 in 2M_B N`, fixed shooting data, `D_N = 16 log Z_N(ell_0) - log Z_N(2 ell_0)`, `N >= K` (all), and one-sidedness; and must separate `E^+` from `X_T <= c`.
9. **Display fixes.** An old mixed-convention display `D_e = sum (2n+1)c_n chi_n` with `c_n = 2I_{n+1}/beta` should read `sum (n+1)c_n chi^{(n/2)}`, with single-link block dimension `(n+1)^2`; a printed `Q_3 = 0.042735` should read `0.0427379951`. Neither affects any computed conclusion.

## 4. Circularity and scope

- `E_WILSON` is a source leaf and never a rule head; no gap or Wall-II node feeds existence; `E^+` is not used to prove itself; `E^+ <=> (B_*(x))` for `0 < x <= x_*` is a quoted conditional bridge, not a proof.
- Fixed-slice actual-Wilson bounds (`X_T > c` at `(1,1,1), beta = 1, T = 3..7`; weak-coupling fixed boxes; the principal-aspect `L = 2, T = 1` box on `beta in [3/100, 11/200]`), the super-weak-coupling principal-box pass sequence `beta_T = 2^{-T^2}` (`T >= 10`, off asymptotic-freedom tuning), rational testbeds, abstract partition witnesses, and finite operator algebra are not `E^+` and do not prove or refute the moving principal tuned-box target. All remain labelled at finite, fixed-slice, model-class, or operator-algebra scope.
- No actual-Wilson counterexample to `E^+` and no actual-Wilson proof of `E^+` is present. `E_WILSON` is **OPEN**; the kill test is a method/route kill only.

## 5. Verdict

**Survival after errata.** The exact statement, quantifier order, acyclic proof role, and core constants survive. The class-only tuned-box route is dead at the stated windows (`beta = 1, L = 1, T = 2, 3`; `T >= 3` all `beta > 0`; principal boxes `T >= 2` all `beta > 0`), and neither class-only inequality decides actual-Wilson `X_T`. The actual-Wilson leaf `E_WILSON = E^+` remains **OPEN**, with minimal missing input an actual-Wilson-specific lower bound on the multiplication structure of `K` beyond `mI <= K <= MI` (or a finite moving-principal-box certificate on the tuned sequence).

## 6. Follow-up audit of the final finite-slice and route results

A second hostile audit pass verified the newly reported fixed-slice `P_2` compression on the untruncated `(1,1,1)` Wilson transfer operator at `beta = 1`: an independent exact quaternion-moment engine reproduces all five exact moment tables `E[w S'^k]` for `k = 0..6` (including the `k = 4,5,6` entries), rebuilds the degree-6 Chebyshev-Bessel envelope (tail `5.480705992793e-4`), and confirms `alpha = 1.758811885305`, `lambda_max(P_2 T P_2) <= 5.262504616`, tail `mu = e^3 c_2^2 c_0 <= 0.044628659`, `U_hi = 5.307133275`, and hence certified `X_T > 1/8192` for `T = 1..9` on the fixed `(1,1,1), beta = 1` slice (`T = 8`: `3.575 c`; `T = 9`: `1.185 c`; `T = 10`: bound `0.393 c`). This is a fixed finite non-principal slice only - not `E_WILSON`, not the moving principal box, not continuum. The weak-coupling flat-connection bump theorem on the fixed one-site box (`liminf_{beta->infinity} X_T >= log 2 > c` for each fixed `T`, with `X_2 >= 1021 c` certified at `beta = 10^20`) and its moving-principal-box failure lemma also survive audit, subject only to non-load-bearing display/proof corrections (missing `c_0^P` factor in the displayed Rayleigh quotient; orthogonalization loss is `O(eta U)` rather than `eta^2 U`, with the conclusion and certified numbers unchanged). The abstract short-time trace-power bootstrap is a valid sufficient route whose actual-Wilson hypothesis remains open; the consumer bridge card keeps `E_WILSON` OPEN and never a rule head; the Lean core has no `sorry`/custom axioms (`delta10_gt_c`, `delta11_lt_c` axiom-free; grind theorems use only `propext`, `Classical.choice`, `Quot.sound`); the clean-room harness passes 50/52 with two stale pin hashes pending refresh; and a full scan of live outputs finds zero real overclaim/promotion or toy-promotion hits. `E_WILSON = E^+` remains **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
