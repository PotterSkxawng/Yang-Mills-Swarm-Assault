# report - S Scout, Opening 36: Borel `t=2` / worldsheet cancellation

**Slot:** report (Scout, Opening 36) · **Wave:** report · **Date:** 2026-12-23
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`FACT` for external metadata. Toy/constrained results are never presented as actual 4D SU(2) Wilson theorems.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`; no top-tier/a breakthrough in this scout.** Neither unconditional cancellation nor unconditional persistence of a `t=2` Borel branch in the exact finite-torus 4D SU(2) `H2` forms is proved. Exact finite-support algebra, solvable constrained toys, and real/complex saddle exclusions are `PROVED`/`NUMERICAL`; the legal-torus `A_C=2` membership, non-termwise all-spin/area tail, atypical values at infinity, zero-mode/log separation, and target-adjacent all-`f` bounds remain `OPEN`.
2. **report verified external state (integrated, `QUOTE`/`FACT`).** The global external survey (2026-12-23 04:20Z snapshot, 97/97 checks) finds **no external 4D YM proof and no external estimate closing `E`, `(H1)`, `(H2)`, or `P`**; Clay remains "Unsolved". For Opening 36 specifically it supplies **no external Borel/`t=2`/worldsheet-cancellation theorem or estimate**; external conditional reductions (Smith Zenodo 24094979; One Cube/Hexagon `2610.00341v7`; six-author Preprints `202611.1282.v4`; da Silva Jr Zenodo 25508176; arhancanli WIP, no licence; SYLforge/Rémondière/Maloney/George; Agience/Sessford) all leave their inputs `OPEN`, and the strongest new rigorous gauge result (Goldstein-Guevara 3D abelian Higgs/scalar QED3, Apache-2.0 + `balaban-lean`) is 3D and not a Borel-input substitute. External material is context/statement-fidelity and credit only.
3. **Exact algebra independently reproduced (`PROVED` finite arithmetic; `scout_checks.py`, 40 PASS / 0 FAIL).** `C(S_ν)=(-1)^{ν+1}/π`, `D(S_ν)=-(ν²−1/4)C(S_ν)`, `C(R_j)=((−1)^{2j}−1)/π`, `E_u(R_j)=+3/π` (half-integer) or `−8j(j+1)/π` (integer); corrected area coefficients `c_R=(2,32,672,616,22784)`, cumulative `−666704/π` bulk (`−663132/π` on `4^4`), `−688976/π` / `−685404/π` with mixed cost-16; corrected `G_{\le10}=2R^4+32R^8+672R^{10}` has `C=−13968/π` (`G(1)=706`, `G'(1)=6984`, jump `27936`, `z¹=−10476`), **not** stale `−5008/π`; two-plaquette covariance/variance coefficients and the `C_m`/`U(1)`-cube constrained spectra reproduce exactly.
4. **Top three concrete attacks for the report platoon** (§5): (A) decide legal-torus `a=2` membership and complex-saddle connectivity (constant-link complex classification + small-torus certified Newton + real small-action gap lemma); (B) repair and propagate the sectorial/consumer quantifiers (`(C2)` no-accumulation/neighborhood analyticity, `(B0)` zero-mode/log separation, rate `c∈(c_*,c_r]`, provider→consumer mismatches M1-M5); (C) extend exact constrained spin-sum cancellation and attack the all-spin/area tail sign (new observation: local `SU(2)` cube `C_6` and `U(1)` cube both have nearest positive singularity `t=3 > c_*=3π²/11`, unlike the single-plaquette `t=2`).
5. **Public candidate:** a concise scout report is submitted to the private inbox via `the release process/submit_public.py --wave report --slot report` (integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push); see §7 for status. No `the public repository` edit was made.

---

## 1. External state (verified report integration; `QUOTE`/`FACT`)

Source: `the working archive` and `external_research/HANDOFF.md` (report snapshot 2026-12-23 04:20Z; raw manifest `the working archive`; public submission `research/GLOBAL_EXTERNAL_SURVEY.md`). We did not re-fetch external sources; these are quoted from the verified survey.

| Item (exact locator from report) | Status relevant to Opening 36 | Label |
|---|---|---|
| Clay Yang-Mills page (fetched 2026-12-23T03:06Z) | "Unsolved"; no proof known | `FACT` |
| KITP Working Group 3rd (2026-11-09) and 4th (2026-11-25) statements | Lean existence validated "according to standard problem statements"; 4th says initially "a bit too weak", release "not an endorsement"; no gap | `QUOTE` |
| an external public claim Oct package, `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) | 9,477 Lean files; Wightman QFT from Wilson lattice; README: no unique infinite-volume limit, no mass gap | `FACT`/`QUOTE` |
| Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2 rerun) and #11 (V-5 Alpöge-Sussman build) | Verification/statement-fidelity baseline; explicitly not a proof, never "half solved"; frozen statement satisfied by a free field | `QUOTE` |
| Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence) | Existence only, SU(2), subsequential, one observable, no gap; cite only, do not copy | `FACT` |
| Conditional reductions: Smith Zenodo 24094979; One Cube/Hexagon `2610.00341v7`; six-author Preprints `202611.1282.v4`; da Silva Jr Zenodo 25508176; arhancanli (WIP, no licence); SYLforge; Rémondière; Maloney; George; Agience/Sessford | All leave their seeds/inputs `OPEN`; no input to `E`, `(H1)`, `(H2)`, `P`; no Borel/`t=2` estimate | `CLAIMED`/`FACT` metadata |
| Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, ~194,300 lines, no sorry) + Hexagon `2611.00321v2`, `2611.00369v2`; `balaban-lean` (Apache-2.0) | Rigorous + Lean 3D abelian Higgs/scalar QED3 gap (not 4D pure YM); reusable block-average/OS/4-point Lean templates only | `CLAIMED` |
| rStation 20 AI preprints; Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2`; Yi Yu Zenodo 25530047; full-claim flood (Wirkung, umpolungfish, Eriksson, etc.) | Fixed-spacing/strong-coupling/3D or unverified full-claim; no 4D weak-coupling `H2`/Borel input; cite only where no licence | `CLAIMED`/no bearing |
| Tensor geometry, TRG (Meurice `2612.06189`), stochastic localization, 2D LSI (Piazza-Shen `2610.35286`), Misumi `2612.00849`, Shen `2611.39042`, Nissim `2510.22788` | Method context only; no Borel `t=2` input | `CLAIMED` |

**External gap specific to Opening 36:** report's search found no external theorem on the 4D SU(2) Wilson weak-coupling Borel transform's `t=2` branch, no external complex-saddle classification, and no external legal-torus `a=2` membership result. The internal line is self-contained: pure-character Borel algebra (report onward), corrected graph enumeration (report), constrained toys (report/273/279/352), and quantifier audit (report). External conditional mass-gap reductions do not consume this Borel line, so no external result changes its `OPEN` status. Credit lines for any reused external text are in report §7 and `HANDOFF.md`.

---

## 2. Internal state map (Opening 36 ≡ former O28 / report Opening 31)

| Layer | Object | Established | Label / caveat |
|---|---|---|---|
| L0 | Single-spin Borel transform `B S_ν(t)={}_2F_1(ν+1/2,1/2-ν;1;t/2)` | `C(S_ν)=(-1)^{ν+1}/π`, `D(S_ν)=-(ν²−1/4)C(S_ν)`; `t=2` zero-balanced log branch | `PROVED` (hypergeometric; checks B1-B3) |
| L0 | Ratios `R_j=S_{2j+1}/S_1`, monomials/rational `Φ({R_j})` | `C(R_j)=((−1)^{2j}−1)/π` (`−2/π` half-integer, `0` integer); `E_u(R_j)=3/π` half-int, `−8j(j+1)/π` int; chain rule `C_Φ=−(2/π)∑_{2j odd}∂_{R_j}Φ(1)` | `PROVED` formal algebra (checks B4); integer spins cancel only leading log, branch persists at `(t−2)\log` |
| L0 | Finite-support 4D graph series | corrected `c_R=(2,32,672,616,22784)` bulk through area 14; `C_num` all negative; cumulative `−666704/π` bulk, `−663132/π` `4^4`; mixed cost-16 `−11520/π−10752/π` → `−688976/π` / `−685404/π` | `PROVED` arithmetic on `QUOTE` report enumeration (checks C1-C8); old `224`, `−5008/π`, jump `10016`, `z¹=−3756` **superseded** |
| L0 | Multi-plaquette connected/variance models | disconnected subtraction cancels identically; explicit corrected-`G` model `δ=1`: `C_Cov=666704/(1506625π)`, `C_Var=6000336/(1506625π)`; `2R^4/(1+R^4)^2`, `Q^2/(1+Q^2)`: leading `C=0`, higher `(t−2)\log` persists | `PROVED` algebra + `NUMERICAL` finite-support models (checks F1-F8) |
| L1 | Finite-torus weak-coupling `H2` forms | exact `t=2` behavior conditional on `(C1)` no `ρ_h` singularity at `a=2` and `(C2)` no nonlinear generation/accumulation at 2; real `{0,π}`, abelian flux, constant-link real channels miss 2 | `PROVED-CONDITIONAL`; `(C2)` needs Q2 repair; `(B0)` missing |
| L2 | Legal-torus (`L≥8`, `L^4`) critical values of `A_C` | finite critical values are a finite algebraic set; real `{0,π}` min star 12, wrapping `2L²=128`; abelian flux `≈19.7`; complete real constant-link `L=1` spectrum `{0,2,4,9/2,6,8,10,21/2,32/3}` → `A≥2L^4≥32` on `L≥2`; complex constant-link witnesses `A_C=−2L^4` (`−8192` at `L=8`) and non-flat `A_C=0` (`NUMERICAL`) | finite value set `PROVED`; complex witnesses `NUMERICAL`; **`2∈V_crit` on legal torus `OPEN`**; atypical values at infinity `OPEN` (affine toy `2+x+x²y` has atypical value 2) |
| L2 | Exact solvable constrained toys | one-vertex `C_m` (`U_1⋯U_m=I`): all complex critical values real; `2∉V_m` for all `m≥2`; nearest `4` for `m=2,3,4`, `3` for `m=6`; `m=2` identity `Z_2=I_1(2β)/β`; `U(1)` cube `Σθ_i=0`: `V_cube={0,3,6−2√2,4,8,6+2√2,9,12}`, nearest `3`; two-holonomy `U(1)`: `t0=4|cos(α/2)|` (`α=2π/3 → t0=2`; `α=π` entire; `α>2π/3 → t0<2`) | `PROVED`/`NUMERICAL` toy; not 4D Wilson (checks D1-D4, E1-E2) |
| L3 | Consumer `(H2)_diag` / Borel remainder | conditional sectorial theorem gives at most weak-coupling tail `k≥k0`, single tuned line `β_k=sk`, one Wilson block map, for `c∈(c_*,c_r]`; `(H2)_diag` needs all `k≥12`, all `0≤β_k≤k+2`, all intermediate non-Wilson laws, huge `L` range | `PROVED-CONDITIONAL` with quantifier mismatches M1-M5 (`QUOTE` report); actual Wilson `OPEN` |

**Stale-constant alert (`PROVED` arithmetic, `QUOTE` errata):** `research/BOREL_CANCELLATION.md` line 10 and its public copy still print `G_{\le10}=2R^4+32R^8+224R^{10}`, `C=−5008/π`, jump `10016`; `ERRATA.md` and earlier working reports/earlier working reports supersede these by `672R^{10}`, `C=−13968/π`, jump `27936` (factor `13968/5008=2.789137`; `672/224=3`). Public `BOREL_WORLDSHEET.md` already carries corrected values, but any public citation of `−5008/π` without an erratum is wrong by `2.79×`.

---

## 3. Exact checks (new, reproducible, pure stdlib)

`scout_checks.py` → `checks_output.txt`: **SUMMARY: 40 checks, 0 failures**, exit 0, deterministic, no network, no third-party imports.

- **A (constants/budget):** `c_*=3π²/11=2.691710291206`, `2<c_*<3<4<12<2π²`; dyadic excess `E_k(t0)=8·2^{(1−t0/c_*)k}` at `t0=2` reproduces `19.493, 47.498, 282.002, 9940.615` (`k=5,10,20,40`); `t0=4` first passes at `k=7` (`E6=1.0598, E7=0.7566`); `t0=3` passes at `k=27` (`E26=1.0137, E27=0.9350`).
- **B (hypergeometric):** `B S_ν(t)` coefficients equal `((ν+½)_k(½−ν)_k)/((k!)²2^k)` exactly for `ν=1..6`, `k≤14`; `C_ν,D_ν` exact; ratio/product rule gives `E_u=+3/π` (half-integer) and `−8j(j+1)/π` (integer) for `j=1/2..3`.
- **C (corrected arithmetic):** all bulk `c_R=2^A·amp` and cumulatives; `4^4` cum `−663132`; mixed `−22272`; totals `−688976` / `−685404`; corrected vs old `G_{\le10}`, `z¹`; mixed Cases A/B (`−11520/π`, `−10752/π`).
- **D (`C_m` constrained toys):** nearest positive `V_m` table for `m=2..10` matches report; `V_6={0,3,4,6±2√2,8,9,12}`; Niven exact check finds no `2∈V_m` for `2≤m≤200`.
- **E (`U(1)` cube / two-holonomy):** `V_cube` exactly `{0,3,4,6±2√2,8,9,12}`; `t0=4|cos(α/2)|` equals `2` at `α=2π/3`, `0` at `α=π`, `>2` just below `2π/3`, `<2` just above.
- **F (two-plaquette jets):** `G(1)=24106`, `G'(1)=333352`, `g'(1)=166676/12053`; `δ=1`: `C_Cov=666704/(1506625π)=0.14085687`, `Var(1)=14/25`, `C_Var=6000336/(1506625π)=1.26771179`; `R^4` truncation `C_Cov=16/(125π)`.
- **G (quantifiers):** Q2 semigroup `m−n√2` closest to `2` for `n≤500` at `n=408`, error `8.666×10^{-4}`; bounded-`β` stress (`β_k=2`, `c_r=2.7`) `e^{-2c_r}2^k` grows `1024×` per 10 rungs; M4 `L` range at `k=12` is `5.247×10^8`; M5 rate `c=5>c_r=2.7` fails by `e^{2.3·10}=9.745×10^9`; `m=6` toy `t0=3>c_*`, `m=7` `t0=2.635571<c_*`.
- **H (stale flags/external):** ratios `27936/10016`, `672/224=3`, `c_*>2`; report external status line marked quoted, not re-fetched.

**Limits:** these checks certify finite/exact arithmetic and quoted identities only; they do not re-enumerate 4D graph supports (quoted report) and prove nothing new about actual Wilson `H2` forms.

---

## 4. What is proved vs claimed vs open (sharp)

- **`PROVED` (exact/finite/toy):** finite-support Borel algebra and corrected coefficients; finite unnormalised linear spin sums cannot cancel the `t=2` monodromy; finite normalised sums can cancel finitely many leading log orders but branch persists; `C_m` and `U(1)` cube exact critical-value sets (no value 2; `C_6`/cube nearest 3); complete real constant-link `L=1` spectrum and `A≥2L^4≥32` on `L≥2`; real `{0,π}` parity/star-12; abelian flux/2D U(1) lift exclusion; two-holonomy `t0`; finite critical values algebraic; quantifier corrections Q1/Q2/Q3 and mismatches M1-M5 (logical/arithmetic).
- **`NUMERICAL`:** complex constant-link witnesses `A_C=−2L^4` and non-flat `A_C=0`; real 2D SU(2) Newton scan; graph enumeration interface checks (`QUOTE`); toy series convergence tables.
- **`COUNTEREXAMPLE` (toy/abstract):** complex critical value `2` not sufficient for physical `t=2` branch if on disconnected inverse sheet (report degree-6 polynomial); finite-sum `(C2)` exclusion misses accumulation (semigroup `1,−√2`); general affine finiteness does not exclude atypical value 2 (`2+x+x²y`); `C_m` `t=2m` not generic (`t0=4|cos(α/2)|`); positivity/OPE cannot exclude complex critical values.
- **`OPEN` (actual Wilson):** (i) legal-torus `2∈V_crit` (real non-`{0,π}` or complex/nonconstant) or atypical value at `2`; (ii) real/complex thimble connectivity and nonzero Stokes projection at `a=2`; (iii) all-spin/area tail sign and non-termwise summation; (iv) zero-mode/log-Borel separation `(B0)`; (v) neighborhood analyticity `(C2')`; (vi) uniform all-`f`/all-`L` Borel/Stokes hypotheses or another route to `(H2)_diag`; (vii) entire mass-gap chain (`E/H1/H2/P` all `OPEN`).

---

## 5. Top three concrete attacks (actionable notes for report exploit/red-team slots)

### Attack A (highest value): legal-torus `a=2` membership + complex-saddle connectivity
**Target:** decide whether the exact finite-torus weak-coupling `H2` Borel transforms can have a physical singularity at `t=2`; the sharp remaining mechanism is a legal-torus (`L≥8`, `L^4`) critical point/complex saddle or atypical value at action `2` with nonzero Stokes coupling.
1. **Constant-link complex classification (exact algebra):** report gives numerical complex witnesses `A_C=−2`, `A_C=0` (non-flat) and complete real spectrum `{0,2,4,9/2,6,8,10,21/2,32/3}`. Next: solve the constant-link critical equations over `C` symbolically (variables `α_i∈C`, axes projective) to obtain the **complete finite algebraic set** `V_crit^{const}` (independent of `L`, scaled by `L^4`), and test `2/L^4` membership. Because `SL_2(C)` is noncompact, also test whether `A_C` has atypical values at infinity (`OPEN`; report affine toy shows finiteness does not suffice).
2. **Small-torus nonconstant certification:** run deterministic complex Newton/homotopy on `L=2,3,4` (and shapes near legal) in `sl_2(C)` with interval/rational residual certification, seeded from `(2,2,1,1)`/`(1,1,1,1)` lifts, abelian flux, and report's complex-position probes; record any critical point with `A_C=2` exactly or certify none in a bounded region. This is a concrete computation slot (not a proof over all `L^4` unless a general identity emerges).
3. **Real small-action gap lemma:** try to prove that any real SU(2) critical point on `L^4`, `L≥8`, with `0<A≤2` cannot exist (all real classified channels give `A=0` or `A≥12`; only non-`{0,π}` nonconstant channels remain). Candidate tools: discrete Bianchi/divergence identity (repair report's overstatement: variation is a divergence sum, not pointwise sine equality), Pohozaev/energy quantization, or a local defect bound around near-flat links (`mean action ≤ 2/4096`).
4. **Connectivity/Stokes semantics:** keep report's distinction explicit: `2∈V_crit` is necessary, not sufficient; require inverse-branch/thimble connectivity to the real slice and nonzero observable projection. Any claimed `a=2` saddle on a non-legal shape `(2,2,1,1)` lifts to `2L_3L_4` (`128` on `L=8`) and must not be counted as legal.
5. **Kill/consumer test:** if a legal-torus physical `t=2` jump with `c_r>0` is proved, report's dyadic threshold theorem says any `t0≤c_*=2.69171` fails the rung budget at a finite computable rung; record the jump coefficient and rung failure. If no such singularity exists and no lower positive singularity/convolution hits 2, the next threshold is `t0≥12` (real) or the smallest verified positive/complex value.

### Attack B: sectorial/consumer quantifier repair and public-claim audit
**Target:** stop the conditional Borel theorem being cited as matching `(H2)_diag` or as actual-Wilson progress; make every conditional statement correct.
1. Apply Q1-Q3 to all statements (`research/BOREL_CANCELLATION.md` §4.3, `BOREL_WORLDSHEET.md` §5.2, `4D_BOREL_REMAINDER.md` §4/Thm 4.1, `report.md` §5.2): rate conclusion `c∈(c_*,c_r]` (or assume B3 for every `c_r<c_1`); replace finite-sum `(C2)` by **neighborhood analyticity / no accumulation of nonlinear singularities at 2**; insert explicit `(B0)` zero-mode/log separation or log-Borel/transseries replacement.
2. Restate the provider→consumer result honestly: the conditional sectorial theorem yields only a **weak-coupling-tail (`k≥k0`), single tuned line (`β_k=sk`), one Wilson block-map** remainder; `(H2)_diag` requires all `k≥12`, all `0≤β_k≤k+2`, all intermediate non-Wilson laws, and the huge `L_{0,k}` range. Either record the mismatches M1-M5 permanently or add stronger full-box hypotheses (bounded-`β_k=2` stress kills any fixed-rate exponential tail on the full box).
3. Patch stale constants everywhere public-facing: replace `224/258/2504/−5008/10016/−3756` with `672/706/6984/−13968/27936/−10476` and cumulative `−666704`/`−663132`/`−688976`/`−685404`; keep `ERRATA.md` pointer. Audit `research/BOREL_CANCELLATION.md` line 10 and its public copy (still stale).
4. Optional public candidate: a short errata+state-of-opening note through `submit_public.py --slot report` (this submission) with no new Wilson claim.

### Attack C: exact constrained spin-sum cancellation beyond toys + tail sign
**Target:** either prove the full-spin-sum cancellation mechanism is impossible in the actual 4D constrained measure, or exhibit a controlled sector where it works and passes the dyadic threshold.
1. **Local cube `C_6` lead (`PROVED` toy + new observation):** the one-vertex `m=6` `SU(2)` constrained model (six face holonomies `U_1⋯U_6=I`, the local 3-cube Bianchi constraint) has `V_6={0,3,4,6±2√2,8,9,12}`, so `2∉V_6` and its **nearest positive singularity is `t=3 > c_*=2.69171`** (same nearest `3` as the `U(1)` cube `Σθ_i=0`). In contrast, one plaquette has `t=2<c_*`; `C_m` for `m=2..6` all have nearest `>c_*`, while `C_7` (`2.63557`), `C_8`, `C_9` fall below `c_*` and `C_10` falls below `2` (`1.90983`). Concrete test: does any exact finite-torus observable's Borel singularity reduce to the local cube constraint `C_6` (e.g. a single-cube/plaquette-product insertion normalized by cube holonomy), and does its `t=3` branch survive global torus zero modes/cocycles? This is a toy-to-4D bridge to be tested, not a proof.
2. **All-spin/area tail sign:** compute higher-spin/area contributions to `G(R)` through area 16/cost 18 (or a rigorous sign theorem for `C_m` character coefficients); test whether every term's `C_num` remains negative and whether the all-spin sum at fixed `β` converges absolutely after correct normalization (`S_toy(β)~−β^{3/2}/√(2π)`, `R_j→1` nonuniformity). Finite-support same-sign through cost 16 is `PROVED`; tail sign `OPEN`.
3. **Non-termwise divergence boundary:** report shows termwise `1/β` spin sum diverges at every `z^k` (`ν^{2k+2}`); report splits full 2D `SU(2)` torus sum into bulk plus zero-mode endpoint contribution carrying the `t=2` branch. Extend the Euler-Maclaurin/endpoint analysis to constrained `m`-gon `C_m` (`m=2..6`) and identify which observable/constraint removes the endpoint `t=2` term; compare `C_6` (nearest 3) with the 4D local cube.
4. **Consumer/kill test:** any cancellation claim in a toy must state the measure/constraint explicitly (`C_m` equality constraint vs two-holonomy `α` vs `U(1)` cube vs `SU(2)` cube); do not cite `t=2m` generically (two-holonomy `t0=4|cos(α/2)|` refutes it). A genuine 4D constrained sector passing `c_*` with controlled uniformity would be a major lead; otherwise record as toy-only.

---

## 6. report peer-platoon coordination snapshot

At scout write time (`the working archive`): all Opening-36 peer reports were skeletons (≤17 lines, status IN PROGRESS); report/329 are Opening 37 (R11 Bessel recurrence). No conflicting report result existed to adjudicate. Recommended division (non-binding): report/320/321 (breach) Attack A constant-link complex classification + small-torus Newton; report/323/324 (exploit) Attack B quantifier/public audit and Attack C area-16/tail computations; report/326 (red-team/referee) audit any new `a=2`/tail claim, verify no stale `−5008/π` and no overclaim of `C_m` toys as 4D. report external findings already integrated in §1; no external fetch needed by peers unless new in-window items appear.

---

## 7. Public submission status and files

- **Files (all in `the working archive`):** `REPORT.md` (this report), `scout_checks.py` (pure stdlib, 40 checks), `checks_output.txt` (exit 0, 0 failures).
- **Reproduce:** `cd the working archive && python3 scout_checks.py` (or from repo root `python3 the working archive`).
- **Public submission:** attempted/recorded in `submit_public.log` (command from `[redacted]/yang-mills`: `python3 the release process/submit_public.py --wave report --slot report --title "report scout: Borel t=2 exact checks, legal-torus a=2 gap, quantifier repairs" --summary "Opening 36 scout: verified external state, exact Borel/constrained-toy checks (40/0), corrected constants, top three attacks" --theme block --src the working archive --dest research/report.md --results-note "40/40 exact checks pass; actual 4D t=2 cancellation/persistence remains OPEN; corrected -13968/pi vs stale -5008/pi"`). Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/manual commit/push; `the public repository` untouched.

## 8. Open blockers (explicit)

1. No proof or counterexample for legal-torus `2∈V_crit` (complex/nonconstant real) or atypical value at 2.
2. No thimble/Stokes connectivity theorem from a complex critical point to the physical real pushforward density.
3. No tail-sign/uniformity theorem for all-spin/all-area sum; no zero-mode/log-Borel construction `(B0)`; no neighborhood-analyticity proof `(C2')`.
4. No matching of the conditional Borel remainder to full `(H2)_diag` quantifiers; no actual-Wilson `(H2)` theorem.
5. External state: no external proof or usable Borel/`t=2` input (report); Clay remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
