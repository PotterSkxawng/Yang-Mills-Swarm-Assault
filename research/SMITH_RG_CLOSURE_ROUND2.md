# SMITH_RG_CLOSURE_ROUND2 - verification round on Remark 4.7, `β_B>0`, and can §4 become rigorous?

**Auditor:** report (auditor), 2026-12-21 (round 2, final round)
**Directory:** `[internal archive]`
**Related outputs:** `SMITH_RG_CLOSURE_AUDIT.md` (round 1), `L10_STATUS.md` (this round).

**Label conventions:** `QUOTE` = verbatim from target/secondary transcription (locator given); `PROVED` = re-derived/checked here; `PROOF SKETCH WITH GAPS`; `CLAIMED`; `OPEN`; `RED FLAG`.

---

## 0. Bottom line of round 2

1. **Remark 4.7 reading is corroborated (not yet print-verified).** Accessible secondary transcriptions (elvin40/yang-mills notes, page-image-tagged; Liu Zenodo preprint) and search-indexed Springer snippets indicate:
   - CMP 119 (1988) Theorem 1 (p.262) is **stated** under the literal two-sided `(0.31)` (misnumbered “(I.0.33)”), not merely `g_k∈]0,γ]`;
   - CMP 119 p.255-256 prints the cross-scale comparisons `(2.6)-(2.9)`; p.263 prints the summation estimate `(2.46)`; the proof of Theorem 1 works from these (plus smallness) and uses literal `(0.31)` directly only for an alternative, **not adopted**, threshold `ε_0` (CMP 119 p.248 per elvin; Smith cites p.246 - page mismatch to check).
   - The 19 cross-scale uses in CMP 119/LF1/LF2 identified by the elvin sweep are covered by `(2.6)-(2.9)` + summation, i.e. by Smith's Prop 4.30 bounds (`g_m≤(1+β_B)g_n`, `g_n≤(1+β_B)(n−m)^{1/2}g_m`, `u_m≥u_n+½A_L(n−m)−2E`, summation inequality). Smith's upper half of `(0.31)` + lower half on windows `≥n₀` suffice for those; literal lower half on last `n₀` steps is **not** needed per that sweep.
2. **`β_B>0` is printed in CMP 119 p.255 `(2.6)`** (secondary transcription: “β_0 > 0 can be chosen arbitrarily small, if g is sufficiently small”); LF2 p.389 uses `β_0=1/7` (search-indexed). Smith's `β_B∈(0,1/7]` is consistent. The gap is in Smith's **formal statement** of `(B4)` / Lean `B4C` (`0 ≤ β_B`) and `RGIn.hβB`; add `0<β_B` with citation. This turns `β_B>0` from an unexplained extra input into a recorded printed property (subject to print verification).
3. **§4 can become rigorous in principle, conditional on:**
   (a) completing/verifying the §4.5 one-loop chain (Lemmas 4.18-4.21, Prop 4.23; Lean partial/named inputs; ledger admits `HeadInput.lh7` identification with `b_j=c[log Z^{(j)}]` not made) - or substituting an independently verified one-loop theorem;
   (b) a human line-by-line print check of Remark 4.7 (CMP 119/LF1/LF2, finite powers `p`/constants, page 246 vs 248) and recording `β_B>0`;
   (c) statement lock on `b_j` step-dependence and finite exponent list in `(2.6)-(2.9)`;
   (d) for the existence half beyond containment: verifying the (B5)/(B6) readings (Lemmas 4.5, 4.6, 4.34), Sections 5-11, and the named inputs `(I1)`, `(I2)`.
4. **L10 separation (see `L10_STATUS.md`):**
   - **Literal L10** (compute second-order flow, prescribed two-loop initial coupling, forward derived-flow containment) = **OPEN**; Smith §4 does not do this (remainder bound `O(g² log²⁰)` + exact shooting).
   - **Containment obligation** (existence of uniformly contained shooting trajectory; what LF2 Thm 1 needs) = **CLAIMED / PROOF SKETCH WITH GAPS**, credible; core uses only Balaban (B1)-(B3) as printed; no circularity; exact shooting inside admitted set `S_N` avoids the clamped-history domain gap; one-loop value matches independent Liu computation (`11/(3π²)` for SU(2)).
   - **UV-transfer** = **CLAIMED / strongly corroborated reading**, still needs print line-check; not a published referee-verified closure.
5. **Prize-eligible existence proof remains blocked** primarily by the mass-gap/crossover seed `E` (and scope gaps for Wightman/E1/E4 beyond partial OS), not by L10 alone; full list in `L10_STATUS.md` §5. Smith's §4 core does not touch `E`.

---

## 1. What was attempted / access log (2026-12-21)

**Goal:** verify Smith Remark 4.7 (`s03:rem:B4coupling`) and `β_B>0` against accessible Balaban RF I/II/LF1/LF2 sources, and assess rigor of §4 closure.

**Direct PDF access attempts (paywalled/blocked):**
- `scispace.com/pdf/large-field-renormalization-ii-...pdf` and `.../renormalization-group-approach-to-lattice-gauge-field-...pdf`: HTTP 403 (curl) / AWS WAF challenge page (webfetch); no PDF obtained.
- `projecteuclid.org/download/pdf_1/euclid.cmp/...` and article `.pdf`: HTTP 200 text/html Incapsula challenge (“ROBOTS NOINDEX”/iframe), not PDF.
- `link.springer.com/content/pdf/10.1007/bf01217741.pdf`: HTTP 200 HTML “Client Challenge” (Cloudflare/JS), not PDF.
- `dml.mathdoc.fr`: TLS handshake failure with local curl; no download.
- **No local library/print copy used; no paywall bypass attempted.**

**Accessible sources actually examined:**
1. **Search-indexed publisher text / metadata** via `websearch`:
   - CMP 109 (1987) DOI `10.1007/BF01215223`: abstract, intro OCR incl. Theorem 1, Theorem 2, Theorem 3; (0.18)/(0.20) snippets.
   - CMP 116 (1988) DOI `10.1007/BF01239022`: abstract/metadata, a proof snippet (2.39)-(2.41).
   - CMP 119 (1988) DOI `10.1007/BF01217741`: metadata; a large indexed text block (partly mixed with LF2 proof text in the search return; treated cautiously, used only for quotes independently corroborated).
   - LF1 (1989) DOI `10.1016/...`/Project Euclid metadata, DOI `10.1007/BF01257412`.
   - LF2 (1989) DOI `10.1007/BF01238433`: indexed abstract/introduction with full Theorem 1 and “has not been published yet…” passage; indexed proof pages including β_0=1/7 line and `(1.79)-(1.95)`.
   - `yangmills.qft.org` work/assessment/claim pages for CMP 109, 116, 119, 122: scope notes (selected sections read by that project, not full proofs).
2. **Secondary unrefereed sources downloaded and read:**
   - **Dylan Z. Liu**, *The one-loop coefficient in Bałaban's coupling constant flow for four-dimensional lattice gauge theory*, Zenodo record 23970218 (DOI 10.5281/zenodo.23863018), `liu_coupling_flow.pdf` (25 pp.). Unrefereed preprint; not human-vetted here; has explicit statements/hypotheses `(H1)-(H3)` and references to Balaban CMP 109, 116, 119, LF1, LF2. Downloaded and text-extracted (`liu_coupling_flow.txt`).
   - **elvin40/yang-mills** GitHub repo (`https://github.com/elvin40/yang-mills`), README + selected `notes/` files downloaded to `elvin_notes/`. AI-generated, explicitly “has not been satisfactorily vetted”; nevertheless `BALABAN_EXCERPTS.md`, `SOURCES_BOOKKEEPING.md`, `SOURCES_UW_SWEEP_119.md`, `THEOREM2_PROOF_v4.md` contain page-tagged transcriptions (`[IMG]`/`[V]`) of CMP 119 pp.255-263, 248, 262, LF2 p.389, CMP 122 I/II bound uses. **Treat as lead/secondary transcription only; no page-image was independently viewed by me.**
   - `GAP_SPEC.md` §1.5 (already in round 1) for LF2/CMP 109 quotes.
3. **Lean deposit (round 1, re-read excerpts):** `paper_src/gen/{companion_sec03,ledger,sec03}.tex`, `lean_src/Existence/{Increments1,TwoLoop,Head_1,MGw_8,Main10_1,Continuity}.lean`.

---

## 2. Verification findings: Remark 4.7 and `β_B>0`

### 2.1 Exact source map (to avoid Smith/Balaban reference confusion)

| Smith label | Balaban paper | Key content |
|---|---|---|
| [Bal87] (CMP 109) | Renormalization group approach… I (1987), 249-301 | Theorem 1/2/3; recursion (0.18)/(0.20); **(0.31) p.259**; inductive assumptions (1.1)-(1.22) p.263-264 |
| [Bal88a] (CMP 116) | RG approach… II. Cluster expansions (1988), 1-22 | B5 cluster expansion details; no (0.31) |
| [Bal88b] (CMP 119) | Convergent renormalization expansions… (1988), 243-285 | **large-field complete densities; Theorem 1 p.262 assumes `(I.0.33)`=(0.31)**; comparisons **(2.6)-(2.9) pp.255-256**; summation **(2.46) p.263**; alternative `ε_0` p.248 |
| [Bal89a] (CMP 122 I) | Large field renormalization I (1989), 175-202 | basic R step; cross-scale uses of (2.6)-(2.9) |
| [Bal89b] (CMP 122 II) | Large field renormalization II (1989), 355-392 | Theorem 1 conditional on `g_j∈]0,γ]`; proof uses CMP 119 & cross-scale comparisons; p.389 β_0=1/7; says Thm 2 proof unpublished |

This is consistent with Liu's reference list ([7]=CMP 109, [8]=CMP 116, [9]=CMP 119, [10]=LF1, [11]=LF2) and with Smith's [Bal87], [Bal88b], [Bal89b] citations (except Balaban's own misnumbered `(I.0.33)` / `[II]` citations).

### 2.2 CMP 119 Theorem 1 printed hypothesis vs proof requirement

`QUOTE` (elvin `BALABAN_EXCERPTS.md` 119-11, tagged [IMG]; echoed in `THEOREM2_PROOF_v4.md` §1.2):

> “There exist constants … such that if the sequence of coupling constants `{g_k}`, determined by the recursive renormalization group (Callan-Symanzik) equations (0.18), (0.20) [I], satisfies the inequalities (I.0.33), then the sequence of densities `{ρ_k}` … satisfies all the inductive assumptions.”

`(I.0.33)` is Balaban's misnumbered reference to `(0.31)` in CMP 109 (p.259; CMP 119 p.248 OCR says “(0.33) [I]”; no (0.33) exists). So the **printed statement** of CMP 119 Theorem 1 does assume literal (0.31), which Smith's Theorem 4.8 does not prove in full (no lower half on last `n₀` steps without additive `−2E`). This confirms the starting point of Remark 4.7 and is the `RED FLAG` if no reading is allowed.

But the **proof** of CMP 119 Theorem 1 (per elvin's page sweep and `THEOREM2_PROOF_v4.md` §1.2/§1.4, and consistent with Smith's Remark 4.7) uses:
- `(2.6)` p.255: `g_n ≤ (1+g_n²β′(n−m))^{1/2}g_m ≤ (1+g_n²β′)^{1/2}(n−m)^{1/2}g_m ≤ (1+β_0)(n−m)^{1/2}g_m`, `g_m ≤ (1+β_0)g_n` (n>m), **`β_0>0` can be chosen arbitrarily small if `g` is sufficiently small**;
- `(2.7)`-`(2.9)` p.256: log/`ε_j`/`R_j` consequences;
- `(2.46)` p.263: `Σ_{j≤n} g_j^{κ_0} ≤ g_n^{κ_0−6}` for `κ_0≥7`, `g` small;
- plus standard smallness constants.
Literal `(0.31)` is used directly only in the non-adopted alternative `ε_0` on CMP 119 p.248 (Smith says p.246): `QUOTE` (elvin 119-1 [TXT]): “its upper bound coming from the inequality (0.33) [I], i.e., we take `ε_0 = g_0A_0(log γ_0^{−2})^{p_0}`, `γ_0^{−2}=γ^{−2}+β log ε^{−1}`”. `THEOREM2_PROOF_v4.md` §1.4 explicitly: “Literal (0.31) is not needed for Theorem 1 … used directly in one place only, the alternative choice of ε_0 in CMP 119 p. 248, which Balaban does not adopt.”

**Important caveat:** the elvin sweep (`LEMMA_DPRIME_SWEEP`) is a grep over all 12 Balaban files plus page images for non-single-scale hits; it reports 19 cross-scale uses in CMP 119/LF1/LF2 and says all are covered by `(2.6)-(2.9)` + summation + smallness, but its own caveats say “not a line-by-line read”, only 4 of 19 rows second-read, and several printed items unchecked. I did **not** independently view page images or read the full proofs. So the reading is **corroborated but not print-verified**.

### 2.3 Does Smith prove the needed properties?

Smith Prop 4.30 (`sec03.tex:2679-2730`) from band of Thm 4.8(ii):
- `QUOTE` (eq. (s03:eq:compare)): `g_n ≤ (1+D'g_n²(n−m))^{1/2}g_m ≤ (1+β_B)(n−m)^{1/2}g_m`, `g_m ≤ (1+β_B)g_n` for `n>m`. **Matches CMP 119 (2.6)** if `D'γ²≤(1+β_B)²−1`, `2Eγ²≤1−(1+β_B)^{-2}` (Smith's (4.28)).
- `QUOTE` (eq. (s03:eq:oldR)): `Σ_{j≤n} g_j^{κ_*} ≤ (γ²+C_{κ_*})γ⁴ g_n^{κ_*−6}`; **matches (2.46)** with `κ_*=κ_0≥7` and small `γ` (Smith condition `(γ²+C_{κ_*})γ⁴≤θ_B` and `θ_B` allowance; note constants differ from Balaban's absolute `R_1`, but only `θ_B` allowance needed per Remark 4.7).
- upper half of (0.31) at every step + lower half on windows `m≥n₀=⌈8E/A_L⌉`; comparison `g_m≤(1+β_B)g_n` for all pairs is *stronger* than literal lower half on short windows for the needs identified in the sweep (it gives `u_m≥u_n+β(n−m)−D'` with `D'=2E` for all `m<n`: `u_m−u_n ≥ ½A_L(n−m)−2E`). This is `(P-low)` in elvin `THEOREM2_PROOF_v4.md` §1.2; its `(S)` smallness condition is Smith's `4Eγ²≤1`/etc.
- Summation inequality from Theorem 4.8(iv) power sum (`Σ_{j≤n} g_j^{κ_*} ≤ g_n^{κ_*} + C_{κ_*} g_n^{κ_*−2}`); no lower half of (0.31) on last `n₀` steps required.

**Minor details to pin:**
- `(2.7)` uses powers `p` (“where p is a positive integer” per transcription). Need the finite set of exponents Balaban actually uses (`p_0,p_1,q_0,q_1,r,...`) and choose `β_B,γ` so `(1+β_B)^p`/`(1+β_B)^{β_B}` factors are absorbed; the secondary notes say no printed step needs `β_0→0`, but “p positive integer” must not be read as all integers simultaneously. `QUOTE` (elvin `THEOREM2_PROOF_v4.md` §2.3 caveat (2)): “Similar inequalities hold for other constants, which will be introduced later” (CMP 119 p.256) is located; it does not name `α_0/α_1`. `β_0` must be fixed before `γ`.
- Page mismatch: Smith says p.246 for alternative `ε_0`, elvin says p.248. Check print.
- Smith Remark 4.7 says `(0.31)` is “cited there as (I.0.33)” - confirmed for CMP 119 Theorem 1; LF2 also has slip citing `(0.31) [II]` (it is in CMP 109 [I]); harmless for logic.

### 2.4 `β_B > 0`

- Elvin `BALABAN_EXCERPTS.md` 119-4 ([IMG]) and `SOURCES_BOOKKEEPING.md` §5b ([V]): CMP 119 p.255 after (2.6): “where n > m, and `β_0 > 0` can be chosen arbitrarily small, if g is sufficiently small.” `SOURCES_BOOKKEEPING.md` grades A12 corrected (page: p.255), order `β_0` before `g` confirmed.
- LF2 p.389 search-indexed text: “(for example, take β_0 = 1/7, then this means that …)”; elvin 122II-11 quotes with `β_0=1/7`.
- Smith's final proof of Thm 4.8 (`sec03.tex` ~3995 ff.) `QUOTE`: “for (4.28) because β_B > 0 and θ_B > 0 make its right-hand sides positive; with β_B = 0 its first condition, D'γ² ≤ 0, would fail for every γ > 0.”
- `lean_src/Existence/Main10_1.lean:29-30` `QUOTE`: “`β_B > 0` and `c_G log L > 0`. With `β_B = 0` (which (B4) as printed allows) the condition `D'γ² ≤ (1 + β_B)² − 1` of (s03:eq:gammaUV) cannot hold for `γ > 0`.” This “(B4) as printed allows” refers to Smith's formal `B4C` package (`Main10_1.lean:93`: `0 ≤ c.βB`), **not** to the original CMP 119 (2.6) printed sentence (per secondary transcription).
- **Finding:** add `0 < β_B` to Smith's Balaban `(B4)`/`B4C` with citation to CMP 119 p.255 (2.6) (and LF2 p.389 β_0=1/7), instead of carrying `hβB` as an unmotivated extra input. Subject to print verification of the p.255 sentence. Then Prop 4.30's `γ` exists; fix `β_B` before `γ` and ensure finite exponent conditions (above).

### 2.5 Related 2026 independent claims (leads, not authorities)

- **Liu (Zenodo 23970218, unrefereed):** proves Theorem 2 from Balaban's inductive assumptions + `(H1)` continuity of β_{j+1} in history, `(H2)` `|β_{j+1}−β^{(1)}_{j+1}|≤C_1 max g_i`, and `(H3)` IR regulator comparison (Theorem 8.3 claims `(R3)`, Corollary 7.19 claims Cor 7.19). `QUOTE` abstract: “It suffices that the cumulative one-loop coefficient f_k satisfy |f_k − b₀ k log L| ≤ C; the coefficients of the individual steps need not be positive.” His Theorem 3.1 uses Brouwer with `S` box; comparable in structure to Smith Prop 4.9/4.27; his `b₀ = 11/(3π²)` for SU(2) matches Smith `c_G=11N_ρC_A/(24π²T_ρ)` at SU(2) fundamental (`11/(3π²)`). Not audited here; (H3) proof is a large analytic step; unrefereed.
- **elvin40/yang-mills repo (AI-generated, README disclaimer):** weak Theorem 2w at L=13 conditional on `(H2)` interval certificate (branch-and-bound, `native_decide` trust), Balaban source readings, and fixed-level inputs; not human-vetted. Its notes explicitly document a **history-domain gap** in their clamped shooting: “the clamped shooting evaluates β on histories outside Balaban's domain … the clamp proof is valid only under the cube hypothesis, which Balaban does not supply” (`THEOREM2_PROOF_v4.md` §2.4 L5). **Smith's Prop 4.27 exact shooting is the non-clamped variant (uses `S_N` closed, ray `[γ^{-2}+ND',∞)⊂S_N`, `u_*∈S_N`, IVT on `[u_*,v]⊂S_N`), so it avoids that specific gap.** Good point in Smith's favor.
- Neither changes the published-record L10 grade; both are leads/corroboration.

---

## 3. Can Smith §4's closure become rigorous? (assessment)

### 3.1 Yes, via a concrete verification programme

For the **containment obligation**:
1. **Verify the §4.5 one-loop chain** (Lemmas 4.18-4.21, Prop 4.23, Thm 4.24) line-by-line or finish Lean: current Lean statuses `s03:lem:LH2` bridge/named, `s03:lem:fixeddepth` named, `s03:lem:LH7` partial, `s03:prop:pairs` named, `s03:thm:head` built only from `HeadInput` (taking `lh7` conclusion as a hypothesis); ledger says identification of `HeadInput.lh7` with second-moment `b_j=c[log Z^{(j)}]` “not yet made”. No concrete error found; value `c_G` corroborated by Liu for SU(2). This is the largest remaining verification task; it is finite/well-posed analytic determinant/heat-kernel work (not a new physics idea).
2. **Statement lock on constants/uniformity:** `b_j` coupling-independent but step-dependence unstated; if scale-invariant then Thm 4.24 forces exact `b_j=c_G log L` and `E` is a loose bound (round 1 F8). Pin `β_B` smallness/finite exponent list for `(2.7)-(2.9)`; ensure `γ` smallness conditions of Props 4.30-4.32 are compatible and `β_B` fixed before `γ`.
3. **Shooting/continuity:** Prop 4.12 continuity in history is proved via fixed-torus continuity + uniform torus limit; Prop 4.27 exact shooting stays in `S_N`. No gap found; formalize if desired. Smith avoids elvin's clamped-history L5 issue.

For the **UV-transfer**:
4. **Print line-by-line audit of Remark 4.7** in CMP 119 (especially Sect. 2-3 proof of Thm 1 and all uses of (0.31)/(2.6)-(2.9)/(2.46)), LF1 (CMP 122 I) and LF2 (CMP 122 II), against the property list Smith proves. Check the finite exponent constants and the p.246/p.248 alternative `ε_0`; verify no use of literal lower half on last `n₀` steps outside `(P-low)`. If positive, upgrade Remark 4.7 from “reading” to a verified lemma in the trust base; optionally add a formal “(B4)-under-(2.6)-(2.9)” interface. If negative, Smith needs literal `(0.31)` lower half on last `n₀` steps, which he does not prove (would require eventual positivity of individual increments, open; not even his band/window sums give it).
5. **Add `β_B>0`** from printed CMP 119 p.255 to Smith's Balaban package / Lean `B4C` (currently `0≤β_B` and `RGIn.hβB`). Subject to print check.

For the **existence half beyond L10**:
6. Verify (B5)/(B6) readings Lemmas 4.5 (added families, explicitly “not part of the printed statement”), 4.6 (reserve induction enlarged cost), 4.34 (fading memory); check Remarks 4.3/4.4/4.6; these are used for marked families/fixed-box and downstream.
7. Independent line-by-line audit of Sections 5-11 (300 pp; 44 Lean bridge/7 partial/1 Balaban; Appendix A open glue) and named `(I1)`, `(I2)`.
8. Statement-fidelity fixes: finite vs countable `F`, `c_G` tied to group data in Lean, group simplicity/custom `CompactSimple`, `Package` only (B1)-(B4) vs (B1)-(B6), Lean deposit missing `UnitA/UnitB`/`Native*` and not buildable; no mass-gap Lean.

### 3.2 What this means for the verdict

- **Round-1 verdict stands, with one upgrade and one downgrade:**
  - **Upgrade:** `β_B>0` is very likely printed in CMP 119 (2.6) (secondary), not an independent extra mathematical hypothesis; Remark 4.7 reading is corroborated by accessible secondary transcriptions/sweeps and matches the `(2.6)-(2.9)+summation` properties Smith proves. Smith's exact shooting inside `S_N` avoids the clamped-history domain gap found in another 2026 attempt.
  - **Still not rigorous / downgrade from any “closed” reading:** no direct print verification of CMP 119/LF1/LF2 proofs; secondary sources are unrefereed (one AI-generated); §4.5 one-loop chain is not fully formalized/line-verified; literal L10 remains OPEN; published-record grade unchanged.
- **Can §4's closure become rigorous?** **Yes, conditionally:** if (i) §4.5 is fully verified, (ii) Remark 4.7 + `β_B>0` pass a human print audit, (iii) statements/constants are locked, then Theorem 4.8(i)-(iv) is a rigorous containment theorem and Theorem 4.8(v) (UV stability along the trajectory) follows under the verified reading of Balaban's large-field theorem. This would make Smith's existence chain's coupling-flow link rigorous **relative to Balaban's printed (B1)-(B3)** and the audited reading of (B4); it still leaves the rest of the existence proof conditional on `(I1)`, `(I2)`, (B5)/(B6) readings and unverified Sections 5-11, and the prize blocked by `E`/mass gap.

---

## 4. Exact remaining inputs for prize-eligible existence proof (cross-reference)

Full list in `L10_STATUS.md` §5. Compact version:

**For containment/L10 (published Balaban chain):**
- verified one-loop coefficient theorem in Balaban's scheme (Smith §4.5 or equivalent; Liu unrefereed);
- print-verified Remark 4.7 reading (CMP 119/LF1/LF2 proof uses (2.6)-(2.9)+summation);
- `β_B>0` recorded from CMP 119 p.255 (2.6) (secondary) - add to B4/Lean;
- exact shooting/continuity with admitted-history domain (Smith Prop 4.12/4.27; verified logic; formalization optional);
- finite exponent constants in (2.7)-(2.9); `b_j` statement lock; `L≥13` odd, `h≥h_1`, all compact simple `G`.

**For the full Clay result along Smith's route:**
1. **Seed `E`** (`D_N(h;ℓ₀)≤2/137` ∀N≥K, admissible `ℓ₀`, dyadic sides `ℓ_N=2^{j_N}ℓ₀`, `N2^{-j_N}→0`; equivalent cutoff-uniform gap + thermal/centre-flux confinement on one box). **OPEN - the IR/crossover problem; blocks mass gap, continuous O(4) covariance `E1`, clustering `E4`, Wightman reconstruction.**
2. **`(I1)`** OPE joining-scale local-norm assertion (Remark 7.23).
3. **`(I2)`** increment-birth bound (IB) Prop 8.35 (stress tensor/FT).
4. **Balaban readings:** (B4) Remark 4.7; (B5) Lemma 4.5; (B6) Lemmas 4.6, 4.34; Remarks 4.3/4.4/4.6; `β_B>0`.
5. **§4.5 one-loop chain verification** (Lemmas 4.18-4.21, Prop 4.23, Thm 4.24).
6. **Sections 5-11 independent audit** (uniform sources, local fields, OPE, stress tensor, Euclidean covariance, OS Hilbert space, nontriviality).
7. **Scope fixes for Clay:** subsequential limit; Wightman/E1/E4 only scalar sector or conditional on extra `(SD,WK,Q,AN)`; full local field content; mass gap finite (`Δ<∞` via nontriviality).
8. **Lean trust base if Lean claimed:** 132 results 80/44/7/1; 45 bridge items (B16/report/P12/S1); 32/132 placeholder outline pins; missing modules/not buildable; zero mass-gap Lean. Not prize-eligible as deposited.

**Not needed for containment alone:** (B4)/(B5)/(B6) readings, `β_B>0`, `E`, `(I1)`, `(I2)`, literal (0.31) lower half on last `n₀` steps (under verified reading).

---

## 5. Next tasks (recommended priority)

1. **T1 (print access):** obtain library/print copies of CMP 109 pp.249-301 (Thm 2 p.259, (0.31)); CMP 119 pp.243-285 (pp.246-248, 255-263, proof Thm 1); CMP 116; LF1 (CMP 122 I) and LF2 (CMP 122 II) pp.355-392. Human line-check: Remark 4.7 list; `β_0>0` sentence; finite powers `p`; alternative `ε_0` page; any use of lower half (0.31) outside (2.6)-(2.9)+summation. Produce page scans/hashes in own dir; update `B4_READING_VERDICT.md`.
2. **T2 (§4.5):** complete/verify one-loop chain; check Lean `HeadInput.lh7` bridge and `b_j` step-dependence/exact identity; compare with Liu's independent determinant computation.
3. **T3 (formal package):** add `0<β_B` to Balaban B4/B4C with CMP 119 p.255 citation; add a lemma `E_2.6_2.9` deriving (2.7)-(2.9) from Prop 4.30 comparisons for the finite exponent list; fix `b_j` statement; separate `Thm 4.8(v)` into “(B4) as read” hypothesis.
4. **T4 (existence):** specialist verify Lemmas 4.5, 4.6, 4.34 / Remarks 4.3,4.4,4.6 (B5/B6 readings) and Sections 5-11; keep `(I1)`,`(I2)` explicit.
5. **T5 (mass gap):** unchanged; seed `E`/crossover is the real prize bottleneck. WP2 spectral certificate remains independent.

---

## 6. Artifacts in this directory (round 2)

- `liu_coupling_flow.pdf` (Zenodo 23970218), `liu_coupling_flow.txt` (pdftotext extraction), `liu_record.json`.
- `elvin_notes/` (downloaded raw notes from `elvin40/yang-mills` main branch: `BALABAN_EXCERPTS.md`, `BALABAN_EXCERPTS_CHECK.md`, `BALABAN_THM2_STATUS.md`, `TRUST_LEDGER.md`, `SOURCES*.md`, `THEOREM2_PROOF_v4.md` etc.; AI-generated/unvetted).
- `elvin_tree.json` (repo file list).
- Web fetch outputs not persisted as clean copies except as quoted above; no paywalled PDF obtained.
- `L10_STATUS.md` (status separation + remaining inputs).
- `SMITH_RG_CLOSURE_AUDIT.md` (round 1), `SMITH_RG_CLOSURE_ROUND2.md` (this file).

## 7. Limitations / honesty

- **I did not view page images of any Balaban paper.** All page-level quotes from Balaban other than search-indexed publisher text come from secondary transcriptions (elvin40 repo; Liu preprint; GAP_SPEC). Some page numbers quoted by Smith differ from secondary (p.246 vs p.248); could be OCR/offset/edition; verify on print.
- Search-indexed text is OCR-noisy; I used only passages legible and corroborated across at least one independent source (e.g., LF2 p.355 quote corroborated by GAP_SPEC, Springer indexed text, Liu; CMP 109 Thm 2 corroborated by GAP_SPEC and Springer indexed text; (2.6)/(2.46) only from elvin + Smith's Remark 4.7 wording, so weaker).
- The elvin40 repo is AI-generated and self-disclaims vetting; its `[IMG]/[V]` tags are claims, not my verification.
- Liu (2026) is an unrefereed preprint; its Theorem 8.3/large analytic argument was not audited; I only used its reference mapping, its explicit recognition of Balaban p.264/p.355, its `b_0` value, and its structural theorem (cumulative one-loop + continuity ⇒ shooting).
- I did not prove or refute the literal two-loop computation; no statement here should be cited as proof of L10 in the published literature.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
