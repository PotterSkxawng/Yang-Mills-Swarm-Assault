# L10_RECONCILIATION - report's human upgrade of Smith §4.5/containment vs earlier audits and the named Balaban inputs

**Working directory / all outputs:** `[internal archive]`
**Companions here:** `reconcile_checks.py`, `reconcile_checks_output.txt`, `rerun_audit45_checks_output.txt`.

**Labels (strict):** `QUOTE` = verbatim with locator; `PROVED` = re-derived/checked here under explicitly named conditional inputs when stated; `PROOF SKETCH WITH GAPS`; `CLAIMED`; `OPEN`; `RED FLAG`; `NUMERICAL` = finite numerical corroboration only, never a proof.

**Access limitation (`RED FLAG` for any "print-verified" claim).** No print copy or PDF of any Balaban paper is in the workspace; the paywalled publisher endpoints for CMP 109/122 were blocked in report round 2. Smith's TeX/PDF is the only available primary text for Smith. All Balaban checks below use available **secondary** transcriptions: the elvin40/yang-mills notes (AI-generated, page-image-tagged `[IMG]` but explicitly unvetted; `[internal archive]`), search-indexed Springer snippets recorded in `GAP_SPEC.md`, Liu's unrefereed preprint, and E. Sussman's unrefereed `BALABAN_CORE.tex` / `balaban_proofs/` notes (`[internal archive]`). None is a substitute for a print line-check.

---

## 0. Bottom line

1. **No conflict; report's upgrade is consistent with the Smith TeX and with earlier audits.** Earlier audits (report round 1/2) found **no mathematical error** in §4.5 but had not line-audited it and called it the largest remaining verification task. report line-audited `sec03.tex:1228-2482`, confirmed the current TeX already contains the uniform-depth and Hilbert-Schmidt repairs (stale in the Lean ledger), and found no algebraic gap. report re-read the key lemmas/repairs and re-ran report's check script: output is **identical** (`rerun_audit45_checks_output.txt`).
2. **§4.5 one-loop chain: `PROVED` (conditional, human-proof level; not print-verified).** Conditional on Theorem 4.1**(B1)-(B3)** as restated in Smith and the external identities of **Bal85a (15), Bal85c, Bal87** listed below. Caveats retained: (i) those external inputs are **not print-verified**; (ii) report checked Lemma 4.22's O1-O4 *structure, repairs, constants and inputs*, not every line of its 340 lines; (iii) Lean remains partial/bridge.
3. **Containment obligation, Theorem 4.8(i)-(iv): `PROVED` (conditional, human-proof level).** Chain: Prop 4.15 remainder + Thm 4.24 one-loop sum + Prop 4.12 continuity + Lemmas 4.25-4.29/Prop 4.27 shooting. Uses only (B1)-(B3) plus Smith's §4 analysis; **no (B4)/(B5)/(B6)**. Exact shooting stays inside `S_N` (avoids the clamped-history gap). Not unconditional: print check of external inputs, Lean certificate, `b_j` statement lock.
4. **External inputs:** all `\cite[...]{Bal85a|Bal85c|Bal87}` locators in §4.5 match report's list (script check). Secondary sources corroborate most of them (Bal85a (15); Bal87 (0.11)-(0.12),(0.14)-(0.17),(1.3)-(1.5),(1.20)-(1.22),(5.37)-(5.43), Thm 3; Bal85c (3.7),(3.10),(3.12),(3.16)-(3.24),(3.102),(3.115),(3.55)-(3.59),(3.78)-(3.81), Thms 3.1/3.11). **Not found in any available transcription and needing print check:** Bal85c (3.116)-(3.117); Bal87 (2.2)-(2.11) (only (2.12)-(2.15) checked); Bal85d (63) (walk expansion in (B3)(c)); B1 compatibility/analyticity (Bal87 (2.2)-(2.3), Bal85b). New finding vs report: **(B2)'s citation range "Theorems 3.1-3.12" is over-broad** (§4.5 uses only Thms 3.1-3.3, 3.11), and the block-inverse kernel bound **(3.132) p.422 is printed without proof** (per Sussman's note `BP_PBG_3132`, which supplies a proof); if B2 is relied on literally for `C^{-1}`/`(C')^{-1}`, that is a printed-but-unproved sub-input.
5. **Literal L10 remains `OPEN`** (and the published-record grade remains INCOMPLETE). report changes none of: no second-order coefficient, no prescribed two-loop initial coupling, no forward invariant-region "by the derived flow" proof. Smith's Prop 4.15 is `O(g²(1+\log(1/g))^{20}) = O(u^{-1}\log^{20}u)`, **not** an `O(u^{-2})` two-loop statement (report: order too coarse, no `c_*` extracted). Exact shooting is a different (sufficient for UV-stability) theorem.
6. **UV-transfer / `β_B>0`: unchanged** - `CLAIMED` / strongly corroborated from secondary transcriptions (CMP 119 (2.6)-(2.9), (2.46); `β_0>0` at p.255; LF2 p.389 `β_0=1/7`), still needing a human print line-check; add `0<β_B` to Smith's (B4) and Lean `B4C`/`RGIn`.
7. **Lean and the prize are untouched.** "Lean verified" for §4.5 remains false (`LH2` bridge, `fixeddepth` bridge, `LH7` partial, `pairs` bridge; `ops` absent from companion table and listed "not used"; Prop 4.9/Thm 4.24 consume `HeadInput.lh7`, whose identification with `b_j=c[\log Z^{(j)}]` is not made; no rebuild). Mass-gap seed `E`, `(I1)`, `(I2)`, §§5-11 and the Clay statement remain open.

---

## 1. Reconciliation with earlier audits

| Item | report before report | report finding | report reconciled status |
|---|---|---|---|
| Location of §4.5 | `sec03.tex` §4.5 (not `sec04.tex`, which starts §5) | `sec03.tex:1228-2482`; labels Lem 4.16-4.24 confirmed (report script) | Same. `sec04.tex` begins §5. |
| §4.5 one-loop chain (LH2, fixeddepth, LH7, heat, ops, pairs, Thm 4.24) | `PROOF SKETCH WITH GAPS / NOT FULLY FORMALIZED`; "no concrete error found"; not independently line-audited | Line-audited; no algebraic error, no hidden depth/torus constant, no unlisted internal gap; deterministic/heat checks pass | **`PROVED` (conditional, human line audit)**; O1-O4 structural audit not every estimate; external Balaban inputs not print-verified; Lean still partial/bridge |
| Current-TeX vs Lean ledger | Ledger noted old `χ_yw` Hilbert-Schmidt defect ("not ported") and depth-uniformity left | Current TeX has cutoff/uniqueness repair L1436-1438; uniform Step 5a L2202-2296; corrected trace Hilbert-Schmidt L2355-2372; uniform constants L2381-2383 | **Ledger is stale; current TeX contains the repairs.** No Lean rebuild; ledger statements about the paper TeX should not be used as current |
| Containment Theorem 4.8(i)-(iv) | `CLAIMED / PROOF SKETCH WITH GAPS` - credible conditional on (B1)-(B3) and §4.5 | Upgraded to human-proof complete conditional | **`PROVED` (conditional, human)** on (B1)-(B3) + §4.5; external print check + Lean + `b_j` lock remain |
| Prop 4.15 two-loop remainder | `PROVED` skeleton/exponent count (`N_b³ log¹²` + `Λ² log²` + `R⁶ log⁶` = `log²⁰`) | Outside §4.5; unchanged | `PROVED` (conditional on B3(a),(b)); order `O(g² log²⁰)=O(u^{-1}log²⁰)`, not a two-loop coefficient |
| Prop 4.12 continuity | Round 2: no gap; fixed-torus continuity + uniform torus limit | Unchanged | `PROVED` (conditional); Lean `TorusData` bridge |
| Band/running/shooting/powers/log sums (Lem 4.25-4.29, Prop 4.27) | Round 1 F1: `PROVED` logic, no circularity | Unchanged | `PROVED` (conditional) |
| Literal L10 | `OPEN` | `OPEN` (explicitly unchanged) | **`OPEN`** |
| UV-transfer (Remark 4.7) | `CLAIMED / strongly corroborated secondary, needs print line-check` | Unchanged | **`CLAIMED` / secondary only** |
| `β_B>0` | Printed in CMP 119 (2.6) per secondary; Smith B4/Lean only `0≤β_B` | Unchanged | Corroborated secondary; **formal statement gap**; print check remains |
| Lean status of §4.5/containment | `LEAN: verified` tags overstated; LH7 partial etc. | Ledger stale vs TeX; Lean not rebuilt or audited | **Still incomplete for §4.5**; companion row "Prop 4.9 built, none beyond setting" hides `HeadInput.lh7` |
| Shared `research/L10_STATUS.md` | Carries old labels (mtime 12:31) | report wrote only `[internal archive]` | Shared sheet not updated; lead should merge the reconciled table below |

**What report genuinely adds:** the missing verification pass over §4.5's determinant/interpolation/heat/operator algebra (with numerical checks and explicit line locators), confirmation that the current TeX (not the ledger text) is the right object, and an explicit list of residual external inputs. **What it does not add:** any new Balaban input proof, print verification, Lean closure, two-loop coefficient, forward-flow argument, or change to L10/UV/prize status.

**report's own stated limits (adopted):** no print copy; no Lean build; did not redo every estimate in Lemma 4.22 line-by-line (checked structure, uniform constants, trace repair, inputs); floating-point checks are corroboration only. **report addition:** the external-citation audit in §3 below.

---

## 2. What Smith proves, exactly (conditional chain)

`QUOTE` (Thm 4.24, `sec03.tex:2465-2469`): "With `E=B_IR+B_coarse+½C_k+C'_k`, for every `n≥0`, `|B_n−c_G n\log L|≤E`."

Conditional chain (all `PROVED`-conditional by earlier audits + report; no circularity):

```
(B1) background fields, (B2) propagators/positivity/kernel decay/walk expansions,
(B3) small-field effective actions [Theorem 3 Bal87; Bal88a]
      + external identities: Bal85a (15); Bal85c (3.7),(3.10),(3.12),(3.16)-(3.24),
        (3.19),(3.102),(3.115),(3.116)-(3.117),(3.55)-(3.59),(3.78)-(3.81),
        Thms 3.1-3.3,3.11; Bal87 (0.11)-(0.12),(0.14)-(0.17),(1.3)-(1.5),(2.2)-(2.11)
        (not print-verified; see §3)
   ├─ Lem 4.16-4.21, 4.22 (O1-O4), Prop 4.23, Thm 4.24  → one-loop sum |B_n − c_G n log L| ≤ E
   ├─ Lem 4.13-4.14, Prop 4.15                           → |β^B_{j+1} − b_j| ≤ C_1 g_j²(1+log(1/g_j))²⁰
   ├─ Lem 4.11, Prop 4.12                                → continuity β ↦ u_{n+1}(β) on S_n
   └─ Lem 4.25-4.29, Prop 4.27, Prop 4.28                → exact shooting, band, AF, powers/log sums
                                                          → Theorem 4.8(i)-(iv)
(separately) Prop 4.30 / Thm 4.8(v) ← Remark 4.7 (B4 reading) + β_B>0   [not proved above]
```

Uniformity: constants depend only on `G,ρ,L,κ,M` and Balaban data, not `N,k,box,h`; `G` compact connected with simple Lie algebra; `L≥13` odd. Assertions (i)-(iv) are box-independent (`sec03.tex:703-704`). `c_G = 11N_ρC_A/(24π²T_ρ)>0`; for SU(2) fundamental `c_G=11/(3π²)=0.371511006688…` (report script; matches Liu's independently derived `b_0`, unrefereed).

---

## 3. Named Balaban external inputs - citation/equation verification

**Locator inventory (report script).** Smith §4.5 contains 14 `\cite[...]{Bal…}` commands: `Bal85c` at L1245,1246,1247,2080 (twice),2083,2092,2098; `Bal87` at L1391,1479,1481,1519,1564,1581; `Bal85a` at L2080; plus standard `\cite{CT73}` at L2454. Every locator in report's external-input list is present in these TeX locators, and the TeX has no other Bal-cite in §4.5. External inputs inherited through Theorem 4.1(B1)-(B3) (not all in §4.5) are included below for completeness.

| Input | Smith locator / use | External locator | Available check (secondary unless noted) | Status |
|---|---|---|---|---|
| **(B1)** background field: unique regular critical orbit, minimal, analytic, compatible | Thm 4.1 (L136-145); used Lem 4.17 (1412-1423), Lem 4.18 cutoff (1436-1438), Lem 4.20 (1707-1713) | Bal85b; Bal87 (1.1), (2.2)-(2.3) | Bal87 (1.1) p.260 "exactly one regular, critical orbit … minimal orbit" corroborated (elvin 109-14 `[IMG/LOC]`). (2.2)-(2.3) (compatibility/analyticity) **not found** in available notes; Bal85b only located (elvin 99g-3 p.98). | `CLAIMED`/named, partial secondary; print check |
| **(B2)** propagators: positivity, uniform inverses, exponential kernel decay, walks | Thm 4.1 (L146-154); Lem 4.22 O1 (2088-2100), Prop 4.23 | Bal84a; Bal84b; Bal85c Thms 3.1-3.12, Cors 3.5-3.8, (3.35)-(3.38) | Thm 3.1 p.397 & (3.42) page-image verified (elvin check item 8); Thm 3.12 p.423 verified **with exception**: the covariant-Laplacian inequality (3.42) fails for `G,G_1`; (3.35) is p.396. §4.5 actually cites only **Thms 3.1-3.3, 3.11** (L2092). Sussman `BP_PBG_3132`: block-inverse bound **(3.132) p.422 is printed without proof** (he supplies a proof); `BP_PBG_DRESSED`: PBG bounds whole walk terms, not factors, and treats currents/gauges in a restricted setting. | `CLAIMED`/partial secondary; B2 citation range over-broad; print/specialist check; **`RED FLAG`** if reading B2 literally as print-proved without checking (3.132) |
| **(B3)** general: `g_j≤γ_B` ⇒ actions satisfy (1.1)-(1.22) | Thm 4.1 (L155-159) | Bal87 Theorem 3 (p.264); Bal88a | Thm 3 p.264 verbatim corroborated (elvin 109-19 `[TXT]`); Bal88a (CMP 116) only p.3, (1.34), (2.38) located (elvin 116-1..3; check item 10) | `CLAIMED`/partial secondary |
| **(B3)(a)** localised analytic `E^{(j)}` bounds | Thm 4.1 (L161-167); Prop 4.15 | Bal87 (1.7),(1.18),(0.25)-(0.27); Bal88a | (1.18) p.263 inductive assumption verbatim (elvin 109-17); (0.25) p.257 `[LOC]`; (0.27) p.258 `[IMG]`; (1.7) not explicitly verified | partial secondary |
| **(B3)(b)** fluctuation integral, holomorphic `V,W`, Gaussian margin | Thm 4.1 (L168-186); Prop 4.15 | Bal87 (2.12)-(2.14),(1.33)-(1.43),(2.18)-(2.24); Bal88a | (2.12)-(2.15) p.268 `[IMG]` (elvin 109-22); (1.33)-(1.43),(2.18)-(2.24) **not found** in available notes | partially unverified; print check |
| **(B3)(c)** Gaussian factor `Z^{(k)}`; its walk expansion | Thm 4.1 (L187-190); Lem 4.17 `b_j=c[log Z^{(j)}]` (1339,1412-1423), Lem 4.18(iii) (1564-1585) | Bal87 (1.4)-(1.5); Bal85d (63) | (1.4)-(1.5) pp.260-261 page-image verified (elvin check item 6; note printed misprint `E^{(j+k)}` in (1.3), corrected at (1.6)); **Bal85d (63) not located** in available notes; elvin `SOURCES_T2_H0_VERIFY` §2.17 says `j`-uniformity of the `log Z` constant rests only on Balaban's word "absolute" | partial; **Bal85d (63) print check missing** |
| **(B3)(d)** second-moment normalisation of `β_{k+1}` | Thm 4.1 (L191-211); Lem 4.17 final step (1408-1410) | Bal87 (1.20)-(1.22),(5.1)-(5.10),(5.37)-(5.43),(0.28)-(0.29), p.264, Thm 3 | (1.20)-(1.22) p.264 + limit sentence corroborated (elvin 109-18); (5.37), (5.42), (5.43) pp.296-297 corroborated (109-28/29); (0.29) p.258 `[IMG]` (109-10); (0.28), (5.1)-(5.10) only partly; (5.44) printed-sign slip not used by Smith | largely secondary-corroborated; print check |
| **Bal85a (15)** support of linearised averages `Q,Q'` | L86-87, L2080 | CMP 98 (15) p.19; (42) p.24 | elvin `BALABAN_EXCERPTS_CHECK` item 5 says (11),(14),(15) page-image verified; same file item 6 says formula text not transcribed by a verifier. elvin 98-5 quotes p.24 locality sentence: average "depends only on the bond variables `U_b` for `b⊂B^k(c_−)∪B^k(c_+)`". | secondary corroborated; print check of exact "linearised support" wording |
| **Bal85c** (3.7),(3.10),(3.12) Hessian/spin splitting | L2098 | pp.391-392 | Sussman `BALABAN_CORE` notes: "expansions of Lemma hessian are (3.6),(3.7),(3.10)-(3.12), pp.391-392" | secondary only |
| **Bal85c** (3.16)-(3.24),(3.19) definitions `D,H,Q,Q'` | L1245, L2080 | pp.393-395 | Sussman `BALABAN_CORE`: operators (3.16),(3.18)-(3.27) pp.393-395; `Q'` is (3.19) p.393 | secondary only |
| **Bal85c** (3.102) support/localisation | L2080 | p.414 | Sussman `BP_PBG_3132` uses (3.102) and adjoint for `h_□Q^*B=Q^*(h̄_□B)+e_□`; `BP_PBG_DRESSED` lists "kernels and (3.102) p.414" among PBG uses | secondary corroborated |
| **Bal85c** (3.115) `QD=D_cQ'` | L1246, Lem 4.20 | p.418 | Sussman `BALABAN_CORE`/`BP_FAMILY_PBG_VAR`/`BP_PBG_DRESSED`: `QD=D̄Q'` by (3.115) | secondary corroborated |
| **Bal85c** (3.116)-(3.117) `HD=0` at stationary backgrounds | L1247, Lem 4.20 | not located | **not found** in available secondary notes | **unverified; print check** |
| **Bal85c** (3.55)-(3.59),(3.78)-(3.81) holomorphy/bounds of `Q,Q'` | L2083 | pp.406-407 | Sussman `BP_PBG_DRESSED` uses (3.55),(3.58)-(3.59),(3.79)-(3.81) and lists (3.55)-(3.59),(3.78)-(3.81) among PBG's uses | secondary corroborated |
| **Bal85c** Theorems 3.1-3.3, 3.11 positivity/inverses | L2092 | pp.397-416 | Thm 3.1 (page image) and Thm 3.11 p.416 (Sussman note) corroborated; 3.2, 3.3 not separately located | partial secondary |
| **Bal87** (0.11)-(0.12) linear contour average on torus | L1391 | pp.253-254 | elvin 109-3 `[TXT]`: (0.11),(0.12) verified; (0.12) formula recorded | secondary corroborated |
| **Bal87** (0.14),(0.17),(0.15)-(0.16) axial gauge function; gauge-fixing identity | L1479-1481, L1519 | pp.254-255 | elvin 109-4 `[IMG]`: (0.14), (0.15)-(0.17), Faddeev-Popov sentence; (0.15) exact for every α by Haar invariance; (0.16) cutoff coupling-independent | secondary corroborated |
| **Bal87** (1.3)-(1.5) composite action / Gaussian factor | L1581; B3(c) | pp.260-261 | elvin check item 6 page-image verified (with print misprint `E^{(j+k)}` in (1.3)) | secondary page-image verified |
| **Bal87** (2.2)-(2.11) one-step critical point & Gaussian factor | L1564; B3(c) | pp.265-269 | only (2.12)-(2.15) p.268 `[IMG]` located (elvin 109-22); **(2.2)-(2.11) not found** in available notes | **unverified; print check** |
| **Bal87** (1.20)-(1.22),(5.1)-(5.10),(5.37)-(5.43),(0.28)-(0.29), Thm 3 | B3(d) | pp.258,264,292-297 | elvin 109-10, 109-18, 109-19, 109-28, 109-29 corroborate locators (not every formula transcribed) | secondary corroborated; print check |
| **Bal84a,b; Bal85b; Bal88a; Bal85d; CT73** | inherited via B1-B3; CT73 standard Combes-Thomas | - | no independent check here; CT73 is standard | `CLAIMED`/named |

---

## 4. Clean status table - PROVED-conditional vs CLAIMED vs OPEN

| # | Component | Status (2026-12-21) | Basis / what would change it |
|---|---|---|---|
| **P1** | Smith §4.5 one-loop chain: Lem 4.16-4.22, Prop 4.23, Thm 4.24 (`|B_n−c_G n log L|≤E`) | **`PROVED` (conditional, human line audit)** | report `SMITH_45_AUDIT.md`; report rerun identical. Conditional on (B1)-(B3) + Bal85a (15)/Bal85c/Bal87 external inputs as quoted (not print-verified). O1-O4 checked structurally/constant-level, not every line. `NUMERICAL`: LH7 identities to roundoff, interpolation range `1.3e-13`, heat formula vs quadrature `≤3e-15`, `c_G(SU(2))=0.371511…` |
| **P2** | Prop 4.15 two-loop remainder `|β^B_{j+1}−b_j|≤C₁g_j²(1+log(1/g_j))²⁰` | **`PROVED` (conditional, human)** | report F2 exponent count (`log¹²·log²·log⁶=log²⁰`), Lemmas 4.13-4.14, (B3)(a),(b); independent report translation: `O(u^{-1}log²⁰u)`, **not** `O(u^{-2})` and extracts no `c_*` |
| **P3** | Prop 4.12 continuity `β↦u_{n+1}(β)` on `S_n` | **`PROVED` (conditional, human)** | report round 2; fixed-torus continuity via Lemma 4.11; `TorusData` Lean bridge |
| **P4** | Band/running/shooting/powers/log sums (Lem 4.25-4.29, Prop 4.27/4.28, Thm 4.8(ii)-(iv)) | **`PROVED` (conditional, human)** | report round 1 F1: `S_N` closed, `u_*∈S_N`, `u_N(u_*)≤h₁≤h`, ray `h+ND'∈S_N`, IVT; no circularity; exact shooting avoids clamped-history gap |
| **P5** | **Containment obligation - Theorem 4.8(i)-(iv)** (for every `N,h≥h₁`: `β_N(h)`, all `g_j∈(0,γ]`, band, AF, powers/logs; all compact simple `G`; `L≥13` odd; uniform in `N,k,box`) | **`PROVED` (conditional, human-proof level)** | P1+P2+P3+P4; only (B1)-(B3) + Smith's §4 analysis; no (B4)-(B6). Residual conditions: print-verify (B1)-(B3)/Bal85a/c/Bal87; Lean certificate; `b_j` statement lock. Not an unconditional published theorem |
| **P6** | Value `c_G = 11N_ρC_A/(24π²T_ρ)`; SU(2) `11/(3π²)` | **`PROVED` algebra; `NUMERICAL` corroborated** | Leads to match with Liu's `b_0` (unrefereed, different route) |
| **C1** | External Balaban inputs **(B1), (B2), (B3)(a)-(d)**, Bal85a (15), Bal85c eqq./Thms, Bal87 eqq., Bal85d (63), Bal84a,b, Bal85b, Bal88a | **`CLAIMED`; secondary-corroborated in part; NOT print-verified** | See §3. Missing/unverified items: Bal85c (3.116)-(3.117); Bal87 (2.2)-(2.11), (2.2)-(2.3); Bal85d (63); (B3)(b) eqq. (1.33)-(1.43),(2.18)-(2.24); B2 scope & (3.132) printed without proof; torus-uniform "absolute constants" of Balaban inputs. Specialist print audit required |
| **C2** | `b_j` step-(in)dependence / non-sharp `E` | **`OPEN` statement lock (non-blocking for containment)** | Rescaling invariance + one-step Gaussian structure imply `b_j≡b`; then uniform Thm 4.24 `|nb−c_G n log L|≤E ∀n` forces `b=c_G log L` exactly and `B_n=c_G n log L` (E loose, heat transient `≈0.671` cancelled by coarse pair). Paper should state this; containment only uses the inequality |
| **C3** | UV-transfer via **Remark 4.7** reading of (B4): CMP 119 Thm 1 proof uses (2.6)-(2.9)+summation, not literal lower half of (0.31) on last `n₀` steps | **`CLAIMED` / strongly corroborated secondary; needs human print line-check** | CMP 119 (2.6)-(2.9) p.255-256, (2.46) p.263, Thm 1 p.262 via elvin `[IMG]`; literal `(0.31)` used only in non-adopted alternative `ε₀` (p.248 elvin vs p.246 Smith - page check); 19-use sweep not line-by-line (4/19 second-read). Check finite powers `p` and `β_0` order |
| **C4** | `β_B>0` (needed by Prop 4.30 to choose `γ`) | **Corroborated secondary; formal statement gap; print check** | CMP 119 p.255 after (2.6): "β₀>0 can be chosen arbitrarily small, if g is sufficiently small"; LF2 p.389 `β_0=1/7`. Smith Thm 4.1(B4)/Lean `B4C` only `0≤β_B`; `RGIn` takes `0<β_B` as extra input. Add `0<β_B` with citation |
| **C5** | Lean certificate for §4.5 / containment | **`CLAIMED` ("built") overstates; OPEN/incomplete** | Companion/ledger: `LH2` bridge, `fixeddepth` bridge, `LH7` partial, `pairs` bridge; `ops` absent from companion table and listed "not used", though paper uses O1-O4 via Prop 4.23; Prop 4.9 / Thm 4.24 built consuming `HeadInput.lh7` (the *conclusion* of LH7) with ledger "identification with second moment `b_j=c[log Z^{(j)}]` not yet made"; ledger stale vs current TeX; no rebuild/`#print axioms` |
| **C6** | **Theorem 4.8(v)-(vii)** and full Smith existence chain | **`PROOF SKETCH WITH GAPS` / `CLAIMED` conditional** | (v) uses (B4) via C3+C4; (vi) uses (B5) reading Lemma 4.5; (vii) uses (B6) readings Lemmas 4.6, 4.34 + endpoint readings; plus `(I1)`, `(I2)` and independent audit of §§5-11 |
| **O1** | **Literal L10** (Nov-2026 audit wording: compute flow to second order; initial coupling fixed by two-loop AF formula; containment *by the derived flow*; uniform in spacing and step) | **`OPEN`** (published record **INCOMPLETE**) | Smith never computes a two-loop coefficient or `O(u^{-2})` flow law, never prescribes a two-loop initial coupling, never derives an invariant region from the flow; Prop 4.15 is `O(u^{-1}log²⁰u)`, exact shooting uses IVT/no derivative. Liu (unrefereed) also only one-loop bound + (H1)-(H3). Published-record grade unchanged by the unrefereed Smith preprint |
| **O2** | Uniform two-loop coefficient `c_*` / `O(u^{-2}(1+log u)^M)` remainder | **`OPEN`** | report: Smith's `O(u^{-1}log²⁰u)` bound neither extracts nor excludes `c_*`; needs order-`g⁴` finite-torus input `(O4)` + `c_2=c_* log L`; generic `q=0` analytic maps have history-dependent `1/u` coefficient (counterexample), so uniform `O(u^{-2})` is false in general |
| **O3** | Literal lower half of (0.31) on last `n₀` steps | **`OPEN`** | Band gives only additive `−2E`; would require positivity of last increments; not needed per secondary Remark 4.7 sweep (C3) |
| **O4** | Mass-gap seed `E`; `(I1)`, `(I2)`; Wightman/continuum/scope gaps; Clay statement | **`OPEN`** | Untouched by report or report; even complete containment yields finite-volume UV stability only. Upstream and orthogonal |

**`RED FLAG` summary:** do not describe (a) Theorem 4.8(i)-(iv) as an unconditional published theorem, (b) §4.5 as Lean-verified, (c) literal L10 as closed, (d) (B1)-(B3)/Bal85a/c/Bal87 as print-verified, or (e) the UV-transfer Remark 4.7 reading as print-verified.

---

## 5. Punch list before stronger claims

1. **Lead:** update `research/L10_STATUS.md` with the report patch + table above (shared sheet still carries pre-report labels).
2. **Print line-check (specialist):** Bal85c (3.116)-(3.117); (3.132) proof status and whether B2 needs it; exact Theorems 3.1-3.3, 3.11 statements and torus-uniform constants; Bal87 (2.2)-(2.11), (2.2)-(2.3), (1.7), (2.18)-(2.24), (5.1)-(5.10); Bal85d (63) and the uniform `log Z` constant; Bal85a (15) linearised support; Bal85b/B1 compatibility+analyticity; narrow B2's citation range in Theorem 4.1.
3. **UV/`β_B`:** add `0<β_B` to Thm 4.1(B4) and Lean `B4C`/`RGIn` with CMP 119 p.255 + LF2 p.389 citations; then print-check Remark 4.7 (page 246 vs 248, finite exponent list).
4. **Lean:** close `LH2`, `fixeddepth`, `LH7` (and `pairs`/O1-O4 or state explicitly as hypotheses), connect `HeadInput.lh7` to the second-moment `b_j`, fix companion footnote/ledger stale entries, rebuild.
5. **Statement lock:** state `b_j≡b` (and hence `b=c_G log L`, `E` non-sharp), or document step-dependence; pin finite powers `p` in (2.6)-(2.9).
6. **Do not claim literal L10 or the mass gap.** Continue to report literal L10 `OPEN`; route to full existence still blocked by seed `E`, `(I1)`, `(I2)` and §§5-11.

---

## 6. Evidence and limits

- `reconcile_checks.py` → `reconcile_checks_output.txt`: confirms §4.5 label line locators; inventories all 14 Bal-cites in §4.5; checks report's locator list against them; computes `c_G` (SU(2) `=11/(3π²)`); checks the `b_j≡b` algebra; confirms audit/TeX line consistency.
- `rerun_audit45_checks_output.txt`: report rerun of `[internal archive]`; byte-identical to report's `audit45_checks_output.txt` (LH7 worst residual `0.0`, interpolation range `1.28e-13`, heat quadrature `≤2.55e-15`, SU(2) `c_G=0.371511006689`, transient `0.6709585` at `S=100`). These are `NUMERICAL`, not proofs.
- **Done by report:** full read of the five named inputs, targeted reading of `sec03.tex` (Thm 4.1, Remark 4.7 context, Thm 4.8, Prop 4.9, §4.5 key lemmas/repairs), citation inventory, external-input cross-check against all available secondary notes, rerun of numerical checks.
- **Not done:** no Balaban print copy/page image inspected directly; no Lean build; no independent re-line-audit of every Lemma 4.22 estimate or all 1250 lines of §4.5 (relied on report there, with its stated limits); no new proof of any Balaban input or of L10. No citation or proof was fabricated.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
