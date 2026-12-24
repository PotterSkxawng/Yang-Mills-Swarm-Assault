# Integrator card

- **Exact claims and labels:**
  1. **PROVED (algebra, independent proof check):** sharp two-block compression theorem (prior compression-tail report): for `T = D^{1/2} K D^{1/2}` with block-diagonal `D >= 0`, `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b <= a`, `0 <= K <= M I`, `sup_K ||T - PTP|| = M a^2 b / (2a - b)`, attained by an explicit rank-one two-state `K`. No gap found in the prior proof or extremizer.
  2. **PROVED (algebra, new):** greedy majorization trace-power bound. For a positive transfer block `T_e >= 0`, finite-rank truncation `B_e = P_e T_e P_e` with stored eigenvalues `b_1 >= b_2 >= ... >= b_R`, `lambda_k(T_e) >= lambda_k(B_e)`, `sum_j (lambda_j(T_e) - lambda_j(B_e)) = Tr(Q_e T_e Q_e) <= dt_e`, and `lambda_max(T_e) <= lp_e + mu_e` with `lp_e = lambda_max(B_e)`, `mu_e = e^{3 beta} max_{a in Q_e} D_a`, one has `Tr(T_e^k) <= G_k(b; L_e, dt_e)` where `L_e = lp_e + mu_e` and `G_k` is the convex maximum obtained by greedily filling the largest coordinates up to cap `L_e` with total excess `dt_e`. The same bounds give a direct all-`T` excited-trace certificate `X_T <= log(1 + theta_T^{up})`.
  3. **ERRATUM / stale seed value (confirmed):** the seed sector trace-tail report's per-sector top bound `min((sqrt(lp_e)+sqrt(mu_e))^2, lp_e + dt_e)` omits the strictly dominating sharp PSD compression bound `lp_e + mu_e` (valid because `mu_e <= dt_e`, and `(sqrt(lp)+sqrt(mu))^2 = lp + mu + 2 sqrt(lp mu) > lp + mu`). Consequences at `beta = 2`, `nmax = 4`, q6 stored grid: `Delta_flux^lo` rises from `0.341975` to `0.375680604`, and `T_cert` falls from `32` to `30`. The later N6-grid bracket report already published `0.375680604` and `30`; the seed report's `32` and `0.341975` must be cited as superseded, not current.
  4. **NUMERICAL on stored entries, PROVED-CONDITIONAL on exact truncated entries (new):** with the greedy majorization bound, per-sector gaps, and direct power `T` on the N6/q6 `nmax = 4` stored spectra:
     - `beta = 2.0`: `Delta_flux^lo = 0.375680604`, `Delta_0^lo = 1.630582600`, **`T_cert = 27`** with `X_up(27) = 1.177094989e-4 < c = 1.220703125e-4 < X_up(26) = 1.713947775e-4` (improves `32 -> 30 -> 27`; numerical truncated `T_min = 26`).
     - `beta = 1.5`: `Delta_flux^lo = 0.642275990`, `Delta_0^lo = 2.098417748`, **`T_cert = 16`** with `X_up(16) = 1.032598399e-4 < c < X_up(15) = 1.962755836e-4` (improves `17 -> 16`; matches numerical truncated `T_min = 16`).
  5. **SURVIVES / OPEN:** the sharp two-block theorem is correct; its sharpness is sharp only in the stated norm/positivity class of arbitrary `K` (not for the specific Wilson multiplication operator `K`, as the prior report correctly notes). Actual 4D SU(2) Wilson `X_N(s) <= 1/8192` at a pinned tuned principal box (`C01-L1`) remains **OPEN**; the finite `1^3`-slice certificate here does not prove it, and no seed claim reviewed overclaimed it.
- **Scope:** 4D SU(2) Wilson transfer operator on the spatial `1^3` torus (one link per spatial direction), character cutoff `nmax = 4`, `beta = 1.5, 2.0`, stored deterministic-quadrature spectra (1359 states per coupling). Not the moving principal box, not the continuum limit, not larger spatial boxes. The algebraic lemmas hold for arbitrary positive operators in the stated class.
- **Constants:** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.2207776338377108e-4`; `a_* = log(1/delta) = 9.010852311502157`; `e^{3 beta}` at `beta = 1.5, 2.0`; `L_e = lp_e + mu_e`; exact values in the table below.
- **Files:** `CLAIM.md`, `REPORT.md`, `redteam_cert.py`, `redteam_cert.log`, plus audit scratch `explore.py`, `explore.log`, `explore2.py`, `explore2.log`, `explore3.py`, `explore3.log` (all slot-local).
- **One-line public summary:** Red-team audit of the sharp compression-tail and finite-slice transfer certificates: the sharp two-block theorem survives, two seed values are corrected as stale/loose, and a sharper greedy-majorization bound improves the `beta = 2` all-time ceiling from `30` to `27` and the `beta = 1.5` ceiling from `17` to `16`.
- **Opening exploited:** sharp two-block compression theorem plus the sector trace-tail all-`T` certificate from the previous wave's fixed-slice spectral package; the prior N6-grid PSD compression lemma and raw spectrum were used read-only.
- **Ledger item moved:** `C01-L4` (finite 4D Wilson box truncation/character certified bounds) sharpened with an erratum and new numerical-on-stored-entries ceiling; `C01-L1` (actual tuned principal box `X_N(s) <= 1/8192`) audited and remains OPEN.

---

## 1. Audit scope, method, and verdict summary

This is an adversarial audit of the previous wave's leading claims feeding `C01-L4` and `C01-L1`:

1. the sharp two-block compression norm theorem and its class-only sharpness statement;
2. the finite `(1,1,1)`-slice norm/trace tail formulas and interval enclosures;
3. the sector trace-tail all-`T` certificate at `beta = 1.5, 2.0`, `nmax = 4`;
4. quantifiers, constants, uniformity, circularity, and inherited source fidelity, including whether stale seed values were superseded inside the same prior wave.

Method: independent pure-stdlib recomputation from the stored q6 raw spectrum table (`redteam_cert.py`), exact paper proof checks for the linear-algebra lemmas, randomized feasible-instance checks of the new majorization inequality (2000 trials, worst ratio `0.999999998809`), and line-by-line comparison with the prior reports. All numerics are deterministic double precision evaluated from stored floating spectra; the algebraic lemmas are exact. Consequently the final finite-slice numbers carry the same label as the seed: `NUMERICAL` on stored truncated entries and `PROVED-CONDITIONAL` on exact evaluation of the truncated matrices (exact interval quadrature remains `OPEN`).

Verdicts:

| Attacked claim | Verdict | Reason |
|---|---|---|
| Sharp two-block compression theorem `sup_K ||T-PTP|| = M a^2 b/(2a-b)` | **SURVIVES** | Independent proof check and extremizer algebra match; 2000 feasible 2x2 tests pass. |
| Sharpness of `delta_N^sharp` | **SURVIVES (class only)** | Sharp for arbitrary `0 <= K <= M I`, not for the specific Wilson multiplication `K`; prior text already marks this distinction. |
| Recertified interval containment and identities `delta_W36 = delta_sharp*(4-r_N)` | **SURVIVES** | Scripts rerun PASS; `4 - r_N` identity verified. Minor endpoint notation erratum in Section 3. |
| Seed `Delta_flux^lo(2) = 0.341975`, `T_cert(2) = 32` | **ERRATUM / STALE** | Omits the dominating sharp PSD bound `lp + mu`; later N6-grid report already had `0.375680604` and `30`. |
| Seed `T_cert(1.5) = 17` | **SUPERSEDED** | Improves to `16` with the greedy majorization/direct-power bound; later N6 report had `17`. |
| Actual 4D SU(2) Wilson principal-box `X_N(s) <= 1/8192` | **OPEN (confirmed)** | No seed proves it; finite `1^3`-slice results are not principal-box theorems. |

## 2. Surviving theorem: sharp two-block compression

Let `H = H_P oplus H_Q`, `P` the projection onto `H_P`, `D = D_P oplus D_Q >= 0` with `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b <= a`, `0 <= K <= M I`, `T = D^{1/2} K D^{1/2}`, `B = PTP`. Then `||T - B|| <= M a^2 b/(2a - b)`, with equality for `D = diag(a^2, b^2)` and `K = M [[1 - rho, q], [q, rho]]`, `rho = a/(2a - b)`, `q = sqrt(rho(1 - rho))`.

Audit of the proof: for unit `x = (u, v)` with `w = D_Q^{1/2} v`, `d = <w_hat, (K/M) w_hat>`, `zeta = ||w||/b`, every `2x2` compression of `K/M` obeys `|c'|^2 <= min(a'd, (1-a')(1-d)) <= d(1-d)`, so `||P K w_hat|| <= M sqrt(d(1-d))`. With `eta = zeta sqrt(d)` and `(1 - zeta^2)(1 - d) <= (1 - eta)^2`, the quadratic form is bounded by `M(2ab eta(1 - eta) + b^2 eta^2) <= M a^2 b/(2a - b)`. The extremizer eigenvalue algebra checks identically: with `t = b/a`, the residual `T - B = M [[0, ab q], [ab q, b^2 rho]]` has largest eigenvalue `M a^2 b/(2a - b)`.

No circularity or hidden uniformity was found. The theorem is pointwise in `beta` and `N`, and its sharpness counterexample is a two-state `K` in the allowed class. Applying it to the Wilson slice uses only `||D_P^{1/2}|| = c_0^{3/2}`, `||D_Q^{1/2}|| = sqrt(c_{N+1} c_0^2)`, and `0 <= K <= e^{3 beta} I`; the equality case is not claimed to be realized by the Wilson `K`. The `(1,1,1)` specialization `delta_N^sharp = e^{3 beta} c_0^3 sqrt(r_N)/(2 - sqrt(r_N))` and the identity `delta_N^{report}/delta_N^sharp = 4 - r_N` with `r_N = I_{N+2}(beta)/I_1(beta)` are algebraically exact.

## 3. Errata and label clarifications

**E1 (main erratum: stale/loose finite-slice ceiling).** The seed sector trace-tail report bounds the top flux eigenvalue in sector `e` by

    lambda_e^1 <= min( (sqrt(lp_e) + sqrt(mu_e))^2, lp_e + dt_e ),

where `lp_e = lambda_max(P_e T_e P_e)`, `mu_e = e^{3 beta} max_{a in Q_e} D_a >= ||Q_e T_e Q_e||`, and `dt_e = e^{3 beta} Tr(Q_e D) >= Tr(Q_e T_e)`. The sharp PSD compression bound (proved independently and also present in the later N6-grid report) is

    lambda_k(T_e) <= lambda_k(P_e T_e P_e) + ||Q_e T_e Q_e|| <= lp_e + mu_e  (k = 1).

Since `mu_e <= dt_e` and `(sqrt(lp_e) + sqrt(mu_e))^2 = lp_e + mu_e + 2 sqrt(lp_e mu_e) > lp_e + mu_e`, the sharp bound strictly dominates the seed's minimum whenever `lp_e, mu_e > 0`. At `beta = 2`, single-wrap sector `(1,0,0)`:

    lp = 84.552623457, mu = 1.633337788, dt = 4.587803111;
    old min = min(109.669, 89.140426568) = 89.140426568  (gap 0.341975)
    sharp   = 84.552623457 + 1.633337788 = 86.185961245 (gap 0.375680604).

Thus the seed report's `Delta_flux^lo(2) = 0.341975` and `T_cert(2) = 32` are superseded. The later N6-grid bracket report already reported the corrected `Delta_flux^lo(2) = 0.375680604` and `T_cert(2) = 30`, with `Delta_flux^lo(1.5) = 0.642275990` and `T_cert(1.5) = 17`. Because the new wave's seed list cites the earlier report without the later correction, downstream users must cite the corrected values; this audit supplies them explicitly.

**E2 (label clarification: class-only sharpness).** Statements that `delta_N^sharp` is "sharp" are correct only for the class of arbitrary `0 <= K <= M I` with fixed block maxima. They are not a statement that the true Wilson `K` attains the bound. The prior report's prose already requires Wilson-specific structure for further improvement; no claim beyond the class is accepted here.

**E3 (minor endpoint notation).** The prior compression-tail report writes `4 - r_N in (3, 4]`; for `r_N = I_{N+2}(beta)/I_1(beta) in (0,1)` one has `4 - r_N in (3,4)` (open at both ends; `r_N = 0` is not attained for `beta > 0`). No numerical bound changes.

**E4 (scope reassurance, no erratum).** The seed report's `OPEN` labels for actual 4D SU(2) Wilson principal-box `X_N(s) <= 1/8192`, `(B_tun)`, `(P)`, and the mass gap survive audit. The fixed-box obstruction `16 T^4 eps <= 3/32` kills only fixed/slow boxes and is not in tension with the open principal-box status. The trace-tail relation `0 <= Tr T - Tr(PTP) = Tr(Q T Q) <= e^{3 beta} Tr(DQ)` and its power analogue `0 <= Tr T^k - Tr(PTP)^k` (by compression interlacing, not by `T - PTP >= 0`, which can be false for general positive blocks) are used with the correct monotone-eigenvalue justification.

## 4. New lemma and sharpened finite-slice certificate

### 4.1 Greedy majorization trace-power bound (`PROVED`)

Let `T_e >= 0` be a positive compact block in sector `e`, `B_e = P_e T_e P_e` its finite-rank truncation, and `b_j = lambda_j(B_e)` (decreasing, zero-padded) the stored eigenvalues; write `lp_e = b_1`. Cauchy interlacing gives `lambda_j(T_e) >= b_j` for every `j`, and

    sum_j (lambda_j(T_e) - b_j) = Tr(T_e) - Tr(B_e) = Tr(Q_e T_e Q_e) <= dt_e.

The sharp PSD compression lemma gives `lambda_j(T_e) <= L_e := lp_e + mu_e` for all `j`. For any integer `k >= 1`, maximizing the convex separable function `sum_j x_j^k` over `x_j >= b_j`, `x_j <= L_e`, `sum_j (x_j - b_j) <= dt_e` yields a greedy upper bound `G_k(b; L_e, dt_e)`: fill the largest coordinates `b_1, b_2, ...` to the cap `L_e` in order until the excess `dt_e` is spent (if excess remains after all positive coordinates, put it on zero coordinates up to cap). Therefore

    Tr(T_e^k) <= G_k(b; L_e, dt_e).                                     (1)

Randomized feasible-instance testing (2000 trials, `k = 1..4`, ratios `<= 0.999999998809`) confirms the majorization inequality. For the Wilson slice here the excess is always much smaller than the total room in the positive coordinates, so the bound is attained by raising the top eigenvalue from `lp_e` to `L_e = lp_e + mu_e` and spending the remaining excess on the next largest eigenvalue.

For the neutral sector, removing the vacuum contribution requires care with normalization: using `lambda_0(T) >= lambda_0(PTP) = lam0P` (compression interlacing) in the denominator gives `X_T <= log(1 + theta_T^{up})` with `theta_T` split by sectors. For every `T >= 1` and integer `1 <= k <= T`:

- neutral excited part: `theta_0 <= (G_k(b_0; L_0, dt_0)/lam0P^k - 1) exp(-(T-k) Delta_0)`;
- flux sector `e != 0`: `theta_e <= (G_k(b_e; L_e, dt_e)/lam0P^k) exp(-(T-k) Delta_e)`, or directly `theta_e <= G_T(b_e; L_e, dt_e)/lam0P^T` when using `k = T`.

Here `Delta_e = log(lam0P/L_e)` is a certified lower bound on the gap `-log(lambda_e^1/lambda_0(T))`, and `Delta_0 = log(lam0P/(lambda_{0,1}(PTP) + mu_0))` uses the same PSD compression lemma at `k = 2`. Both use `lambda_0(T) >= lam0P` and `lambda_{0,1}(T) <= lambda_{0,1}(PTP) + mu_0`.

### 4.2 Certified values on the q6 stored grid

All sector data come from the stored N6/q6 raw spectrum table (`nmax = 4`, 1359 states per coupling, sector dimensions 285, 192, 192, 192, 134, 134, 134, 96). Tail quantities `dt_e` use the parity-restricted character sum to parity cutoff 20 plus the explicit union-bound remainder to index 40; `mu_e` uses the sector maximum of `c_{next} c_{e_j} c_{e_k}` times `e^{3 beta}`.

| `beta` | sector class | `lp_e` | `mu_e` | `dt_e` | `L_e = lp_e + mu_e` | `Delta_e^lo` |
|---:|---|---:|---:|---:|---:|---:|
| 2.0 | neutral `(0,0,0)` | 125.485210347 | 0.229294905 | 1.583144833 | 125.714505252 | vacuum |
| 2.0 | single-wrap max `(1,0,0)` | 84.552623457 | 1.633337788 | 4.587803111 | 86.185961245 | 0.375680604 |
| 2.0 | double-wrap `(1,1,0)` | 55.119602983 | 0.707443393 | 6.210874481 | 55.827046376 | 0.809929452 |
| 2.0 | triple-wrap `(1,1,1)` | 34.302278418 | 0.306413136 | 7.815941702 | 34.608691554 | 1.288083054 |
| 1.5 | neutral `(0,0,0)` | 21.900743939 | 0.005840980 | 0.029289285 | 21.906584919 | vacuum |
| 1.5 | single-wrap max `(1,0,0)` | 11.466783710 | 0.055059186 | 0.104958760 | 11.521842896 | 0.642275990 |
| 1.5 | double-wrap `(1,1,0)` | 5.743398143 | 0.018948289 | 0.125562254 | 5.762346432 | 1.335175848 |
| 1.5 | triple-wrap `(1,1,1)` | 2.720405119 | 0.006520940 | 0.144671767 | 2.726926059 | 2.083345617 |

Neutral second-level bounds: at `beta = 2`, `lambda_{0,1}(PTP) = 24.342649141`, `lambda_{0,1}(PTP) + mu_0 = 24.571944046`, `Delta_0^lo = 1.630582600`; at `beta = 1.5`, `2.680292679 + 0.005840980 = 2.686133659`, `Delta_0^lo = 2.098417748`.

Resulting all-time ceilings:

| `beta` | `Delta_flux^lo` | `T_cert` | `X_up(T_cert)` | `X_up(T_cert - 1)` | numerical truncated `T_min` | old seed -> N6 report -> here |
|---:|---:|---:|---:|---:|---:|---|
| 2.0 | 0.375680604 | **27** | 1.177094989e-4 `< c` | 1.713947775e-4 `> c` | 26 | 32 -> 30 -> **27** |
| 1.5 | 0.642275990 | **16** | 1.032598399e-4 `< c` | 1.962755836e-4 `> c` | 16 | 17 -> 17 -> **16** |

At `beta = 2`, the direct power bound is dominated by the three single-wrap sectors: `3 * exp(-27 * 0.375680604) = 1.17e-4 < delta = 1.22078e-4`; neutral excited and higher-wrap sectors contribute below `1e-14`. At `T = 26` the bound gives `3 * exp(-26 * 0.375681) = 1.71e-4 > c`. At `beta = 1.5`, `3 * exp(-16 * 0.642275990) = 1.03e-4 < delta`, whereas `T = 15` gives `1.96e-4 > c`. Direct truncated-only numerical values (no tail) at `T_cert` are `7.02e-5` (`beta = 2, T = 27`) and `9.56e-5` (`beta = 1.5, T = 16`), so the gap between bound and numerical value is only a few times `10^{-5}` in theta.

## 5. Quantifier, uniformity, and circularity audit

- The sharp two-block theorem is a per-operator statement; it gives no uniformity in `beta`, `N`, or box size, and the prior report explicitly says `rho_N^sharp -> 1` as `beta -> infinity` for fixed `N`, so no fixed cutoff is uniform along weak-coupling tuning. This survives.
- Our greedy majorization bound uses only data from the same stored truncation plus certified tail/cap bounds `dt_e` and `mu_e`; it is not circular and no prior conclusion (such as `T_cert`) is used as an input. The neutral gap uses the PSD bound at `k = 2` with `mu_0`, not the unknown true eigenvalue.
- The finite-slice result is not uniform in spatial size or in `beta`; it does not address the moving principal box `T_N = N s`, the continuum limit `(P)`, or actual Wilson `(B_tun)`. The actual principal-box criterion `X_N(s) <= 1/8192` remains `OPEN`.
- The seed report's actual-Wilson labels, its `OPEN` status for `(B_tun)`/`(P)`/`E`/mass gap, and its conditional labels for `(1,1,1)` intervals survive the audit with no overclaim found.

## 6. Reproduction

All outputs in `redteam_cert.log` are generated by `python3 redteam_cert.py` using only Python 3 standard library (`csv`, `math`, `os`, `random`, `sys`), reading the stored q6 raw spectrum table read-only. The script checks: constants; PSD bound dominance (`old_min - sharp > 0`, exact identity `(sqrt(lp)+sqrt(mu))^2 - (lp+mu) = 2 sqrt(lp mu)`); 2000 random feasible majorization instances; sector dimension counts; Delta gap rounding checks (`0.375680604`, `0.642275990`); and the final pass/fail inequalities `X_up(27) < c < X_up(26)` and `X_up(16) < c < X_up(15)`. Final line: `ALL_CHECKS PASS`.

**Final ledger status.** `C01-L4`: sharpened (erratum on stale `32`/`0.341975`; new `NUMERICAL`/`PROVED-CONDITIONAL` finite-slice ceilings `T_cert(2) = 27`, `T_cert(1.5) = 16`; sharp two-block theorem survives). `C01-L1`: `OPEN` confirmed for the actual 4D SU(2) Wilson pinned tuned box; no finite-slice transfer overclaim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
