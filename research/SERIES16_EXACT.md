# report - Opening 10: Exact series and spin-network enumeration

**Slot:** report (E3 Exploit-Computation) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `AUDIT`, `COUNTEREXAMPLE`, `OPEN`. All results below are exact finite statements about the SU(2) strong-coupling graph/spin-network series of the one-step `b=2` coarse-plaquette activity `E_c1(beta)` and Borel/majorant diagnostics. No actual 4D Wilson existence, `(H1)/(H2)`, `(BL)`, or mass-gap theorem is claimed.

## 0. Verdict at a glance

1. **`PROVED` - independent area-16 support enumeration (completes the exact count/set check).**
   New pure-C boundary-XOR enumerator with closed-bubble continuation (`src/enum_supports_cont.c`, written from scratch for this slot) enumerates all connected 4D fine-plaquette 2-chains with mod-2 boundary equal to the straight `b=2` coarse plaquette loop, area `<=16`, on `(Z/8Z)^4` (no wrapping at area `<=16`; minimal noncontractible 2-cycle has area 24):
   `area 4, 8, 10, 12, 14, 16` support counts **`1, 16, 96, 308, 3424, 16568`** (total **20413**; `logs/enum16.log`: 78,835,615 visited states). Every support passes exact mod-2 boundary `=` target and link-connectivity checks (`src/analyze_supports.py`). The 20413-support set equals report `src/full_16.txt` set-for-set (0 only-ours, 0 only-report differences) - an independent confirmation of the area-16 count and graph set.
2. **`PROVED` - independent exact all-half amplitudes for all 20413 supports.**
   Evaluated **every enumerated support** (no translation/symmetry orbit weights) with the orientation-aware exact DSU fundamental evaluator in `src/exact_eval.py` (`src/check_allhalf.py` → `tables/allhalf_amplitudes.csv`, `logs/allhalf.log`, ~60 s). Exact results:
   - `A_4=1/8`, `A_8=1/8`, `A_10=21/32`, `A_12=77/512`, `A_14=89/64`, `A_16=15007/4096`;
   - area 16 distribution: `7160 × 1/32768 + 3136 × 1/8192 + 6272 × 1/2048`;
   - area 14: `800×1/8192 + 2600×1/2048 + 24×1/1024`;
   - area 12: `308×1/2048`; area 10: `16×1/512 + 80×1/128`.
   This reproduces earlier working reports/report corrected distributions and differs from report `BL_SERIES` at weighted support counts `8` (area 12), `288` (area 14), `1680` (area 16; 52 symmetry orbits: 1/11/40).
3. **`PROVED` - exact mixed-spin cost-16 amplitudes close the β¹⁶ coefficient.**
   Patch classification (`src/analyze_supports.py`) gives exactly the report mixed families:
   - **Case A:** 80 area-10 supports, patch structure `(4 fixed, 6 free)`, one degree-4 link; assign spin 1 (`twoj=2`) to the six-face free patch and spin 1/2 to the fixed faces + external boundary.
   - **Case B:** 24 area-14 supports, patch structure `(1 free, 3 fixed, 5 free, 5 free)`, four degree-4 links; assign spin 3/2 (`twoj=3`) to the size-1 free patch and spin 1/2 elsewhere.
   The 64-element lattice symmetry group preserving the target boundary splits case A into **3 orbits (sizes 32, 32, 16)** and case B into **2 orbits (sizes 16, 8)** (`src/orbits_mixed.py`). Exact `Fraction` DSU evaluation of each orbit representative (`src/check_mixed.py`; Chebyshev expansion `chi_{n/2}=U_n(chi_{1/2}/2)` in powers of fundamental characters; exact `∫χ^m` checks in `src/checks.py`) gives:
   - **case A:** `1/648` on every orbit (representatives 0, 2, 16; exact values `logs/mixed_A_orb0.log`, `logs/mixed_A_orb2.log`, `logs/mixed_A_orb16.log`); total `C_A = 80 × 1/648 = 10/81`;
   - **case B:** `1/2048` on both orbits (`tables/mixed_B_orbits_dsu.csv`); total `C_B = 24 × 1/2048 = 3/256`.
   These confirm earlier working reports's values; report's old `612010/531441` and `263/2304` are `COUNTEREXAMPLE` values produced by the defective `spin_eval2` evaluator.
4. **`PROVED` - full corrected `E_c1(beta)` series through β¹⁶:**
   \[
   \boxed{\ E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}
   -\frac{3427667\,\beta^{16}}{11415217766400}+O(\beta^{18})\ }
   \]
   Exact β¹⁶ decomposition (`src/series16.py` → `logs/series16_exact.log`, `tables/series16_exact.csv`):
   `-4103867/11415217766400` (all-half area 16) `+ 5/169869312` (case A) `+ 1/33554432` (case B) `= -3427667/11415217766400`.
   This confirms report's quoted value, refutes report's `-10111943129/24965081255116800`, and **closes report's `OPEN` higher-spin β¹⁶ entry**. The hypothetical old-spin_eval2 value `+5126635471/24965081255116800` is excluded.
5. **`NUMERICAL` - corrected KP roots (with exact series/Bessel evaluation).**
   `20 e E_c1(beta)=1` bisection:
   - Bessel cost≤14 corrected: `1.217070194`; Bessel cost≤16 all-half: `1.210651917`; **Bessel cost≤16 full (exact mixed 10/81, 3/256): `1.210644709`**; old mixed `612010/531441,263/2304` on corrected half: `1.210583298`; BL old series: `1.210242022`.
   - β-Taylor order-14 corrected: `1.206637411`; **β-Taylor order-16 full: `1.206712010`**; order-16 all-half: `1.206726740`; BL old order-16: `1.206276164`.
   `E_c1` truncated evaluations β=0.2…2.0 are in `tables/ec1_values16_corrected.csv`. All remain optimistic single-polymer scales, not convergence proofs.
6. **`PROVED` exact algebra + `NUMERICAL` - Borel singularity extension to cost 16 (new area-16 all-half term).**
   The exact area-16 all-half contribution in terms of `R=I_2/I_1` (`rho_{1/2}=2R`) is
   `(15007/4096) rho_{1/2}^{16} = 240112 R^16` (`15007/4096 × 2^16 = 240112`).
   Exact leading Borel log coefficient at `t=2` (`src/borel_audit.py`):
   `C_log = -2·16·240112/pi = -7683584/pi`, `E_lim = 7683584/pi = 2445760.7485…`;
   exact `z`-series (`K=100`) gives `E_80 = 1403056.1448` (`ratio 0.57367`), `E_90 = 1493946.7159` (`ratio 0.61083`), `t_est(80)=1.985723`.
   Adding to earlier working reports's bulk area-4..14 (`-666704/pi`) and mixed cost-16 (`-11520/pi - 10752/pi`) gives the full cost-16 cumulative
   **`C_log = -8372560/pi`** (bulk ≤16: `-8350288/pi`; plus mixed: `-8372560/pi`). Every finite term still has nearest Borel singularity exactly `t=2 < c_*=3pi^2/11=2.691710`, no leading-log cancellation; `tables/borel_terms_cost16.csv` extends the previous table (earlier working reports stopped at area 14 + mixed).
7. **`PROVED` exact-rational tolerance audits + `NUMERICAL` certified Padé poles.**
   - report's printed exact fraction for `20 e_rat w_up(91/5000)` reproduces exactly (`=0.996227898179…<1`). At report's `beta=913/50000=0.01826`, exact `20 e_rat w_up` is `0.999534592428…<1` (exact fraction recorded in `logs/borel_audit.log`). Exact rational bisection: majorant edge `0.018268444610` (`e_rat=27183/10000`), `0.018268565905` (refined `e<2.71828182845905`); rigorous window `beta <= 0.018268` confirmed.
   - Exact rational Padé approximants of corrected `E_c1` through β¹⁶ (`Q(x)=E_c1/x^2` degree 6 in `x=beta^2`): all denominator roots certified by exact complex-`Fraction` Rouché disks radius `10^-12` (`tables/pade_poles_corrected.csv`, no floating-point-only root claims). Diagnostic poles: `[2/2]` complex `|x|∈[1.738505942780,1.738505942782]` (`|beta|≈1.318524`); `[3/2]` negative real `x≈-1.638206673` (`|beta|≈1.279924`); `[4/2]` positive real `x≈0.603972834` (`beta≈0.777156892`) and negative `x≈-2.127419197` (`|beta|≈1.458568`); `[3/3]` complex `|x|≈2.152674` (`|beta|≈1.467200`); `[2/3]` complex `|x|≈2.154558` (`|beta|≈1.467841`). These are finite truncation diagnostics, not a theorem about the full function.
8. **`AUDIT` - mismatch counts and survey context.**
   report's audit table has 52 mismatching symmetry orbits, weighted support counts **8 / 288 / 1680** at areas 12 / 14 / 16 (orbits 1 / 11 / 40). report's phrase "8 supports at area 16" should read **1680 supports (40 orbits)**. Per report's verified external survey, no external work supplies a 4D Wilson proof or estimate affecting these finite coefficients; external Lean area-law templates (bharathsrivats, Apache-2.0) were not used (not needed for this computation), and no unlicensed external material was copied.

## 1. Errata reconciliation (master table)

| Source/claim | Published/stale | Corrected/exact (report) | Status |
|---|---|---|---|
| report `BL_SERIES` area-12 sum/dist | `235/1536`; `300×1/2048 + 8×5/6144` | `77/512`; `308×1/2048` | `COUNTEREXAMPLE` (old evaluator) |
| report area-14 sum/dist | `1651/1152`; `800×1/8192+2336×1/2048+264×11/18432+24×43/27648` | `89/64`; `800×1/8192+2600×1/2048+24×1/1024` | `COUNTEREXAMPLE` |
| report area-16 sum/dist | `137023/36864`; 7-term distribution | `15007/4096`; `7160/32768+3136/8192+6272/2048` | `COUNTEREXAMPLE`; independently enumerated & all 16568 evaluated |
| β¹² coefficient | `-164737/849346560` | `-165277/849346560` | `PROVED` |
| β¹⁴ coefficient | `1542923/11890851840` | `1515833/11890851840` | `PROVED` |
| β¹⁶ coefficient | report `-10111943129/24965081255116800`; report `OPEN` (all-half `-4103867/11415217766400`; old-mix hypothetical `+5126635471/...`) | **`-3427667/11415217766400`** | `PROVED`; report value confirmed; report open closed |
| Mixed case A amplitude/sum | report `612010/531441`; earlier working reports `1/648 ×80 = 10/81` | `1/648` each; sum `10/81` | `PROVED` on all 3 symmetry orbits; report refuted |
| Mixed case B amplitude/sum | report `263/2304`; earlier working reports `1/2048 ×24 = 3/256` | `1/2048` each; sum `3/256` | `PROVED` on all 2 symmetry orbits; report refuted |
| KP root Bessel cost≤16 | BL `1.210242`; report `1.210645`; report all-half `1.210651917`, old-mix `1.210583298` | **full exact `1.210644709`**; all-half `1.210651917`; cost≤14 `1.217070194` | `NUMERICAL` (reproduced) |
| KP root Taylor order 16 | BL `1.206276`; report `1.206712`; report order14 `1.206637411` | **full exact `1.206712010`**; order14 `1.206637411`; all-half16 `1.206726740` | `NUMERICAL` (reproduced) |
| Borel cumulative through cost 16 | earlier working reports omit all-half area-16 term | add `-7683584/pi`; full `-8372560/pi` | `PROVED` exact sum + `NUMERICAL` asymptotics |
| report mismatch count area 16 | "8 supports at area 16" | 1680 supports / 40 orbits (area 12 has 8 supports/1 orbit; area14 288/11) | `AUDIT` correction |
| earlier working reports/report stale series/λ | old β10/β12/β_eff/λ values | use corrected series above; λ errata in report §0/§5 (not re-derived here) | `QUOTE`/`AUDIT` (carried forward) |

## 2. Evidence details

### 2.1 Independent evaluator validation
`src/exact_eval.py` has two independent exact methods for fundamental spin-network integrals: (i) oriented-epsilon rollback DSU with mod-4 potentials; (ii) exact Gram-projector inverse over link pairings. Checks (`logs/checks.log`): `∫χ²=1`, `∫χ⁴=2` in both methods; single-plaquette Chebyshev checks `∫χ₁²=1`, `∫χ_{3/2}²=1`, `∫χ₁χ_{3/2}=0`, `∫χ₁³=1`; plus earlier single-loop `∫χ⁶=5` and cube sanity. report's independent C evaluator/Monte Carlo and report's quaternion-moment checks already agree with case A `1/648` and case B `1/2048`; our exact `Fraction` results provide the missing exact Gram/DSU evaluation and full-orbit coverage.

### 2.2 Enumeration details (`src/enum_supports_cont.c`)
Encoding: site `s=((x0·8+x1)·8+x2)·8+x3`, plaquette id `s·6+pair_index`; target boundary is the 2×2 block `[0,2]²` at `x2=x3=0`. DFS state is the frozenset `S`; boundary `B=B0 Δ ∂S`; branch on the boundary link with fewest unused incident plaquettes; after each closure record `S` (if connected) and seed every unused plaquette sharing a link with `S` (closed-bubble continuation). Memoised visited states. Output counts 1,16,96,308,3424,16568 (total 20413). All area 10/14 patch structures match report `mixed_structures.csv` exactly: area 10: 16 smooth `(10 fixed)`, 80 case A; area 14: 800 smooth, 912+104 `(4,10)`, 1424+160 `(6,8)`, 24 case B.

### 2.3 Exact series and roots (`src/series16.py`)
Independent formal series `t_n = (n+1) I_{n+1}/I_1` via exact `Fraction` Bessel series (N=18):
`t1 = β/2 - β³/48 + β⁵/768 - …`, `t2 = β²/8 - β⁴/128 + β⁶/1920 - …`, `t3 = β³/48 - β⁵/640 + …`.
All coefficients through β¹⁶ reassembled; see `logs/series16_exact.log`. Exact β¹⁶ all-half check `-4103867/11415217766400`; case-A β¹⁶ contribution `5/169869312`; case-B `1/33554432`; sum `-3427667/11415217766400`. Old BL β¹⁶ `-10111943129/24965081255116800`; difference `1868311/17832200896512`.

### 2.4 Borel/majorant/Padé (`src/borel_audit.py`)
Exact series `S_nu(z)` recurrence as report (`K=100`); all 7 listed terms reproduce earlier working reports `E_80/E_90/t_est` values; new `240112 R^16` row as in §0.6. Majorant algebra and exact rational edge as §0.7. Padé poles certified by exact complex-Fraction Rouché disks (same inequality `|b0|_1+Σ_{j≥2}|b_j|_1 r^j < max(|Re b1|,|Im b1|)·r` with `r=10^-12`); every reported pole certified (`tables/pade_poles_corrected.csv`).

## 3. Files and reproducibility (`the working archive`)
- `src/enum_supports_cont.c` → `data/supports_cont_16.txt`, `logs/enum16.log`; `src/analyze_supports.py` → `logs/analyze_supports16.log`.
- `src/exact_eval.py`; `src/check_allhalf.py` → `tables/allhalf_amplitudes.csv`, `logs/allhalf.log`.
- `src/check_mixed.py`; `src/orbits_mixed.py`; `src/find_orbit_indices.py`; `src/run_mixed_A_orbits.sh`; `src/run_mixed_A_orb0.sh`; `tables/mixed_A_orb{0,2,16}.csv`, `tables/mixed_B_orbits_dsu.csv`, `logs/mixed_*.log`.
- `src/series16.py` → `logs/series16_exact.log`, `tables/series16_exact.csv`, `tables/ec1_values16_corrected.csv`.
- `src/borel_audit.py` → `logs/borel_audit.log`, `tables/borel_terms_cost16.csv`, `tables/pade_poles_corrected.csv`.
- `src/audit_mismatch_counts.py`; `src/checks.py` → `logs/checks.log`.
Reproduce: `cd the working archive && python3 src/checks.py` (assertions; **35 PASS / 0 FAIL**, `logs/checks.log`); full enumeration `src/enum_supports_cont 16 data/supports_cont_16.txt`; full all-half ~60 s; case-A orbit evaluations 17-187 s each in recorded runs (machine-load dependent). Internal inputs read read-only: report `4D_SERIES_HIGHER` tables, report `full_16.txt`, report `audit_series16.csv`, report `gram_eval.py`/tables (no files copied into public outside this slot; no shared edits).

## 4. Open items / limitations
- These are finite strong-coupling graph coefficients and Borel/majorant diagnostics only; actual-Wilson `(BL)`, `(H2)`, coarse-action membership, terminal landing, and the 4D mass gap remain `OPEN` (per report survey, no external result changes this).
- Padé poles and KP roots are `NUMERICAL`/truncation diagnostics, not proofs of analytic singularity location; the only rigorous convergence window remains the animal majorant `beta <= 0.018268`.
- Exact DSU case-A orbit runs are CPU-heavy in pure Python (17-187 s/orbit in recorded runs); exact values are verified for all 3 symmetry orbits covering all 80 supports. A compiled/C cross-check remains optional.
- No Lean changes or external code copied; bharathsrivats Lean area-law templates were not used/audited here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
