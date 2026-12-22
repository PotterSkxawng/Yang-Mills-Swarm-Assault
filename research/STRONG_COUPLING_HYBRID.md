# Exact strong-coupling constants and hybrid (G2-rest) certificates

**Slot:** report · **Role:** E1 Exploit-Exact · **Opening 6:** strong-to-crossover continuation of `(M°)`/`(B°)`
**Code:** `src/w36050_exact.py`, `src/run_exact.py`, `src/scan_profile.py` (pure Python 3 stdlib).
**Logs/tables:** `logs/run_exact.log`, `logs/scan_profile.log`, `tables/exact_certificates.json`, `tables/roots.csv`, `tables/certificates.csv`, `tables/round3_sensitivity.csv`.
**Conventions:** `β_W = 4β`, `u = I_2(β_W)/I_1(β_W)`, `w_cube = 4u^6 = t_{1/2}^6/16`, `a_1 = I_3/I_1`, `κ = 123770063698302504051/212480000000000000000`, `μ = 20000/4731`, `e ∈ [27182818284590452353/10^19, 27182818284590452354/10^19]`. All Bessel values are enclosed by positive-term `Fraction` series + geometric tail; all `T0`, `(M°)`-wrapping and `(G2-rest)` decisions at rational `β_W` are exact `Fraction` comparisons.

---

## 0. Verdict at a glance

1. **All Opening-6 frontier constants re-certified independently** with exact `Fraction` bracket signs (`PROVED` interval enclosures, bracket width `1e-8`/`1e-7`): plaquette KP root `20e u_p=1` in `[0.3824365,0.3824366]`; three-link block root `(5/2)β(1+u)=1` in `[0.3665895,0.3665896]`; cube-surface KP root `78e w_cube=1` in `[1.4025955,1.4025956]`; deterministic star root `6c(1+c)/(1−4c−6c²)=1` (`c=β/4`) in `[0.36092084,0.36092085]`; resolvent pole `4/ρ(A_7)` in `[0.774851772,0.7748517735]` (`ρ∈[5.16227766,5.16227767]`). Exact combinatorial counts re-enumerated: `12` cubes through a link, `6` plaquettes through a link, `4` cubes through a plaquette, `78` cubes sharing a link with a cube, `20` plaquette neighbours, `36` cubes sharing a link with a plaquette.
2. **New refined cube-surface KP ceiling `(CEILING, conditional on finite count audit)`:** including exact non-cube embedded supports through one link of the minimal cube (`720u^10+1080u^12+13104u^14+33216u^16`) sharpens the necessary condition to `78 e w_cube exp(O) ≤ 1`, whose exact certified root is in `[1.3990385,1.3990386]` (down from `1.4025955`). The `48` difference at `n=16` comes from three embedded classes with activity `1u^16`, not `4u^16`, read from the report rows.
3. **New exact hybrid self-contained `(G2-rest)` window `β_W = 0.539` (`PROVED-CONDITIONAL`, `PROVED` arithmetic).** Replacing the crude `F≥12` tail by exact low-weight contributions (`F=12,14,16`, dominated by `≈2.9×10^-7`) and the 5-choice tail starting at `F≥18`, plus exact `N_p(12,14,16)=(90,1092,2772)` embedded counts and Lemma-117 tail from `n≥18`, moves the report self-contained certificate from `β_W=9/20=0.45` (`T0=924`, reproduced exactly) to:
   - `β_W = 267/500 = 0.534`, `F_s=61/4000`, `q_s=101/100`: total `0.014776257 < 0.01525`, margin `4.73743×10^-4`, exact first `T0=911`, gap `≥7.43577×10^-4` (`PROVED-CONDITIONAL`); a nearby rational certificate also passes at `β_W=533/1000`, `F_s=2/125`, `q_s=101/100` with margin `1.01526×10^-3`, `T0=912`;
   - `β_W = 539/1000 = 0.539`, `F_s=61/4000`, `q_s=1001/1000`: total `0.014820646 < 0.01525`, margin `4.29354×10^-4`, exact first `T0=11613`, gap `≥5.83311×10^-5`.
   At `β_W=267/500`, the margin exceeds the total contested `n=12,14,16` terms (`2.93×10^-7`) by factor **`1616.9`** (robust to a `1616×` undercount of those terms).
4. **Hard ceiling of the hybrid profile at the first-strip endpoint `β_0=600203/1000000` (`CEILING`, exact arithmetic):** no `F_s∈(0,1)` satisfies the hybrid sufficient upper-bound inequality. Numerical profile ceilings: crude report profile max `≈0.453119` at `q_s=1.01`; hybrid max `≈0.534876` (`q_s=1.01`), `≈0.539801` (`q_s=1.001`), `≈0.540299` (`q_s=1.0001`, asymptote toward `≈0.5403` as `q_s→1`). Thus this entropy profile stops at `β_W≈0.5403`, still far below `0.600203` and crossover `≈2.2`.
5. **Audit/errata found and quantified:** the v4 `N_p(12),N_p(16)` table values `80,2728` are superseded by report's `90,2772`. Recomputing the Round-3 table rows with corrected `N_p(12,16)` increases `S_surf` by only `0.81-1.21×10^-7`; all four rows still pass with slack `≥1.33×10^-3`. report's `β=9/20` certificate is unaffected (its tail starts at `n=12` with `κμ^n`, not using `N_p(12)`). Residual caveat: completeness of the finite enumeration against fillings with `≥6` cubes is `OPEN` in report; our hybrid certificate is labeled `PROVED-CONDITIONAL` on `(FC≤16)`.
6. **No actual-Wilson weak-coupling/tuning theorem is claimed, no a breakthrough claim.** All new nursery statements are conditional on quoted v4 tree/sheet identities and the finite enumeration `(FC≤16)`; `(M°)` at `0.539` is a fixed-strong-coupling certificate, far from the tuned `β_N≥e^{20}/2≈2.4×10^8` and factor `≈4.1` short of crossover even at `0.54`.

---

## 1. Exact frontier constants (`PROVED` rational enclosures)

`run_exact.py` computes outward enclosures of `I_n(β)` with `M=24` (`M=16` for roots) and brackets roots only after exact `Fraction` sign certification at both bracket endpoints. Values:

| quantity | defining equation | certified bracket | source check |
|---|---|---:|---|
| `β_KP,plaq` | `20 e (2I_1/β − 1)=1` | `[0.3824365, 0.3824366]` | reproduces `0.382436596…` |
| `β_3link` | `(5/2)β(1+I_2/I_1)=1` | `[0.3665895, 0.3665896]` | reproduces `0.366589580…` |
| `β_KP,cube` | `78 e · 4u^6 =1` | `[1.4025955, 1.4025956]` | reproduces `1.402595540…` |
| `β_KP,cube+low` (new) | `78 e · 4u^6 · exp(O_low)=1`, `O_low=720u^10+1080u^12+13104u^14+33216u^16` | `[1.3990385, 1.3990386]` | lower than cube-only |
| deterministic star | `6c(1+c)/(1−4c−6c^2)=1`, `c=β/4` | `[0.36092084, 0.36092085]` | reproduces `0.360920843…` |
| `ρ(A_7)` | `x^3−2x^2−14x−12=0` | `[5.16227766, 5.16227767]` | `4/ρ` below |
| star resolvent pole | `4/ρ(A_7)` | `[0.7748517720, 0.7748517735]` | reproduces `0.774851773…` |

Exact brackets in `tables/roots.csv` (e.g. `beta_KP_plaq ∈ [764873/2000000, 1912183/5000000]`; `beta_KP_cube_refined ∈ [2798077/2000000, 6995193/5000000]`).

### 1.1 Combinatorics re-verified by direct enumeration

`run_exact.py` enumerates links, plaquettes, cubes and cube boundaries directly in `Z^4`. For the refined cube bound in §1, `O_low` is a sum of exact activities of explicit embedded supports through one link of the minimal cube, excluding the 12 cubes through that link (all of which are in the 78-cube count); it does not require completeness of the finite enumeration (extra supports would only lower the ceiling).

| count | verified value | expected / use |
|---|---:|---|
| unit cubes containing a fixed link | 12 | `n=6` supports per link |
| plaquettes containing a fixed link | 6 | 5 neighbours when one is occupied |
| unit cubes containing a fixed plaquette as face | 4 | `n=6` cube measure |
| distinct unit cubes sharing a link with a fixed cube | 78 | `78 e w_cube≤1` |
| plaquettes sharing a link with a fixed plaquette | 20 | `20 e u_p≤1` |
| distinct unit cubes sharing a link with a fixed plaquette | 36 | earlier `SC_CEILING` §3 |

---

## 2. Reproduced report certificate at `β_W=9/20` and the hybrid replacement

The report self-contained bound is
`S_emb(x)+R_non(x) ≤ F_s`, `x = u q_s /[(1−F_s)^2(1−(2/3)F_s)^2]`, `q_eff=q_s(1−F_s)^{-2}`, `Ψ=(1−(2/3)F_s)^{-1}`, with `q_s>1`, wrapping `128 F_s T^4 q_s^{-4T} ≤ 1/4097`.

At `β_W=9/20`, `F_s=3/125`, `q_s=101/100` (`u_upper` exact Bessel enclosure):
- crude report: `x=0.12216599`, `S_emb=0.0053644279`, `R_non=0.016638551`, total `0.022002979 ≤ 0.024`, margin `0.00199702`; exact first `T0=924`, wrapping holds at `924` and fails at `923`; gap `≥log(63/32)/924=7.33116×10^-4`. **Reproduced exactly.**
- hybrid at the same parameters: `S_emb=0.000225232`, `R_non=0.000864286`, total `0.001089519 ≤ 0.024`, margin `0.0229105` (`T0=924` unchanged by parameters).

### 2.1 Hybrid bounds (`PROVED` arithmetic conditional on `(FC≤16)` and v4 tree identities)

For `x = u q_eff Ψ^2` (`u=I_2/I_1` upper endpoint; `q_eff=q_s/(1−F_s)^2`, `Ψ=(1−(2/3)F_s)^{-1}`):

```
S_emb^hyb = 48 x^6 + 720 x^10 + 12*(90 x^12 + 1092 x^14 + 2772 x^16)
            + 12 κ (μ x)^18 / (1 − (μ x)^2)                 [n>=18 even tail]
R_non^hyb = 108 a_1^6 q_eff^6 Ψ^12                          [4 doubled-cube classes; 12 translates/link]
            + 3680 u^12 q_eff^12 Ψ^23                       [n=12 isolated seams]
            + u^16 q_eff^16*(119040 Ψ^31 + 17920 Ψ^30 + (62720/9) Ψ^28)   [n=16 seams]
            + (12/5) (5x)^18 / (1 − 5x)                    [5-choice tail F>=18]
```

Justification of the `F≤16` low terms (from report exact rows re-aggregated in `run_exact.py`):
- `F=12`: doubled cube (`4` classes, activity `9a_1^6`, through link `12·9a_1^6=108a_1^6`) and isolated `n=12` seams (`120` classes, all `|L|=23`; weighted through a fixed link `Σ seam_axis0·B_pos_conn = 3680`, `B_pos_conn` sum `640`).
- `F=14`: no non-embedded component (all `468` embedded classes are in `E_{1/2}`; `n=12` seam pieces have sizes `(6,6)`, so admissible sheet numbers force `F=6(k_a+k_b)≠14`; `n=6,10` degree-2 supports force `F=6k,10k`).
- `F=16`: seams only: `2880` isolated (`23?` no: `|L|=31`, `Σ seam_axis0·B_pos_conn=119040`) plus `24` meeting `(1,5,5,5)` (`|L|=28`, weighted `62720/9`) and `192` meeting `(6,10)` (`|L|=30`, weighted `17920`); all embedded `n≤16` supports are in `E_{1/2}` and counted in `S_emb^hyb` (`90,1092,2772` through a fixed plaquette; equivalently `1080,13104,33216` through a link with exact activity weights `4,4,4, and 1038·4+3·1=4155` through plaquette).
- `F≥18`: the Lemma-3 map count of report gives `3·5^{F−1}` maps through a link and weight `≤4x^F` per map, summing to `(12/5)(5x)^{18}/(1−5x)`.
- `S_emb` `n≥18` tail: exact v4 Lemma-117 vertex constants `κ,μ` (`PROVED` finite enumeration in Round 2), summed over even `n≥18`, `12κ(μx)^{18}/(1−(μx)^2)`.

### 2.2 Exact certificates (`tables/certificates.csv`, JSON exact Fractions)

| certificate | `β_W` | `F_s` | `q_s` | `x` | `S_emb` | `R_non` | total | margin | `T0` | gap lower |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| crude report | `9/20=.45` | `3/125` | `101/100` | 0.12216599 | 0.005364428 | 0.016638551 | 0.022002979 | 1.9970e-3 | 924 | 7.33116e-4 |
| hybrid | `9/20=.45` | `3/125` | `101/100` | 0.12216599 | 0.000225232 | 0.000864286 | 0.001089519 | 2.29105e-2 | 924 | 7.33116e-4 |
| hybrid | `1/2=.5` | `1/50` | `101/100` | 0.13364753 | 0.000628188 | 0.005106831 | 0.005735019 | 1.42650e-2 | 919 | 7.37104e-4 |
| hybrid | `267/500=.534` | `61/4000` | `101/100` | 0.14025775 | 0.001252100 | 0.013524157 | 0.014776257 | 4.73743e-4 | 911 | 7.43577e-4 |
| hybrid | `533/1000=.533` | `2/125` | `101/100` | 0.14035643 | 0.001265614 | 0.013719125 | 0.014984739 | 1.01526e-3 | 912 | 7.42762e-4 |
| hybrid | `539/1000=.539` | `61/4000` | `1001/1000` | 0.14027887 | 0.001254979 | 0.013565666 | 0.014820646 | 4.29354e-4 | 11613 | 5.83311e-5 |

For every row, exact Fraction checks pass `total ≤ F_s`, `q_s>1`, `5x<1`, `μx<1` (for the `n≥18` tail), wrapping `128 F_s T^4 4097 ≤ q_s^{4T}` at `T=T0` and fails at `T0−1`. The `β=267/500` parts are `S_low=3.6755e-4`, `S_mid=7.828e-8`, `S_tail=8.8447e-4`, `R_tail=1.352394e-2`, `R_s12=2.111e-7`, `R_s16=3.187e-9`, `R_dbl=3.944e-10`; contested finite `n=12,14,16` sum `2.93e-7`, margin/contested `=1616.9` (`robustness_0_534` in JSON).

**Label:** exact arithmetic and low-order formulas are `PROVED` here; the conclusion `(G2-rest)` at these rational parameters (hence `(M°)` for all `T≥T0` by the quoted Round-3 layer, with lattice gap `T0^{-1}log(63/32)`) is `PROVED-CONDITIONAL` on (i) v4 Lemma A37/Prop A27 tree identities as quoted in `SC_SERIES_ROUND3`, and (ii) `(FC≤16)`: the report finite classification of closed supports with total sheet weight `F≤16` is exhaustive with the listed weights. Not unconditional.

---

## 3. Profile ceiling: why this route stops at `≈0.540`

### 3.1 Exact ceiling at the v4 first-strip endpoint `β_0=600203/1000000` (`CEILING, PROVED` arithmetic)

Even with the hybrid low-order terms, a necessary condition for the profile to pass is `R_tail ≤ F_s` (all other terms nonnegative), where `x = u q_s/[(1−F_s)^2(1−(2/3)F_s)^2] ≥ u/g(F_s)^2` with `g(F)=(1−F)(1−(2/3)F)` decreasing on `(0,1)`, and `R_tail=(12/5)(5x)^{18}/(1−5x)` for `5x<1`.

Exact enclosures at `β_0`: `u ≥ 0.14784799 > 147/1000`. With `c=7/200=0.035`:
- `F_s≤c`: `x≥0.147`, `R_tail≥0.035493 > c` (contradicts `≤F_s`).
- `c≤F_s≤1/10`: `x≥0.1655`, `R_tail≥0.459841 > 1/10≥F_s`.
- `F_s≥1/10`: `x≥0.2083 > 1/5` (`5x>1`, tail bound diverges; profile cannot certify).

All three displayed inequalities were checked in exact `Fraction` arithmetic in `run_exact.py` (`u_interval` endpoint `≥147/1000`). Thus this hybrid profile cannot certify `(G2-rest)` at `β_0=0.600203` for any `F_s,q_s`.

### 3.2 Numerical maxima (`NUMERICAL`, float scan `logs/scan_profile.log`)

| profile | `q_s` | max `β_W` | best `F_s` |
|---|---:|---:|---:|
| crude report | 1.01 | 0.453119 | 0.0220 |
| hybrid | 1.02 | 0.529509 | 0.0149 |
| hybrid | 1.01 | 0.534876 | 0.0149 |
| hybrid | 1.005 | 0.537601 | 0.0149 |
| hybrid | 1.001 | 0.539801 | 0.0149 |
| hybrid | 1.0001 | 0.540299 | 0.0149 |

The hybrid optimum has `x≈0.1403`; as `q_s→1^+` the total depends on `x→0.1403` giving `β_W^max≈0.5403`. The remaining gap to first-strip endpoint is `≈0.060`; to crossover `≈2.2` is factor `≈4.08` (`2.2/0.5403`). No monotonicity theorem carries a fixed-window certificate to larger coupling; the barrier is the same one documented in `SC_CEILING`/`MULTIPLAQUET_SC`: beyond `0.5403`, the 5-choice tail for `F≥18` (and then further low-weight shell counts) exceeds budget unless one proves a sharper all-order growth bound `μ_growth≤3` (observed `≈2.43` in `SEAM_ENUMERATION`, `OPEN`).

---

## 4. Audit of report finite data and Round-3 sensitivity (`VERIFIED` arithmetic)

Re-aggregating all 4810 rows of the check tables in exact `Fraction` arithmetic reproduces `z4_activity_exact.csv` exactly:

| `n` | category | classes | Lsum | `axis0` through-link | `plaq01` through-plaq | `ΣB_exact` | `ΣB_pos_conn` |
|---:|---|---:|---:|---:|---:|---:|---:|
| 6 | embedded | 4 | 48 | 12 | 4 | 16 | 16 |
| 10 | embedded | 36 | 720 | 180 | 60 | 144 | 144 |
| 12 | embedded | 45 | 1080 | 270 | 90 | 180 | 180 |
| 12 | seam isolated | 120 | 2760 | 690 | 240 | 1920 | 640 |
| 14 | embedded | 468 | 13104 | 3276 | 1092 | 1872 | 1872 |
| 16 | embedded | 1041 | 33312 | 8322 | 2772 | 4155 | 4155 |
| 16 | seam isolated | 2880 | 89280 | 22320 | 7680 | 46080 | 15360 |
| 16 | seam meeting | 216 | 6432 | 1608 | 576 | 44800/9 | 30464/9 |

- `N_p` through a fixed plaquette orientation `(0,1)`: `(n=6,10,12,14,16)=(4,60,90,1092,2772)`, confirming report's audit flag against v4's `(4,60,80,1092,2728)`. Note three `n=16` embedded classes have `B_pos_conn=1` (not `4`), giving weighted through-link `33216`, not `33264`; this is why §1's refined root uses `33216`.
- Sensitivity of the four `SC_SERIES_ROUND3` parameter rows to `N_p(12):80→90`, `N_p(16):2728→2772` (holding `N_p(18,20,22)` fixed; exact `Fraction`):

| Round-3 row | `S_surf(v4)` | `S_surf(corrected)` | Δ | still pass? | slack |
|---|---:|---:|---:|---|---:|
| `β=2/5,R≤0.04` | 0.01867176149 | 0.01867188223 | +1.21e-7 | yes | 0.00132812 |
| `β=2/5,R≤0.08` | 0.01602229559 | 0.01602240769 | +1.12e-7 | yes | 0.00397759 |
| `β=1/2,R≤0.04` | 0.00846692283 | 0.00846700425 | +8.14e-8 | yes | 0.00153300 |
| `β=1/2,R≤0.08` | 0.01783972204 | 0.01783984015 | +1.18e-7 | yes | 0.00216016 |

- **Open completeness caveat:** report's enumeration includes all fillings by `≤5` cubes (deduplicated) and 5-cube completions, but does not exhaustively exclude a 6-cube filling with boundary `≤16`. Its `n=12,14,16` rows are treated here as the named input `(FC≤16)`. Our `β=267/500` certificate survives a `1616×` undercount of the contested `n=12,14,16` terms (`contested=2.93e-7`, margin `4.737e-4`), so any plausible small correction leaves it valid.
- **Round-3 caveat:** `SC_SERIES_ROUND3`'s table itself (using the corrected `N_p`) still passes all rows with wide slack; however `N_p(18,20,22)≥`v4 values is not independently enumerated here (`OPEN`), so we do not label the Round-3 table `PROVED` from scratch.

---

## 5. Obstruction / no-continuation assessment

- **Local strong-coupling/Dobrushin ceilings (`PROVED`/quoted):** single-link `1/3=0.333333`; full-plaquette tiling `4/15=0.266667`; three-link block `0.36658958`; deterministic seven-spin star `0.36092084`; source-averaged star windows `0.3626-0.363333` with formula ceiling `≈0.3636-0.373`; single-plaquette KP `0.38243660`; our cube+low-neighbour cube-surface KP `1.3990385`; star resolvent pole `0.77485177`. All are `≪2.2`.
- **Entropy route:** our hybrid exact certificate reaches `β_W=0.539` (and numerical profile ceiling `0.5403`), a genuine improvement over report's `0.45`, and surpasses the old conditional `(M°)` row at `0.5`; but the same profile is **proved unable to reach the first-strip endpoint `0.600203`** and is `≈4.08×` short of `β_crossover≈2.2`. No monotonicity, exact RG continuation, or phase-transition obstruction is proved here beyond the fixed-window method ceiling.
- **What would be needed to continue:** exact counts/activities for total sheet weight `F=18,20,22` (to push the 5-choice tail start upward), or a sharper all-order growth bound (`μ_growth≤3`, observed `2.43`), or a genuinely different beyond-strong-coupling theorem. Merely optimizing constants or finite shells stops at `≈0.54-0.56`; it does not close the crossover gap to `2.2`.
- **Tier/claim discipline:** no top-tier or a breakthrough claim; no actual-Wilson mass gap; conditional on quoted v4 sheet→support tree identities and `(FC≤16)`. The `(M°)` consequence at `0.539` is a fixed-coupling lattice certificate, not the tuned continuum trajectory (`β_N≥2.4×10^8`).

---

## 6. Reproduction

Reproduce the checks with the accompanying script:

```sh
python3 src/run_exact.py      # ~6 s; rewrites logs/run_exact.log and tables/exact_certificates.json
python3 src/scan_profile.py   # <5 s; float diagnostics logs/scan_profile.log
```

Files:
- `src/w36050_exact.py` - Fraction interval Bessel arithmetic, exact root bracketing, G2 crude/hybrid certificate formulas, wrapping `T0`.
- `src/run_exact.py` - exact roots/combinatorics/G2 certificates/Round-3 sensitivity/profile ceiling/report re-aggregation; asserts every pass.
- `src/scan_profile.py` - NUMERICAL profile maxima table.
- `logs/run_exact.log`, `logs/run_exact_console.log`, `logs/scan_profile.log`; `tables/roots.csv`, `tables/certificates.csv`, `tables/round3_sensitivity.csv`, `tables/exact_certificates.json` (exact Fractions).

**Structured summary (labels):**
- `PROVED`: exact frontier root brackets re-derived; combinatorics `12/6/4/78/20/36`; report row re-aggregation and sensitivity; hybrid-profile ceiling at `β_0=0.600203` arithmetic.
- `PROVED-CONDITIONAL`: hybrid `(G2-rest)`/`(M°)` windows at `β_W=0.5, 0.533, 0.534, 0.539` (conditional on v4 tree identities and `(FC≤16)`); refined cube-surface KP `CEILING` `1.3990385` (conditional on exact finite counts through `n=16`).
- `NUMERICAL`: profile ceilings `0.453119` (crude) and `0.534876/0.539801/0.540299` (hybrid vs `q_s`).
- `OPEN`: report `≥6`-cube completeness; exact `N_p(18,20,22)` correction; all-order `μ_growth≤3`; actual-Wilson/tuning/crossover continuation.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
