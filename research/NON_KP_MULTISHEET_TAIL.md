# report - Certified multi-sheet tail split, factorized-tail no-go, and repaired `(G2-rest)` profile

**Slot report (E1 Computation/Certification 1, Campaign C07).** Fixed-coupling strong-coupling polymer work only; no actual 4D SU(2) Wilson mass-gap or continuum claim is made.

## 1. Certified result: separate valid single-sheet tail and explicit multi-sheet parameter

Let `u=I_2/I_1`, `a_1=I_3/I_1`, `q_eff=q_s/(1-F_s)^2`, `Psi=(1-(2/3)F_s)^{-1}`, `x=u q_eff Psi^2`. I recomputed the hybrid profile with exact `Fraction` Bessel enclosures (positive series + geometric tail) and exact comparisons (`src/certify.py`, `logs/certify.log`, `tables/certified_profile.json`).

Changes from earlier working reports are deliberate:
- `R_ss = (12/5)(5x)^18/(1-25x^2)` is the **valid** single-sheet (`k_p=1`, square-face map-count) even-`F` tail only; it no longer pretends to cover multi-sheet components.
- Exact `F<=16` non-embedded terms include the report corrected cap family `R_caps=(5200/3) a_1 u^10 q_eff^11 Psi^20` (n=11, F=12), doubled cube `108 a_1^6 q_eff^6 Psi^12`, and n=12,16 seams.
- The multi-sheet tail is isolated as a named hypothesis `(MS_mu)`: for every even `F>=18`, total marked weight per fixed link of connected multi-sheet components (`some k_p>=2`) at total sheet weight `F` is at most `(12/5)(mu x)^F`. Then `R_ms=(12/5)(mu x)^18/(1-(mu x)^2)`.

Exact certified table (`emb16` = conservative embedded tail `12 kappa (mu_emb x)^18/(1-(mu_emb x)^2)`; `emb3` = quoted Round-3 `N_p(18,20,22)` through-22 profile; both use `kappa=123770063698302504051/212480000000000000000`, `mu_emb=20000/4731`):

| beta_W | F_s | q_s | total without R_ms | margin | mu_crit (emb16) | mu_crit (emb3) | exact T0 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.5390 | 61/4000 | 1001/1000 | 0.00922839469185 | 6.0216e-3 | 4.929906 | 4.962742 | 11613 |
| 0.5340 | 61/4000 | 101/100 | 0.00920161078725 | 6.0484e-3 | 4.931752 | 4.964374 | 911 |
| 0.5500 | 2/125 | 1001/1000 | 0.01422757445635 | 1.7724e-3 | 4.530310 | 4.658914 | 11626 |
| 0.5560 | 2/125 | 1001/1000 | 0.01752149134785 (emb16 FAIL) | - | - | 3.731537 (total emb3 0.01594666262288, margin 5.3337e-5) | 11626 |

`mu_crit` is the largest `mu` for which `total + R_ms <= F_s`, found by exact bisection. Thus the repaired `(G2-rest)` certificate passes at `beta_W=539/1000` (and at `0.55`, and conditionally at `0.556` on the quoted `N_p(18,20,22)`) **provided** the multi-sheet tail satisfies `(MS_mu)` with `mu` below the listed exact threshold; the invalid `3*5^{F-1}` multi-sheet map count is no longer used. Observed finite support growth `mu_rest~2.43` lies well below every `mu_crit` above. The exact wrapping condition `128*4097*F_s*T^4 <= q_s^{4T}` was checked at `T0` and fails at `T0-1`.

## 2. Sharp no-go for per-plaquette-factorized multi-sheet tails

Suppose one repairs the multi-sheet tail by bounding the link Catalan factors by per-plaquette factors,
`W(K) <= C prod_p rho(k_p) B(k_p)^4` with `C_{m_l} <= prod_{p ni l} B(k_p)` for every support link. On a degree-4 link with all four `k_p=1`, `m=2` and `C_2=2`, forcing `B(1)^4>=2`. Paired with the support-exploration count `6*5^{n-1}`, the per-plaquette factor is at least `5*r1*B(1)^4 >= 10 u` (`rho(1)=u`), so convergence of the geometric support sum requires `u<1/10`. Exact Bessel bisection brackets the root of `u(beta)=1/10` in `[33780389/83886080, 67560779/167772160] = [0.402693617, 0.402693623]`. At `beta_W=539/1000`, exact `u >= 0.133147900848764 > 1/10` (`10u>1.33`), so **no per-plaquette-factorized tail of this natural form can converge at 0.539** (or at 0.55). This sharpens report §4: the obstruction is already the degree-4 all-single-sheet link, before degree-5/6 seams. Verified exact in `src/certify.py` (`NOGO` block).

## 3. Exact support BFS through n=13 and inherited-constant audit

Independent corrected BFS (`src/support_bfs.py 13`; root fixed plaquette orientation, translation canonical, valid prune `n+ceil(exposed/4)<=N`):
`n=6: 2` classes profile `{2:12}`; `n=10: 26` profile `{2:20}`; `n=11: 17` profile `{2:16,3:4}`; `n=12: 82` (40 `{2:24}` + 42 `{2:22,4:1}`); **`n=13: 0` closed classes** (states 2,006 -> 0). This reproduces report through 12 and extends the empty parity class to n=13.

Audit checks: report's repaired `0.55` and `0.556` totals reproduced exactly (`0.0129376032706`, `0.0159466626229`); the crude `4 prod rho prod C_m` per cap class is `72 a_1 u^10` vs exact connected `(260/27) a_1 u^10`, overcount `486/65=7.477x`; my certificate uses the exact cap coefficient `(5200/3)`. `R_caps` at 0.539 is `6.2769e-8`, and `R_ss=0.00797314`.

## 4. Reproduction and labels

Pure stdlib: `cd the working archive && python3 src/certify.py && python3 src/support_bfs.py 13`.

**Labels.** `PROVED` (exact finite/arithmetic): Bessel enclosures, repaired-profile arithmetic table, wrapping `T0`, exact `mu_crit` thresholds, per-plaquette factorized-tail no-go, BFS through n=13, cap/doubled-cube/constant audits. `PROVED-CONDITIONAL`: repaired `(G2-rest)` windows at 0.539/0.55/0.556 conditional on v4 tree/sheet identities, `(FC<=16)` plus corrected n=11 cap list, and `(MS_mu)` below the named exact threshold. `COUNTEREXAMPLE`: earlier working reports `3*5^{F-1}` multi-sheet map count and report factorized `B(k)` repair route (at 0.539). `OPEN`: unconditional multi-sheet tail/growth proof, `(FC<=16)` completeness for n=14-16 and >=6-cube fillings, non-KP continuation to 0.600203 and crossover 2.2, actual Wilson/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
