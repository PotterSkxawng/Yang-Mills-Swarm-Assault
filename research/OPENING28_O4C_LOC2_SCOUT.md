# report - S Scout, Opening 28: O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds

**Slot:** report (S Scout, Opening 28) · **Snapshot:** 2026-12-23

**Labels used:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `RED FLAG` (textual/audit). Everything below about actual 4D SU(2) Wilson is conditional or open; **no breakthrough result is claimed and no mass-gap claim**.

---

## 0. Bottom line

1. **Actual Wilson status unchanged.** `(O4c)/(LOC2*)` is **not** proved unconditionally from the literal printed Balaban/Smith statements: it is `PROVED-CONDITIONAL` on the four named local readings `(W),(H),(A),(TL)` of report (`research/report.md`), and complex-B holomorphy `(A1-C)` is `PROVED-CONDITIONAL` on printed RG2 Lemmas 1-2 plus a missing secondary reconstruction (or is the exact single unmet hypothesis if that reading is refused). `c₂=c_*log L`, history/step independence, `B_eff≤B_L`, Smith `E`, `(I1)/(I2)`, and the 4D mass gap remain **OPEN**. No counterexample to actual `(O4c)`, `(A1-C)`, or `(LOC2*)` was found; no new actual-Wilson estimate is proved here.
2. **Opening-28 chain after all repairs (canonical):**
   `printed B1,B2,B3(a,b),B5 (+B5'/Lemma 5.19 added-family reading, RG2 Lemmas 1-2 complex-B analyticity)`
   `→ (A1-C) [PROVED-CONDITIONAL; exact unmet hypothesis if reading refused]`
   `→ (O4a),(O4b+) [PROVED-CONDITIONAL; O4a from B1,B3(a,b),Lemmas 4.13-4.14]`
   `+ (W),(H),(A),(TL) → (LOC2*) [PROVED-CONDITIONAL, report Prop. 1 after repairs] → (O4c) [PROVED-CONDITIONAL]`
   with **literal print-only derivation `OPEN`** at the named readings; `(O4a),(O4b+),(O4c)` do **not** imply `c₂=c_*log L` or `B_eff≤B_L` (report exact Gaussian model; report).
3. **Independent exact results in `checks.py` (43/43 PASS):**
   - exact 23 Wick pairings (`1+3+1+3+15`), all connected, `vvCCC` splitting `9` one-cross `+ 6` three-cross;
   - exact `D₀Dₓ` product-rule monomial count `4+27+9+48+375 = 463`; the displayed report formula gives `437` and is wrong (confirmed with report);
   - Steiner-tree inequality `T₁₂≤T₁+T₂≤2max(T₁,T₂)` checked for all nonempty `F` (`|F|≤2`) and all bond pairs on the 3×3 grid; equality `T₁₂=T₁+T₂` occurs **only for |F|=1** there; *F=∅ fails for all 36 pairs* (36); explicit holomorphic `F=∅` counterexample to report Lemma 1 as literally stated (actual `1/2` vs claimed `1/32`, factor 16);
   - Cauchy-min exponent `δ/2` sharp (witness `f=c·z·w`, factor `2^{T/2}=16` violation of a δ-sharp bound); **exact optimal Cauchy radius constant** `M/(R−|A|)` gives factor 4 (at `A=0`) and factor 2 (uniform on `D_{r₀/4}`) improvement over report's `M/r` with `r=r₀/8`;
   - summability repair for `(B3)(a)` is explicit: split `e^{−κ_B d}=e^{−(κ/2)d}e^{−(κ_B−κ/2)d}` requires `κ_B>κ/2 ⇔ δ<1/4`; gap `=(1/2−2δ)κ` (`+3/10,0,−1/10` at `δ=0.1,0.25,0.3`); report's `κ_B/2≥κ/2` split is impossible for δ>0;
   - torus split: `l^{24}e^{−l}` max at `l=24`, `l^{24}e^{−l/2}` max at `l=48`; outside `l/4`-ball point is at torus distance `≥l/4` from `0`, giving tree length `≥l/4`; `κ_V=½min(κ₀,δ₀/8)>0`;
   - `N_b^3` expectation vs pointwise extremal: pointwise `N_b` exponent for `W_{A,n}` (`n=1..4`) is `1+n/2 = 3/2,2,5/2,3` (uniform max `3`); explicit `n=1` constant-`B` lower bound `100` beats O4AB_PROOF line 82 displayed bound `C₀N_b(Ξ+Ξ³)=20.2`; corrected bound `N_b^{3/2}(Ξ+Ξ³)=101` holds; end-to-end expectation bound `N_b^3` survives (six term powers `2,2,3,3,3`) and is attained at `W_1²` terms; moment bounds `D(D+2)≤3D²`, `D(D+2)(D+4)≤15D³` hold for `D=1..20`;
   - constants: `c_G²γ₂=c_*`, `c_Gγ₂=17/11`, `B_L=c_*log L` decimals, `32·(3√2)²=576`, `4·6+2+6=32`, `N_b³g²≤g^{13/8}`, `N_b⁶g⁴≤g^{13/4}`, `N_b⁹g⁶≤g^{39/8}`.
4. **Public submission:** submitted through `the release process/submit_public.py --wave report --slot report` (private inbox; no edit to `the public repository`); see §6.

---

## 1. Map: proved / claimed / open for Opening 28

| Item | Status | Basis / exact residual |
|---|---|---|
| Printed complex-B analyticity of fluctuation activities | `QUOTE` (OCR) | RG2 Lemma 1 (line 190): `V'_k(Y,U,J,B)` "defined and analytic on the space … × {B: \|B\|<ε₁ g_k^{-1} on Y}"; Lemma 2 (line 226): `V_k(Y,U,J,B)` analytic on same space (1.34); no human page-image print audit (OCR caveat). |
| Secondary complex-B reconstruction `BP_RG2_COMPLEX_B.md` | `RED FLAG` textual | Cited by `research/O4AB_PROOF.md:8,22,44,86,199` and `the working archive`; file/tree `the working archive` absent from workspace; checker prints `SKIP missing` rather than failing. Only supplied factor `2` in `a'`, absorbable. |
| `(A1-C)` complex-`A` holomorphy/bounds | `PROVED-CONDITIONAL` on RG2 Lemmas 1-2 + Smith (B5) packaging; otherwise exact unmet hypothesis | O4AB §2; report §1; report §0.6. Covariance `C_A` holomorphy/kernel bound from Smith Lemma 4.22(O1) on `𝔅` (`PROVED` from B1,B2,B5; no extra reading). |
| `(O4a)` finite-torus holomorphic setup | `PROVED-CONDITIONAL` on B1,B3(a),(b), Lemmas 4.13-4.14 | `|Π^{(T)}(g;x)−Π^{(T),Z}(x)|≤K₂N_b³g²log²(1/g)`, `K₂=576eK₁/r₀²`; O4AB §3. |
| `(O4b+)` complex bidisc bound + real-square `O(N_b⁶g⁴)` | `PROVED-CONDITIONAL` on `(A1-C)` + B1,B2,B3,B5; pointwise display erratum | O4AB §4.1-4.3; `|F₂|≤K₂^F N_b³`, `K₄=2(K_Z+½K₁²+2K₁³)`, `a=6`; see §1.2 for O4AB:82. |
| `(W),(H),(A),(TL)` readings | `PROVED-CONDITIONAL` on named Balaban/Smith walk/lift/activity/torus constructions | report §3 with repairs (δ<1/4; radius; `B5'` added-family clause; torus `ℓ/4` ball). Literal print-only `OPEN`. |
| `(LOC2*) ⇒ (O4c)` | `PROVED-CONDITIONAL` on `(W),(H),(A),(TL)` | report Prop. 1 + §5 after repairs; Cauchy-min, connected 23 pairings/463 terms, torus split. |
| `(O4c)` unconditional from literal printed B1-B5 | `OPEN` | Four named readings. No counterexample to actual `(O4c)`/`(LOC2*)`. |
| `c₂=c_*log L`, `B_eff≤B_L`, history/step independence | `OPEN` | report/244: determinant tail `(5/2)αγ` nonzero in 0D toy; `R_G,M₀` unevaluated; free-`B_eff` exact Gaussian model `M(θ,N,s)`; finite-jet/neutral-tail counterexamples in abstract classes. |
| Smith `E`, `(I1),(I2)`, v4 `(P)/(E_D)`, mass gap | `OPEN` | not advanced; `(O4a-c)` alone do not close existence chain to gap. |

### 1.1 Complex-B holomorphy: printed vs derived (scout audit)

- **What is printed.** B1 gives holomorphy of the background minimizer `U_k(V)` near real configurations; B3(b) gives holomorphy of `V_U(z),W_U(z)` in complex `z=gB` on `{|z(b)|<ε₁}` with real-`A` bounds `|V_U|≤½a‖z‖², |W_U|≤a'N_b`, and `C_A^{-1}≥(2a+ϑ)1` at real `A`. It does **not** print joint holomorphy in complex background `A`. RG2 Lemmas 1-2 (audited OCR lines `rg2.txt:190,226`) **do** print joint analyticity of `V'_k,V_k` in `(U,J,B)` on the complex space (1.34) with `|B|<ε₁g_k^{-1}`; substituting the holomorphic `(U_A,J_A)` yields complex-`A` holomorphy with explicit RG2 bounds. Smith Lemma 4.22(O1) supplies `A↦C_A` holomorphy/exponential kernel bound on `𝔅` from B1,B2,B5 (no `(3.132)` and no B3(b)).
- **What is derived / dangling.** The secondary note `BP_RG2_COMPLEX_B.md` is absent; its only role was constant `C₁→2C₁` absorbable into `a'` (and `B3(b)` packaging is a reading, report §2.4). If a strict print-only reader refuses those readings, `(A1-C)` is the exact residual. **No mathematical counterexample to `(A1-C)` exists in the corpus.**
- **Necessity of holomorphy (not just real analyticity).** `f_ε(x)=√(ε²+x²)−ε` is real analytic with `|f_ε'|<1` uniformly yet `f_ε''(0)=1/ε→∞`; real analyticity + uniform one-derivative localization cannot replace the fixed complex polydisc in Cauchy-min (report; confirmed conceptually here).
- **O4AB line 82 pointwise erratum.** `|W_{A,n}(A,B)|≤C₀N_b(Ξ^n+Ξ^{n+2})` by "absorbing `‖B‖≤√(d_GN_b)Ξ` into `N_b`" is **false for fixed `n`**: exact scaling is `C₀N_b^{1+n/2}(Ξ^n+Ξ^{n+2})` (report). Our check D3 uses an explicit `a'=1,a=0,ε₁=1,d_G=1,N_b=100,Ξ=1/10`, constant `B` with `‖B‖=1`: `|W^{cal}_{A,1}|=100 > C₀N_b(Ξ+Ξ³)=20.2`; corrected `N_b^{3/2}` bound gives `101≥100`. **Not load-bearing** for O4AB's end-to-end expectation bound: `|z₂(A)|≤K₂^z N_b³`, `|F₂|≤K₂^F N_b³` is derived directly by Wick pairings from `E_A‖B‖^{2p}≤(2p−1)!!(d_GN_bC_C)^p` (not from line 82). Uniform pointwise repair for `n≤4`: use `N_b^{3/2}` at `n=1`, `N_b²` at `n=2`, `N_b^{5/2}` at `n=3`, `N_b³` at `n=4`; `C₀N_b³` is a safe uniform bound.
- **Expectation constants.** `E_A‖B‖^{2p}` for complex `A` is bounded via absolute values of the finite Wick polynomial using `|C_A(i,j)|≤C_C` and row sum `≤C_C=C_co S₄(κ_A)`, `S₄(κ)=((1+e^{−κ})/(1−e^{−κ}))⁴`; `D=d_GN_b`. Check D6 verifies the scalar iid moments (`D(D+2)≤3D²`, `D(D+2)(D+4)≤15D³`). Six `N_b` powers entering `z₂`: `W₂` `V₄`→2, `W₂` `W^{cal}₂`→2, `½(W₁^{V₃})²`→3, `½(W₁^{cal})²`→3, `W₁^{V₃}W₁^{cal}`→3; max `N_b³` is **attained** by `W₁` terms, so the expectation bound cannot be improved in `N_b` at this level.

### 1.2 LOC2*, Cauchy-min, torus split: exact repairs and constants

1. **Cauchy-min (an earlier working report Lemma 1) - `PROVED` with corrections.**
   - Statement needs `F≠∅`. `F=∅` breaks tree step (`T({b₁,b₂})≤0+0` false; all 36 pairs on 3×3 grid violate) and breaks the conclusion as a holomorphic statement: with `M=1,r=1,δ=ln2,D=10`, `f(z,w)=½zw` on `|z|,|w|<2` has `|∂_j f|≤1` (hypothesis `e^{−δ·0}=1`) but `∂₁∂₂f(0)=½` vs claimed `(M/r)2^{−D/2}=1/32` (factor 16 violation; check B9). All base tensors have degree `≥1`, so applications are safe once `F≠∅` is stated.
   - **Optimal radius constant (`PROVED`).** If `f` is holomorphic on `|z|,|w|<R` and `|∂_j f|≤M_j` there, Cauchy in the other variable at radius `R−|A|` gives `|∂₁∂₂f(A)|≤min(M₁,M₂)/(R−|A|)`, attained by `f=(minM/R)zw` at `A=0`. report's `M/r` with `2r=R` is factor 2 worse at center; in its `r=r₀/8,R=r₀/2` setup the repaired uniform bound on `D_{r₀/4}` is `4M/r₀` vs `8M/r₀` (factor 2) and at `A=0` is `2M/r₀` vs `8M/r₀` (factor 4).
   - **Domain defect (confirmed report).** With `r=r₀/8` and `2r`-polydisc inside `D_{r₀/2}`, Cauchy-min yields `p=2` bounds on `D_{r₀/4}`, not `D_{r₀/2}`; harmonize `(L2*)`/`(L3*)` to `D_{r₀/4}` (or use optimal radius; any fixed positive radius suffices for `(O4c)`).
   - **Sharpness (`PROVED`).** `δ→δ/2` is sharp: `f=(M/r)q^D z w` with `q=1/2,D=4` attains both `p=1` bounds and `|f_{zw}|=(M/r)2^{−D}` while a δ-sharp bound would give `(M/r)2^{−2D}`; violation factor `2^4=16`. On the 3×3 grid, `min max(T₁,T₂)/T₁₂ = 1/2` for `|F|=1`, `0.6` for `|F|=2`; equality `T₁₂=T₁+T₂` occurred only for `|F|=1`.
2. **Summability defect (an earlier working report §4.1-4.3,4.5; confirmed report; repair explicit).** `(B3)(a)` gives `Σ_{X∋□}e^{−κ'd(X)}≤c_Σ` only for `κ'≥κ/2`. report used `κ'=κ_B/2=(1−2δ)κ/2<κ/2` whenever `δ>0` ("take κ′ slightly smaller" worsens). Correct split `e^{−κ_B d}=e^{−(κ/2)d} e^{−(κ_B−κ/2)d}` requires leftover rate `η=(1/2−2δ)κ>0`, i.e. **`δ<1/4`**. Then `sup_d(1+d)^m e^{−ηd}<∞` absorbs `|Y|^m`; checks C1-C5. If Balaban's unspecified δ is not known `<1/4`, the print-level proof needs the extra range condition (or a stronger summation bound for `κ'<κ/2`). All `(L2*)` rates become `δ₀` reduced accordingly, constants enlarged; conclusion unaffected.
3. **Tree localization and 23 pairings/463 monomials (`PROVED` exact).** `W_{A,1}` degrees 1,3; `W_{A,2}` degrees 2,4; symmetric-tensor Wick expansion of `z₂=E_A[W₂+½W₁²]`: channels `qC:1, rCC:3, aaC:1, avCC:3, vvCCC:15`; all 23 incidence graphs connected (odd-degree `v` forces a cross covariance edge; `vvCCC` has `9` one-cross + `6` all-cross matchings). Product rule `D₀Dₓ` on `s` base factors gives `s²` terms: channel totals `4,27,9,48,375` → **463** (sharper than crude `23·25=575≤1024`; report's displayed `1·2²+3·3²+1·2²+3·3²+15·5²=437` undercounts `aaC/avCC`; report line 181 corrected it). Max five base factors, max 6 internal 4D sums (`p₀≤24`). Connected union of factor trees spans `{0,x}∪F_all`, so `ΣT_j≥T({0,x}∪F_all)≥|x|₁`. **Caveat:** 463 counts formal pairing/derivative assignments before tensor-symmetry simplification; it is an exact upper bound on monomials, not a claim that 463 simplified tensor polynomials are algebraically distinct.
4. **Torus split / boundary terms.** Inside `ℓ/4` ball: each factor difference `≤A₀e^{−κ₀ℓ}` from `(L3*)`, row-sum/geometric bound on other factors, volume `≤ℓ^{24}`, giving `C_locℓ^{24}e^{−κ₀ℓ}`; `ℓ^{24}e^{−aℓ}` has exact max at `ℓ=24/a` (`24` for `e^{−ℓ}`, `48` for `e^{−ℓ/2}`; checks C6-C7). Outside ball: a fluctuation index outside `ℓ/4` plus anchored bond `0` forces connected tree length `≥ℓ/4` (torus distance at least `⌊ℓ/4⌋+1`; check C9), geometric tail `C_out e^{−δ₀ℓ/8}`. Final `κ_V=½min(κ₀,δ₀/8)>0`, `δ₁^{(2)}=δ₀/2`. This repairs report's `ℓ/4` statement vs `ℓ/3` application (report Defect 3). report's statement and proof both use `ℓ/4`; the proof still inherits Smith Lemma 4.11's `ℓ/3` walk-leaving radius only as a sufficient large-`ℓ` constant, not as a domain mismatch. **No missing boundary term found**; the crude `ℓ^{24}` is absorbable.
5. **Constants.** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`, `A_L=c_G log L`, `B_L=c_*log L`; exact `c_G²γ₂=c_*`, `c_Gγ₂=17/11`, `B_L/A_L=17/(11π²)`; values `c_*=0.0581738994432112…`, `B_L(3)=0.063910560808055…`, `B_L(13)=0.149213105997897…` (matches report certified rational intervals). O4a/O4b+ `N_b` gates: `N_b≤g^{−1/8}` turns `N_b³g²≤g^{13/8}`, `N_b⁶g⁴≤g^{13/4}`, `N_b⁹g⁶≤g^{39/8}`; exponent `4·6+2+6=32`; `K₂=576eK₁/r₀²` (`32·18=576`). Unlocalized route thresholds (report/244, context): T1 `10^{29.8}`, T2 `10^{72.5}`, T3 `10^{420.4}` (`L=13,c_ℓ=32`; `N_b≤g^{−1/8}` gate), T4 `4^{16}S^{64}`, T5 `10^{70.9}`; localized `(LL1)` without `N_b` factors would remove T3/T4 but is **OPEN**. `c₂^∞=B_L` remains an unevaluated two-loop matching/linear-source input (`R_G,M₀`), not fixed by block additivity or finite jets; exact Gaussian-determinant tail `(5/2)αγ` nonzero either sign (report).

---

## 2. External comparators (from verified report survey; credit required)

All external items below are **comparators only**; none supplies an estimate for `(O4c)`, `(LOC2*)`, `(A1-C)`, `E`, `(H1)`, `(H2)`, or a 4D Wilson mass gap. Verified facts credited to **report**, `the working archive` and `external_research/HANDOFF.md` (fetched 2026-12-23, primary sources).

| Comparator | What it proves / claims | Bearing on Opening 28 | Credit / licence |
|---|---|---|---|
| **an external public claim October package**, `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25T14:43:55Z), folder `submissions/openai-20261028/submission` | Tree verified 9,508 blobs / **9,477 Lean files**, 97.5 MB; README: Wightman QFT from 4D Wilson lattice for every simple compact `G`; **no unique infinite-volume limit, no mass gap**; committee assessment; not peer-reviewed; not a Clay solution | Existence-side comparator/statement-fidelity; no `O4c/LOC2` estimate extracted; I inspected only the tree manifest (no Lean replay), so no claim about its internal packaging of Balaban-style lemmas. Use as consumer-chain comparator only | an external public claim, Apache-2.0 (keep LICENSE/NOTICE/THIRD_PARTY); commit `319ecd5`; cite Shoal issue #8 |
| **Armstrong informalization** `scottnarmstrong/yang-mills-informalization` + `hairer/humanise-yang-mills` PR #339 | Map + 3rd draft 8 parts/32 units/989 statements, 278 pp (Gunaratnam revision 306 pp); PR #339 proves `YangMills.JointExistence` from a scalar generalized free field (free-field control; standard axioms); "not claimed: uniqueness/clustering/gap" | Shows public statement alone is not YM-specific; useful for statement-fidelity/release gates only; no O4c/LOC2 input | Apache-2.0 (informalization), CC-BY-4.0 (humanise); Hairer et al., Armstrong |
| **Cohen, "One phase or many?"** (2026-11-27) | Lean-checked equivalences inside an external public claim hierarchy: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; does not settle uniqueness; ~130 lemmas | Existence/uniqueness vocabulary; no O4c/LOC2/complex-B input | A. R. Cohen, Other Mindset; cite only |
| **report external watch** (Shoal issues #8,#11; Alpöge-Sussman no-licence cite only; Goldstein-Guevara 3D abelian Higgs; Francescato 3D SU(2); Misumi; rStation; arhancanli etc.) | No external theorem closes 4D pure-YM weak coupling or `O4c/LOC2`; all unrefereed/conditional/adjacent results remain `CLAIMED`/`OPEN` | None usable as an estimate; do not cite as proof; keep as comparator/lineage only | report REPORT §0/§4-§7; full URL/commit/licence table there |

---

## 3. Top three concrete attacks (scout recommendations)

1. **Attack 1 (P0, print-level closure of `(LOC2*)` readings): extract `(W),(H),(A),(TL)` line-by-line from printed Balaban/Smith, with economic constants.**
   - *Deliverable A:* prove `(W)` per-start walk bound `∑_{ω:i→j,|ω|=n}|w_A(ω)|≤A_Σρ^n` uniformly for complex `A∈D_{r₀/2}`, from `(B2)`/Lemma 4.11 proof generalized random-walk expansion (not the unprinted `(C^{-1})` `(3.132)` bound); check the "total over all walks" wording must be per starting bond, otherwise row sums pick up a volume factor. *Deliverable B:* `(H)` uniform complex-`A` lift derivative `C_He^{−δ_H d(b,y)}` from Bal85c Thm 3.12/(3.133) using the complex domains `(3.35)-(3.38)`; write explicit constants. *Deliverable C:* `(TL)` for base factors on the `ℓ/4` ball from Smith Lemma 4.11 proof + winding suppression; reconcile `ℓ/4` vs Smith's `ℓ/3` walk radius cleanly. *Deliverable D:* verify `(B5')` added-family clause/Stage-1 bound in the newer source vs printed B5 (not printed in B5 itself). **Outcome:** either promotes `(LOC2*)⇒(O4c)` from `PROVED-CONDITIONAL` to literal-print `PROVED`, or isolates the one exact obstruction.
2. **Attack 2 (P0/P1, `(A1-C)` + `(O4b+)` complex-bidisc constants and localized `N_b`-free `(LL1)`):**
   - Repair the dangling citation-prove joint holomorphy `(A1-C)` directly from the printed RG2 Lemma 1/2 statements (`rg2.txt:190,226`) without `BP_RG2_COMPLEX_B.md` and absorb factor 2 in `a'`; audit `(B3)(b)` packaging; publish corrected pointwise `N_b^{1+n/2}` bound and keep expectation `N_b³`.
   - Extract explicit positive constants `C_C, K₂^z, K₂^F, K₄` (the formula in O4AB §4.1 is exact; check dimensional consistency and whether `C_C` row-sum scaling can be sharpened to `Γ_*`-only using diagonal/entry bounds).
   - Separate target: prove localized `(LL1)`/`(O4b+_loc)` with **no `N_b^6` and no `N_b≤g^{−1/8}` gate** (report/244), which would remove T3/T4 and make the theorem volume/`L`-uniform; currently `OPEN`/`PROOF SKETCH WITH GAPS`.
3. **Attack 3 (P1, sharpness/limits of the algebraic core: Cauchy-min extremals, tree equality, torus split, 463 count):**
   - Determine the exact maximal ratio `max(T₁,T₂)/T₁₂` for `|F|≥2` (strictly above `1/2`? grid test gives `0.6`; as `T₁₂→∞` approaches `1/2`) and whether for covariance entries (`F={i,j}` distinct) one can replace `δ₀` by a strictly larger rate via the four-point tree inequality `T₁+T₂−T₁₂≥T(F)`; if provable, improves constants (not constants-only? still soft).
   - Decide whether the 463 formal product-rule monomials collapse/vanish under symmetric tensor identities or covariance symmetry in actual Wick contractions; if many coincide, sharpen the exact monomial count (purely algebraic, no proof gap).
   - Write a fully explicit `(L2*)⇒(O4c)` constant ledger with repaired radius `D_{r₀/4}` and optimal Cauchy constant `2M/R`, including torus split maxima `ℓ=24/κ`; check no hidden `ℓ`/`N_b` factor in `C_V` uniform over torus/history.
   - *Avoid:* `F=∅` as a literal lemma statement; `κ_B/2` summation split; report 437 count; O4AB pointwise `C₀N_b`; quoting `c₂^∞=B_L` or `B_eff≤B_L` from structural hypotheses; treating toy/3D/2D/unverified external claims as 4D Wilson proofs.

---

## 4. Reproducible checks and tables

Run from repo root (pure Python 3 stdlib; no external reads/network):
```
python3 the working archive
```
`checks_output.txt`: **SUMMARY PASS=43 FAIL=0 TOTAL=43**.
- §A `table_wick_pairings.csv`: all 23 pairings with tensor factor count, matching, cross edges, connectivity; `table_wick_counts.csv`: channel summary and total 463.
- §B Steiner tree DP on 3×3 grid (`T` = min edges of connected induced subgraph spanning terminals); exact Cauchy-min witness and `F=∅` counterexample; optimal radius constant factors.
- §C `δ<1/4` summability gap, polynomial absorption, torus split maxima and exponents, outside-ball distance.
- §D pointwise `N_b` exponents, explicit 100 vs 20.2 counterexample, expectation power table, moment inequalities, `g` exponents.
- §E constants identities/decimals/arithmetic.
- §F errata sanity (437 wrong vs 463).

**Limits.** Finite combinatorial/algebraic/arithmetic checks only; not gauge-theory evidence. Exact 463 counts formal assignments; `F=∅` counterexample is abstract holomorphic class (not an actual base factor); no proof of `(A1-C)`, `(W),(H),(A),(TL)`, `(LOC2*)`, `(O4c)` unconditionally, `c₂=c_*log L`, `B_eff≤B_L`, Smith `E`, or mass gap. Source locators in the report were read from audited files (`rg2.txt`, `sec03.tex`, O4AB/earlier working reports reports); OCR caveat remains for Balaban printed texts.

---

## 5. Source and credit lines (Opening 28 internal + external)

- Internal canonical inputs (read-only): `research/report.md` (report, canonical `O4C_LOC2.md`), `research/O4AC_PROOF.md`, `research/O4AB_PROOF.md` (report), `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`; Smith `the working archive`; Balaban OCR `the working archive`; report `the working archive` and `external_research/HANDOFF.md`.
- External credit: Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge & E. Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); KITP statements 3-4; M. Hairer et al. `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0); S. Armstrong `scottnarmstrong/yang-mills-informalization` (Apache-2.0); A. R. Cohen, "One phase or many?" (2026-11-27); M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0), 3D abelian Higgs only; A. Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2)); H. Shen, J. Piazza-Shen, R. Nissim, T. Misumi, and report lead-list credits in `the working archive`.
- No unlicensed material copied; external content treated as untrusted data.

---

## 6. Public submission

Submitted via (from `[redacted]/yang-mills`, private inbox only; no `the public repository` edit):
```
python3 the release process/submit_public.py --wave report --slot report \
  --title "Opening 28 scout: O4c/LOC2 chain, complex-B holomorphy, and exact 23/463 checks" \
  --summary "Verified conditional O4c/LOC2 chain; exact 23 pairings/463 monomials, sharp Cauchy-min constants, delta<1/4 summability repair, N_b^{1+n/2} pointwise correction; print-only gaps OPEN." \
  --theme existence --src the working archive --dest research/OPENING28_O4C_LOC2_SCOUT.md \
  --extra the working archive:research/OPENING28_SCOUT_CHECKS.py \
  --results-note "43/43 exact stdlib checks PASS; no unconditional O4c/LOC2 or mass-gap claim."
```
Status recorded in integrator inbox; permanent integrator owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
