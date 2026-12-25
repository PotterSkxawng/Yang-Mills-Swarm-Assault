# Independent replication and referee audit of the UV-OS transfer, dyadic continuum, source-lock, and consumer-DAG claims

## Integrator card

- **Exact claims/labels:**
  1. **Independent clean-room replication of the UV-transfer/trajectory algebra (`PROVED`, exact rational arithmetic).** Re-derived from the band and increment definitions: the repaired sharp all-pairs threshold `D'/(h−ρ) ≤ R1(β)` with `D'=3A_L/2+2E`, `ρ=(2E−A_L/2)_+`, `R1(β)=β(2+β)`, `h≥h_1=γ^{-2}+2E`; the refuting band witness `u=(31,51/2,29)` at `A_L=1,E=2,β=1/10,γ=1/5` (`D'/h=11/58≤21/100` and `ρ/h=7/58≤21/121` but `u_0/u_1=62/51>121/100` and repaired ratio `11/51>21/100`); the trajectory-sharp all-prefix witness `u=(28,28,21,24)`, `b=(0,6,−2)`, `ε=(0,1,−1)` with DS1/DS2, band, floor, and exact scaled witness; the `h≥h_1` extension witness `A_L=99,E=25,γ²=1/620,h=670`; the second-comparison witness `(15,11,14)`; the universal witness `(15/2,6)`; the Smith-admissible uniform criterion `D'G≤R1`, `G=γ²/(1+δγ²)`, `δ=min(A_L/2,2E)`, with rational-`γ` witness `(3201/100,2651/100,3001/100)` and `D'γ²=550/2601>21/100` while `D'G=50/241≤21/100`; and the second-comparison erratum separator `εγ²=25/121>21/121=R2` yet `≤21/100=R1`.
  2. **Exact finite-state testbed (`PROVED`, exact enumeration).** At `A_L=1,E=2,β=1/10`: `γ²=1/26` gives exactly **789** admissible histories with **0** comparison failures, **0** floor violations, maximum first-comparison ratio `6400/6413≤1`; `γ²=1/25`, `N=2` gives exactly **289** admissible histories with exactly **2** failures, including `(31,51/2,29)`, **0** floor violations.
  3. **Exact dyadic optimum and seed threshold (`PROVED`, exact rational).** `C_opt(2/137)` has **1449-digit numerator / 1447-digit denominator**, decimal prefix `68.1822091741044007447836020998713449024123...`, and lies strictly below `426149/6250` by `>1/1000`; `q_opt=(2/137)C_opt<426149/428125<1`; `1−q_opt>463/100000`; `x+x²/2>29/6250>23/5000` with improvement factor `116/115`; exact rational signs `q(s_lo)<1<q(s_hi)` for `s_opt∈(14658165750861829/10^18,14658165750861830/10^18)`; exact ordering `2/137<25/1708<s_lo<s_hi<6250/426149`; orbit table enclosures for `i=0..5`; polynomial identities `P'Q−PQ'=36+12u−2u²` and `4(u²−6u+36)`.
  4. **Reflection-positive defect and sector separator (`PROVED`, model-class arithmetic).** Verified the four-doubling telescoping identity `D=Σ_{i=0}^3 2^{3−i}(2logZ_i−logZ_{i+1})`; `(Tr A)²≥Tr A²` for nonnegative spectra with negative-eigenvalue counterexample; rational `log2∈(0.693147,0.693148)`; `d`-sector models for `d=2..7` with `Z=d`, uniform `E_+=E_-=log d`, defect `15log d`; `d=2` ratio `15log2/(2/137)∈(712,713)`; reflection positivity removes only the negative endpoint (`[0,512]` at `S=2,E_±=1`), ratio `35072` to `2/137`.
  5. **Source-lock replication (`PROVED`, read-only text scan).** OCR literal and boundary-variant counts: CRE `0.33=2/0.31=0`, LF2 `0.31=1`, RG1 `0.31=1`, PBG/UV3/VAR none; Smith `sec03.tex` SHA-256 `513bc045…5142`; anchors at lines 2673 (`β_B∈(0,1/7]`), 2674 (`κ_*>6`), 2495 (`lem:band`), 2679 (`prop:uv`), and no `κ_*≥7`; Lean snapshot **1,077 files / 312,511 lines / 17,132,584 bytes**; complete non-strict `0≤…βB` inventory **14 sites / 12 files** (13 literal + `Main10_1.lean:93` `0≤c.βB`); `7≤…κs` **4 sites / 4 files** (3 literal + `Main10_1.lean:93`); strict `0<…βB` **3 sites / 2 files** (`MGw_8.lean:123`, `Main10_1.lean:184,238`, using `βB`/`p.b4c.βB`); **0** upper-bound `βB` comparator sites; zero forbidden tokens/declarations.
  6. **Consumer-DAG referee (`PROVED` graph certificate + `ERRATUM`).** Independent AST closure: 36-node seed graph has **36 nodes / 51 edges** (prose in one bridge report says 50: minor erratum) and seed `OS_BASE` source frontier `{BAL,R47}`; adding `UV_FEAS→T48_5` gives **37 nodes / 52 edges**, acyclic, changing exactly **14** downstream nodes, `OS_BASE` frontier `{BAL,R47,UV_FEAS}`. The merged 48-node graph has **48 nodes / 64 edges / 24 sources**, acyclic, reported frontiers internally consistent, but contains **no `UV_FEAS` node, edge, or source**: adding node `UV_FEAS` and edge `UV_FEAS→T48_5` yields **49 nodes / 65 edges / 25 sources**, acyclic, and changes **exactly 16 node frontiers** by `{UV_FEAS}` (`T48_5,TRAJ,CS,LF,OS_BASE,STRESS,OPE,GAP,GAP_SEED,E4_COORD,E1_SCALAR,WIGHTMAN_SCALAR,CLUSTER_SCALAR,E1_FRAME,WIGHTMAN_ALL,BRIDGE_H2`); independent branches `BP_LOC,GAP_H2,E_DISCHARGE,F14` unchanged. Open/gap cut-sets unchanged because `UV_FEAS` is constructible.
  7. **Isolated rerun (`PROVED` reproducibility, 15 full + 1 partial).** 16 report-bearing suites rerun from fresh empty temp cwds under `python3 -I -S`: **15 fully reproduced** (13 byte-identical, 2 byte-identical after stripping trailing wrapper lines `EXIT:0` / `RC=0`), including the newest campaign suites (60/0, 54/0, 58/0, 79/0, 37/0 all byte-identical). One suite (CRE page-image certification) reruns **86 PASS / 6 FAIL**: all six failures are missing rendered PNG work artifacts from prior work directories, while the source PDF is present (SHA-256 `c629e628…f1df`) and all 86 non-image mathematical checks pass. This is a reproducibility gap, not a mathematical refutation.
  8. **Newest campaign headline spot checks (`PROVED`, exact rational).** Exact block-spin constants `b_0=17/72`, `b_1=3624365/3258288`, `b_2=1362750495/305166356`, differences/ratios and row identities verified; unique-vacuum gapped model exact lower bound at `Δ=1/100,S=800`: `D>0.0214655` and ratio `>1.47` to `2/137`; second family at `a=1/1000`: `D>41.5588`; fixed-`S` `Δ→0` limit `15log16=60log2`.
- **Scope:** independent exact rational algebra, finite enumeration, read-only source/OCR/Lean text verification, graph closure, and reproducibility reruns only. No actual 4D `SU(2)` Wilson existence, UV-OS transfer, continuum construction, mass gap, `E`, `(I1)`, `(I2)`, `H1/H2`, `FB/RB`, or Clay claim is proved; all remain `OPEN`. No model, finite-box, or toy statement is promoted.
- **Constants:** `R1(β)=β(2+β)`, `R2=R1/(1+β)²`; `R1(1/7)=15/49`, `R2(1/7)=15/64`, `R1(1/10)=21/100`, `R2(1/10)=21/121`, `R2(1/1000)=2001/1002001`; `D'=3A_L/2+2E`, `ρ=(2E−A_L/2)_+`, `δ=min(A_L/2,2E)`, `G=γ²/(1+δγ²)`; `C_opt=68.1822091741044007447836020998713449024123…`; `q_opt=0.995360717870137237150125…`; `s_opt=0.014658165750861829…`; gap `29/(6250ℓ_0)`; Lean inventory `14/12` βB and `4/4` κs; DAG counts `36/51→37/52` and `48/64/24→49/65/25`, `16` frontier changes; defect bounds `0.0214655` and `41.5588`.
- **Files:** `replicate.py` (75 PASS / 0 FAIL, pure stdlib, deterministic), `replicate.log`, `rerun_suites.py`, `rerun_suites.log`, `rerun_results.json`.
- **One-line public summary:** Clean-room exact replication of the UV-transfer, dyadic-optimum, reflection-positive, source-lock and consumer-DAG claims confirms the quantitative core, finds the merged consumer graph omits the load-bearing `UV_FEAS` node (49-node repair changes 16 frontiers), and flags one page-image work-artifact reproducibility gap, with actual 4D Wilson targets left open.
- **Opening exploited:** the strongest inherited prior-wave UV-OS/Balaban-Smith results (trajectory-sharp transfer, sharp Smith-admissible band criterion, exact optimal dyadic constant, reflection-positive defect separator, Lean/TeX/OCR locks, 36/48-node consumer graphs) plus the newest campaign reports; each was re-derived from stated definitions without importing seed code and rerun in isolation.
- **Ledger item moved:** UV-OS transfer / step-invariance / source-lock / consumer-bridge items: quantitative core independently replicated and certified; consumer graph corrected from 48 to 49 nodes with exact 16-frontier delta; `UV_FEAS` omission and edge-count/literal-inventory errata recorded; one rendered-page-artifact reproducibility gap exposed; actual-Wilson status unchanged `OPEN`.

## 1. Opening → result → ledger change

The campaign's load-bearing finite claims sit in four layers: (i) band/trajectory algebra for UV transfer, (ii) exact rational dyadic optimization for the continuum seed, (iii) reflection-positive defect separators and source/OCR/Lean locks, and (iv) consumer dependency graphs linking the proof frontier to the E/mass-gap/H2 contracts. A referee replication must not merely rerun seed scripts; it must re-derive the constants and witnesses from the definitions, check the graph/source claims independently, and hunt for quantifier, scope, and reproducibility gaps.

**Result.** All 75 clean-room checks pass. The quantitative claims in layers (i)-(iii) are reproduced exactly. In layer (iv) the merged 48-node consumer graph is proved to omit the accepted `UV_FEAS` parameter-feasibility node; adding it yields a 49-node acyclic graph changing exactly 16 frontiers. Two secondary errata (one bridge report says 50 seed edges where the graph has 51; a clean-room verifier's literal-only 13-site/11-file inventory is not complete versus the true 14/12 and 4/4) and one reproducibility gap (a CRE page-image certification suite cannot reproduce its 6 image-presence checks because rendered PNG work artifacts are absent) are recorded.

**Ledger change.** The quantitative core moves from “claimed/certified internally” to “independently replicated at exact-arithmetic level”; the consumer bridge is corrected to the 49-node `UV_FEAS`-included graph; the erratum register and reproducibility gap are available to consumers; all actual-Wilson inputs remain `OPEN`.

## 2. Clean-room exact replication

### 2.1 UV transfer, trajectory thresholds, and finite-state testbed

From the definitions `g_j²=u_j^{-1}`, `A_L>0`, `E>0`, `D'=3A_L/2+2E`, `ρ=(2E−A_L/2)_+`, `R1=β(2+β)`, `R2=R1/(1+β)²`, and the window band `(A_L/2)t−2E≤u_m−u_n≤(3A_L/2)t+2E`, the replication script independently checks:

- `R2(1/1000)=2001/1002001` (the inherited `2001000/1002001` erratum is confirmed).
- **All-pairs terminal-`h` refutation:** at `A_L=1,E=2,β=1/10,γ=1/5,h=29`, `u=(31,51/2,29)` has `D'=11/2`, `ρ=7/2`, `h−ρ=51/2`, `h=h_1=29`; band, floor `25`, and terminal condition hold; `D'/h=11/58≤21/100`, `ρ/h=7/58≤21/121`; yet `u_0/u_1=62/51>121/100`, while the repaired criterion fails exactly: `D'/(h−ρ)=11/51>21/100`. The power-sum smallness `(1/h+16/3)/h²=467/73167≤1` holds.
- **Trajectory-sharp witness:** at `A_L=2,E=2,β=1/7,γ²=1/20,h=24`, `u=(28,28,21,24)`, `b=(0,6,−2)`, `ε=(0,1,−1)` satisfy DS1 (`|ε_j|≤1`), DS2 (`B=(0,0,6,4)`, deviations `(−2,−2,−2)≤2`), increments, band, floor `20`, and terminal `24`; `D'/h≤R1` and `ρ/h≤R2` hold but `D'/(h−ρ)=1/3>R1` and pair `(1,2)` fails (`u_1/u_2=4/3>64/49`). The scaled integer witness (`A_L=E=10^{11}`, `γ=10^{-6}≤e^{-10}`, `h=1.2×10^{12}`) satisfies all conditions exactly.
- **Boundary witnesses:** `A_L=99,E=25,γ²=1/620,h=670` has `D'γ²=397/1240>15/49` while `D'/(h−ρ)=397/1339≤15/49`; the second-comparison witness `u=(15,11,14)`, `b=(4,−2)`, `ε=(0,−1)` satisfies DS/band/floor/terminal with `ρ/h=3/14>21/121` and `u_1/u_2=11/14<100/121`; the universal `ρ=0` witness with `h=8` is band-admissible and has `D'/h=7/32>21/100`; the universal `(15/2,6)` witness has `ργ²=1/4` strictly between `R2=15/64` and `R1=15/49` and satisfies the second comparison.
- **Smith-admissible criterion and erratum separator:** at `A_L=1,E=2,β=1/10,γ=10/51`, `γ^{-2}=2601/100`, `h_1=3001/100`, `U=2651/100`, `G=100/2651`, `D'G=50/241≤21/100` while `D'γ²=550/2601>21/100`; `u=(3201/100,2651/100,3001/100)` is admissible with all comparisons. At `A_L=1,E=3/4,β=1/10,γ=5/11`, `ε=1`, `εγ²=25/121>21/121=R2` and `≤21/100=R1`; `u=(146/25,121/25)` satisfies the second comparison.
- **Exhaustive finite-state enumeration:** `γ²=1/26` gives 789 admissible histories (N=1,2 step 1/2; N=3 step 1; `h=h_1`) with 0 failures, 0 envelope violations, maximum ratio `6400/6413`; `γ²=1/25`, `N=2` step 1/2 gives 289 admissible histories, exactly 2 failures including `(31,51/2,29)`, 0 envelope violations.

### 2.2 Exact dyadic optimum and sharp seed threshold

Independent implementation of `y(u)=u(6+u)/(6−2u)`, `g(u)=y(u)²/(2−y(u)²)`, `φ(u)=2u+g(u)`, `q(s)=Σ_{k=0}^3 2^{3−k}g(φ^k(s))/s`, `C_opt=q/s`:

- At `s=2/137`, the greedy tuple satisfies `u_k<1/4`, `y_k²<2`, `b_0=1`, and exact recursion equalities; `C_opt` has numerator 1449 digits and denominator 1447 digits; its decimal prefix is `68.1822091741044007447836020998713449024123…`; `C_opt∈(681822/10000,6818221/100000)`, `C_opt<426149/6250` with difference `>1/1000` (actual `0.001630825895…`).
- `q_opt≈0.995360717870137237… < 426149/428125 < 1`; `1−q_opt≈0.00463928212986… > 463/100000`; `x+x²/2=0.00464071845… > 29/6250=0.00464 > 23/5000=0.0046`; the improvement factor is exactly `116/115`; the elementary bound `y−y²/2+y³/3` at `y=9/3416` is `0.0026311958…<29/6250`.
- Exact rational signs `q(s_lo)<1<q(s_hi)` for `s_lo=14658165750861829/10^18`, `s_hi=…830/10^18`, with greedy admissibility at both endpoints; exact ordering `2/137<25/1708<s_lo<s_hi<6250/426149`; exact grid monotonicity of `q(s)` up to `s_hi`; all six reported orbit-table floor/ceil enclosures `q_opt^{2^i}`, `i=0..5`, verified.
- Polynomial identities for `y'` and `y''` confirmed by exact coefficient arithmetic: `P'Q−PQ'=36+12u−2u²` and `N'Q−NQ'=144−24u+4u²=4(u²−6u+36)`.

### 2.3 Reflection-positive defect and model-class separators

- Telescoping identity verified on exact rational log-variable samples; nonnegative spectra satisfy `(Tr A)²≥Tr A²`, while `(1/3,−2/3)` violates it (`1/9<5/9`).
- Rational log2 series enclosure `0.693147<log2<0.693148` with explicit tail bound `<1e-6`.
- `d`-sector models `d=2..7` satisfy the uniform envelope with `Z=d`, `E_+=E_-=log d`, defect `15log d`; `d=1` gives `D=0`; `d=2` ratio lies strictly in `(712,713)` (`712.20854…<ratio<712.20957…`).
- Reflection positivity restricts the defect interval to `[0,512]` at `S=2,E_±=1`, removing only the negative unfiltered endpoint `−512`; ratio to seed `35072`.

### 2.4 Newest campaign headline spot checks

- Exact 1D quartic block-spin values `b_0=17/72`, `b_1=3624365/3258288`, `b_2=1362750495/305166356`: `b_1−b_0=2855047/3258288>7/8`, `b_2−b_1=626258325505/186761809872>3`, `b_1/b_0>4`, `b_2/b_1>4`; row reflection symmetry and `b_j=Σ_x Π_j(x)d(x)²` (`d(x)²=(0,1,4,1)`) hold exactly.
- Unique-vacuum gapped transfer model at `Δ=1/100,S=800`: with exact rational `e^8` bounds and alternating log series, `D=4[16log(1+e^{-8})−log(1+e^{-16})]>0.0214655` and `D/(2/137)>1.47` (`D_lo≈0.0214655569`, ratio `≈1.470391`); as `Δ→0+` at fixed `S`, `D→15log16=60log2`.
- All-volume violating family at `a=1/1000`: using `e^{-a}≥1−a`, `log2≥0.693147`, and `log(1−x)≥−x−x²`, `D=60log(1+e^{-a})>41.5588` (`D_lo≈41.558805`).

## 3. Source-lock replication

| Layer | Independent result | Verdict |
|---|---|---|
| Balaban OCR | CRE `0.33=2`, CRE `0.31=0`, LF2 `0.31=1`, LF2 `0.33=0`, RG1 `0.31=1`; boundary variants (whitespace/comma/O/o/digit spacing) identical; PBG/UV3/VAR zero | `PASS` |
| Smith TeX | `sec03.tex` SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`; line 2673 `\beta_{\rm B}\in(0,\frac17]`, line 2674 `\kappa_*>6`, line 2495 `lem:band`, line 2679 `prop:uv`; no `\kappa_*\ge7` | `PASS` |
| Lean snapshot | 1,077 `.lean` files, 312,511 lines, 17,132,584 bytes; literal `0≤βB` 13 sites/11 files; qualified `0≤c.βB` 1 site `Main10_1.lean:93`; total **14/12**; literal `7≤κs` 3/3 + qualified `7≤c.κs` 1/1 = **4/4**; strict `0<…βB` 3 sites/2 files (`Main10_1:184,238`, `MGw_8:123`); 0 upper-bound `βB` comparator sites; 0 `sorry/admit/native_decide/unsafe/implemented_by/extern` tokens and 0 `axiom/opaque` declarations | `PASS` with literal-inventory erratum |

**Literal-inventory erratum.** A prior clean-room verifier reported the Lean `βB` lock inventory as `13 sites in 11 files` and `3` κs sites while labeling it “full”/“complete”. It is a correct literal-substring subset but not the complete inventory: `Main10_1.lean:93` carries both `0≤c.βB` and `7≤c.κs` in `def B4C.body`, is referenced downstream by `exists_b4c`, `RGPoint.b4c`, `b4c_spec`, and `trajectory_main`, and raises the complete counts to **14/12** and **4/4**. No upper-bound `βB` statement exists.

## 4. Consumer-DAG referee and correction

Independent AST extraction (`ast.literal_eval`, no seed execution) and Kahn topological closure reproduce every reported frontier of the seed 36-node graph and the 48-node merged graph, but expose a load-bearing omission:

| Graph | Nodes | Edges | Sources | Acyclic | `OS_BASE` source frontier | Verdict |
|---|---:|---:|---:|---|---|---|
| 36-node seed | 36 | **51** (prose says 50) | 17 | yes | `{BAL,R47}` | `PASS` with edge-count erratum |
| + `UV_FEAS` | 37 | 52 | 18 | yes | `{BAL,R47,UV_FEAS}` | `PASS`, changes exactly 14 nodes |
| 48-node merged | 48 | 64 | 24 | yes | `{BAL,R47}` (omits `UV_FEAS`) | `ERRATUM` |
| 49-node repaired merge | 49 | 65 | 25 | yes | `{BAL,R47,UV_FEAS}` | `PASS`, changes exactly 16 frontiers |

The 49-node repair adds `("UV_FEAS","PARAM","PROVED-CONSTRUCTIBLE")` and edge `("UV_FEAS","T48_5")`. Exactly 16 frontiers change by `{UV_FEAS}`: `T48_5, TRAJ, CS, LF, OS_BASE, STRESS, OPE, GAP, GAP_SEED, E4_COORD, E1_SCALAR, WIGHTMAN_SCALAR, CLUSTER_SCALAR, E1_FRAME, WIGHTMAN_ALL, BRIDGE_H2`. Corrected examples: `OS_BASE={BAL,R47,UV_FEAS}`, `GAP_SEED={BAL,E_SEED,R47,UV_FEAS}`, `BRIDGE_H2={BAL,FB,H1,H2,R47,RB,UV_FEAS}`. Independent branches `BP_LOC={H1,H2}`, `GAP_H2={H1,H2}`, `E_DISCHARGE={E_SEED}`, `F14={Epm}` correctly do not gain `UV_FEAS`. Open/gap cut-sets are unchanged because `UV_FEAS` is constructible, but the full source frontier must include it; otherwise admissibility of the parameter choice (e.g. the `β_B=1/100` failure `45/686>201/10000`) is invisible to the graph certificate.

## 5. Isolated rerun results

Each suite was run from a fresh empty temporary directory with `python3 -I -S`, minimal environment, stdout captured and compared to the archived log; no seed script writes files during these suites (verified read-only). The table groups suites by role rather than internal slot labels.

| Suite (role) | Rerun PASS/FAIL | Archived | Comparison | Outcome |
|---|---|---:|---|---|
| Trajectory-sharp UV transfer | 93/0 | 93/0 | byte-identical modulo trailing wrapper `EXIT:0` | `PASS` |
| Sharp UV-transfer phase diagram | 157/0 | 157/0 | byte-identical | `PASS` |
| Dyadic optimum / `s_opt` | 53/0 | 53/0 | byte-identical | `PASS` |
| Step-invariance finite-box certificate | 44/0 | 44/0 | byte-identical modulo trailing wrapper `RC=0` | `PASS` |
| Sharp band criterion / page certification | 86/6 | 92/0 | 6 image-presence checks fail (work PNGs absent) | `PARTIAL` (reproducibility gap) |
| Adversarial trajectory audit | 33/0 | 33/0 | byte-identical | `PASS` |
| Source/OCR/TeX/Lean/DAG audit | 117/0 | 117/0 | byte-identical | `PASS` |
| Consumer bridge / Wall contracts | 120/0 | 120/0 | byte-identical | `PASS` |
| E/mass-gap/H2 consumer contract | 127/0 | 127/0 | byte-identical | `PASS` |
| Clean-room verifier + source locks | 85/0 | 85/0 | byte-identical | `PASS` |
| Reflection-positive defect separator | 117/0 | 117/0 | byte-identical | `PASS` |
| 1D quartic block-spin exact certificate | 60/0 | 60/0 | byte-identical | `PASS` |
| Boundary/counterexample source-DAG audit | 54/0 | 54/0 | byte-identical | `PASS` |
| Updated consumer contract / errata register | 58/0 | 58/0 | byte-identical | `PASS` |
| Delta opening map checks | 79/0 | 79/0 | byte-identical | `PASS` |
| Unique-vacuum/gapped transfer separators | 37/0 | 37/0 | byte-identical | `PASS` |

**Partial rerun detail.** The sharp band-criterion suite's six failed checks are exactly the six rendered-page-presence checks (`cre_p-04.png`, `cre_p-13.png`, `cre_p-14.png`, `cre_p-20.png`, `cre_p-21.png` under a prior work directory and one crop under another); the PDF source `cre_wayback.pdf` is present with SHA-256 `c629e6280329cca4e038fece68e6c225b82f3f31e61c47596997db82b72ef1df`, and all 86 non-image checks pass. Archiving the rendered PNGs or replacing these checks by hash-verification of the PDF plus deterministic re-render would close the gap. The two wrapper-line differences (`EXIT:0`, `RC=0`) are appended after the archived logs were written and contain no mathematical output.

## 6. Verdict table

| Claim | Independent verdict | Scope |
|---|---|---|
| UV-transfer band/trajectory theorems, witnesses, erratum | `PROVED` (exact algebra, replicated) | band/trajectory class only |
| Finite-state 789/289 enumeration | `PROVED` (exact enumeration, replicated) | finite band model |
| Dyadic optimum `C_opt`, `q_opt`, `s_opt` bracket, gap `29/6250` | `PROVED` (exact rational, replicated) | scalar envelope; conditional on seed `E` |
| Reflection-positive `[0,512]` and `d`-sector separators | `PROVED` (model-class arithmetic, replicated) | model class only; not Wilson |
| OCR / TeX / Lean locks | `PROVED` text-level; **14/12** and **4/4** complete inventory | source text only; page images/Lean build remain separate |
| 36→37-node `UV_FEAS` bridge | `PROVED` graph certificate; prose edge count `50→51` erratum | graph |
| 48-node merged graph | `COUNTEREXAMPLE`/`ERRATUM`: omits `UV_FEAS`; 49-node repair changes 16 frontiers | graph/consumer frontier |
| Isolated rerun | 15/16 full; 1 partial (6 absent rendered-PNG checks) | reproducibility; non-mathematical gap |
| Actual 4D `SU(2)` Wilson existence, UV-OS, continuum, mass gap, `E`, `(I1)`, `(I2)`, `H1/H2`, `FB/RB`, Clay | `OPEN` | actual Wilson |

## 7. Reproduction

From the referee package directory:

```
python3 -I -S replicate.py > replicate.log
python3 -I -S rerun_suites.py > rerun_suites.log
```

`replicate.py` is read-only, imports only Python standard-library modules, uses exact `Fraction`/integer arithmetic, parses graph literals with `ast.literal_eval`, and reads local OCR/TeX/Lean/text artifacts read-only. `rerun_suites.py` runs the 16 read-only seed checkers in fresh temporary directories with `python3 -I -S` and records hashes/counts in `rerun_results.json`. All actual-Wilson targets remain `OPEN`; no external code or unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
