# The SD frame source condition in four-dimensional SU(2) Wilson theory: consumer theorem cards, scope locks, and errata

## Summary

The consumer leaf called `SD_FRAME` is **Smith's source condition `(SD)` on frame lists**, not a Wilson-loop, IBP, or Schwinger-Dyson identity. In the primary source, Definition `s07:def:SD` (`sec07.tex:213-232`) defines `(SD)` for the finite field set `𝔇_W` consisting of the components `J_C` of the renormalized curvature frame, their first derivative fields and the Ward words of the `J_C`. It asserts: a uniform signed cumulant bound with a continuous seminorm on `𝒮(ℝ⁴)`, **without any condition on the supports of the tests**; joint Schwartz bounds uniformly in the cutoff and in the volume; convergence of all fixed-test pairings along the common extraction; and translation invariance, `B_4` covariance with tensor laws and the derivative rule for derivative fields.

Theorem `thm:euclidean(iii)` (`sec08.tex:998-1015`; paper Section 9, file `sec08.tex`; Definition `(SD)` is in paper Section 8, file `sec07.tex`) assumes as an extra hypothesis `(SD)` for lists with **two frame insertions and scalar spectators**, together with the Ward identity `(W_{K,Q})` and the annular condition `(AN)` on lists consisting of **one frame insertion and copies of `S`**. The conclusion is `O(4)` covariance for one normalized frame insertion plus scalar fields on `C_c^∞(E_n\Δ_n)`, extended to all lists and derivatives only if `N=0` and all-frame-list distributions on `C_c^∞(E_n\Δ_n)` satisfy the Ward and annular conditions.

## Exact scope, missing lemma, and proof usage

1. **What is actually verified for the frame source condition.** Proposition `s07:prop:SD` (`sec07.tex:349-370`) verifies the conclusions (a)-(c) of `(SD)` only for scalar spectators plus **one** separated frame, Ward-word or derivative insertion at distance `≥d_0>0`, and for **two frame insertions at supports reflected in a coordinate hyperplane and separated from it**. The scope paragraph (`sec07.tex:540-544`) restricts probes of frame lists to scalar-sector lists, with stress candidates and Ward words only as single insertions. Constants/seminorm/`d_0` are unspecified, depend on the field list and fixed construction data, and are not uniform in dictionary size or arbitrary supports. **No numerical constant attaches to `SD_FRAME`.**

2. **Exact open lemma.** `(SD)` for lists with **two frame insertions and scalar spectators** at the full unrestricted-support scope of `s07:def:SD` is not proved by Proposition `s07:prop:SD` (which covers one insertion plus scalars, or two reflected/separated frame insertions). This is the extra hypothesis of Theorem `thm:euclidean(iii)` and the open `SD_FRAME` leaf for actual 4D SU(2) Wilson; the exact missing sub-lemma is the two-frame-plus-scalar separated product-piece bound `(PB2)` (uniform joint Schwartz bound, convergence and limit symmetries). Available inputs cover only `(n_frame,n_scalar) = (1,n)` and `(2,0)`; finite positive parity/martingale models show the printed one-frame/two-frame-only and three-source bounds do not derive `(PB2)`, while actual-Wilson truth remains open.

3. **Stated hypothesis vs printed-proof usage.** The printed proof of Theorem `thm:euclidean(iii)` (`sec08.tex:1107-1134`) **never invokes two-frame `(SD)`**. It uses canonical scalar contact from part (ii), the assumed Ward identity and `(AN)` on one-frame+scalar lists through `s08:annulus` and `s08:derivatives`, then `s08:frame-cov`, `s08:nonzero` with `s08:F5`, and `s08:all-lists`/`s08:operations` for the all-list clause under the theorem's explicit additional assumptions. Consequently `SD_FRAME` is a **stated-hypothesis/sufficient frontier leaf**, not proof-necessary for the principal one-frame covariance conclusion once `WARD_FRAME` and `AN_FRAME` (plus scalar `E_HYP`+`I2` and existence) are granted. In the accepted consumer graph, dropping `SD_FRAME` from the frame rule gives proof-minimized bundles: canonical `WIGHTMAN_ALL` sizes `[10,10,10,10,10,12,14]`, statement-locked unique 10-leaf bundle with 10 cuts, coarse unique 7-leaf bundle with 7 cuts. `SD_FRAME` still matters for literal statement faithfulness to Theorem 9.21(iii), for F1/F2 joint bounds/convergence/symmetry of two-frame+scalar lists in the all-lists extension, and as a conditional route to `AN_FRAME` via Remark `s08:rem:singleT` if the reconstruction from words with at most one frame insertion has a spectral gap (not proved).

## Consumer theorem cards (scope locked)

### Card 1 - `SD_FRAME` definition and companions

| Leaf | Exact assumption | Status for actual 4D SU(2) Wilson |
|---|---|---|
| `SD_FRAME` | Smith source condition `(SD)` for lists with **two frame insertions + scalar spectators** (`sec07.tex:213-232`; `sec08.tex:998-1002`), at unrestricted-support scope; special case of Prop. SD's reflected/separated supports is weaker. | `OPEN` (missing `(PB2)`; stated hypothesis of Thm 9.21(iii), proof-unused). |
| `WARD_FRAME` | Ward identity `(W_{K,Q})` with `𝒟_n=E_n\Δ_n` and contact `K` of `s08:F3` in the frame slot, on lists of **one frame insertion + copies of `S`**. Thm 8.46 supplies Ward only on scalar-sector probes. | `OPEN`; proof-relevant frame extra. |
| `AN_FRAME` | Annular condition `(AN)`: `liminf_{R→∞} R^4 E_{f,𝔅}(R)=0` (`s08:def-AN`) on lists of **one frame insertion + copies of `S`**. | `OPEN`; proof-relevant frame extra; larger-reconstruction spectral gap for the Remark `singleT` route unproved. |
| `SHARP_TIME` | Sharp-time operator fields / restriction across spatial coincidences beyond scalar `D_0`/`H_0` reconstruction. | `OPEN`; separate leaf for full Wightman content. |
| `LIST_EXT`/`N=0`/contacts | Extension to all lists of frame fields (`N=0`, all-frame-list distributions on `C_c^∞(E_n\Δ_n)` satisfying F1-F2/Ward/`(AN)`, contact/unrestricted-test extension). | `OPEN`; required for full all-frame Wightman fields, not for the first one-frame conclusion. |

### Card 2 - Consumer graph position, bundles, and cuts (all leaves `OPEN`)

Accepted consumer frontiers, re-encoded and verified by exact hypergraph enumeration (`UV_FEAS` is constructible, `BAL_PRINT`/four reading leaves are open reading inputs):

- `E1_SCALAR ← OS_BASE ∧ E_HYP ∧ I2`; `E1_FRAME ← OS_BASE ∧ E_HYP ∧ I2 ∧ SD_FRAME ∧ WARD_FRAME ∧ AN_FRAME` (proof-usage-minimized version drops `SD_FRAME`: `E1_FRAME ← OS_BASE ∧ E_HYP ∧ I2 ∧ WARD_FRAME ∧ AN_FRAME`); `WIGHTMAN_ALL ← E1_FRAME ∧ SHARP_TIME`; `WIGHTMAN_ALL → EXIST_AXIOMATIC_SU2 → CLAY_SU2`; `CLAY_ALL_G` adds `ALL_G_LIFT`.
- Canonical graph (41 nodes = 29 open leaves + 2 base + 10 derived, 16 rules, acyclic):
  - `OS_BASE`: 1 bundle of 5 leaves `{B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47}`, 5 cuts.
  - `GAP_SEED`: 6 bundles sizes `[6,6,6,6,8,10]`, 20 cuts.
  - `GAP_H2`: 1 bundle of 4 `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}`, 4 cuts.
  - `BRIDGE_H2`: 1 bundle of 11, 11 cuts.
  - `WIGHTMAN_SCALAR`: 7 bundles sizes `[7,7,7,7,7,9,11]`, 21 cuts; `SD_FRAME` absent.
  - `WIGHTMAN_ALL`: 7 bundles sizes `[11,11,11,11,11,13,15]`, 25 cuts (10 singleton + 15 E-supply); shortest = OS five + one of `{E_HYP,E_SEED,CB0,CB1,UPT}` + `I2` + `{SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}` = 11 leaves. `SD_FRAME` absent from every non-Wightman/gap/scalar bundle.
  - Proof-usage-minimized `WIGHTMAN_ALL` (dropping `SD_FRAME` from frame rule): sizes `[10,10,10,10,10,12,14]`.
- Statement-locked (atomic `E_HYP`) graph: unique `WIGHTMAN_ALL`/`CLAY_SU2` bundle `B_ex^SL = {B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47,E_HYP,I2,SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}` (11 leaves, 11 singleton cuts); `CLAY_ALL_G` 12/12; `GAP_TARGET` 7 bundles sizes `[1,2,3,3,4,4,5]`, 30 cuts with `H1` open (18 if `H1` is supplied by the quoted Cor.166 range); proof-minimized `CLAY_SU2` unique 10 leaves/10 cuts.
- Coarse graph: unique 8-leaf bundle `B_ex^COARSE = {BALABAN_B1_B3,R47,E_HYP,I2,SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}` (8 cuts; 7 leaves/7 cuts if printed BAL accepted); proof-minimized 7/7. An earlier finite-box-seed reproduction with `E_WILSON` is 8/8 and gap 18 cuts; exact Wightman frontier node is `E_HYP` (gap-equivalent), with `E_WILSON ⇒ E_HYP` one-way (Prop. 10.76) and `E_HYP ⇔ spectral gap` (Thm 10.18).
- C14 refinement replacing `I2` by `{I1_EXT,OPE_EXT,SUB,FLOOR}`: replacement graph unique 14-leaf bundle/14 cuts; with both I2 and four-root alternatives bundles sizes `[11,14]` and 14 minimal cuts = 10 singleton common leaves + 4 pairs `{I2,root}`.

### Card 3 - Non-bridges: E, mass gap, H1, H2, BP_loc

- **Smith E / Hypothesis 10.16 (`E_HYP`), `E^+`, `E^{±}`:** `SD_FRAME` has no forward edge to any E notion. `E_HYP` is a premise upstream of `E1_SCALAR`/`E1_FRAME`; `E^+` (one-sided `D_N(h;ℓ_0)≤2/137` eventually) `⇒ E_HYP` one-way; `E_HYP ⇔` spectral gap `Δ_⊥>0`; `E^{±}` is strictly stronger than `E^+`. Missing: actual-Wilson proof of `E^+`/`E^{±}`/Hypothesis 10.16 and all other bundle leaves.
- **Mass gap (`GAP_SEED`, `GAP_TARGET`, `WALL_II_GAP`, `GAP_H2`):** `SD_FRAME` is in **no** gap bundle or gap cut. `GAP_SEED` = OS five + one E-supply singleton; `GAP_H2` = `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}`; `GAP_TARGET` 7 bundles:`{E_HYP}`; `{H1,H2_DIAG_IR,DEF44_LIMIT,REG_AC}`; `{BP_LOC_WILSON_TUNING,DEF44_LIMIT,REG_AC}`; `{CUBE_D_ALPHA,DEF44_LIMIT,N_U_RATIO_LOWER}`; `{GS2_W_POSTERIOR_MIXING,H2_W_SUMMABLE,DEF44_LIMIT,REG_AC}`; `{LD_WILSON,SC_GIBBS_WILSON,BP_F_WILSON,DEF44_LIMIT,REG_AC}`; `{H2_DIAG_IR,FT_W}`. `SD_FRAME` enters `CLAY_SU2` only through the existence/Wightman conjunct; the gap conjunct is unaffected.
- **`H1`, `(H2)_diag`/`H2_DIAG`/`H2_DIAG_IR`, `BP_loc`/`BP_LOC_WILSON_TUNING`:** separate Wall-II leaves; no `SD_FRAME` edge.
- **Sharp-time/all-frame/full contacts:** `SHARP_TIME`, `LIST_EXT`, `N=0`, Ward/`(AN)` on all-frame lists, and `C_c^∞(E_n\Δ_n)`→`𝒮`/contact extensions remain separate open hypotheses.
- **No `SD_FRAME` numerical constant.** Other route constants must not be attached to it: `C_*=1708/25`, `q=3416/3425`, `1−q=9/3425`, `log(3425/3416)/ℓ_0>0.002631195/ℓ_0` (printed baseline); fallback `C_new=426149/6250`, gap `>23/(5000ℓ_0)`; exact-envelope `C_exp(2/137)=68.004180688439…`, `q_exp=0.992761761875…`, gap `>363/(50000ℓ_0)=0.00726/ℓ_0` (supersedes `C_opt=68.1822…`/`>93/(20000ℓ_0)=0.00465/ℓ_0`, still valid non-sharp; `(363/50000)/(93/20000)=242/155`); Wall-II `varpi=min(1/2,1/C_A)/Γ≤1/2` (equality iff `C_A≤2,Γ=1`), `m_*^{imp}=varpi/(16e²ℓ)≤1/(32e²ℓ)≈0.004229228/ℓ`, `m_*=16varpi/(625e²ℓ)`, ratio `625/256`; Wall-II leaves `H1` etc. stay open.

### Card 4 - Model-class and finite-testbed scope guards

- **0D single-plaquette SU(2) models:** exact nonzero-coupling single-plaquette moment/IBP truncations admit positive non-Gibbs solutions at every finite order; sharp `x=1,N=4` interval `I_4(1)=[α,β]` with `α=0.866001034276…`, `β=0.866387772220…`, `W_6=2882−3327s`, Gibbs value `s_G(1)=0.866254853444623…`, rational non-Gibbs witness `s_0=4331/5000`. These are 0D single-plaquette statements, not 4D SU(2) Wilson and not frame fields.
- **4D `Z_2` open-box testbed:** `V=16,E=32,P=24,F=17,N=2^17=131072`, every edge in **3** plaquettes, `q=2`; all `4,194,304` 8-term IBP/SD rows hold; `ℓ=4` exact rank `825`, nullity `130247`; `ℓ=10` has `152,229` rows exceeding `131,072` unknowns yet admits an explicit positive non-Gibbs perturbation `4W'=4W+χ_{85}` changing a weight-16 cycle-space character by `32768/769554812890625`. It is abelian, finite, open-boundary, non-periodic and not actual 4D SU(2) Wilson; “loop” includes disconnected/Eulerian cycle-space characters.
- **4D SU(2) marked lattice loop equation:** on a finite 4D torus, the colour-marked identity `3/4⟨W(C)⟩ = (β/8)Σ_{P∋e}(⟨tr(A^{-1}B_P)⟩ − ⟨tr((UA)(UB_P))⟩)` is exact and has a nonzero length-`(L+4)` double-staple boundary (`6` plaquettes per link); unmarked insertion is `0=0` by Elitzur. Its printed proof asserting linear independence of distinct single-trace trace words on `SL(2)`/`SU(2)` is **false**: `tr(ABA^{-1}B^{-1})+tr(ABAB^{-1})-tr(A^2)-tr(I)=0` (unit-quaternion witness `A=(3+4i)/5`, `B=(3+4j)/5`: `226/625+674/625=36/25=−14/25+2`). The no-finite-single-trace-closure conclusion requires a repaired/restricted-independence proof or downgrade to a sketch; the identity and length growth remain valid, and finite single-trace non-closure is also supported by the length-`(L+2)` split trace. Even repaired it is not a continuum frame-list source-condition theorem and neither proves nor refutes `(SD)` on two-frame lists.
- **Live periodic-torus caveat:** a periodic `2^4` 4D torus has `V=16,E=64,P=96,F=49` free links after spanning-tree gauge fixing (`N=2^49`, 6 plaquettes/link), not open-box `E=32,F=17,N=2^17`; any finite-torus testbed quoting open-box counts or relying on naive trace-word independence is unverified and must not be cited as certified.
- **Exact lattice SD/Ward identities are not sufficient:** explicit positive reflection-positive Gaussian and compact-U(1)-Villain counterexamples satisfy exact SD/Ward identities while violating SDPI/H2/BL targets; identity-only arguments cannot close `SD_FRAME` or H2.
- **Kill-test verdict:** no explicit positive perturbation satisfying a printed SD/IBP truncation for the frame source condition and changing an actual physical Wilson loop has been produced; finite-model perturbations live in different model classes. `SD_FRAME` is neither closed nor falsified for actual 4D SU(2) Wilson: **`OPEN`**.

### Card 5 - Consumer checklist

1. Quote `SD_FRAME` as Smith's source condition `(SD)` for two-frame+scalar lists; never call it a Schwinger-Dyson/IBP identity.
2. Do not claim Proposition SD proves the general two-frame condition; it proves only one separated insertion + scalar spectators and reflected two separated frame insertions.
3. Keep `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`, `LIST_EXT` separate.
4. Tag both literal-statement frontiers (`B_ex^SL` 11/11, coarse 8/8, BAL 7/7) and proof-usage-minimized frontiers (10/10, 7/7, 6/6) until adjudicated; `SD_FRAME` is stated-hypothesis but proof-unused for the principal one-frame covariance given Ward+`(AN)`.
5. Never attach a numerical constant to `SD_FRAME`; route constants carry route labels and currency (`C_exp`/`363/50000` supersedes `C_opt`/`93/20000`).
6. Do not promote finite-model, open-box, single-plaquette, or periodic-torus testbeds to actual 4D SU(2) Wilson; all actual-Wilson leaves remain **`OPEN`**.

## Scope

All statements above are exact source-locator, proof-usage, finite-hypergraph, or exact-arithmetic statements, or conditional consumer implications on named open leaves. No actual 4D SU(2) Wilson existence, mass gap, Wightman/frame covariance, continuum-limit, or Clay theorem is proved or refuted. Every actual-Wilson leaf remains open.

## Reproducibility note

A deterministic standard-library audit re-encodes the primary source locators, admissible-list restriction, proof-usage absence of `(SD)`, exact Fricke quaternion identity, canonical/statement-locked/coarse/C14/proof-usage-minimized consumer graphs, bundle sufficiency/deletion-minimality, cut blocking/irredundancy, and corruption controls: **111 PASS / 0 FAIL / 111 total**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
