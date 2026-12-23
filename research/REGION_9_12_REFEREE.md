# Referee region verdict: Openings 9-12 (closure obstructions, exact series, R12 ceilings, constructive RG)

**Role:** report Region 9-12 referee (triage/label/constant/replication audit of report platoon reports). **Snapshot:** 2026-12-23 ~12:20 IST.
**Method:** independent exact checks (`ref_checks.py`, pure Python 3 stdlib, exact `Fraction`s, 57 PASS / 0 FAIL) plus rerun copies of platoon check suites (report 49 PASS; report 63 PASS; report 31+16 PASS; report 38 PASS; report 67 PASS) and line-by-line label/errata audit.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM`/`REPAIR` ancillary.

---

## 0. Region verdict

**No Opening 9-12 report proves or refutes actual 4D SU(2) Wilson coarse-action membership, `(H2)`, the seed `E`, or the mass gap. All actual-Wilson targets remain `OPEN`.** The region's exact finite-series, spin-network, and combinatorial layer is strong, mutually corroborated after correction, and consistent with the external survey (no external 4D weak-coupling input; Clay problem open; an external public claim October package/Shoal/Alpöge-Sussman existence only).

| Opening | Verdict | Strongest verified content |
|---|---|---|
| **9** - R3 all-N closure and block-factor trade-off | Exact obstruction layer `PROVED` (formal germs at β=0); actual Wilson `OPEN`. | All-`N` finite-coupling single-plaquette exponential closure impossible; first-mismatch `−a_{N+1}` is nonzero for **every** N via `_0F_3(;2,2,2;z)∈LP+` (Hurwitz 1890; Sokal JMAA 515 (2022) 126432 Thm 1, cited). `m_4/t^16=1/41472000`; planar `J_j(b)=d_j^{1−b²}` all `j,b`; `6r_1^{10}=3β^{10}/524288`; all-`b` leading ratio `(2/3)^{b²−1}`; `b=2` optimal (b≥3 minimality `PROVED-CONDITIONAL`). |
| **10** - exact series and spin-network enumeration | Full β¹⁶ `PROVED` (computer-assisted exact); β¹⁸+ `OPEN`. | `β¹⁶ = −3427667/11415217766400` = all-half `−4103867/11415217766400` + `161/2717908992` from Case A `80×1/648=10/81`, Case B `24×1/2048=3/256`; independent quaternion-moment, character-ring, and DSU evaluators; independent area-16 enumerations (20,413 supports, 433 orbits, set-equal to prior list). |
| **11** - R12 non-KP polymer frontier | Local cube graph/Sturm/threshold layer `PROVED`; extended hybrid windows `PROOF SKETCH WITH GAPS`; crossover `OPEN`. | 78-neighbour cube graph, 1062 edges, independence polynomial, 8 simple negative roots, r_min≈0.0241902524935; KP 1.4026, Shearer 1.4043, Dobrushin 1.7179, local-zero 1.9616, tree-only 2.1449, clique-tree 1.9920, FP-neighbourhood 1.4541 - all `<2.2` method ceilings. n=11: 17 prime classes + 9 box classes = 26 translation classes (profile 16×deg2+4×deg3, min F=12), omitted from prior `(FC≤16)` list, contribution tiny (≤3.1e−8 at β=0.539). **0.539 and extensions 0.5398/0.5402 remain `PROOF SKETCH WITH GAPS`** (refuted multi-sheet tail count + incomplete F=14,16 classification). |
| **12** - constructive RG and strong-coupling closure | Specifications/conditional algebra/constants `PROVED-CONDITIONAL`; exact obstructions `PROVED`; actual Wilson `OPEN`. | Repaired `(UCA*)`/`(CF)_SN` common specifications; `17C→32C` (or `e^{−can0}≤1/16`) wrapping repair; literal `(UCA)` counterexample `D=2.547285>2/137`; `E⇏(UCA*)` in abstract positive-partition class (`log Z_n≤n⁴/(4e)` vs tower `Z=(1+N)^{n⁴}` with D=0); recoupling signs/basis qualification; product-`N_e` refuted (cube 1/16); `6r_1^{10}=3β^{10}/524288`, β⁸ mismatch `8/27`, `19/884736`; threshold separation `X_T≤1/8192 ⇏ ψ_T≤1/4097`; 437→463 erratum; 2D torus conflict resolved. |

---

## 1. Exact results independently checked here

- **Bessel/β-series:** `r1=β/4−β³/96+β⁵/1536`, `t=2r1=β/2−β³/48+β⁵/768`, `t2=3I3/I1`, `t3=4I4/I1`. All-half amplitude sums `1/8,1/8,21/32,77/512,89/64,15007/4096` give `E[χ1]=β⁴/128−β⁶/768+β⁸/1536+509β¹⁰/1105920−165277β¹²/849346560+1515833β¹⁴/11890851840−4103867β¹⁶/11415217766400`. Mixed cost-16 terms `(10/81)t⁴t₂⁶+(3/256)t¹³t₃` vanish below β¹⁶ and add `+676200/11415217766400=161/2717908992`, giving full `β¹⁶=−3427667/11415217766400` (`PROVED` exact; matches independent evaluators and enumerations).
- **Closure cumulants:** `c_n=1/((n!)⁴(n+1)³)`; `μ_n=[z^n]log _0F_3(;2,2,2;z)` gives `μ1=1/8, μ2=−19/3456, μ3=31/82944, μ4=−43339/1492992000, μ5=215857/89579520000, μ6=−1106586611/5309413982208000`; alternating nonzero signs exact n=2..30. N=1 pred/exact `27/8`; N=2 `−30`; N=3 pred `347/11943936` vs exact `1/41472000` (ratio `43375/36`). By `C∈LP+` (Hurwitz/Sokal) `a_n=(−1)^{n+1}n^{-1}Σ r_j^{-n}≠0` for all n, so first-mismatch failure holds for every finite N (`PROVED` with cited classical input).
- **Pair/bent term:** `6r_1^{10}=3β¹⁰/524288`; `E_f=β⁸/32768−7β¹⁰/1572864`; `P_bent=β⁸/32768−β¹⁰/98304`; residual `3/524288`. `r1~β/4`, so **report's factor-1024 flag is wrong; report's coefficient is correct.** Bent connected term is distinct from the retracted adjacent `χ1χ1` covariance (`t⁸/288`, zero through t¹²).
- **All-b:** `(2/3)^{b²−1}` = 8/27, 256/6561, 32768/14348907 for b=2,3,4; `f(b)=(b²−1)/ln b` strictly increasing, derivative numerator `2b²ln b−b²+1>0`. b=2 exact; b≥3 minimal-support exclusion for nonplanar spin-1 terms is a sketch (`PROVED-CONDITIONAL` on planar minimality).
- **Threshold separation:** at x=1/8192, `2x−3x²−1/4097=4093/274945015808>0`; `2/8192−1/4097=1/16781312`; rank-2 positive spectrum `(1,e^{1/8192}−1)` has `X_T=1/8192`, `ψ_T=2.4412572202e−4>1/4097=2.4408103490e−4`; rational lower bound `2x−x²/(1−x/2)²>1/4097`; `ψ≤1/4097` forces `X<x*=1.2204796621e−4<1/8192`; `X≤1/8192⇒ψ≤1/4096` only; `X≤1/8194⇒ψ≤1/4097`. `2x−3x²` is not a universal upper bound on ψ.
- **Arithmetic:** `437` (wrong) vs `463=1·4+3·9+1·9+3·16+15·25`; `310547/33032192<2/137`; `1/4097<2/137`; `32^15·128^2<63^15`; `32^14·128^2>63^14`; `(11/3)²·51/121=17/3`; 23 Wick pairings; `575≤1024`.

---

## 2. Corrections and errata for public integration

1. **report factor-1024 flag withdrawn.** `6r1^{10}=6(β/4)^{10}=3β¹⁰/524288` is correct; the flag used `r1~β/2`.
2. **report product-rule count:** `437` → **463** (prior report already flagged; confirmed independently).
3. **Mismatch-distribution correction:** 52 mismatching orbit reps = area 12:1, area 14:11, area 16:40; weighted supports = 8, 288, 1,680 (total 1,976). report's "8/288/8" and a report report's "8/36/8" orbit distribution are wrong; use (1,11,40)/(8,288,1680).
4. **2D SU(2) Wilson torus conflict resolved:** exact `Z_n=Σ_m(a_m/(m+1))^{n²}=a0^{n²}Σ b_m^{n²}`, `D_n=4log S_n−log S_{2n}≥0`, exact RG covariance; true thresholds `β(D2=2/137)=1.02559959`, `β(D3=2/137)=2.7251055970` (`NUMERICAL`). report's `e^{−βn²}Σa_m^{n²}` formula and thresholds 1.12750/0.49681 are wrong and must be withdrawn.
5. **Wrapping constant:** with `|log Z_n−n⁴f|≤C n⁴e^{−can}`, `|D|≤32C n0⁴e^{−can0}`; `17=16+1` requires `e^{−can0}≤1/16`. Add that clause to `n0^crit` or replace 17 by 32 in `(UCA*)` specs (existential implication unchanged).
6. **Opening 11 extended hybrid windows:** 0.5398 (report) and 0.5402 (report) certificates rely on the `R_tail` derived from the refuted `3·5^{F−1}` degree-only multi-sheet count (counterexamples: doubled cube 49,152 > 9,375 ratio 5.24; tripled cube 15,045,919,506,432 > 2,288,818,359,375 ratio 6.57) and incomplete `(FC≤16)` (non-mod-2 F=14,16 unclassified). **Downgrade these extensions from `PROVED-CONDITIONAL` to `PROOF SKETCH WITH GAPS`**; 0.539 itself is likewise `PROOF SKETCH WITH GAPS`. Local profile ceilings (non-parity ≈0.5403-0.5404; parity-improved numerical ≈0.5540, inheriting the multi-sheet gap) are method-family `CEILING`s only.
7. **All-N closure labels:** the every-N first-mismatch nonvanishing is `PROVED` via Hurwitz 1890 / Sokal 2022 LP+ (cite); stale `OPEN`/conditional labels in opening-9 reports should be upgraded.
8. **Full β¹⁶:** `PROVED` (computer-assisted exact) from four independent evaluators and two independent support enumerations; stale `OPEN/conditional` labels should be upgraded. `β¹⁸+` remains `OPEN`.
9. **Scope wording for O4 links:** they do not feed Smith's existence half, but are not wholly disjoint from `E`: conditional `O4a+O4b+O4c+uniform c2≤B_L+v4 (P) ⇒ upper pinning ⇒ E` (`PROVED-CONDITIONAL`). "Do not feed E" wording should be narrowed accordingly.
10. **E⇏(UCA*) strictness:** now `PROVED` in the abstract positive-partition class via the KP pressure ceiling `log Z_n≤n⁴/(4e)` and the positive tower `Z_{N,n}=(1+N)^{n⁴}` (`D=0`); supersedes earlier `OPEN`/conjecture entries.
11. **Minor count fix:** report `terminal_b10.py` currently gives 16 PASS / 0 FAIL (report says 15). report cites check artifacts not present in its slot; report remains partial ("to be logged", Borel/area pending) though its headline values are independently superseded.
12. **n=11 support counts:** 17 prime/rooted classes (16 deg-2 + 4 deg-3, min F=12) plus 9 non-prime box-containing classes = 26 translation classes; keep the distinction in public text.

---

## 3. Open items (explicit)

- Actual 4D SU(2) Wilson: all Opening 9-12 targets `OPEN` - coarse-action membership, `(H2)`, `(UCA*)`, `(CF)_SN`, `(CB0)/(CB1)`, `(O4c)` print-only, `c2≤B_L`, v4 `(P)`, Smith `E`, mass gap, Clay.
- Analytic/technical `OPEN`: full β¹⁸+; wrapped 4⁴ area-16 enumeration; non-mod-2 F=14,16 classification; all-order multi-sheet tail repair; legitimate push beyond 0.539; global lattice-embeddable `I(A)≥0`; bare single-plaquette reference smallness at crossover; exact non-Wilson coarse-action KP class; one-box bounds; 2D thresholds are numerical; Borel full resummation cancellation.
- Credit: external sources per the report global external survey (Shoal issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman cite only, no licence; KITP statements; rStation unrefereed comparators; etc.). Classical input: A. D. Sokal, *J. Math. Anal. Appl.* **515** (2022) 126432, Theorem 1 (attributing Hurwitz 1890), cited only, no file copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
