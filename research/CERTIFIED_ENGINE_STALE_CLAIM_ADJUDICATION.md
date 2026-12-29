# Certified-engine stale-claim adjudication: corrected E_c1 series/Borel constants, product-Gaussian C=1 status, and check-hygiene errata

## Integrator card

- **Exact claims / labels:**
  1. **`COUNTEREXAMPLE` + `ERRATUM` (stale certified-series claims, finite exact, non-Wilson).** The certified-engine reports earlier report/393/401/403/405/406 and the earlier report cross-engine audit certify the old boundary-support (`∂S=B0`) `E_c1` coefficients as the exact `E_c1` series and Borel ledger. That expansion omits connected odd-spin supports decorated by even-spin faces `E` with `∂E ≠ 0` (minimal cost-10 witness: 16 configurations, monomial `ρ_{1/2}^8 ρ_1`, amplitude sum `1/8`, giving `[β¹⁰]=1/16384`). Consequently every certified value at orders `β¹⁰…β¹⁸` is wrong for the connected-odd one-step activity: exact corrections are `β¹⁰: 509/1105920 → 1153/2211840`, `β¹²: −165277/849346560 → −185797/849346560`, `β¹⁴: 1515833/11890851840 → 1692667/11890851840`, `β¹⁶: −3427667/11415217766400 → +51396613/11415217766400` (sign flip), `β¹⁸: −5694677477/547930452787200 → −7963164917/547930452787200`; Borel leading-log numerator `K` changes from `8,372,560` to `10,477,264` (cost≤16) and from `32,035,216` to `38,000,400` (cost≤18), where `C_log=−K/π`. The old-support algebra itself remains `PROVED` only as old-support algebra. Source lines: earlier report line 23; earlier report lines 15, 89-92, 108; earlier report §7 lines 81, 84-90 and `checks.py` G10-G18/G20/G24-G31; earlier report lines 8, 22 and `run_audit.py` E2-E8; earlier report lines 14, 56, 95; earlier report lines 37-42; earlier report lines 9, 46-47, 60.
  2. **`ERRATUM` (stale verdict).** earlier report line 13 reports the product-Gaussian sharp coherence constant as `OPEN` (`1 ≤ C_* ≤ 2`, residual parallel-slice lemma PS unproved). This is superseded by the exact Gram formula (G) and pair certificate (PC) of earlier report, which prove `R_coh(g) ≤ n'^3` (`C=1`, sharp) for every mean-zero coarse product-Gaussian `g`; earlier report §2 independently confirms the repair and already marks the C10 OPEN verdict stale. Our exact checks confirm the certificate (polynomial identity, margin list `3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048`, cross-`A` entry `1/8`, diagonals `1/4, 3/16`). earlier report's exact corrected coherence values (`1/11, 55/111, 11/35, 73/137`; `n'=6,8` rows; `80,380/90,201` at `n'=214`) survive and agree with earlier report.
  3. **`ERRATUM` (check hygiene, non-material).** An AST scan of the main engine PASS suites finds 7 vacuous/tautological check clauses: earlier report `run_audit.py:151` `D3 tanh identity` is an identical-left/right tautology; earlier report `checks.py:194` B03 is constant `True`; lines 381, 425, 583, 630, 835 contain a self-equality `F(...)==F(...)` (five hits; at 194 and 630 the clause is the entire check, the other four sit beside genuine sub-checks). No headline constant is refuted; the intended tanh identity itself is verified exactly (`tanh(3 atanh(1/4)) = (1−ρ³)/(1+ρ³) = 49/76` with `ρ=3/5`). The effective independent PASS count is slightly below the quoted 222/47 totals.
  4. **`ERRATUM` (display bound, minor).** earlier report lines 46, 85 print `B_deg2 ≤ 1.538812106×10⁻⁵`; the stored exact upper bound is `1.538812106141575…×10⁻⁵`, exceeding the printed bound by `1.415752×10⁻¹⁵`. The corrected bound `B_deg2 ≤ 1.538812107×10⁻⁵` holds with exact margin `8.584248×10⁻¹⁵`. earlier report line 33 records this as a display-precision note; it is adjudicated here as a minor rounding erratum.
  5. **`PROVED` (finite exact recomputation / survival).** `checks.py` → `checks.log`: **30 PASS / 0 FAIL** (pure Python 3 stdlib, deterministic; exact `Fraction` decisions; the only file read is the stored C07 rational upper bound). All other headline engine constants audited here or previously (twist LP, `K_1*`, coherence table, earlier report finite-moment/Schmidt bounds, PCI certificate) survive; none of these items is an actual-Wilson theorem.
- **Scope:** finite exact algebra, formal series and finite computation only. Actual 4D SU(2) Wilson existence, coherence, `(W)`, `(B°)`, `E`, mass gap and Clay remain `OPEN`; nothing here is lifted to actual Wilson.
- **Constants:** old-support `E_c1`: `β¹⁰ 509/1105920`, `β¹² −165277/849346560`, `β¹⁴ 1515833/11890851840`, `β¹⁶ −3427667/11415217766400`, `β¹⁸ −5694677477/547930452787200`; connected-odd corrected: `β¹⁰ 1153/2211840`, `β¹² −185797/849346560`, `β¹⁴ 1692667/11890851840`, `β¹⁶ +51396613/11415217766400`, `β¹⁸ −7963164917/547930452787200`; corrections `+1/16384`, `−19/786432`, `+12631/849346560`, `+65267/13589544960`, cost≤18 total `−12025021/2283043553280 + 36757/32614907904`; Borel `K`: old cost≤16 `8,372,560`, corrected cost≤16 `10,477,264`, old cost≤18 `32,035,216`, corrected cost≤18 `38,000,400`; pair margins `3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048`; `B_deg2` exact bound and corrected display `≤1.538812107×10⁻⁵`.
- **Files:** `CLAIM.md`; `checks.py`; `checks.log` (`SUMMARY: PASS=30 FAIL=0`); `REPORT.md`.
- **One-line public summary:** The certified engine reports' old-support `E_c1` series/Borel values are stale from `β¹⁰` onward and are replaced by exact connected-odd values through `β¹⁸`; earlier report's `C_*` OPEN verdict is superseded by the proved product-Gaussian `C=1`; seven vacuous check clauses and one minor `B_deg2` display rounding are recorded.
- **Opening exploited:** the eight report certified engines (earlier report/393/401/403/405/406/420/462) plus the later exact even-spin counterexample (earlier report) and its cost-18 completion (earlier report), and the earlier report repaired coherence proof.
- **Ledger item moved:** `C18-L5` - certified-engine series/Borel claims adjudicated stale with exact corrected values and reproducible certificate; earlier report stale `C_*` verdict corrected; check-hygiene and display-rounding errata recorded. Actual-Wilson targets unchanged (`OPEN`).

---

## 1. Stale `E_c1` series/Borel claims in the certified engines

### 1.1 Source claims that are superseded

The report certified-engine reports re-derive the strong-coupling expansion by summing over boundary-support graphs `∂S = B0` and disclose the resulting coefficients as exact `E_c1` / "full" values:

- **earlier report line 23:** "Independent Fraction power-series recomputation of `E_c1(β)` through `β¹⁸` (partial) … `β¹⁶=−3427667/11415217766400` … Borel cumulative `K=−8372560`."
- **earlier report lines 15, 89-92, 108:** `β¹⁰=509/1105920 … β¹⁶=−3427667/11415217766400`, "Exact `beta^16` and the Borel ledger are confirmed unchanged", cumulative `−8,372,560/π`.
- **earlier report §7 lines 81-90:** "Full cost≤18 `=32,035,216`"; assembled series ends `−3427667 β¹⁶/11415217766400 − 5694677477 β¹⁸/547930452787200`; "Partial cost≤16 at `β¹⁸` `=−2733896513/136982613196800`"; descendants and lateral jump built from `−8,372,560/π`.
- **earlier report line 8 and C09 table line 22:** "C09 exact series through `beta^18` and Borel jet"; "all coarse-activity coefficients `beta^4..beta^18` including `-3427667/11415217766400` and `-5694677477/547930452787200`".
- **earlier report lines 14, 56, 95:** `β¹⁰ 509/1105920 … full β¹⁶ −3427667/11415217766400`; `T-C24-2` advertises this as the exact `β`-series.
- **earlier report lines 37-42:** "C09 exact series/Borel … all displayed coefficients `beta^4..beta^18 (cost<=16 partial)` exactly, including `beta^16 = -3427667/11415217766400` … cumulative `-8372560/pi`"; lines 89-90 repeat the old `beta^16` split and `-8372560`.
- **earlier report lines 9, 46-47, 60 (propagation):** cross-engine table `CT-06` labels `E_c1(β)` through `β¹⁸` (old coefficients) `PROVED`, and `CT-07` labels the old cost≤18 jet `C_log=-32035216/pi` `PROVED`.

### 1.2 Exact counterexample and corrected values

earlier report proved that the old expansion misses connected odd-spin supports with an attached even-spin face `E` satisfying `∂E ≠ 0`. Minimal instance at cost 10: 16 area-8 odd supports plus one spin-1 face, giving monomial `ρ_{1/2}^8 ρ_1` with amplitude sum `1/8`. Expanding the exact Bessel-ratio series `ρ_{1/2}=(β/2)−β³/48+β⁵/768−…`, `ρ_1=β²/8−β⁴/128+…`, `ρ_{3/2}=β³/48−β⁵/640+…` reproduces both the old-support values and the missing-sector corrections:

| order | old boundary-support | missing correction (cost≤16) | corrected connected-odd |
|---:|---:|---:|---:|
| 10 | `509/1105920` | `+1/16384` | `1153/2211840` |
| 12 | `−165277/849346560` | `−19/786432` | `−185797/849346560` |
| 14 | `1515833/11890851840` | `+12631/849346560` | `1692667/11890851840` |
| 16 | `−3427667/11415217766400` | `+65267/13589544960` | `+51396613/11415217766400` |
| 18 | `−5694677477/547930452787200` | `−12025021/2283043553280` (cost≤16) + `36757/32614907904` (new cost-18) | `−7963164917/547930452787200` |

Checks A01-A10 re-derive the old values, the cost-10 `1/16384` correction, all nine missing cost≤16 monomials, the five new cost-18 monomial sums of the completed connected-odd inventory, and the final `β¹⁸`; `β⁴=1/128, β⁶=−1/768, β⁸=1/1536` are unchanged. The Borel leading-log numerator `K` (`C_log=−K/π`) is independently recomputed from `K=2 C ∏(n+1)^{m} N_odd`:

- old-support per-area `K = (16, 512, 13440, 14784, 637952, 7683584, 23662656)`, mixed `(11520, 10752)`, cumulative `8,372,560` (cost≤16) and `32,035,216` (cost≤18);
- missing-sector `ΔK = 2,104,704`; correction from new cost-18 terms `+3,860,480`;
- corrected cumulative `K = 10,477,264` (cost≤16) and `38,000,400` (cost≤18).

**Adjudication.** `COUNTEREXAMPLE` to the old-support values as statements about `E_c1`; `ERRATUM` to every earlier working reports engine line listed in §1.1. Old-support formulas remain `PROVED` only when explicitly relabeled "boundary-support expansion"; they must not be consumed as the connected-odd coarse activity. This confirms and extends earlier report/earlier report to the certified-engine reports.

## 2. earlier report stale `C_*` OPEN verdict versus earlier report `C=1` proof

earlier report line 13 states: "Sharp constant status (`OPEN`). Product-Gaussian sharp constant remains `1 ≤ C_* ≤ 2` … the earlier report residual parallel-slice lemma (PS) remains the single unproved step." earlier report proves `C=1` for product-Gaussian all-chaos coherence without PS: with exact block Gram (G), diagonal `d_A=P(A)(1−P(A))`, and pair certificate (PC), capacity constraints give `Σ d_i u_i − uᵀKu ≥ Σ_{i<j}(C_ij−2K_ij)u_i u_j ≥ 0`. The only algebraic inequality in (PC) reduces to `c(2^y/(c+x)+2^x/(c+y)) ≥ 2`, which follows from the exact numerator identity (check B01)

`c(1+y)(c+y)+c(1+x)(c+x)−2(c+x)(c+y) = (x−y)² + (c−1)(c(x+y)+x²+y²) ≥ 0`,

for `c≥1`, `x,y≥0`. Checks B01-B04 additionally confirm the reduced inequality on `c≤8, x,y≤8`, the pair-margin list `(3/32, 7/128, 63/512, 1/16, 31/1536, 21/2048)`, the cross-`A` entry `1/8` and diagonals `1/4, 3/16`. Check B05 reproduces earlier report's corrected aligned coherence values `1/11, 55/111, 11/35, 73/137` (and the `n'=6,8` rows, `80,380/90,201` at `n'=214`) from the earlier report incidence formula.

**Adjudication.** `ERRATUM` (stale verdict) to earlier report line 13; `PROVED` (finite exact, product-Gaussian model class) for `C=1` via earlier report, matching earlier report §2. earlier report's corrected exact values survive. Actual 4D SU(2) Wilson coherence remains `OPEN`.

## 3. Check-hygiene erratum: vacuous / tautological PASS clauses

An AST scan of the main check suites (`earlier report/audit.py`, `earlier report/audit.py`, `earlier report/checks.py`, `earlier report/run_audit.py`, `earlier report/replicate.py`, `earlier report/checks.py`) reports **7 hits** (logged in `checks.log`):

| file:line | check | pattern |
|---|---|---|
| earlier report `run_audit.py:151` | `D3 tanh identity` | both sides of `==` are the identical expression `(1−rho**P)/(1+rho**P)` (wholly tautological) |
| earlier report `checks.py:194` | `B03 x0 in claimed digits` | condition is literal `True` (wholly vacuous) |
| earlier report `checks.py:381` | `F06 C_sec finite 79/20` | contains `F(79,20)==F(79,20)` |
| earlier report `checks.py:425` | `F12 erratum` | contains `F(1,4)==F(1,4)` |
| earlier report `checks.py:583` | `G37 trace h_2=4/3` | contains `F(4,3)==F(4,3)` |
| earlier report `checks.py:630` | `H07 R1 limit L(2)=1/4` | the entire condition is `F(1,4)==F(1,4)` (wholly vacuous) |
| earlier report `checks.py:835` | `K04 R1 t=1/2 divergent` | contains `F(1,4)==F(1,4)` |

At lines 381/425/583/835 a genuine arithmetic clause remains beside the redundant self-equality, so those checks are not fully vacuous; B03, H07 and D3 are fully vacuous/tautological. Check C04 independently verifies the identity D3 was supposed to test: with `δ=1/4`, `ρ=(1−δ)/(1+δ)=3/5`, `tanh(3 atanh(1/4))=(3δ+δ³)/(1+3δ²)=49/76=(1−ρ³)/(1+ρ³)`. **Adjudication:** `ERRATUM` (check hygiene, non-material); no audited headline constant changes, but the effective genuine PASS counts of earlier report (222) and earlier report (47) are slightly overstated.

## 4. Minor display-bound erratum: C07 `B_deg2`

earlier report `REPORT.md` lines 46 and 85 print `B_deg2 ≤ 1.538812106×10⁻⁵`. The exact rational certificate stored in `degree2_certificate.json` (`embedded_deg2_multisheet_through_link_bound`) is `1.538812106141575…×10⁻⁵`, which strictly exceeds `1.538812106×10⁻⁵` by `1.415752×10⁻¹⁵`. The valid rounded bound `B_deg2 ≤ 1.538812107×10⁻⁵` holds with exact margin `8.584248×10⁻¹⁵` (checks D01-D03). earlier report line 33 records this as a display-precision note; **adjudication:** `ERRATUM` (minor display rounding), no downstream bound or theorem changes.

## 5. Survival verdict and scope

- **Survive unchanged:** all audited engine constants outside the old-support `E_c1` series/Borel sector - `δ`, `a_*`, `r_req`, twist-LP orbit table, `K_1*` 26-digit bracket, `Φ` values, coherence table and pair certificate, earlier report finite-moment ambiguity and sharp Schmidt rank thresholds (the latter two previously sharpened by earlier report), and the earlier report proof-carrying certificate package (69/0 with 6/6 rejected mutants, earlier report). The old-support coefficients themselves remain correct as old-support algebra; only their `E_c1`/"full" attribution is erroneous.
- **Open:** actual 4D SU(2) Wilson existence, all-`g` coherence, weighted `(W)`, `(B°)`, `E`, mass gap, and Clay remain `OPEN`.

## 6. Reproduction

From this report's directory: `python3 checks.py` (pure Python 3 stdlib; deterministic; reads only the stored C07 exact-bound certificate JSON, read-only; expected final line `=== SUMMARY: PASS=30 FAIL=0 ===`; runtime < 2 s).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
