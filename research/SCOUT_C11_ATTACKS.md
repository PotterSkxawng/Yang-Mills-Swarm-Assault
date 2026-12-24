# earlier report - Scout/External: top-five concrete attacks and pinned Gaussian-determinant B_eff

## Integrator card

- **Exact claims/labels:** (1) Model-class exact computation (`PROVED` in stated finite-dimensional/local class): pinned 2×2 Gaussian-determinant tail coupled to the exact single-plaquette SU(2) Wilson local tail coefficients yields exact rational `B_eff=887/6144 < B_L(13)` at `g=529/1600` and `B_eff=521/2048 > B_L(13)` at `g=3703/800`, certified by `887/6144 < 149/1000 < B_L(13) < 3/20 < 521/2048`. This is a pinned `COUNTEREXAMPLE` to any claim that the exact local Wilson coefficients plus Gaussian-determinant cascade/contraction fix the sign of `B_eff−B_L`; **not** a 4D Wilson counterexample. (2) Top-five concrete attack list with exact credits, occupied-lane notes, first decisive checks and close/refute criteria (`PROOF SKETCH WITH GAPS` routing/scouting; no new Wilson theorem).
- **Scope:** finite-dimensional/local model testbed only; actual 4D SU(2) Wilson `(O4c)`, `(LOC2*)`, `c_2^∞=B_L`, history independence, `B_eff=B_L`/`≤B_L`, Balaban determinant, mass gap remain `OPEN`.
- **Constants:** `c_2^pure=1507/6144`; `L_{S_W}=-167/384`; `Q_{S_W}=1/8`; `c_2(1)=-397/6144`; `K=[[2,1/2],[1/2,3]]`, `det K=23/4`, `K^{-1}=[[12,-2],[-2,8]]/23`; `ell(R)=½Tr(K^{-1}R)=(6a−2b+4c)/23`; `F=[[1/2,1/8],[1/8,1/4]]`, `||F||_∞=5/8<1`; `(I−F)^{-1}=[[48/23,8/23],[8/23,32/23]]`; `ell((I−F)^{-1})=400/529`; `τ_*=ell(R_*)=400g/529`; `B_eff(g)=1507/6144−(167/384)τ_*+(1/8)τ_*²`; `g_1=529/1600→τ_*=1/4→B_eff=887/6144`; `g_2=3703/800→τ_*=7/2→B_eff=521/2048`; `B_L(13)=17/(3π^4)log 13∈(149/1000,3/20)`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/pinned_beff.py`, `the working archive report/pinned_beff.log`; public submission `research/earlier report.md` via `the release process/submit_public.py --wave report --slot earlier report`.
- **One-line public summary:** A pinned exact Gaussian-determinant cascade with real single-plaquette Wilson coefficients straddles `B_L(13)` rationally, and five concrete attacks route the remaining O4c/LOC2, complex-B, B_eff and bridge gaps with exact credits.
- **Opening exploited:** earlier report §2 Gaussian-determinant cascade theorem (`ell(R)=½Tr(K^{-1}R)`, `B_eff=B_pure+ell((I−F)^{-1}G)`); earlier report §5.3 exact single-plaquette SU(2) coefficients; earlier report Prop. 2.3 abstract straddle and certified `149/1000<B_L(13)<3/20`; newest earlier working reports/report reports and `external_research/HANDOFF.md` earlier report/428/429/430 openings.
- **Ledger item moved:** pinned Gaussian-determinant `B_eff` exact computation (C11-L6; model/testbed exact computation now on record) and `B_eff` vs `B_L` residual/sign obstruction (C11-L4; pinned model-class straddle), plus opening map for the C11 bridge (C11-L8). Actual-Wilson ledger statuses unchanged: `OPEN`.

---

## 1. Pinned Gaussian-determinant B_eff: exact computation and straddle

**Model class (not 4D Balaban/Wilson).** Let `K=[[2,1/2],[1/2,3]]>0` and let `R_j` be a symmetric `2×2` tail matrix in the affine Gaussian-determinant cascade
`R_{j+1}=F R_j+G`, `F=[[1/2,1/8],[1/8,1/4]]`, `G=gI`, with `||F||_∞=5/8<1` so `R_*=(I−F)^{-1}G` exists and is attracting. The `1/u` coefficient of `½log det(uK+R)` is `ell(R)=½Tr(K^{-1}R)=(6R_11−2R_12+4R_22)/23` (exact expansion through `u^{-3}`, earlier report §2.1). Couple this scalar to the exact one-plaquette `m²=1` SU(2) Wilson local tail
`c_2(τ)=c_2^pure+L_{S_W}τ+Q_{S_W}τ²`, with `c_2^pure=1507/6144`, `L_{S_W}=-167/384`, `Q_{S_W}=1/8` (quoted exactly from earlier report §5.3; `c_2(1)=-397/6144` rechecked), by setting `τ_j=ell(R_j)` and `c_2(j)=c_2(τ_j)`. Then `τ_* = ell(R_*) = g·ell((I−F)^{-1}) = 400g/529`.

- At `g_1=529/1600`: `τ_*=1/4` and `B_eff := c_2(τ_*) = 887/6144 = 0.144368489583… < 149/1000 < B_L(13)`.
- At `g_2=3703/800`: `τ_*=7/2` and `B_eff = 521/2048 = 0.25439453125 > 3/20 > B_L(13)`.

The certified bracket `149/1000 < B_L(13)=17/(3π^4)log 13 < 3/20` is inherited from earlier report checks C (also earlier report). All quantities are exact rationals; the exact 40-step trajectories from `R_0=0` satisfy `|c_2(40)−B_eff|<10^{-6}` for both `g` values.

**Result and scope.** Within the explicit finite-dimensional Gaussian-determinant + local-Wilson testbed class, all structural/analytic/contraction/Wick properties hold and `B_eff−B_L` takes both signs; the sign is not fixed by the exact local Wilson coefficients, the Gaussian determinant `ell`, or contraction alone. This is `PROVED` exact rational algebra and a `COUNTEREXAMPLE` in the stated model class (improving the abstract free-`B_0` straddle of earlier report Prop. 2.3 to pinned actual local Wilson coefficients and a pinned Gaussian-determinant `K,F,G`). It does **not** refute actual 4D SU(2) Wilson: the 4D Balaban `M_0,R_G` and `c_2^0` matching remain open.

**Checks.** `python3 the working archive report/pinned_beff.py` → `pinned_beff.log`: `SUMMARY PASS=25 FAIL=0 TOTAL=25` (pure stdlib `fractions`; deterministic; no file/network reads). Checks cover `K>0`, `K^{-1}K=I`, `ell=½Tr(K^{-1}·)` on a basis and test triples, `||F||_∞=5/8`, `(I−F)^{-1}` two-sided inverse, `ell((I−F)^{-1})=400/529`, both fixed points, `τ_*`, exact `B_eff` values, 40-step convergence, `B_eff(1)<149/1000`, `B_eff(2)>3/20`, and the combined straddle.

---

## 2. Top-five concrete attack list (exact credits, first checks, close/refute criteria)

Sibling occupancy checked at claim time: earlier report owns complex-B RG2 page-image lock; earlier report owns C11-L1 exact constant/Wick table; earlier report owns C11-L3 p0/15D; earlier report red-teams C11-L4/L1 (CE-1/CE-2 etc.); earlier report replicates; earlier report owns C11-L8 consumer DAG; earlier report reruns seed checks. No C11 sibling `REPORT.md` had landed at audit time. The five attacks below are concrete routes, with occupied lanes marked; they do not duplicate claimed methods.

### A1 - Complex-B holomorphy: RG2 page lock plus Smith TeX line lock (C11-L2)
- **Credits/opening:** earlier report §1 (`rg2.txt:190,226`, Lemmas 1-2/eq. (1.34); `sec03.tex:168-186` B3(b), `sec03.tex:229-251` B5, `sec03.tex:1090-1094`); earlier report §3 (real-analytic complexification lemma; Cauchy-min sharp `1/R=M/(2r)`, `δ→δ/2`, `4/(3R)` open); earlier report `CLAIM.md` (already claims RG2 PDF/page images via Project Euclid `cmp/1104161193`, DOI `10.1007/BF01239022`, open access).
- **First decisive check:** Page-lock whether printed RG2 (1.34) states complex `B` and analyticity of `V'_k,V_k` (and extract exact page/line for Lemmas 1-2, (1.33)-(1.43)); independently line-lock Smith `sec03.tex:168-186`/`:229-251` and test the elementarity of the real-analytic complexification bound on the radius `R/2` polydisc with the correct constant.
- **Close/refute criterion:** `QUOTE` + line-locked print verdict (`PROVED-CONDITIONAL` downstream), or exact print obstruction plus best real-analytic alternative with explicit radius/constant loss; strict print-only `(A1-C)` remains `OPEN` if the page refuses.

### A2 - Decide the torus-split exponent and certified uniform-in-background `(O4c)` constants (C11-L1)
- **Credits/opening:** earlier report §3 gives `κ_V^{(2)}=½min(κ0,δ0/8)=min(κ0/2,δ0/16)` while earlier report §2.1 gives `κ_V^{(2)}=min(κ0/2,3δ0/16)`; inside-ball `O(ℓ^8)` histogram `0:1524,1:622,2:37`; earlier report Theorem 1.2 (`p0=24` sharp fixed-rate: lower `C(D+6,6)^4e^{-4δD}`, ratio `8.658×10^5` at `D=10`); earlier report §1 (`|z_2|≤15A_0^5D` sharp, `N_b` exponent 1); earlier report `CLAIM.md` (owns exact table).
- **First decisive check:** Re-derive the `ℓ/4` inside/outside six-leg split from the 23 connected pairings and exact leg histogram; decide the integer exponent (`3δ0/16` vs `δ0/16`, and `O(ℓ^8)` vs crude `O(ℓ^24)`); check whether row-sum `(LOC2*)` bounds hold uniformly in the tail ball `R_*^G+B_r`.
- **Close/refute criterion:** Certified corrected conditional constant table with checker log, or a sharp obstruction showing the printed `(W),(H),(A),(TL),(B5')` readings cannot give uniformity; actual-Wilson `(O4c)` stays `OPEN` unless print-level line proofs land.

### A3 - Pinned Balaban Gaussian-determinant `B_eff` exact computation and sign obstruction (C11-L6/C11-L4)
- **Credits/opening:** earlier report §2.1-2.2 (determinant functional `ell=½Tr(K^{-1}R)`; affine cascade `B_eff=B_pure+ell((I−F)^{-1}G)`; exact 2×2 instance `179/690`); earlier report §5.3 exact plaquette coefficients; earlier report §2.3 Prop. 2.3 abstract straddle and `149/1000<B_L(13)<3/20`; this report §1 supplies the pinned `K,F,G=gI` straddle `887/6144 < B_L(13) < 521/2048`.
- **First decisive check:** Replace the 2×2 affine tail by the exact linearization of the Balaban Gaussian determinant on a pinned odd `L≥13` block (or prove no finite-rank reduction preserves the actual `(M_0,R_G)`); in parallel compute exact rational `c_2^{loc}` on the pinned pure-Wilson background with a certified covariance jet to test `(R1) c_2^0=B_L`.
- **Close/refute criterion:** Exact pinned rational `B_eff` with certified covariance or a proof that the determinant tail is not finite-rank/affine; expected `PROVED` finite/model exact plus `COUNTEREXAMPLE` in model class, actual-Wilson `B_eff=B_L`/`≤B_L` `OPEN`.

### A4 - Sharpen the infinite-dimensional cascade obstruction to a necessary-and-sufficient weighted-Dini criterion (C11-L5)
- **Credits/opening:** earlier report §3.1 positive criterion (`||M^a||≤ρ<1`), §3.2 CE-1 (`λ_n=1−2^{-n}`, no eigenvalue 1, `δ_j=Θ((log j)^{-α})`, residual `−Θ((log N)^{1−α})`), §3.3 CE-2 (`δ_j=Θ(1/log log j)`, residual `+Θ(log N/log log N)`, `B_eff=B_L` yet forward containment fails); earlier report Erratum E1 (`Δ_j=c(log(e+j))^{-q}`: bulk convergence alone gives only `o(log N)`, `q=1/2` diverges); earlier report §2 monotone sandwich `δ_{N−1}S_N≤W_N≤δ_{⌈N/2⌉}S_N+δ_0/A` and sparse-spike `Cesàro→0` counterexample. earlier report (X3) had no `CLAIM.md` at audit time.
- **First decisive check:** Prove the exact boundedness/Dini frontier for nonnegative `δ_j` under the weighted log-Cesàro sum (monotone case plus necessary/sufficient general condition), then test whether the actual Smith/Balaban tail map satisfies capacity contraction, a weighted-Dini rate, or neither.
- **Close/refute criterion:** `PROVED` abstract criterion (replacing bulk/Cesàro heuristics) and a named open rate hypothesis for actual Wilson; a counterexample to the criterion or an actual-tail obstruction is acceptable; actual-Wilson tail contraction remains `OPEN`.

### A5 - External no-entry verdict and guard rails for the C11 bridge (C11-L8)
- **Credits/opening:** earlier report `external_research/HANDOFF.md` §1 and earlier report/428/429/430 appendices; earlier report §5 audit line ("no external 4D weak-coupling theorem supplies `M_0,R_G`, `B_eff≤B_L`, or `(O4c)`"); earlier report/420 external audit lanes; earlier report consumer DAG. External primary sources with exact credits:
  - `marikgoldstein/qed3-mass-gap@ae798153b56caf21b5efdfac843fa8aeece07744` (Apache-2.0): 3D scalar QED/abelian Higgs, 396 Lean files/194,254 lines; 28 `lean/Balaban` files SHA-256-identical to `scottnarmstrong/balaban-lean@493e9eb9` (Apache-2.0); static audit PASS, kernel not rebuilt; not 4D SU(2). (earlier report)
  - `bharathsrivats/fisher-lorentz-formalization@43ed001196379b1a9421e77cdb03144209210a5a` (Apache-2.0): 41 files/5,988 lines; strong-coupling finite-torus area law/clustering `|β_W|<1/(4(d−1))` (=1/12 in 4D); README "664 theorems" erratum (303 theorem/lemma tokens); not gap/continuum. (earlier report)
  - `ColinBundschu/mass-gap@9a93f328885f0c6336bd3552e497f731bf07ec54` (Apache-2.0): 289 files/493,190 lines; uniform lattice gap and weak-coupling continuum still to complete; partial build 4/291. (earlier report)
  - `arhancanli/yang-mills-mass-gap@f81981ce12` (no LICENSE → cite-only): README "mass gap is NOT proved"; `step-b/release` Lean proves conditional 0.058 test → gap `≥0.07/R0`; `leads/referee_s` SO(3)/adjoint-weight counterexample to box `(S)` (plateau MODEL) and GF(2) count `log 8`=3 bits; thresholds 1/46, 0.058, 0.030; `b≤0.515`, `2×4³` `b≤0.91`. (earlier report/429/430)
  - `anaxia-research/4Y-M` HEAD `3cd8b6b54b` (MIT, 7★): Preprints 202611.1282 v5 (v5 DOI unregistered at 10:55Z Dec 23), 2,749 `YangMills` theorem/StarCert claims, unrefereed/unreplayed; full-claim hub. (earlier report)
  - Yi Yu, Zenodo 25530047 v10, DOI `10.5281/zenodo.25530047` (licence not recorded in raw HANDOFF/earlier report → cite-only): 4D SU(3) β=6 plaquette exact-rational interval `[0.262983…,0.721948…]` for translation-invariant states, 213 MB tar.gz; 244 PASS independent audit; fixed spacing, not SU(2), no continuum/`B_eff`. (earlier report)
  - Toru Tanaka, Hexagon `2612.04204v1` (CC-BY-4.0; source-level Lean audit at `tomato414941/truth-mines@cb35aea8a2a25887671714e399bb1ad3704d13ca`, 8 files/6,672 lines, kernel not rebuilt): disproof of non-Abelian Griffiths I/II for 4D SU(3) on periodic `M≥63` via explicit 62-link loop, leading `−β^56/(9·18^56)+O_M(β^57)`; red-team guard, not SU(2). (earlier report/430)
  - Whetstone Math, Hexagon `2612.05612v1` (CC-BY-4.0; MIT repo `outside-context/z2-4d-heatbath-knabe@569e2bb6`): 4D Z2 heat-bath Knabe bounds `Δ_HB≥167/5000` on `t∈[0,1/5]`, obstructions `K_rect<0` on `[1/4,1)`; not SU(2)/physical gap. (earlier report)
  - an external public claim `yang-mills-group/YM@319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): 9,508 blobs/9,477 Lean files; Wightman QFT from Wilson lattice, but no unique infinite volume and no mass gap. (earlier report)
- **First decisive check:** Write the exact hypothesis-mismatch/no-entry table (each external item → C11 ledger item → missing 4D SU(2) object); encode the red-team guards (no nonabelian Griffiths for SU(3); SO(3)/adjoint box `(S)` failure; Z2/SU(3)/3D results do not imply 4D SU(2) `B_eff` signs).
- **Close/refute criterion:** Line-locked external-source verdict: "no external source supplies `(O4c)`, `(LOC2*)`, actual `M_0,R_G`, or `B_eff≤B_L`/`=B_L`"; false if any external theorem with exact matching hypotheses is found. Bridge stays `OPEN`; actual-Wilson targets unimproved.

---

## 3. earlier working reports/report opening map used (compact, exact credits)

| Source | Result used | Label/scope |
|---|---|---|
| earlier report REPORT §2, §3, §6 | determinant cascade `ell`/`B_eff=179/690`; finite-jet straddle `149/1000` vs `3/20`; local plaquette cascade | `PROVED`/`COUNTEREXAMPLE` finite model |
| earlier report REPORT §1-§5, §8 | conditional `LOC2*⇒O4c`, 23/463, row-sum `15D`, scheme `C'=C+Bc0−Ac1`, master conditional chain; checks 41 PASS | `PROVED-CONDITIONAL`/`PROVED` algebra; actual `OPEN` |
| earlier report REPORT §1-§5 | `p0=24` sharp; E1/E2 errata; exact plaquette `1507/6144`, `-167/384`, `1/8`, `-397/6144`; checks 43+4 PASS | `PROVED`/`COUNTEREXAMPLE`; actual `OPEN` |
| earlier report REPORT §1-§4 | `M=20` transfer; threshold table; threshold straddle `149/1000<B_L(13)<3/20`; model gallery; checks 44 PASS | `PROVED-CONDITIONAL`/`NUMERICAL`/`COUNTEREXAMPLE` |
| earlier report REPORT §2-§5 | Master Theorem C16-CCT; residual `(R1)(R3)`; Prop. 2.3; CE-1/CE-2 ℓ² obstructions; DAG; checks 62 PASS | `PROVED`/`COUNTEREXAMPLE` abstract/model; actual `OPEN` |
| earlier report REPORT §1-§3 | sharp `15D` Wick saturation; monotone forcing frontier + spike counterexample; complexification/Cauchy-min audit | `PROVED`/`COUNTEREXAMPLE` model |
| earlier report/202/206/209/211/212/213/216/218 CLAIMs | C11 lane ownership; all actual-Wilson items `OPEN`; no C11 REPORT yet at audit time | coordination |
| earlier report/428/429/430 + earlier report HANDOFF | external pins/replays/guards/credits; no external 4D SU(2) `O4c`/`B_eff` input | source verdict; non-Wilson scopes above |

**Exact labels (once):** §1 exact rational algebra, fixed points, straddle, and check script: `PROVED` (finite/local model class); the sign straddle is a `COUNTEREXAMPLE` in that stated class only. Top-five routing: `PROOF SKETCH WITH GAPS`/scouting, no new Wilson theorem. All actual 4D SU(2) Wilson targets (`O4c`, `LOC2*`, `c_2^∞=B_L`, history independence, `B_eff=B_L`/`≤B_L`, mass gap, Clay): `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
