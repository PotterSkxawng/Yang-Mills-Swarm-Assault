# Hostile audit of the consumer/bridge claims for the frame-list annular condition (`AN_FRAME`)

## Summary card

- **Object audited.** The consumer/bridge card linking the frame-list **annular condition** `(AN)` (called `AN_FRAME` in the wave ledger) to Smith's terminal hypothesis `E` (Hypothesis 10.16), the mass gap, the Wall-II gates `(H2)/H1/BP_loc`, and the shortest actual-Wilson proof chain.
- **Exact claims / labels.**
  1. **PROVED (source fidelity).** Smith's `(AN)` is the **Annular condition**, not an anomaly: `sec08.tex` (Smith, *Yang-Mills mass gap*, Zenodo 24094979, CC-BY-4.0) contains zero occurrences of “anomal”. For list length `n`, bounded tensor test sets `𝔅` supported in `\bar B_1`, and `f ∈ C_c^∞(D_n; V^{⊗n}⊗C)`,
     `E_{f,𝔅}(R) = sup_{|z|≥R} sup_{g∈𝔅} |S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f)|`,
     and `(AN)` means `liminf_{R→∞} R⁴ E_{f,𝔅}(R) = 0` for all `f, 𝔅`. `E` is nonincreasing in `R`; the quantifier order is `∀f ∀𝔅 ∃` sequence; `liminf` does not imply `lim`, nor `O(R^{-4-ε})`, nor uniformity in `(f,𝔅)` or cutoff/volume.
  2. **PROVED (theorem usage and direction).** `(AN)` is consumed by Smith's `thm:euclidean(iii)`, which **assumes** Hypothesis 10.16 (terminal clustering, rate `m>0`) for `(ii)-(iv)`, `(SD)` on two-frame lists, the Ward identity `(W_{K,Q})` with contact `K` in the frame slot, and `(AN)` on lists of **one frame insertion and copies of `S`**. It yields `O(4)` covariance only on noncoincident tests `C_c^∞(E_n\Δ_n)` for one normalized frame insertion plus scalars. The `N=0` extension to all frame lists additionally assumes `(AN)` and `(W_{K,Q})` on **all** lists of frame fields plus copies of `S`, and `F1-F2` there. Scalar-sector covariance and scalar Wightman reconstruction do **not** need `(AN)` on frame lists: they need `E_HYP` and `(I2)` (plus the existence base), and Smith's reconstruction explicitly excludes spatial coincidences and individual sharp-time operator fields.
  3. **PROVED (exact finite consumer graph, 43 nodes / 44 AND edges, acyclic).** Statement-locked unique minimal bundles: `OS_BASE` 5 open leaves; `E1_SCALAR` 7; `E1_FRAME` 10; `WIGHTMAN_ALL = EXIST_AXIOMATIC_SU2 = CLAY_SU2` unique 11-leaf bundle `{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}`, 11 singleton cuts; `CLAY_ALL_G` 12 leaves/12 cuts; `GAP_TARGET` 7 minimal bundles and 30 minimal cuts with `H1` open (18 if `H1` is supplied on the quoted Cor.166 tower range); `GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`. Every one of the 11 leaves is load-bearing. Coarse convention: 8 leaves/8 cuts (7 with the Balaban reading package imported).
  4. **PROVED (non-edges / anti-circularity).** The descendants of `AN_FRAME` are exactly `{E1_FRAME, WIGHTMAN_ALL, EXIST_AXIOMATIC_SU2, CLAY_SU2, CLAY_ALL_G}`. `AN_FRAME` is **not** an ancestor of `E_HYP`, `E_WILSON`, `SPECTRAL_GAP`, `GAP_TARGET`, `H1`, `H2_DIAG`, `H2_DIAG_IR`, `BP_LOC_WILSON_TUNING`, `DEF44`, `REG_Z_AC`, `E1_SCALAR` or scalar Wightman reconstruction. There is **no edge** `AN_FRAME → E / mass gap / (H2) / (H1) / BP_loc`. `E_WILSON ⇒ E_HYP ⇔ SPECTRAL_GAP` is one-way. Claiming `WIGHTMAN_ALL → E_HYP` or `E1_FRAME → AN_FRAME` creates a cycle; `AN_FRAME → E_HYP` is a non-source direction.
  5. **PROVED (exact rational/structural certificate).** Deterministic pure-stdlib checker: `PASS=82 FAIL=0 TOTAL=82`, covering line-locked source anchors, graph/bundles/cuts/minimality/direction, exact constants, exact transfer inequalities, critical-exponent thresholds, a strictly decreasing `E` with `liminf R⁴E=0` but `limsup R⁴E=∞`, the trace cancellation `Tr(tX)=0` for symmetric `t` and skew `X`, the bump integration-by-parts identity, and corruption controls.
  6. **Scope.** Source-fidelity audit, exact finite consumer-graph logic, exact rational arithmetic, and audit of emerging consumer cards. **No actual 4D SU(2) Wilson target is proved or refuted:** actual-Wilson frame-list `(AN)`, Hypothesis 10.16, the finite-box seed, `(H2)`, `(H1)`, `BP_loc`, all-field Wightman reconstruction, existence, mass gap and Clay remain **OPEN**.
- **Constants.** `C_* = 1708/25`; `s_seed = 2/137`; `q = C_* s = 3416/3425`; `1−q = 9/3425`; `log(3425/3416) ∈ (0.002631195, 0.002631196)`; `93/20000 > 29/6250 > 23/5000 > log(3425/3416)`; Wall-II `ϖ = min(1/2,1/C_A)/Γ ≤ 1/2` with equality iff `C_A≤2, Γ=1`; `8/(625e²) ∈ (0.0017322, 0.0017323)`; `1/(32e²) ∈ (0.0042292, 0.0042293)`; `m_*^{imp}/m_* = 625/256`; `1/4097 < 2/137`; `log(63/32) ∈ (0.6773988, 0.6773989)`; annulus shell bound `c_0 ≤ 4096` and `c_0·81 = 331,776`; transfer `(r+2)^4 ≤ 16 r^4` for `r≥2` and `≤81 r^4` for `r≥1`. `(AN)` itself has **no numerical constant** besides the exponent 4.
- **One-line public summary.** The frame-list `AN_FRAME` leaf is an annular `liminf R⁴E=0` decay condition, not an anomaly, and it feeds only all-field frame covariance and the existence side of Clay-not Smith `E`, the mass gap, `(H2)`, `(H1)` or `BP_loc`; the bridge card, missing hypotheses, exact constants and emerging consumer-card defects are certified.

---

## 1. Exact source-locked content

**Annular condition (`s08:def-AN`).** `E_{f,𝔅}(R)` is the connected correlation of a stress-tensor-slot probe `τ_z g` at separation `|z|≥R` with the list `f` (vacuum term subtracted). `(AN)` requires `liminf_{R→∞} R⁴ E_{f,𝔅}(R)=0` for every `f` and bounded `𝔅`. Consequences verified exactly:

- `E` is nonincreasing, but `liminf R⁴E=0` does not imply `lim R⁴E=0`. Explicit decreasing witness: `R_j=2^{j²}`, `E(R)=2^{−j−4j²}` on `[R_j,R_{j+1})`; then `R_j⁴ E(R_j)=2^{−j}→0` while `sup_{R<R_{j+1}} R⁴E(R)=2^{7j+4}→∞`.
- Power laws `E=C R^{−p}` give `R⁴E=C R^{4−p}`: decay to 0 iff `p>4`, positive constant at `p=4` (fails `(AN)`), divergence for `p<4`. The decorated critical law `E=C R^{−4}/log(2+R)` satisfies `(AN)` without any power gain.
- The quantifier order is per-`(f,𝔅)`. An all-tests uniform sequence is strictly stronger; a finite rational matrix `a_{k,j}=k/(k+j)` has each row tending to 0 in `j` but `sup_k a_{k,j}>1/2` at every column.

**Ward annulus and cutoff transfer (`s08:annulus`).** Translation invariance + `(W_{K,Q})` + `(AN)` on length-`n` lists imply `S_n((L_X − K^{(n)}(X))f)=0` for all `X∈so(4)`. The annular error is bounded by `c_0(1+R)^4 E_{f,𝔅_X}(R−1)`; along `R=r_j+1` with `r_j^4E(r_j)→0`, this is `(r_j+2)^4 E(r_j)`. Exact factorizations give `(r+2)^4 ≤ 16r^4` for `r≥2` (`16r^4−(r+2)^4=(r−2)(15r^3+22r^2+20r+8)`) and `(r+2)^4 ≤ 81r^4` for `r≥1`. Counting `k∈½Z⁴` in the shell gives the explicit valid `c_0=8^4=4096`; hence `c_0·81=331,776`. The vacuum/bulk cancellation uses `Tr(tX)=0` for symmetric `t` and skew `X` (checked on all 60 basis pairs) and `∫(∂_μω)u_ρ=−δ_{μρ}∫ω` (exact polynomial bump check).

**Theorem `thm:euclidean(iii)`.** Assumes Hypothesis 10.16 for `(ii)-(iv)` (“enters only through F4”), `(SD)` for two-frame lists, and `(W_{K,Q})` + `(AN)` on one-frame-plus-scalars lists. Conclusion: covariance on `C_c^∞(E_n\Δ_n)` for one normalized frame insertion plus scalar fields; `N∈{0,W}`. If `N=0` and all-frame lists satisfy `F1-F2`, `(W_{K,Q})`, `(AN)` on `C_c^∞(E_n\Δ_n)`, covariance extends to all frame lists and derivatives. `s08:rem:singleT` states explicitly that neither side of the `(AN)` correlations for `(iii)` is a scalar word, so scalar-sector clustering/gap gives `(AN)` on scalar lists only; frame-list `(AN)` would follow under `(SD)` only from a spectral gap of the reconstruction from words with at most one frame insertion.

**Scalar-sector reconstruction (`s10:reconstruction-thm`).** Under Hypothesis 10.16 (rate `m>0`) with `(I2)` for scalar covariance, the Wightman axioms hold on `H_0` for the scalar-sector dictionary `D_0`, and the Schwinger distributions are the analytically continued Wightman functions; neither restriction across spatial coincidences nor individual sharp-time operator fields is proved.

---

## 2. Consumer/bridge audit

| Candidate claim | Verdict | Reason |
|---|---|---|
| `AN_FRAME → Smith E (E_HYP)` | no edge / direction error | `E_HYP` is an assumption of `thm:euclidean(iii)` alongside `(AN)`, not a consequence; the seed `E_WILSON/E^+` implies `E_HYP` one-way and `E_HYP ⇔ SPECTRAL_GAP`. |
| `AN_FRAME → mass gap / SPECTRAL_GAP` | no edge | Descendants of `AN_FRAME` are only `E1_FRAME, WIGHTMAN_ALL, EXIST_AXIOMATIC_SU2, CLAY_SU2, CLAY_ALL_G`. |
| `AN_FRAME → (H2), (H1), BP_loc` | no edge | All Wall-II bundles and `GAP_H2` are independent of `AN_FRAME`. |
| `AN_FRAME → E1_SCALAR` or `WIGHTMAN_SCALAR` | no edge | `E1_SCALAR` = `OS_BASE + E_HYP + I2`; scalar Wightman reconstruction is a 7-leaf bypass with no `AN_FRAME`, `SD_FRAME`, `WARD_FRAME` or `SHARP_TIME`. |
| `AN_FRAME alone → E1_FRAME` | false | `E1_FRAME` needs the 10-leaf bundle `OS_BASE(5)+E_HYP+I2+SD_FRAME+WARD_FRAME+AN_FRAME`. |
| `E_HYP`/scalar clustering ⇒ `AN_FRAME` | false as sourced | `s08:rem:singleT`: both sides of the `(AN)` correlation are non-scalar; scalar gap only supplies `(AN)` on scalar-sector lists (`thm:euclidean(iv)`). |
| `AN_FRAME → CLAY_SU2` alone | false | `CLAY_SU2` needs the full 11-leaf existence bundle and a gap bundle; the Clay collapse to the same unique bundle occurs because `E_HYP` already sits in the existence bundle, not because `AN_FRAME` supplies any gap. |
| `AN_FRAME → full all-field Wightman` | conditional only | Only on `C_c^∞(E_n\Δ_n)` for one normalized frame + scalars; all-frame extension needs `AN_FRAME-ALL + F1-F2 + (W) + N=0`; sharp-time fields and spatial coincidences are outside Smith's scalar reconstruction. |

**Shortest chain (statement-locked, 11 open leaves):**
`{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, E_HYP, I2, SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME}` → `OS_BASE` → `E1_SCALAR` → `E1_FRAME` → `WIGHTMAN_ALL` → `EXIST_AXIOMATIC_SU2` → `CLAY_SU2` → `CLAY_ALL_G` (+ `ALL_G_LIFT`). Coarse convention: 8 leaves/8 cuts (7 with the Balaban package imported). Mass-gap side: `GAP_TARGET` = `{E_HYP}` or six Wall-II bundles (30 cuts with `H1` open; 18 under the Cor.166 tower range).

**Missing-hypothesis register (AN_FRAME path):**
1. `AN_FRAME` primary: `(AN)` on lists of one frame insertion + copies of `S` (`∀f∈C_c^∞(D_n;V^{⊗n}⊗C)`, `∀` bounded `𝔅⊂C_c^∞(\bar B_1;Sym²R⁴⊗C)`, `liminf R⁴E=0`, with vacuum subtraction).
2. `AN_FRAME-ALL` extension: `(AN)` and `(W_{K,Q})` on all lists of frame fields + copies of `S`, plus `F1-F2`, on `C_c^∞(E_n\Δ_n)`, for the `N=0` extension.
3. `E_HYP`: Hypothesis 10.16 terminal clustering with rate `m>0`; `E_WILSON/E^+` only one-way sufficient.
4. `SD_FRAME`: `(SD)` for lists with two frame insertions and scalar spectators.
5. `WARD_FRAME`: `(W_{K,Q})` with contact `K` of `F3` in the frame slot on one-frame-plus-scalar lists, tests in `C_c^∞(E_n\Δ_n)`.
6. `I2`: increment-birth/stress input for `thm:ward`/F3 and scalar E1.
7. `OS_BASE`: `B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47`; `BAL_PRINT` imported, `UV_FEAS` constructible (`β_B=1/7`, `0<γ²≤15/(49D')`).
8. `SHARP_TIME`: sharp-time operator fields and restriction across spatial coincidences (explicitly outside Smith's reconstruction).
9. Uniform finite-box bridge (if claimed): uniform-in-cutoff/volume estimate on the frame correlator along the refining family `(a_N,β_N)` to pass from finite periodic boxes to continuum `(AN)`; not proved in Smith; OPEN.
10. Gap side if Clay invoked: `E_HYP` or Wall-II bundle; `GAP_H2 = {H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}`; printed baseline constants `q=3416/3425`, gap `≥ℓ0⁻¹ log(3425/3416) ≈ 0.002631196/ℓ0` (sharpened `>93/(20000ℓ0)` using the exact optimal envelope); Wall-II `m_*^{imp}=ϖ/(16e²ℓ)≤1/(32e²ℓ)≈0.004229228/ℓ`, `m_*=16ϖ/(625e²ℓ)≤8/(625e²ℓ)≈0.001732292/ℓ`, ratio `625/256`.

---

## 3. Errata

- **E1 - `AN` is annular, not anomaly; not analyticity.** Smith's `(AN)` is the Annular condition; `sec08.tex` has 0 occurrences of “anomal”. Analyticity at noncoincident points comes from Wightman reconstruction, not from `(AN)`. The frame-contact anomaly is the contact `K` in the Ward identity (a separate leaf).
- **E2 - “two-frame annulus input” wording.** `(AN)` in `thm:euclidean(iii)` is on lists of **one frame insertion + copies of `S`** (with the stress-tensor-slot probe); two-frame lists are governed by `(SD)`. Correct wording: “annular decay on one-frame-plus-scalar lists”.
- **E3 - “tempered matrix elements / constants of the annulus estimate”.** `(AN)` is a distributional asymptotic on Euclidean `S_{1+n}` with no numerical constants; the spectral-gap-on-≤1-frame-reconstruction form is only a sufficient condition under `(SD)`.
- **E4 - `N=0`/extension collapsed into one leaf.** Split `AN_FRAME-ONE` (primary (iii)) from `AN_FRAME-ALL` (extension: `(AN)` + `(W_{K,Q})` on all frame lists + `F1-F2` on `C_c^∞(E_n\Δ_n)`). Tests across coincidences are not covered.
- **E5 - `liminf`/rate/uniformity overstatement.** `(AN)` is `∀f∀𝔅 liminf R⁴E=0`; it does not give `lim`, `O(R^{-4-ε})`, or a sequence uniform in `(f,𝔅)` or cutoff. Monotone `liminf=0, limsup=∞` witness verified.
- **E6 - scalar gap does not supply frame `AN`.** Scalar clustering/gap yields `(AN)` only on scalar-sector lists; frame-list `(AN)` is an independent assumption of `(iii)`, and follows under `(SD)` only from a spectral gap in the ≤1-frame-insertion reconstruction.
- **E7 - direction/circularity.** `AN_FRAME` is downstream of `E_HYP`, never an input to `E`, mass gap, `(H2)`, `(H1)` or `BP_loc`. Reverse claims create cycles or non-source edges.
- **E8 - finite-torus and toy scope.** On a fixed periodic torus translations wrap, so a literal `liminf_{R→∞}` `(AN)` cannot be a nondegenerate finite-volume identity; only a uniform-in-box bridge to the continuum extraction is meaningful and it is OPEN. Toy/GFF/oscillator/finite-rational results stay model-class; actual 4D SU(2) Wilson `AN_FRAME` is OPEN.
- **E9 - off-by-one and subtraction.** The annulus bound is `c_0(1+R)^4 E(R−1)`, i.e. `(r_j+2)^4 E(r_j)` at `R=r_j+1` (≤`16 r_j^4E(r_j)` for `r_j≥2`, ≤`81` for `r_j≥1`), not `(R+2)^4E(R)`; vacuum subtraction `S_1(τ_zg)S_n(f)` and `Tr(tX)=0` are load-bearing.
- **E10 - emerging consumer cards: first-pass defects fixed and re-audited clean (historical note).** A first-pass snapshot of two emerging bridge cards showed four failed checks out of 106 in one card (unsupported “optimal gap >93/(20000ℓ)” field, wrong witness index `R_12=2^56`, source anchor, `qopt` bracket) and a Python `SyntaxError` traceback in a scope-fence log. Both were fixed after the audit and re-checked: the first card now reports **111 PASS / 0 FAIL**, with report, public report and public submissions; its updated card explicitly lists the `AN_FRAME-ALL` `N=0`/all-frame extension clause and the `C_c^∞(E_n\Δ_n)` test domain (earlier residual note resolved). The scope-fence card now reports **150 PASS / 0 FAIL** with a clean public report and includes the extension clause, non-edges and errata E1-E6. The first-pass failures are superseded and are **not** current defects. A third companion computation had not yet produced a consumer card at latest recheck.
- **E11 - carried convention errata.** The exact Wightman/E1 frontier uses `E_HYP` (Hypothesis 10.16), not the finite-box seed `E_WILSON` (one-way implication only); the statement-locked existence bundle is 11 leaves/11 cuts (coarse 8/8; 7/7 with Balaban imported); `H1` is an open leaf, giving 30 `GAP_TARGET` cuts (18 only under the Cor.166 tower range).

---

## 4. Verification

The checker is pure Python 3 standard library, deterministic, read-only on the paper TeX sources, no network. It verifies 21 line-locked source anchors with 2 anchor corruption controls; 28 graph/direction/minimality checks with 2 dropped-premise controls; 12 exact rational/constant checks with 1 control; 17 annulus/threshold/witness/structural checks with 2 controls. Result: **PASS=82, FAIL=0, TOTAL=82** (exit 0). Peer-card re-audit at `15:45Z`: companion bridge cards **111/0** and **150/0**, both with reports, public reports, cards and public submissions (earlier residual clause omission resolved); first-pass peer failures superseded. All actual 4D SU(2) Wilson targets remain **OPEN**.

**Credits (read-only inputs).** Smith, “Yang-Mills mass gap” (Zenodo 24094979, CC-BY-4.0) for the line-locked definitions and theorems; internal wave consumer contracts for the `E_HYP`/`E_WILSON` split, statement-locked 11-leaf bundle, Wall-I/Wall-II constants and the corrected `H1` counts; no external unlicensed material used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
