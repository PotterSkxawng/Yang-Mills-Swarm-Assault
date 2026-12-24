# earlier report - Certified Computation Auditor 2: Independent Audit of C06-C10 Coherence, Gram, Fibre, SDPI and Polymer Computations

## Integrator card

- **Exact claims / labels:** Independent clean-room rerun of the strongest C06-C10 computations landed in report plus their report seeds.
  1. `PROVED` (audit reproduction, exact arithmetic): all 117 seed checks in the C06-C10 core (coherence Gram/aligned-pair table, seam/common-mode, 4-star weighted coherence, fibre blocks, 2D Z2 exact enumeration, hidden-layer schedule, SDPI product optimizer/thresholds/gaps, Cor. 102 rational bounds, polymer matching/entropy/caps, RG rank-2 margins, Q8/6j/Borel arithmetic) reproduce with 0 discrepancies.
  2. `PROVED` (audit reproduction, clean-room): 140 landing report checks across C06-C10 reproduce with 0 discrepancies (earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report; earlier report cross-checked).
  3. `COUNTEREXAMPLE` / `ERRATUM` (major, C08-L2): earlier report Theorem 1 is false as stated. Its anchor count `(n+1)^2 n^2` uses four plaquette corners; the four links of a unit plaquette have only three distinct base sites, giving `N_hit = n^3(n+2)`. At `n=2`, 32 not 36 anchors; a single-plaquette trace gives `E_n/Var = 1+2/n = 2`, not `9/4`. The claimed sharp lower bound `(1+1/n)^2` fails; the consistent value matches earlier report's `1+2/n'`.
  4. `ERRATUM` (minor): three prose/decimal slips in earlier report, earlier report and earlier report (listed below); conclusions unchanged.
  5. `OPEN`: actual 4D SU(2) Wilson uniform fibre margin, coherence, SDPI `(M1)-(M4)`, `(H1)`, polymer tail beyond the profile ceilings, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, mass gap remain open. No actual-Wilson theorem is claimed here.
- **Scope:** audit of exact finite/model-class computations, rational/interval constants, exact enumerations, and theorem-statement consistency. Not a new proof of the underlying analytic consumer theorems; no actual-Wilson estimate is produced.
- **Constants:** verified headline constants include `K1^{*,ex}=0.5941737945...`, `K1^{**}=2.08344886...`, `Phi_max=0.063245731872...` / `0.2539024355...`, `U=8.574477779...`, `1/U=0.11662517832...`, `K_c(2.5)=0.49197328...`, shell witnesses `1/10, 31/205, 5471/29930, 29/224`, `L(2^6)=4832/63`, `R_7=268192/45045`, `x_*=0.0001220479662138270110...`, `Omega=1.002833881185041178...`, `Q8 C=7/4` (normalized `7/8`), `w_cube(2.2)=0.040165819655...`, `w_cube(14)=2.0548040006...`, `r_min` bracket `[0.024190252493510478, 0.024190252493511366]`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `independent_audit.py` -> `raw/independent_audit.log` (117 PASS / 0 FAIL), `w39_audit.py` -> `raw/w39_audit.log` (140 PASS / 0 FAIL, plus 1 logged anchor erratum), `raw/` logs. Both scripts are pure Python 3 stdlib, deterministic, read no third-party code.
- **One-line public summary:** Independent clean-room rerun of the C06-C10 coherence/Gram/fibre/SDPI/polymer computations reproduces 257 exact checks and uncovers one substantive anchor-count error (earlier report) plus minor decimal/scope errata.
- **Opening exploited:** the report certified seeds (earlier report, earlier report, earlier report/191/195, earlier report/119/472, earlier report/135/476/456) and the report landing reports earlier report/109/123/126/135/140/141/147/151/155/163/168/174/185/189/190/194, audited by re-deriving formulas from the stated definitions rather than importing worker code.
- **Ledger item moved:** C18-L5 (certified-engine and stale/erroneous-claim audit): audit evidence entry added; C08-L2 carried erratum/refutation (earlier report claimed sharp product-Haar `BP` constant invalid; earlier report corrected baseline `1+2/n'` confirmed); C10-L5 sharp Q8/S3/Z4 constants and earlier report Plancherel erratum confirmed.

---

## 1. Opening -> result -> ledger change

| Opening | Result | Label |
|---|---|---|
| report seed C06-C10 computations (coherence, fibre, SDPI, polymer, RG, Q8) | 117/117 exact checks reproduced clean-room | `PROVED` audit |
| report landing C06-C10 computations | 140/140 exact checks reproduced clean-room | `PROVED` audit |
| earlier report product-Haar `BP` sharp constant `(1+1/n)^2` | `n^3(n+2)` three-base anchor count; `1+2/n` plaquette ratio; claimed lower bound refuted | `COUNTEREXAMPLE` / `ERRATUM` |
| earlier report Plancherel prose; earlier report decimal; earlier report bound/x_*; earlier report h2 | corrected / confirmed line-locked | `ERRATUM` |

## 2. C06 audit (fibre margin and coherence)

| Item | Independent check | Result |
|---|---|---|
| earlier report cross-A Gram `±1/8`, norms `1/4, 3/16` | exact Gram formula recomputed | PASS |
| earlier report aligned-pair table `n'=4,6,8`; closed `(1,1)` law; limits | Q/D formula recomputed; all 12 table entries + law + limits | PASS |
| earlier report pure-bundle `n'=8` per-F obstruction: `Phi_ef=96`, `V_ef=24`, ratio `768`, total `9/34` | exact Fractions | PASS |
| earlier report seam `W_actual=64n'^3-216n'^2+248n'-97` (`47,1535,7439,20831`), `R_w=65` at 4, raw union 2145 | polynomial recomputation | PASS |
| earlier report RP common mode `720/47`, `36/11`; 4-star `1048591/1572608`; S1/S2 sandwich | exact Fractions | PASS |
| earlier report hidden-layer bound/table; 2D Z2 `4x2` exact enumeration `E[sigma_p]=387/514`, `P(-1)=127/1028`; beta schedule `6.0945,7.8274,9.5602,11.2931` | independent 65536-config enumeration; exact Fractions | PASS |
| earlier report `c_*=kappa n'^2/W` bracket; product-Gaussian `c_*=1/(1+2^{1-m}/n')`, `W` formula, `m=2,n'=4` `W=2/9,kappa=1/81,c_*=8/9` | exact algebra and Fraction values | PASS |
| earlier report 4D Z2 Ising `R(x)` at `x=1,1/2,1/4` (`1/16`, `3089282209/801693566224`, `100543636860049729/1249063041238189559824`) | independent 65536-config bit enumeration | PASS |
| earlier report vs earlier report unit-plaquette anchor count | brute-force anchors: three base sites `n^3(n+2)=32` vs four corners `(n+1)^2n^2=36` at `n=2` | PASS for earlier report; erratum to earlier report and earlier report |

## 3. C07 audit (SDPI Gram and Cor. 102 constants)

| Item | Independent check | Result |
|---|---|---|
| earlier report/188 thresholds `K1^{*,ex}` root of `y S(y)=1/2`; `K1^{**}` root of `sum K/(4*4^l+K)=1/2` | exact rational bisection; `0.5941737945...`, `2.08344886...` | PASS |
| earlier report/191/195 benchmark `m*=1.4000636...`, `logGamma=1.885232...`, `Phi_max=0.0632457319...`; `n^-2` `logGamma=0.677658...`, `Phi=0.2539024...`; `K_no` `Gamma=2.689914`, `Phi=0.185880` | independent Decimal 90-digit product/optimization; `Phi(7/5)>0.06324` | PASS |
| earlier report/188 Cor. 102 rational bounds `8/(625*2.7182818^2) < 61407/23338112 < log(3425/3416)`; ratio `1.518910` | exact Fraction + rational atanh series | PASS |
| earlier report recurrence `U_1=(5+sqrt17)/2`, `U_2=6.3654603775`, `U_3=7.4165319496`, `U=8.5744777793`, `1/U=0.11662517832`; `p=2` rate `0.2952739208` | independent recurrence 60 steps | PASS |
| earlier report `Phi_k*` table `k=1..8` (`1/6` ... `0.0636710873`), `K1^(1)=2`, `K1^(2)=0.9148542155`, `K1^(8)=0.5974419`, gaps `4/(1875e^2)`, `1/(192e^2)`, ratio `625/256` | independent optimization/bisection | PASS |
| earlier report scalar extremizer `(S,alpha,beta0,kappa,beta)=(81/1000,1,11/10,1/10,11/9)`, frontier `77/60`, gaps `2.674805e-4`, `1.095600e-4` | exact Fractions/Decimal | PASS |
| earlier report `K_c(2.5)=0.49197328`, `K_c(3)=0.71637527`, `K_c(4)=0.89837799`; `exp(129/80)=5.0153339`, rate `0.099694` | independent root solve | PASS |

## 4. C08 audit (BP_loc, layered separators, class functions)

| Item | Independent check | Result |
|---|---|---|
| earlier report shell witnesses `1/10, 31/205, 5471/29930, 29/224` > `m^4=1/16`; `E[delta^2](K=2,m=1/2)=2/5` | independent binomial enumeration of exact formula | PASS |
| earlier report SU(2) `Tr_fund` rate `127/128` at `n'=4,m=1/2`; `(b^2-1)^2/b^4 = 9/16,225/256,3969/4096`; forward coefficient `9/64` | exact Fractions | PASS |
| earlier report `p=1/3+sqrt3/(2pi)=0.608997781...`, variance `p(1-p)=0.2381194837...`, `Z_sp=2^7(353/4)^2=996872` | exact/Decimal check | PASS |
| earlier report `h_2(q)=3/4+q^2/(q^2+1)^2` (earlier report `q^4` false) | algebra and sample Fractions | PASS |
| **earlier report Theorem 1 / Lemma B / checks S2** | Actual link base points = three sites; anchor count `n^3(n+2)`, not `(n+1)^2 n^2`; plaquette `E_n/Var = 1+2/n` (2 at `n=2`) contradicts claimed `9/4` and lower bound `(1+1/n)^2`. `checks.py` line 79 uses four corners including `(1,1,0,0)`. earlier report independently gives the correct `1+2/n'`. | **FAIL / COUNTEREXAMPLE** |

## 5. C09 audit (polymer, seam links, threshold ladder)

| Item | Independent check | Result |
|---|---|---|
| earlier report `N_k=12(k!)^12((k-1)!)^6`, `N_4=20446719959719867318272 > 3*5^23`, `N_7` ratio; weighted cube sums `8.485e-10` at 0.539, `8.68e-10` at 0.54 | exact integer/Fraction | PASS |
| earlier report independence polynomial coefficients sum `532956`; nearest negative root bracket via exact sign change | exact integer evaluation | PASS |
| earlier report cap census aggregates: total 4056, `k0` sum 31632, `sum k0*conn_w=11491264/27`; subgroup coefficients `670784/9, 8467712/27, 1011200/27` | exact Fractions from table | PASS |
| earlier report seam links `L(1,1,2)=4/3, L(1,1,1,1)=2, L(1^6)=5, L(1^4,2)=4, L(2,2,2)=8/3, L(2^4)=8, L(2^6)=4832/63`; degree-3 formula; `R(1)=sqrt3`, `R(2)/R(1)>2` | independent matching recursion + exact formula | PASS |
| earlier report `r_min` root bracket `[0.024190252493510478, 0.024190252493511366]`; `6j` values `-1/3,-1/3,-1/2,+1/6` | exact sign-change and Racah sum | PASS |
| earlier report `w_cube(2.2)=0.040165819655... > r_min*1.6604`; `w_cube(14)=2.0548040006... > r_min*84.94`; `beta*/12=0.0500169166...`; `c=0.05` counterexample; `beta_N(h)>=e^20/2` | independent Bessel series and exact arithmetic | PASS |

## 6. C10 audit (terminal landing, spin networks, Q8, weights)

| Item | Independent check | Result |
|---|---|---|
| earlier report rank-2 `g(1/8192)-1/4097 ~ 4.4687e-8`, margin fraction; `x_*`; `g(1/8194)<1/4097` | 90-digit Decimal and rational bound | PASS |
| earlier report/earlier report Q8 coefficients `(0,-1/2,0,1/2,-1/2)`, `l1=3/2`; Borel ratio `191447463/8008804`; Mobius `-1/262144`; wrapping `17/32` | exact Fractions | PASS |
| earlier report `R_7=268192/45045`, `S_7>5/27`, `L*S_7>1/(2e)`, `(5/4)e^{-5/2}<5/48<L*S_2` | exact Fraction + high-precision Decimal | PASS |
| earlier report/194 Q8 unweighted `C=7/4`, normalized `C=7/8`, `phi=3/2`; symmetric region `max(3a/2,5a/4+b/2)`; S3 `C=4/3`, normalized `C^2=8/9`; Z3 `4/3`, Z4 `3/2`; thresholds `64/49,9/8,4/3`; `Omega=1.002833881185041178...`, `1/Omega^2=0.9943562395...`; `eta=919/10000` counterexample and rational certificate | exhaustive sign-vector enumeration 32/8/16 vertices; exact/Decimal | PASS |
| earlier report `x_*=0.0001220479662138270110...`; earlier report value `0.0001220479661001864` not root; `delta_min(1,0)=2.2346286173e-8`; `1/33562624`; `1/16781312`; strip leading `-1/24`, `-1/72` | independent 90-digit root and exact arithmetic | PASS (minor quoted bound slip, see E4) |
| earlier report/196 seed constants (Plancherel `3/4`, Q8, `x_*`, Möbius) | cross-checked against our independent values | PASS |

## 7. Errata register (line-locked)

| ID | Location | Issue | Correct value / consequence |
|---|---|---|---|
| E1 | earlier report Theorem 1, Lemma B, §2.2, `checks.py:76-97` | Anchor count `(n+1)^2 n^2` uses four plaquette corners; the four links have three base sites. Claimed sharp `BP` constant `(1+1/n)^2` and lower bound are false. | `N_hit=n^3(n+2)`; plaquette `E_n/Var=1+2/n` (`2` not `9/4` at `n=2`). Consistent with earlier report; `(1+1/n)^2` should be withdrawn unless the cube definition is changed to vertex cubes. |
| E2 | earlier report REPORT §1.1 (Plancherel line) | Prose says `mean(phi^2)=4/8=1/2`; executable check uses correct identity. | `mean(phi^2)=6/8=3/4=sum|a_rho|^2`; confirmed also by earlier report/192/196. |
| E3 | earlier report REPORT §0 verdict (Cor. 102 gap decimal) | Prints `8/(625e^2)=0.0017322915...`; truncated wrong. | True `0.0017322916254...` (rounds `0.0017322916`); rational certificate `61407/23338112` unaffected. |
| E4 | earlier report §0 item 2 (erratum to earlier report) | earlier report value `0.0001220479661001864` indeed not a root; the quoted strict bound `g(x_123)-1/4097 < -2.273e-13` is slightly too tight. | Actual `g(x)-1/4097 = -2.2725347781e-13`; conclusion and certified root `x_*=0.0001220479662138270110...` unchanged. |
| E5 | earlier report §0 item 3 (erratum to earlier report line 63) | Confirms `h_2(q)=3/4+q^2/(q^2+1)^2`; `q^4` term is algebraically false. | Verified algebraically and at rational samples. |
| E6 | earlier report §0 item 3; earlier report/126 scope | Thresholds are in standard Wilson/Smith coupling `beta_W=beta_N(h)`, not `beta_N/4` (earlier report confirms and sharpens separation); seed "exact sharp conditional rate" applies only to the single-`Gamma`, level-uniform-`C_A` Cor. 102 class (earlier report/126 scope correction). | No constant changes to the corrected claims; separation ratios sharpen by 4x as reported in earlier report. |
| E7 | earlier report §4.2/§5 (already corrected by earlier report) | Product-Haar `N_hit=(n'+1)^2n'^2`, `lambda_min=(1+1/n')^2` used four corners. | Three base sites: `N_hit=n'^3(n'+2)`, `lambda_min=1+2/n'`; independently verified by anchor enumeration and compatible with E1. |

## 8. Coverage limits

- Not independently rerun in full: earlier report huge-denominator rows at `x=1/16,1/64,1/256` (only `x=1,1/2,1/4` enum verified); earlier report full S4-S6 checks; earlier report 2D/3D covariance tables beyond arithmetic `Z_sp`; earlier report full Bessel-profile certificate; earlier report area-30 support geometry; earlier report full support census (only aggregate arithmetic). These are marked `NOT RERUN` rather than failures.
- All reported PASS values are in `the working archive report/raw/independent_audit.log` and `the working archive report/raw/w39_audit.log`; both scripts exit 0 (117 and 140 PASS, 0 FAIL respectively).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
