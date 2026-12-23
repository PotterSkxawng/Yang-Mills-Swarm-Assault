# Gram-corrected coarse activity, KP roots, and boundary-layer trials

---

## 0. Verdict at a glance

1. **BL_SERIES's published β¹⁶ series and its BL trial coefficients are invalid as stated (`COUNTEREXAMPLE` to published arithmetic, Gram-projector audit).** The earlier working reports single-pairing SU(2) evaluator fails at links with four fundamental occurrences (`m=2`). Re-evaluating all 433 all-half orbit representatives with the exact Gram projector (my copy `src/gram_eval.py`, independently cross-checked against `src/spinnet_eval.py`) finds **52/433 orbit mismatches**: 8 supports at area 12 (`5/6144→1/2048`), 288 at area 14, and **8 at area 16 (new)**. Corrected all-half sums:
   \[
   A_4=\tfrac18,\ A_8=\tfrac18,\ A_{10}=\tfrac{21}{32},\ A_{12}=\tfrac{77}{512},\ A_{14}=\tfrac{89}{64},\ A_{16}=\tfrac{15007}{4096}.
   \]
   Area-16 new distribution: `7160×(1/32768) + 3136×(1/8192) + 6272×(1/2048)` (`old` was `137023/36864`). The exact full coarse activity through `β¹⁴` is
   \[
   \boxed{\ E_{c1}=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}+O(\beta^{16})\ }
   \]
   (`PROVED` formal series; no higher-spin family occurs before cost 16). Corrected all-half `β¹⁶` coefficient is `-4103867/11415217766400`; adding the two old `spin_eval2` higher-spin cost-16 terms would give `+5126635471/24965081255116800` (opposite sign). Those two higher-spin amplitudes (`612010/531441`, `263/2304`) were not re-evaluated with the Gram/Chebyshev evaluator (Chebyshev expansion timed out), so **full β¹⁶ coefficient is `OPEN`/uncertified** and must not be quoted as `PROVED`.

2. **Corrected KP roots and values (`NUMERICAL`; rigorous window slightly improved).** With the corrected series:
   - Bessel-evaluated cost≤14 root: **1.217070194** (old 1.216786), exact through `β¹⁴`;
   - Bessel-evaluated cost≤16 all-half root: **1.210651917** (old 1.210242); adding old higher-spin terms illustratively gives 1.2105833 (±0.0001 scale uncertainty, `NUMERICAL`, conditional on higher-spin terms);
   - β-Taylor order-14 root: **1.206637411** (old 1.206176; matches report's 1.206637); order-16 Taylor root is not certified (β¹⁶ unknown).
   The Taylor root sequence still oscillates (`1.2387, 1.3578, 1.2565, 1.2056, 1.2345, 1.20664` for orders 4,6,8,10,12,14), and at `β=1.8-2.0` the Taylor partial sum is already far from the Bessel-resummed area≤14 sum (`0.526` vs `0.211` at 1.8; `1.97` vs `0.479` at 2.0). These stay single-polymer optimistic scales, not convergence proofs. **Rigorous arithmetic improvement:** the same rational fine-animal majorant `20 e_rat w_up<1` holds at `β=913/50000=0.01826` (`20 e_rat w_up=0.9995346`; at report's `91/5000=0.0182` it is `0.996228`), `PROVED` arithmetic. Still far from the crossover `β=O(1)` (`O3/O6/O7`).

3. **Base-in-cube BL trial series corrected with the Gram evaluator (`PROVED` formal coefficients).**
   - **Plaquette trial `F=χ_{1/2}(V_P)`:** exact `Q_2=(5/16)n'^2+(1/2)n'`, **not** `(23/48)n'^2+(1/2)n'`. All off-diagonal `p≠q` inner products vanish for `n'=4..8` (`cross=0`), and every pattern self-norm is `1/4`; the old `5/12` value was the `m=2` evaluator bug. Breakdown: `(2,1)` `n'^2/4`, `(2,2)` `n'^2/16`, `(1,1)` `n'/2`. report's `5/16` was right; report's `17/64` still underweights the two-link corner pattern (`1/16` vs `1/64`).
   - **Link trial `F=χ_{1/2}(c_e)`:** `Q_2^{link}=(3/8)n'^2` unchanged.
   - **Order-β⁴ bare two-action numerator:** exact Gram polynomial is
     \[
     Q_4^{\rm bare}(n')=\frac{n'^3}{64}+\frac{315}{128}n'^2+\frac{539}{128}n'+\frac{13}{64},
     \]
     so the leading `n'^3` coefficient is **`1/64`**, not `19/432` (confirmed by two independent evaluators at `n'=4`; tabulated at `n'=4..8`). Thus the localized trial gives
     \[
     C_\partial^{\rm trial}=\beta^2\!\left(\frac{5}{16n'}+\frac{1}{2n'^2}\right)+\frac{\beta^4}{64}+O(n'^{-1}\beta^4)+O(\beta^6),
     \qquad n'_*=\frac{20}{\beta^2},
     \]
     not `19β⁴/432` and not `n'_*=207/(19β²)`. Formal `p_eff= -dlog ε_X^trial/dlog n'` from the localized two-term model ranges `1.5-1.7` at `β=0.5`, `1.19-1.50` at `β=1`, `1.02-1.19` at `β=2` for `n'=4..64`, consistent with report's observed `p≈1-1.7` (`NUMERICAL` consistency, not an operator theorem).
   - **Nonlocal staircase trial (new exact base-in-cube value):** for the winding-(1,1) alternating staircase on standard `L_c=n'+4`, exact Gram `Q_2=n'(n'+2)(n'+4)/8 = n'^3/8+3n'^2/4+n'`, values `6,24,60` at `n'=2,4,6` (counts verified through `n'=10`). Hence `C_∂^{trial}→β²/8`, confirming report `BL_ENUM` (old BL_SERIES `5/24` was the same evaluator bug). **A nonlocal trial already attains `p=1` at order `β²`**; BL_SERIES's `β⁴` onset is localized-plaquette-specific and does not exclude a `β²` `p=1` contribution in the full operator (`O10/O14/O17`).

4. **report errata and corrected control diagnostics (`PROVED` exact arithmetic).** report's boundary-only DFS missed 60 reducible area-10 supports (explicit nonwrapping example = flat 2×2 block XOR closed 3-cube, boundary target, exact Gram amplitude `1/128`). Counts `36→96`; `t^{10} 3/16→21/32`. Corrected `β_eff` matching series through `β¹⁴`:
   \[
   \beta_{\rm eff}=\frac{\beta^4}{64}-\frac{\beta^6}{384}+\frac{\beta^8}{768}
   +\frac{509\beta^{10}}{552960}-\frac{330419\beta^{12}}{849346560}
   +\frac{3030721\beta^{14}}{11890851840}+O(\beta^{16}).
   \]
   report's β¹⁰/β¹² values (`11/4423680`, `-3277/849346560`, `11/2211840`, `-6419/849346560`) were wrong; old BL_SERIES/report were also wrong at `β¹²/β¹⁴` from the area-12/14 evaluator bug. report's qualitative control verdict **survives and is sharper**: reaching target `β_eff=0.1,0.3,0.3633,0.5,1.0` needs corrected fine `β` ≈ `1.415,1.605,1.635,1.685,1.786` (Taylor14; Bessel14 `1.460,1.718,1.763,1.838,2.001`), still `3.9-4.9×` above the strong-coupling window `0.3633`; at those β the last-term difference `|T14-T12|/T14` is `33%-89%` and `|T14-Bessel14|/T14` is `17%-59%`. All simple control certificates fail; actual-Wilson membership `(M)` and class theorem `(U)` remain `OPEN`.

5. **Downstream exploit/consistency check (`PROVED` formal, not SU(2) kill).** report's two-coupling single-plaquette closure `q∝exp(λ1χ1+λ2χ2)` remains killed with corrected `m1`: matching `m1(t)=1/8t^4+1/8t^8+21/32t^{10}+77/512t^{12}`, `m2` through `t^{12}` gives
   `λ1=1/8t^4+1/8t^8+21/32t^{10}+2093/13824 t^{12}`, `λ2=-19/3456t^8+1/1296t^{10}-2399/155520t^{12}`, and still predicts `m3=-5/13824 t^{12}` versus exact `+1/82944 t^{12}` (ratio `-30`). The kill is robust; the printed `λ` coefficients in earlier working reports need the corrected `λ1[12]=2093/13824` (`λ1[10]=21/32`, not `3/16`; `λ1[8]=1/8`, not `15/128`). report's LC4D truncation warning (`β≈1.4-1.5`) also strengthens: corrected cost-14 series still differs from order-16 partial sums by O(1) by `β≈1.4-1.5`, and the β¹⁶ term is uncertified. an earlier working report's “exact through β¹⁶” claims and any report report quoting BL_SERIES's old β¹⁴/β¹⁶ or `23/48`, `19/432`, `235/1536`, `1651/1152` need errata.

---

## 1. Evidence: exact Gram audit of the coarse activity

`src/check_corrected_series.py` (log `logs/check_corrected_series.log`) re-evaluates all 433 all-half orbit representatives using `eval_fund_paths` (exact SU(2) Gram projector; copy of report's `su2_gram.py`, independently cross-checked on all 52 mismatched networks plus every 10th orbit against report's `spinnet.py`; 0 disagreements). Results:
- Mismatches: 52 orbit reps (8 at area 12, 36 at area 14, 8 at area 16; old/new amplitudes listed in log). Corrected area distributions:
  - area 12: `308 × 1/2048`, sum `77/512` (old `300×1/2048 + 8×5/6144 = 235/1536`).
  - area 14: `800×1/8192 + 2600×1/2048 + 24×1/1024`, sum `89/64` (old `800×1/8192 + 2336×1/2048 + 264×11/18432 + 24×43/27648 = 1651/1152`).
  - area 16: `7160×1/32768 + 3136×1/8192 + 6272×1/2048`, sum `15007/4096` (old `137023/36864`). This is a new corrected area-16 all-half sum beyond report/028.
- Exact corrected coefficients via `t_{1/2}=2I_2/I_1`, `t_1=3I_3/I_1`, `t_{3/2}=4I_4/I_1`:
  `β4 1/128, β6 -1/768, β8 1/1536, β10 509/1105920, β12 -165277/849346560, β14 1515833/11890851840`.
  All-half β16 `-4103867/11415217766400`. Two higher-spin cost-16 terms from report's `spin_eval2` (`(612010/531441) t_1^6 t_{1/2}^4`, `(263/2304)t_{3/2}t_{1/2}^{13}`) contribute `10072709/17832200896512 ≈5.65e-7` to β16; if accepted they would change the sign to `+5126635471/24965081255116800 ≈+2.05e-7`. Because these two amplitudes were not independently re-evaluated, full β16 is `OPEN`; no β16-based theorem or exact root should be quoted as established. (Chebyshev Gram expansion of those 5 higher-spin jobs timed out in pure Python; `spin_eval2` is a separate C fixed-sign evaluator and was not Gram-audited.)
- KP values and roots (log §3): Bessel cost≤14 root `1.217070194`; Bessel cost≤16 all-half `1.210651917`; +old higher-spin illustrative `1.210583298`; Taylor14 `1.206637411`. Corrected values at β=0.2..2.0 are in the log.
- Rigorous majorant (log §4): `e_rat=27183/10000>e`, degree-14 Taylor plus geometric tail, `20 e_rat w_up<1` exact at `β=913/50000=0.01826` (`0.9995346`), improving BL_SERIES's `91/5000=0.0182` under the identical inequality. This remains the only rigorous convergence window; extending it needs a sharper surface/amplitude majorant (`O6/O7`).
- Padé poles of corrected all-half series through β14 (`NUMERICAL`): `[2/2] |β|=1.3185`; `[3/2] 1.2799,3.1515`; `[2/3] 1.4678,1.5683`. No convergence-radius proof; finite-torus `GRAPH_ENUM` radius `1.62±0.04` is a different series.

## 2. Evidence: corrected BL trial and staircase

`src/check_corrected_bl_trial.py` (log `logs/check_corrected_bl_trial.log`):
- `Q2` Gram recomputation at `n'=4..8`: `7,165/16,57/4,301/16,24`, exact fit `(5/16)n'^2+(1/2)n'`; old buggy evaluator gave `29/3,695/48,81/4,1295/48,104/3` (`23/48` fit). Diagonal=cross? **cross=0** at every `n'=4..8`; all pattern self-norms `1/4`; contribution decomposition `(2,1)=n'^2/4`, `(2,2)=n'^2/16`, `(1,1)=n'/2`. Thus BL_SERIES's “cross terms add +1/6” explanation is also wrong; the old `+1/6` came entirely from the erroneous `5/12` self-norm.
- `Q2_link` Gram values at `n'=4..8`: `6,75/8,27/2,147/8,24`, exact `(3/8)n'^2`, cross=0.
- `Q4^bare` Gram values at `n'=4..8`: `3675/64,5423/64,1879/16,1245/8,12761/64`, exact cubic `(1/64,315/128,539/128,13/64)`; old buggy values `432203/5184,...` fitted `19/432`. Independent report spinnet evaluator at `n'=4` gave the same `3675/64`.
- Staircase: exact Gram at `n'=2,4,6` gives `6,24,60`, patterns only `(1,1)` and `(2,1)` both norm `1/4`, cross=0; formula `n'(n'+2)(n'+4)/8`; counts `c1=4n'(n'+4)`, `c2=2n'^2(n'+4)` through `n'=10` satisfy `(c1+c2)/16`. Thus `C_∂^{trial}→β²/8=0.125β²`, matching report's `1/8` and refuting the old BL_SERIES `5/24` artifact.
- Localized `C_∂` asymptotic corrected to `β⁴/64`; crossover `n*=20/β²`; effective `p` table in log §4 (`β=1`: p≈1.50 at n'=4 down to 1.19 at n'=64; `β=2`: 1.19→1.02). This connects directly to report's observed `p~1-1.7`: finite-`n'` crossover of the localized trial naturally spans that range, while the staircase supplies a true β² `p=1` trial; neither is an operator upper bound.

## 3. Evidence: report audit and corrected control

`src/check_corrected_w31_12_audit.py` (log `logs/check_corrected_w31_12_audit.log`):
- Explicit missed support: 10 plaquettes = flat 2×2 block XOR 6-face 3-cube; boundary equals the 8-link target; exact Gram amplitude `1/128`; contains proper flat-block sub-support with same boundary. report `table_supports.csv` has 36 area-10 supports vs full 96 (missing 60 cube-attached supports).
- Corrected `t` and `β` series and `β_eff` numbers are listed in §0/§2. report's β10, β12, β_eff10, β_eff12 are wrong; report's area12 sum `77/512` was right, but old earlier working reports had `235/1536` from the faulty area-12 `5/6144` amplitudes; old report's area14 `1651/1152` was also wrong.
- Corrected control table: fine β to target `β_eff` 0.1,0.3,0.3633,0.5,1.0: Taylor14 `1.4147,1.6049,1.6352,1.6846,1.7861`; Bessel14 `1.4599,1.7184,1.7632,1.8382,2.0006`; old report `1.56,1.91,1.98,2.08,2.33`. Strong-coupling `β=0.3633` maps to `β_eff≈2.666e-4`. Ratios still `3.9-4.9×` (Taylor14) / `4.0-5.5×` (Bessel14); truncation diagnostics `|T14-T12|/T14=33%-89%`, `|T14-Bessel14|/T14=17%-59%`. All simple control certificates fail; qualitative report conclusion survives.

## 4. Connections to openings / active report slots

- **O3 coarse-action membership (report..028):** corrected one-step series through β14 and non-Wilson χ₂/χ₃ mismatch (`8/27` at β8, `1/27` at β12) remain the exact obstruction to a single-Wilson class; `β16` open; report's `C_W2` kill survives with corrected λ; report/024/028/041/042/044/045 arithmetic/errata must use the corrected values above. Actual membership `(M)` and class theorem `(U)` remain `OPEN`.
- **O5 character RG closure (report..046):** corrected series gives corrected β_eff through β14; an earlier working report's β16 exact claim is not certified; positivity/tail cutoffs unchanged; no fixed-N closure.
- **O6 strong-to-crossover (report..055):** corrected optimistic KP root ≈1.2106 (cost16 partial) /1.21707 (cost14 exact) vs rigorous majorant 0.01826; gap to crossover unchanged. an earlier working report truncation-loss diagnosis sharpened.
- **O7 dual face-spin (report..064):** truncated KP scale ~1.21 vs naive face activity failure `β_c≈1.98`; no closure, rigorous terminal KP norm still OPEN.
- **O8/O10/O14/O17 (low-D, X_avg, M2, seam/offset):** corrected BL trials (`Q2=5/16 n²+1/2n`, `Q4lead=1/64 n³`, link `3/8n²`) and exact staircase `p=1 β²` coefficient `1/8`; cross terms vanish in the Gram-checked patterns, so seam/offset counting must use `(2,1)=n'^2/4`, `(2,2)=n'^2/16`, `(1,1)=n'/2` and avoid the old `5/12`; no operator upper bound; `p=2 X_avg`/M2 still first failing target (report).
- **O1/O2/O4/O11/O12/O13/O15/O16/O18/O19/O20/O21/O22/O28/O29:** no direct closure; corrections affect any consumption of coarse-action series, truncation tables, or `C_∂`/`ε_X` trial benchmarks. report/012/016 etc. should not quote old `23/48`, `19/432`, `235/1536`, `1651/1152`, or old KP roots. Borel/Padé diagnostics (`O28`) see corrected series poles but no theorem. mass-gap routeI routes remain independent; no a breakthrough claim.
- **O30/O31 / public docs:** recommended errata: (i) earlier working reports area12 `235/1536→77/512`, area14 `1651/1152→89/64`, β12 `-164737→-165277`, β14 `1542923→1515833`, β16 uncertified; (ii) report support count 36→96, β10/β12/β_eff10/β_eff12 corrected as §0/§2; (iii) BL trial `Q2 23/48→5/16` (remove 5/12/cross-term claim), `Q4lead 19/432→1/64`, staircase `5/24→1/8`, `n* 207/19→20`; (iv) report “exact β16” and report λ coefficients patched; (v) keep rigorous animal window `β≤913/50000=0.01826`.

## 5. Files and reproducibility (all under the working archive)

- `REPORT.md` - this report.
- `src/check_corrected_series.py` + `logs/check_corrected_series.log` (~5 s): Gram re-eval of 433 orbits, two-evaluator cross-check, corrected series/KP/majorant/matching/two-coupling/Padé.
- `src/check_corrected_bl_trial.py` + `logs/check_corrected_bl_trial.log` (~2 min): Gram `Q2/Q2_link/Q4`, patterns, staircase exact/counts, effective p.
- `src/check_corrected_w31_12_audit.py` + `logs/check_corrected_w31_12_audit.log`: explicit missed support, corrected report vs BL_SERIES errata, control table.
- `src/gram_eval.py` (copy of report `su2_gram.py`) and `src/spinnet_eval.py` (copy of report `spinnet.py`) for independent exact Gram checks. All other JSON/CSV data read read-only from earlier working reports.

**Bottom line.** The headline β¹⁶ coarse series and the `23/48`, `19/432` BL trial coefficients of report are **not valid**; the Gram-corrected exact series holds only through `β¹⁴` (β¹⁶ `OPEN`), with corrected KP scales ≈1.2171/1.2106/1.20664 and rigorous majorant 0.01826. The base-in-cube trial values are `Q2=5/16 n'^2+1/2n'`, `Q4lead=1/64 n'^3`, exact staircase `C_∂→β²/8`; actual Wilson `(BL)`, H2, coarse-action membership, terminal landing, and the mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
