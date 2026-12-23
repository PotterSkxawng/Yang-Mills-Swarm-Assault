# report - B2 Breach-Independent: Opening 10 (Exact series and spin-network enumeration)

**Slot:** report · **Wave:** report · **Role:** B2 Breach-Independent (independent second method)
**Status:** final report (updated after all computations and checks; see §7)
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope:** exact strong-coupling series / spin-network amplitudes / support enumeration / Borel and tolerance audits for the 4D SU(2) `b=2` straight-path coarse-activity series `E_{c1}(β)` (Opening 10). This is **not** a proof of the 4D SU(2) Wilson mass gap or of `(H2)`; all actual-Wilson statements remain `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` (formal series; given the complete area≤16 support inventory) - full corrected β¹⁶ coefficient.** Using an independent exact quaternion-`S³`-moment spin-network evaluator (`src/quat_eval.py`), I re-derived all all-half amplitudes on all 433 symmetry orbits (including every one of the 52 previously mismatching orbits) and, for the first time, evaluated the **two mixed-spin cost-16 families exactly in rational arithmetic**:
   - case A (area 10, `ρ_{1/2}^4 ρ_1^6`): **80/80 supports have exact amplitude `1/648`**, orbit-weighted sum `80 × 1/648 = 10/81`;
   - case B (area 14, `ρ_{1/2}^{13} ρ_{3/2}`): **24/24 supports have exact amplitude `1/2048`**, sum `24 × 1/2048 = 3/256`.

   Hence the full corrected series is
   \[
   \boxed{\ E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}-\frac{3427667\beta^{16}}{11415217766400}
   +O(\beta^{18})\ }
   \]
   with β¹²/β¹⁴/β¹⁶ confirmed. The β¹⁶ mixed contribution is `161/2717908992 = 5.9236714869369694e-08`; all-half-only β¹⁶ is `-4103867/11415217766400`; their sum is `-3427667/11415217766400`. This closes report's stated `OPEN`/uncertified β¹⁶ and confirms report's value exactly.

2. **`PROVED` exact - mixed-spin amplitudes refute the old `spin_eval2` values and the report sign-flip claim.** Old report amplitudes `612010/531441` and `263/2304` are wrong (`COUNTEREXAMPLE` to those rationals). With corrected amplitudes the β¹⁶ sign remains **negative**; the old amplitudes produce the spurious positive `+5126635471/24965081255116800` reported conditionally in report §0.1. Our exact evaluator checks ∫χ_{1/2}⁴=2, ∫χ_{1/2}⁶=5, area-4 amplitude `1/8`, and area-16 all-half amplitudes.

3. **`PROVED` exact - area-16 all-half distribution and amplitudes independently replicated.** Distribution `7160 × 1/32768 + 3136 × 1/8192 + 6272 × 1/2048`, sum `15007/4096`. All **433/433** orbit representatives evaluated by the quaternion method match the corrected values (`tables/orbit_quat_eval.csv`); BL mismatch tally is **52 orbit reps / 1976 weighted supports**: by area, orbit reps (1, 11, 40) and weighted supports (8, 288, 1680) at areas 12, 14, 16. The report phrase “8 at area 16” is an erratum; the correct weighted area-16 count is **1680** supports (40 orbit reps). report's log label “mismatch support count” for `{12:1, 14:11, 16:40}` is orbit counts, not weighted support counts.

4. **`PROVED` exact (internal validity) / independent exhaustive enumeration at area 16 `OPEN` - support inventory audit.** `full_16.txt` has 20,413 distinct lines (counts 1, 16, 96, 308, 3424, **16568**); every support has boundary `B0`, is link-connected, and the independently constructed 64-element `B0`-stabiliser on the `8⁴` torus reproduces all 433 orbit sizes, partitions the full set into orbits, and sums to 20,413 (`logs/verify_full16.log`). However, exhaustive independent enumeration at area 16 was not completed in this slot: a single-cube-boundary XOR BFS from the minimal 2×2 block reaches only 11,080 of 16,568 area-16 supports (5,488 are not reachable by single-cube moves at area ≤16; `src/bfs_cube.py`, §5). report independently enumerated bulk supports through area 14; area-16 exhaustive count is credited to report's C enumeration and remains `OPEN` as an independent re-enumeration. All amplitudes/series are exact given this inventory.

5. **`PROVED` exact - series reconciliation and extended matched coupling.** `β_eff(β)` defined by `t_{1/2}(β_eff)=E_{c1}(β)` reproduces report through β¹⁴ and extends:
   \[
   \beta_{\rm eff}=\frac{\beta^4}{64}-\frac{\beta^6}{384}+\frac{\beta^8}{768}
   +\frac{509\beta^{10}}{552960}-\frac{330419\beta^{12}}{849346560}
   +\frac{3030721\beta^{14}}{11890851840}-\frac{3125267\beta^{16}}{5707608883200}+O(\beta^{18}).
   \]
   Corrected optimistic KP roots (float Bessel, `NUMERICAL`): full corrected series exact Bessel **1.210644709** (new; report/339 did not include corrected mixed terms in this root); all-half-only cost≤16 **1.210651917**; cost≤14 exact **1.217070194**; report published series **1.210242022**; corrected β-Taylor16 root **1.206712010**; Taylor14 **1.206637411**. All are non-rigorous single-polymer scales.

6. **`PROVED` algebra + `NUMERICAL` sharpened Borel radius extraction.** Exact rational Bessel-ratio series to order `K=160` reproduce every report target (`2m c_m/π`, `16/π, 512/π, …`, mixed A/B `11520/π, 10752/π`, plus new `R^16` term `240112 R^16`). Raw effective radii `t_est(160)` are within `0.0056` of 2 for all terms, and `1/k²` Richardson estimates from `k=80,160` lie in **[2.000025, 2.000341]** (bulk pure powers `2.000025-2.000099`; mixed A `2.000341`, mixed B `2.000081`), sharpening report's `k=80` values (`1.9768-1.9975`). Hypergeometric `S_ν` coefficients give exact `1/k` law `E_k=(-1)^ν/π [1+c1/k+c2/k²+…]` with `c1=ν²−1/4`, `c2=(ν²−1/4)²/2` (verified `ν=1..4`, `k=100..400`). Every finite graph term's nearest Borel singularity remains exactly `t=2 < c_*=3π²/11=2.69171`; the full 4D resummed-Borel/uniform-remainder question remains `OPEN`.

7. **`PROVED` exact arithmetic - majorant window reconciled and slightly sharpened.** With report's rational majorant `20 e_rat w_up(β)<1`:
   - `β=91/5000` exact fraction reproduced (`0.996227898179`), `β=913/50000=0.01826` passes (`0.999534592428`), confirming report (valid but weaker);
   - exact rational boundary `β_c=0.018268444610…` with `e_rat=27183/10000=2.7183` (matches report's `0.018268445`);
   - with certified tighter `e<271828182845905/10^14`, boundary `β_c=0.018268565905…`;
   - new exact rational witness **`β=1826855/10^8=0.01826855`** passes (`0.999999123450<1` with tight `e`); `182686/10^7=0.0182686` fails (`1.000001879>1`); `182685/10^7` passes only with tight `e` and fails with `e_rat=2.7183`. Truncation order `K_t≥8` makes no difference at 12 decimals.

8. **`PROVED` exact Rouché certificates + `NUMERICAL` - independent tolerance audit of report.** Reconstructed from raw rational JSON, all 8 truncated `Z_k(x)` polynomials (`k=0,1,3,7`, M12/M14; 6/7 roots each) and all 4 Padé `[2/2]` denominators (`logZ1/Z0, logZ3/Z0, logZ7/Z0, logZ0/Z0`) were re-solved and certified with an independently coded exact-Fraction Rouché test at `r=10⁻¹²` (`src/tolerance_audit.py`). All nearest-complex `|β|` values, M12→M14 shifts (`-0.046%, -0.381%, -0.781%, -0.758%`) and `[2/2]` poles (`β=2.024976, 2.158980, 2.244387, 2.213082`; mean `2.160356`, std `0.096903`) agree with report. No tolerance/roundoff discrepancy found in report §2.

9. **Bottom line:** Opening 10's β¹⁶ series is now fully exact and reconciled; the only remaining gaps are the independent exhaustive area-16 support enumeration and everything on the actual-Wilson walls (mass gap, `(H2)`, uniform 4D Borel remainder), all `OPEN`.

---

## 1. Independent evaluator (`src/quat_eval.py`)

**Method (independent of all prior evaluators):**
- Parametrize `U∈SU(2)` by a unit quaternion `q∈S³`; realize `ρ_j(U)` on `Sym^{2j}(C²)` explicitly, so every matrix entry is a homogeneous Gaussian-integer polynomial in `q` of degree `2j` (supports `two_j=1,2,3`, i.e. spins `1/2, 1, 3/2`).
- For each lattice link, compute `∫ ∏ ρ_{j_k}(U^{±})_{a_k b_k} dU` exactly from normalized `S³` monomial moments
  \[
  \int q_0^{2a_0}q_1^{2a_1}q_2^{2a_2}q_3^{2a_3}d\mu
  =\frac{\prod_i (2a_i-1)!!}{2^{A}(A+1)!},\qquad A=a_0+a_1+a_2+a_3 .
  \]
- Contract link tensors around the loop network by sparse variable elimination over corner indices, all in exact `Fraction` arithmetic.
- This differs from the earlier working reports Weingarten pairing evaluator, the report union-find `sn_v3`, the report TL evaluation, the report Gram projector and the report double-precision quaternion contraction (our implementation is exact rational and extends to arbitrary spin, not just fundamental slots).

**Sanity checks (`logs/checks.log`):** `∫χ_{1/2}²=1`, `∫χ_{1/2}⁴=2`, `∫χ_{1/2}⁶=5`; area-4 support `1/8`; single-link `(+,−)` tensor equals `δ/2`; mixed cases A/B exact as below. The corrected amplitude census independently witnesses that the legacy `86/27` (χ⁴) and `145/9` (χ⁶) values (report audit; report §1.1) are wrong.

---

## 2. Exact mixed-spin cost-16 terms (`src/mixed_eval.py`)

Supports extracted from `full_16.txt` with patch structure determined by the exact degree-4/link-multiplicity rules (`mixed_eval.patches`, independently coded):
- **Case A** - area 10, patch structure `(4,True)+(6,False)`, one degree-4 link with 2+2 faces; assign spin-1 (`two_j=2`) to the 6-face free patch, fundamental to the 4-face fixed patch. 80 supports; our evaluator returns `1/648` for **each of the 80**, sum `10/81`.
- **Case B** - area 14, patch structure `(1,False)+(3,True)+(5,False)+(5,False)`, four degree-4 links; assign spin-3/2 (`two_j=3`) to the 1-face patch (18 supports) or matching symmetric pattern (6 supports; patterns `(1,3,1,1)` and `(3,1,1,1)`). 24 supports; our evaluator returns `1/2048` for **each of the 24**, sum `3/256`.
- β¹⁶ character-product coefficients: `[t_{1/2}^4 t_1^6]_{16}=1/4194304`, `[t_{1/2}^{13} t_{3/2}]_{16}=1/393216`; hence mixed contributions `(10/81)(1/4194304)=5/169869312` and `(3/256)(1/393216)=1/33554432`, sum `161/2717908992`.
- **Contrast with report wrong values** (`COUNTEREXAMPLE`): `(612010/531441)(1/4194304)=306005/1114512556032`, `(263/2304)(1/393216)=263/905969664`, sum `10072709/17832200896512`; adding to all-half gives `+5126635471/24965081255116800 >0`, opposite sign to truth.

All 104 per-support results are in `tables/mixed_spin_quat_eval.csv`; log `logs/mixed_eval.log`; runtime ≈ 44 s.

---

## 3. All-half orbit replication and area-16 inventory

| area | supports | orbit reps | our exact distribution (quat evaluator) | sum | BL mismatch (reps / supports) |
|---:|---:|---:|---|---:|---|
| 4 | 1 | 1 | `1/8 ×1` | `1/8` | 0 / 0 |
| 8 | 16 | 1 | `1/128 ×16` | `1/8` | 0 / 0 |
| 10 | 96 | 4 | `1/512 ×16, 1/128 ×80` | `21/32` | 0 / 0 |
| 12 | 308 | 12 | `1/2048 ×308` | `77/512` | 1 / 8 |
| 14 | 3424 | 76 | `1/8192 ×800, 1/2048 ×2600, 1/1024 ×24` | `89/64` | 11 / 288 |
| 16 | 16568 | 339 | `1/32768 ×7160, 1/8192 ×3136, 1/2048 ×6272` | `15007/4096` | 40 / 1680 |
| **total** | **20413** | **433** | | | **52 / 1976** |

- `src/replicate_orbits.py` evaluates all 433 orbit representatives with `quat_eval.py`; output `tables/orbit_quat_eval.csv`; log `logs/replicate_orbits.log` (~42 s): **433/433 match corrected amplitudes, 0 mismatches**; mismatch vs BL totals 52 reps / 1976 supports.
- `src/verify_full16.py` log `logs/verify_full16.log` (~8 s): 20,413 distinct supports; all boundary XOR = `B0`; all link-connected; 64-element `B0`-stabiliser independently generated; orbit sizes of all 433 CSV rows reproduced exactly; orbit images subset of `full_16`; orbits partition all 20,413 supports (`orbit_sum=20413, covered=20413`).
- **Erratum reconciliation:** report §0.1 says “8 supports … at area 16” for the BL mismatch; correct is **1680 supports** (40 orbit reps). report's log prints `mismatch support count by area {12:1, 14:11, 16:40}`, which are orbit-rep counts, while weighted support counts are `{12:8, 14:288, 16:1680}`. report's report prose (1, 11, 40 orbits; 52/433) is correct.
- **Enumeration status:** report independently enumerated bulk supports through area 14 (`1,16,96,308,3424`). Our `src/enum_try.py` independently reproduces counts through area 12 (308; `visited 685,085`, 72 s). Full independent area-16 enumeration was not completed: single-cube-boundary XOR BFS from the minimal 2×2 block (`src/bfs_cube.py 16`, log `logs/bfs_cube16.out`) reaches 11,080 connected area-16 supports (859,517 total states incl. disconnected), missing 5,488; hence area-16 count `16568` is verified as internally consistent with the full list/orbits but its exhaustive independent re-count is `OPEN` (report C enumeration credited).

---

## 4. Series reconciliation (`src/series_audit.py`)

Corrected `E_{c1}` through β¹⁶ and differences vs report (`tables/series_reconciliation.csv`, `logs/series_audit.log`):

| β power | corrected | report published | difference | all-half only | β_eff |
|---:|---|---|---:|---|---|
| 4 | `1/128` | `1/128` | 0 | `1/128` | `1/64` |
| 6 | `-1/768` | `-1/768` | 0 | `-1/768` | `-1/384` |
| 8 | `1/1536` | `1/1536` | 0 | `1/1536` | `1/768` |
| 10 | `509/1105920` | `509/1105920` | 0 | `509/1105920` | `509/552960` |
| 12 | `-165277/849346560` | `-164737/849346560` | `-1/1572864` | same | `-330419/849346560` |
| 14 | `1515833/11890851840` | `1542923/11890851840` | `-43/18874368` | same | `3030721/11890851840` |
| 16 | `-3427667/11415217766400` | `-10111943129/24965081255116800` | `+1868311/17832200896512` | `-4103867/11415217766400` | `-3125267/5707608883200` |

- Relation `t_{1/2}(β_eff)=E_{c1}(β)` verified (series reversion residual 0); report β_eff through β¹⁴ matches exactly; β¹⁶ value is new.
- Decomposition of corrected mixed terms in Bessel ratios: `E_{c1}=2R^4+32R^8+672R^{10}+616R^{12}+22784R^{14}+240112R^{16}+1440R^4Q^6+384R^{13}Q_3+O(β^{18})` with `R=I_2/I_1`, `Q=I_3/I_1`, `Q_3=I_4/I_1`; the `240112 R^16` weight is newly recorded (from `15007/4096·2^16`).
- KP roots: full corrected exact-Bessel `1.210644709`; half-only cost≤16 `1.210651917`; cost≤14 `1.217070194`; BL published `1.210242022`; corrected Taylor16 `1.206712010`; Taylor14 `1.206637411`. (Optimistic tails only; `NUMERICAL`.)
- report's BL trial corrections (`Q2=5/16 n'^2+1/2n'`, `Q4lead=1/64 n'^3`, staircase `β²/8`, `β_eff` through β¹⁴) are not independently re-derived in this slot; their algebraic consistency with the corrected series/β_eff is confirmed, and no contradiction with our exact series was found. Public text should carry report's corrections as its own work, not attribute them here.

---

## 5. Borel singularity radius and tolerance audits

### 5.1 Borel radius (`src/borel_audit.py`, `logs/borel_audit160.log`)

Exact rational series `S_ν(z)={}_2F_0(ν+1/2,1/2−ν;;z/2)` to `K=160`; `R=S_2/S_1`, `Q=S_3/S_1`, `Q_3=S_4/S_1`; `E_k = k 2^k [z^k]f/k!` exact Fractions.

| term | target/π | `E_k/target` k=160 | raw `t_est(160)` | Richardson 1/k² estimate |
|---|---:|---:|---:|---:|
| `bulk 2R^4` | `16/π` | 0.9536 | 1.999396 | 2.000025 |
| `bulk 32R^8` | `512/π` | 0.8839 | 1.998430 | 2.000058 |
| `bulk 672R^10` | `13440/π` | 0.8510 | 1.997948 | 2.000071 |
| `bulk 616R^12` | `14784/π` | 0.8194 | 1.997467 | 2.000082 |
| `bulk 22784R^14` | `637952/π` ≈ 203066.4 | 0.7889 | 1.996986 | 2.000092 |
| `bulk 240112R^16` (new) | `7683584/π` | 0.7595 | 1.996505 | 2.000099 |
| `mixed A 1440 R^4 Q^6` | `11520/π` | 0.6494 | 1.994452 | 2.000341 |
| `mixed B 384 R^13 Q3` | `10752/π` | 0.7356 | 1.996107 | 2.000081 |

All raw `t_est(k)` increase monotonically toward 2 (report k=80 values reproduced: `1.997509, 1.993548, 1.991580, 1.989620, 1.987668, 1.976785, 1.984184`), and the `1/k²` Richardson extrapolation collapses the residual to `≤3.4×10⁻⁴` for all eight terms - a sharpened numerical extraction of the exact Borel radius `t=2` of every finite graph term. No `t<2` singularity is visible (`t=2<c_*=2.69171`).

Hypergeometric `S_ν` check: exact recurrence gives `E_k→(-1)^ν/π`; `k(E_k/target−1)` converges to `c1=ν²−1/4` (`ν=1..4`: 0.75, 3.75, 8.75, 15.75), and `k²(E_k/target−1−c1/k)` to `c2=c1²/2` (`0.28125, 7.03125, 38.28125, 124.03125`), verified at `k=100,200,400` to 4 decimals. Labels: exact algebra/`PROVED` formulas; finite-k numbers `NUMERICAL`.

### 5.2 Majorant window (`logs/borel_audit160.log`)

- `β=91/5000`: `20·(27183/10000)·w_up = 21683825455006825824936489042258946220677719664878429517898078009 / 21765928754496093750000000000000000000000000000000000000000000000 = 0.996227898179 < 1` (exact, matches report).
- `β=913/50000`: `0.999534592428 < 1` (reconciles report's `β≤913/50000`).
- Exact boundary with `e_rat=27183/10000`: `0.018268444610…`; with `e<271828182845905/10¹⁴` (certified by `e_up_bound(1,20)<271828182845905/10¹⁴`): `0.018268565905…`.
- New rational certificates: `β=1826855/10⁸=0.01826855` passes (`0.999999123450<1` with tight `e`); `β=182686/10⁷=0.0182686` fails (`1.000001879>1` with tight `e`); `β=182685/10⁷` passes only with tight `e`. Truncation order `K_t≥8` unchanged at 12 digits (`K_t=8..39` tested). This sharpens the rigorous single-polymer convergence window from `≤0.0182`/`≤0.01826` to `≤0.01826855` (exact rational, tight `e`), with exact edge `0.0182685659…`.

### 5.3 Tolerance audit (`src/tolerance_audit.py`, `logs/tolerance_audit.log`)

Independent exact-rational reconstruction and Rouché certification (`r=10⁻¹²`) of:
- `Z_k(x)` roots, `k=0,1,3,7`, M12 (6 roots each) and M14 (7 roots each): all certified; nearest complex `|β|` = `1.606059331, 1.605327161, 1.642056156, 1.635806055, 1.651164659, 1.638267734, 1.645245447, 1.632768175` for M12/M14 in order - identical to report; shifts `−0.046%, −0.381%, −0.781%, −0.758%`.
- Padé `[2/2]` positive poles: `x=4.100528867, 4.661193787, 5.037273363, 4.897730429` → `β=2.024976, 2.158980, 2.244387, 2.213082`; mean `2.160356`, sample std `0.096903` - identical to report and report published values.
- No discrepancy/roundoff defect found in the audited report §2 certificates.

---

## 6. Errata / reconciliation ledger

| Source | Item | Resolution / label |
|---|---|---|
| report `BL_SERIES` | β¹²/β¹⁴/β¹⁶ and area-12/14/16 amplitudes from buggy evaluator | Wrong; corrected values in §4; our independent quaternion eval confirms all 433 corrected amplitudes (`PROVED`/`COUNTEREXAMPLE`). |
| report mixed terms | `612010/531441` (case A), `263/2304` (case B) | Wrong; exact values `1/648 ×80 → 10/81`, `1/2048 ×24 → 3/256` (`COUNTEREXAMPLE` to old rationals; `PROVED` new). |
| report §0.1 | “full β¹⁶ is `OPEN`/uncertified”; old-amplitude sign `+5126635471/...` | Resolved: full β¹⁶ = `−3427667/11415217766400` `PROVED`; old mixed terms don't apply; corrected sign stays negative. |
| report §0.1 | “8 supports at area 16” mismatching | Erratum: **1680** supports (40 orbit reps) at area 16; weighted totals 8/288/1680, orbit reps 1/11/40. |
| report §1.2 / log | log says “mismatch support count by area {12:1, 14:11, 16:40}” | Orbit-rep counts; weighted support counts `{12:8, 14:288, 16:1680}`. Report prose correct. |
| report §1.3/§3 | mixed amplitudes established by double-precision quaternion contraction + MC | Upgraded here to exact rational `1/648`, `1/2048` all-supports (`PROVED`). β¹⁶ value `−3427667/11415217766400` confirmed. |
| report §3.2 | window `β≤0.018268` with `e_rat=2.7183` | Confirmed exact `0.0182684446…`; sharpened rational `β≤1826855/10⁸=0.01826855` with tighter certified `e`. |
| report §0.2 | `β≤913/50000=0.01826` | Valid but weaker than exact edge `0.0182685659…`; superseded by rational certificate `1826855/10⁸`. |
| report §0.1 | mismatch orbit count wording “8 supports at area 12, 288 at area 14, and 8 at area 16” | Erratum as above; area-12/14 weighted values correct. |
| report / report / report | legacy pairing evaluator `χ⁴=86/27`, `χ⁶=145/9` | Refuted by our evaluator `∫χ⁴=2`, `∫χ⁶=5` and corrected census; orientation-correct values confirmed. |
| report tolerance tables | zeros/Padé/shift values | Independently reproduced exact Rouché certification; no error found. |

---

## 7. Files, reproducibility, submission status

All writes confined to `the working archive`; pure Python stdlib.

| File | Purpose / runtime |
|---|---|
| `src/quat_eval.py` | exact quaternion-`S³` spin-network evaluator (all `two_j`; variable elimination); self-test area4=1/8 |
| `src/mixed_eval.py` → `logs/mixed_eval.log`, `tables/mixed_spin_quat_eval.csv` | exact 80 case-A + 24 case-B amplitudes; ~44 s |
| `src/replicate_orbits.py` → `logs/replicate_orbits.log`, `tables/orbit_quat_eval.csv` | all 433 orbit reps independently evaluated; ~42 s |
| `src/verify_full16.py` → `logs/verify_full16.log` | full_16 validity, boundary, connectivity, 64-sym orbits; ~8 s |
| `src/series_audit.py` → `logs/series_audit.log`, `tables/series_reconciliation.csv` | exact series, mixed decomposition, beta_eff, KP roots; <1 s |
| `src/borel_audit.py` (`K=160`) → `logs/borel_audit160.log` | exact E_k, Richardson radii, hypergeometric c1/c2, majorant window; ~7 s |
| `src/tolerance_audit.py` → `logs/tolerance_audit.log` | independent exact Rouché roots/poles audit; ~4 s |
| `src/checks.py` → `logs/checks.log` | **30 PASS / 0 FAIL** assertion suite; <2 s |
| `src/enum_try.py`, `src/bfs_cube.py`, `logs/bfs_cube16.out` | independent enumeration through area 12; area-16 single-cube BFS obstruction |

**External credit:** report external survey checked; no external result is used as a mathematical input here. Prior internal work credited: report `BL_SERIES`, report `4D_SERIES_HIGHER`, report certified series/singularity/tolerance audit, report Gram/BL-trial corrections, earlier working reports orientation-correct evaluator audits, report `GRAPH_ENUM` data. No files copied from unlicensed external sources.

**Public submission:** submitted via `the release process/submit_public.py --wave report --slot report` (theme `block`, dest `research/report.md`) to private inbox:
`[redacted]/yang-mills/integration/inbox/W37__W37-086__20261223T071439451368Z__w37-086-exact-beta-16-series-mixed-spin-cost-16-amplitudes-b`
Integrator: `ses_d61cdc912ffefxY4f4L6SYnedJ` (owns review/commit/push; the public repository untouched).

---

## 8. Claims ledger (explicit labels)

| Claim | Label |
|---|---|
| 433/433 orbit amplitudes corrected/replicated by quaternion-`S³` exact evaluator; distribution through area 16 | `PROVED` exact finite computation (given orbit reps) |
| Mixed-spin cost-16 amplitudes: 80×1/648=10/81, 24×1/2048=3/256 | `PROVED` exact finite computation |
| Full β¹⁶ coefficient `−3427667/11415217766400`; β⁴-β¹⁶ series; β_eff through β¹⁶ | `PROVED` formal series (conditional only on completeness of the area≤16 support inventory) |
| Area-16 support count 16568 / full_16 list validity / orbit-size partition | `PROVED` internal validity; **independent exhaustive enumeration at area 16 `OPEN`** |
| report old mixed amplitudes and old β¹²-β¹⁶ coefficients | `COUNTEREXAMPLE` |
| KP roots | `NUMERICAL` (optimistic truncated scales) |
| Borel radius 2 for every finite graph term; `E_k→target/π`; Richardson radii ~2.0000-2.0003; hypergeometric c1/c2 | exact algebra `PROVED`; finite-k numbers `NUMERICAL` |
| Majorant window exact boundary `0.0182684446…` / `0.0182685659…`; rational witness `1826855/10⁸` | `PROVED` exact rational arithmetic |
| report tolerance certificates reproduced (`r=10⁻¹²` Rouché) | `PROVED` exact arithmetic + `NUMERICAL` values |
| Actual 4D SU(2) Wilson mass gap, `(H2)`, uniform 4D Borel remainder | `OPEN` (unchanged) |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
