# report - E3 Exploit-Computation: Opening 34 (UV-OS transfer and Balaban print locks)

**Slot:** report (E3 Exploit-Computation) · **Wave:** report · **Date:** 2026-12-23
**Scope:** primary-text locator audit of Balaban 1982/1984-88; β_B / B4 / Remark 4.7; E1/E4 dependency edges; E_± independence; exact rational / finite certificates; integration of verified report external findings.

**Label convention (strict).** `PROVED` = reproducible finite exact check / exact rational identity / exhaustive finite enumeration or text-count locator performed here (OCR-level text checks are not page-image checks). `PROVED-CONDITIONAL` = implication from explicitly named hypotheses (Balaban's printed theorems, Smith's TeX lemmas, or the Remark 4.7 *reading*). `PROOF SKETCH WITH GAPS`, `NUMERICAL` = floating display only, `COUNTEREXAMPLE` = exact counterexample to a stated claim, `OPEN` = not established. This report is an audit of existence-half inputs; it proves **no** 4D SU(2) Wilson mass gap and no Clay statement.

**Files / reproducibility (all pure Python 3 stdlib):**

| File | Purpose | Result |
|---|---|---|
| `locator_audit.py` → `locator_audit.log` | 155 checks: Balaban OCR locators + page numbers; Smith TeX line locators; report raw counts/strings | `155 PASS / 0 FAIL` |
| `remark47_certificate.py` → `remark47_certificate.log` | exact `Fraction` algebra for Prop 4.30 / Remark 4.7 / β_B / window identities | `107 PASS / 0 FAIL` |
| `e1_e4_certificate.py` → `e1_e4_certificate.log` | exact B4(384) vs B4^sp(96) enumeration, rational SO(4) breaking, massless-E4 and sharp-time certificates | `24 PASS / 0 FAIL` |

Read-only inputs: publisher-PDF OCR extracts in `the working archive` (sha256 in log), Smith TeX `the working archive*.tex`, report raw evidence `the working archive`. No files outside this slot were modified.

---

## 0. Verdict card

| # | Finding | Label |
|---|---|---|
| V1 | Balaban OCR locator audit: CRE "(0.33)" occurs **exactly twice**, on **p.246** (non-adopted second ε₀) and on **p.262** (Theorem 1 statement); p.248 is a real page header but carries no `0.33`. Smith Remark 4.7's two-place locator claim and page 246 (not 248) are verified at OCR text level. | `PROVED` (OCR text/count; not page image) |
| V2 | `β_B`: CRE p.255 (2.6) has "β₀>0 can be chosen arbitrarily small…"; LF2 p.389 prints "take β₀ = 1/7"; LF2 p.355-356 Theorem 1 +(0.1). Smith Prop. 4.30 algebra verified exactly: with T1(β)=(1+β)²−1 and T2(β)=1−(1+β)⁻², T1(1/7)=**15/49**, T2(1/7)=**15/64**; 9,450 rational samples satisfy every inequality step; β_B=0 fails `D'γ² ≤ 0`. | `PROVED` (algebra); `PROVED-CONDITIONAL` (UV-transfer reading) |
| V3 | **E_± independence scope** differs between papers: CRE Cor. 3 p.264 gives E_± independent of η,Γ **but depending on g_k**; LF2 Theorem 1 +(0.1) p.355-356 gives E_± independent of **k, T_η, U_k** under all g_k∈(0,γ]. Smith (B4) cites LF2 correctly; Smith Thm 4.8(v) "independent of k,N,ℓ,h" is a derived strengthening. | `PROVED` (text/locator); `PROVED-CONDITIONAL` (Thm 4.8(v)) |
| V4 | **Notation collision**: CRE's β₀ of (2.6) (arbitrarily small) and LF2's β₀ of (1.89)/(1.94)-(1.95) (take 1/7) are different constants in different papers. Smith distinguishes β_B (CRE, in (0,1/7]) from β₀ (LF2, =1/7 in Prop. 4.35): correct but should be stated. | `PROVED` (text); print-lock PL-4 |
| V5 | **E1/E4 dependency edges** verified in current Smith TeX: E1 proof → `thm:euclidean(ii)` → `F3`/twisted identity → `thm:ward(1)` assumes **(I2)/(IB)**; on scalar sector `K=0=dD` gives SO(4) covariance on `S_{n,≠}`. E4 proof → `thm:mass-gap(iii)` ← Hypothesis `hyp:terminal` (seed), coordinate directions only. Frame E1 additionally assumes `(SD)`, Ward on frame+scalar lists, `(AN)` (sec08 `thm:euclidean(iii)`). Hypothesis 10.16 is explicitly not proved. | `PROVED` (dependency locators); `PROVED-CONDITIONAL` (edges); `OPEN` (premises) |
| V6 | **Correction to report Lemma A.** Its anisotropic massive Gaussian is *not* full-`B_4`-covariant: full `B_4` has order 384 (signed permutations of all four Euclidean coordinates), the symbol's stabilizer has order **96** (`B_4^sp`: spatial signed permutations × time sign), and the time-space swap changes the symbol by λ(p₀⁴−p₁⁴). It is an exact `SO(4)`-breaking at rational rotation cos=3/5, sin=4/5. Hence E1-independence is proved only relative to `B_4^sp`, not full `B_4`; full-`B_4` independence is `OPEN`. Lemma B (massless free: E1, fails E4) and Lemma C (sharp-time `:φ²:` divergence) independently re-certified exactly. | `COUNTEREXAMPLE` (to Lemma A's full-B4 claim); `PROVED` (B4^sp version, Lemma B/C); `OPEN` (full B4) |
| V7 | **report raw evidence re-audited from disk** (no refetch): an external public claim Oct pin `319ecd5` submission subtree = **9,477 Lean / 9,508 blobs / 97.49 MB** (full repo tree 9,564 Lean / 9,789 blobs / 10,600 entries, truncated=False); qed3 = **396 Lean files, 28 in `lean/Balaban/`**, Apache-2.0; Alpöge 12,591 Lean, no license; balaban-lean Apache-2.0; Shoal #8/#11 key strings verified; bharathsrivats README (Apache-2.0; 664 theorems; area law/clustering strong coupling; RP not formalised, **not a gap**). No external artifact supplies a Balaban (B4)/β_B theorem, Remark 4.7, E1/E4, or Smith dictionary bridge. | `PROVED` (counts/strings); `CLAIMED` for external README/paper assertions not replayed |
| V8 | Print locks fixed/annotated (PL-1…PL-13, §6). Main formal patches: add `0<β_B≤1/7` and Remark 4.7 cross-ref to Smith (B4); add β_B/β₀ notation sentence; add `Bal85v` to (B1); narrow (B2) citation range and bypass (3.132); correct public `L10_RECONCILIATION.md` stale "p.248" and "secondary-only" wording; correct report Lemma A to `B_4^sp`. | `PROVED` (patch text); statuses as listed |

---

## 1. Primary-text locator table (OCR-level, page-checked where the OCR permits)

All row checks are automated in `locator_audit.py` (`155 PASS / 0 FAIL`). Page numbers are from running headers extracted from the same OCR files; they are **not** human page-image checks.

| Source | Locator | Verified text / count (OCR) | Status / residual |
|---|---|---|---|
| CRE = CMP **119** (1988) 243-285 (`Bal88b`) | Theorem 1, p.262 | "Theorem 1. There exist constants…", cites `(1.0.33)` | `PROVED` present; p.262 |
| CRE | p.246 | second choice of ε₀ uses `(0.33)`; "we assume here that ε₀ is given by the first formula" | `PROVED`; `"0.33"` count **2** total: p.246 and p.262 |
| CRE | p.255, (2.6) | β₀>0 "can be chosen arbitrarily small, if g is sufficiently small"; "where n>m"; attributes to RG eqs + `β`-functions (OCR `^-functions`) | `PROVED` |
| CRE | pp.255-256, (2.7)-(2.9) | present on p.255/256 | `PROVED` present; **finite exponent list not audited** (`OPEN`, PL-6) |
| CRE | p.263, (2.44)-(2.46) | `(2.44)` p.263; `(2.46)` present only as OCR `(2 46)`; `2.44` also elsewhere | `PROVED` presence; literal (2.46) OCR-garbled, print check open |
| CRE | Cor. 3 p.264 | "constants E_-, E+ independent of η and Γ, but depending on g_k" (2.50) | `PROVED` |
| LF2 = CMP **122** (1989) 355-392 (`Bal89b`) | Theorem 1, p.355 | effective couplings in interval `]0,γ]`, γ sufficiently small ⇒ densities satisfy all conditions/bounds | `PROVED` |
| LF2 | p.355 | "The proof of Theorem 2 … has not been published yet" | `PROVED` |
| LF2 | (0.1), p.356 | χ_k exp[−g_k⁻²A(U_k)−E₋|T_η|] p_k ≤ exp[E₊|T_η|]; "constants E₋, E+ independent of k, T_η, U_k" (OCR `fe` for `k`) | `PROVED` OCR; **human page-image check of `k`/`fe` recommended** (PL-7) |
| LF2 | p.389 | "take β₀ = 1/7"; (1.89),(1.94),(1.95) present | `PROVED` |
| LF2 | `0.31` | occurs exactly once (introduction restating hypothesis) | `PROVED` |
| PBG = CMP **99** (1985) 389-434 (`Bal85c`) | (3.115),(3.116),(3.117),(3.132); Thms 3.1,3.11,3.12,3.15 | all present; (3.132) after "We will not repeat these considerations here, let us write only bounds" ⇒ **printed without proof**; Thm 3.12 covariant-Laplacian exception present | `PROVED`; literal (B2) `C^{-1}` walk / (3.132) `OPEN`/bypassable (PL-9) |
| RG1 = CMP **109** (1987) 249-301 (`Bal87`) | (1.1),(2.2),(2.3),(1.20)-(1.22),(5.37)-(5.43), Thm 3 | present; "exactly one regular, critical orbit"; Thm 2 deferral sentence present | `PROVED` present |
| RG2 = CMP **116** (1988) 1-22 (`Bal88a`) | (63) citation; absolute constant | "The expansion was constructed in [16], see the formula (63) there, and the discussion after it."; "absolute constant instead of Eo" | `PROVED` |
| UV3 = CMP **102** (1985) 255-275 (`Bal85d`) | (63), random walks | "generalized random walks" + localized sentence | `PROVED` |
| VAR = CMP **102** (1985) 277-309 (`Bal85v`) | Theorem 1; §G | "minimal orbit"; analytic extension section | `PROVED` (B1 citation source; see PL-8) |
| Bal85a = CMP **98** (1985) 17-51 | (15), p.19/24 | locality sentence "depends only on the bond variables …"; linear-term sentence | `PROVED` |

Smith TeX locators (current `the working archive`; exact line checks in `locator_audit.py`):

| TeX node | Lines (verified) | Content verified |
|---|---|---|
| `s03:thm:balaban` (B1) | 136-145 (cite 137) | cites `Bal85b` (add `Bal85v`; PL-8) |
| (B2) | 146-154 (cite 147) | cites "Theorems 3.1--3.12 and Corollaries 3.5--3.8" (over-broad; PL-9) |
| (B3)(a)-(d) | 155-212 | B3(c) cites `(63)`; B3(d) cites `(1.20)--(1.22),(5.1)--(5.10),(5.37)--(5.43)` |
| **(B4)** | 213-228 | hypothesis cites two-sided `(0.31)`; eq. `s03:eq:uvstab` at 222-225; **E_± independent of k, torus, configuration** at 226, `\cite[Theorem~1 and (0.1)]{Bal89b}` at 227; **no β_B / (2.6) in the displayed (B4) statement** |
| (B5),(B6) | 229-282 | (B6) uses β₀ in `T'_k(X)1 ≤ exp[-2P_k/(1+β_0)]` at line 273; Prop. 4.35 line 2779 fixes β₀=1/7 |
| Remark 4.7 `s03:rem:B4coupling` | 558-598 | two-place `(0.31)` claim; p.~246 not adopted; comparisons (2.6), (2.7)-(2.9), summation (2.46) from (2.44) p.~263; "**This is a reading of the proofs … and not a printed statement**" (590-592); lower half of (0.31) on last n₀ steps would need positive last increments (592-595) |
| β_B definition | 2673 | `\beta_{\rm B}\in(0,\frac17]` = constant β₀ of comparisons (2.6), `\cite[(2.6)]{Bal88b}` |
| Prop. 4.30 `s03:prop:uv` | 2679-2707 | conditions `D'γ² ≤ (1+β_B)²−1`, `2Eγ² ≤ 1−(1+β_B)^{-2}`, `(γ²+C_{κ*})γ⁴ ≤ θ_B` (2682-2684); (2.6) conclusions (2690-2691); (2.46) power sum (2693-2694); (0.31) window bounds (2698-2702); "(B3), and (B4) in the form of Remark 4.7, apply" (2703-2704); ⇒ Thm `thm:trajectory(v)` (2706) |
| Prop. 4.30 proof | 2709-2730 | uses band `u_m ≤ u_n + D'(n−m)`, `n−m≥1`, `u_m−u_n ≥ −2E`, `u_k=g_k^{-2}` (3287 elsewhere) |
| Thm 4.8(v) | 676-682 | effective densities obey `s03:eq:uvstab` "with constants independent of k, N, ℓ and h" |
| β_B=0 failure | 4006-4009 | "with β_B=0 its first condition, D'γ²≤0, would fail for every γ>0" |

---

## 2. Exact rational certificate: Remark 4.7 / Prop. 4.30 algebra

All arithmetic below is exact `Fraction`; script `remark47_certificate.py` → **107 PASS / 0 FAIL**.

### 2.1 The implication

Let `u_k = g_k^{-2}` (Smith sec03.tex:3287), and suppose for `m<n` (Smith band, sec03.tex:2495-2517, 641-652):

```
u_m − u_n ≤ D'(n−m),   u_m − u_n ≥ −2E,   u_k ≥ γ^{-2},   D'>0, E>0, γ>0,
```
with Prop. 4.30 conditions

```
D'γ² ≤ T1(β_B) := (1+β_B)² − 1,     2Eγ² ≤ T2(β_B) := 1 − (1+β_B)^{-2},
```
and `β_B>0` (also `4Eγ²≤1`, e.g. implied by the second condition at β_B≤1/7 because `2·T2(1/7)=15/32<1`).

Then (squared forms of Balaban (2.6), exactly as Smith 2690-2691):

```
g_n²/g_m² = u_m/u_n ≤ 1 + D' g_n² (n−m)
          ≤ 1 + D' γ² (n−m)
          ≤ 1 + ((1+β_B)² − 1)(n−m)
          ≤ (1+β_B)² (n−m)            (since n−m ≥ 1),
g_m²/g_n² = u_n/u_m ≤ 1/(1 − 2E g_n²)
          ≤ 1/(1 − 2E γ²)
          ≤ 1/(1 − T2(β_B)) = (1+β_B)².
```
Taking square roots gives `g_n ≤ (1+β_B)(n−m)^{1/2} g_m` and `g_m ≤ (1+β_B) g_n`.

`PROVED` (algebra): every step is an exact rational inequality; `remark47_certificate.py` checks:
- exact identities `T1(β)=β(2+β)`, `T2(β)=β(2+β)/(1+β)²`; `T1(β)>0 ⇔ β>0 ⇔ T2(β)>0`; strict monotonicity via exact difference identities;
- exact thresholds at β_B=1/7 (table below);
- equivalence of the Prop. 4.30 conditions at β_B=1/7 to `D'γ² ≤ 15/49` and `2Eγ² ≤ 15/64`;
- 9,450 admissible rational samples `(β_B,γ,D',E,n−m,u_n,u_m−u_n)` across the saturated boundary and interior, all 10 chained inequalities true;
- sharp boundary equalities: at β_B=1/7, γ=1/2, `u_n=4`, `D'=60/49`, `E=15/32`:
  - `u_m = 4+60/49 = 256/49` gives `g_n²/g_m² = u_m/u_n = 64/49 = (1+β_B)²` **exactly**;
  - `u_m = 4−15/16 = 49/16` gives `g_m²/g_n² = u_n/u_m = 64/49 = (1+β_B)²` **exactly**, `g_m=(1+β_B)g_n`;
- β_B=0: `T1(0)=T2(0)=0`, so `D'γ² ≤ 0` is false for every D'>0, γ>0 (20/20 rational samples violate it);
- window identities (Smith 2696-2701, 2718-2721): with `c=c_G log L>0` and `n₀=⌈8E/c⌉`, `m≥n₀ ⇒ ½cm−2E ≥ ¼cm`; `m≥1 ⇒ (3/2)cm+2E ≤ ((3/2)c+2E)m` and the `log L` variant; 720 exact checks pass.

### 2.2 Threshold table (exact; decimal display `NUMERICAL` only)

| β_B | T1(β_B)=(1+β)²−1 | T1 dec | T2(β_B)=1−(1+β)⁻² | T2 dec |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0.000000000 | 0 | 0.000000000 |
| 1/200 | 401/40000 | 0.010025000 | 401/40401 | 0.009925497 |
| 1/100 | 201/10000 | 0.020100000 | 201/10201 | 0.019703951 |
| 1/50 | 101/2500 | 0.040400000 | 101/2601 | 0.038831219 |
| 1/20 | 41/400 | 0.102500000 | 41/441 | 0.092970522 |
| 1/10 | 21/100 | 0.210000000 | 21/121 | 0.173553719 |
| 1/8 | 17/64 | 0.265625000 | 17/81 | 0.209876543 |
| **1/7** | **15/49** | 0.306122449 | **15/64** | 0.234375000 |

### 2.3 Status and residual

- `PROVED` finite algebra above and exact arithmetic constants.
- `PROVED-CONDITIONAL` (Smith Prop. 4.30): if the band of Lemma `s03:lem:band` and one-step bound `|u_{k+1}−u_k|≤D'` hold (Smith §4 one-loop chain, conditional on (B1)-(B3)), then (2.6) holds for every m<n, the power sum (2.46), the upper half of (0.31) at every step, and the lower half of (0.31) on windows `m≥n₀`.
- **Residual `OPEN` items** (unchanged): literal lower half of (0.31) on the last `n₀` steps would need positivity of last increments; Remark 4.7 is a *reading of the proofs* in CRE/LF1/LF2, not a printed theorem; the finite exponent list in (2.7)-(2.9) derived from (2.6) is not line-audited; no human page-image check of any equation.

---

## 3. E_± independence, β₀/β_B collision, and the (B4) statement

| Statement | Step / torus / config dependence | Source & locator | Label |
|---|---|---|---|
| CRE Cor. 3 (Ultraviolet Stability), p.264 | constants `E₋, E₊` **independent of η and Γ, but depending on g_k** | CRE p.264, eq. (2.50) | `PROVED` text |
| LF2 Theorem 1 + (0.1), p.355-356 | if all `g_k∈]0,γ]` (γ sufficiently small), densities satisfy all bounds; **`E₋, E₊` independent of k, T_η, U_k** | LF2 p.355-356 | `PROVED` text; OCR `fe`=`k` print check open |
| Smith (B4) eq. `s03:eq:uvstab` | `χ_k exp[−g_k⁻²A(U_k)−E₋|T^{(k)}|] ≤ ρ_k ≤ exp[E₊|T^{(k)}|]` with E_± independent of k, torus, configuration; cites LF2 Thm 1 + (0.1) | sec03.tex:222-227 | `PROVED` locator |
| Smith Thm 4.8(v) | along trajectory `β_N(h)`: constants independent of k, N, ℓ, h | sec03.tex:676-682 | `PROVED-CONDITIONAL` on (B4) reading + LF2 |

**Resolution of apparent tension.** CRE Cor. 3 is a fixed-step statement whose constants may depend on `g_k`; LF2 Theorem 1 assumes a uniform bound `g_k∈]0,γ]` for the whole sequence and delivers constants uniform in k, torus and configuration (hence also uniform over `g_k∈]0,γ]`). They are compatible: LF2 is strictly stronger. Smith's (B4) correctly uses the LF2 form; `N` and `h` in Thm 4.8(v) are harmless because the trajectory satisfies `g_k≤γ` with γ chosen from fixed constants independent of N,h,ℓ.

**β₀/β_B collision (real, textual).** In CRE, `β₀` is the pairwise-comparison exponent of (2.6), "arbitrarily small" (p.255). In LF2, `β₀` is the exponent in `T'_k(X)1 ≤ exp[−2P_k/(1+β₀)]` (1.89) and the condition at (1.94)-(1.95) with example `β₀=1/7` (p.389). Smith calls the first `β_B∈(0,1/7]` (sec03.tex:2673) and keeps the second `β₀=1/7` (sec03.tex:273, 2779). Both are `≤1/7`/`=1/7` consistent, but the shared symbol in Balaban's two papers invites conflating them; add a notation sentence (PL-4).

**Formal gap that remains in Smith (B4).** The displayed (B4) hypothesis at sec03.tex:213-218 still posits the two-sided bound `(0.31)`, and the statement contains no `0<β_B` or `(2.6)`. The paper's actual use is via the Remark 4.7 reading and Prop. 4.30 (`0<β_B≤1/7`). Patch text (PL-1) supplied in §6.

---

## 4. E1/E4 dependency edges and independence certificates

### 4.1 Verified dependency edges (current Smith TeX, exact line locators in `locator_audit.py`)

| Node | Depends on (edge locator) | Exact scope | Label |
|---|---|---|---|
| (E0′),(E2),(E3), translations + B₄, derivatives/contacts | cutoff convergence, Theorem `thm:continuum-schwinger`, Prop `s10:os-axioms` lines 103-137 | unconditional along extraction, all fields of `D`; B₄ = full hyperoctahedral group of R⁴ (384 elements) | `PROVED-CONDITIONAL` on Smith construction |
| **(E1)** Euclidean covariance | `s10:os-axioms` proof lines 194-198 → `thm:euclidean(ii)` (sec08 lines 981-997) → `F3` (sec08 lines 958-966) / "twisted identity" (sec08 lines 1096-1105) → `thm:ward(1)` (sec07 lines 2690-2692, **assumes input (I2) = (IB)**) + `s08:annulus` + on scalar sector `K=0=dD` ⇒ SO(4) covariance on `S_{n,≠}` | fields of `D_0` (scalar sector), tests `S_{n,≠}` (noncoincident), assumes Hypothesis `hyp:terminal` + rate m>0 (enters via F4 gap; line 194/989) + **(I2)** | `PROVED-CONDITIONAL` (E + I2 ⇒ E1_scalar); unconditional `OPEN` |
| **(E1) frame/all fields** | `thm:euclidean(iii)` sec08 lines 998-1014 | additionally assumes `(SD)` on two-frame lists, Ward `(W_{K,Q})` on one-frame+scalar lists, `(AN)` on those lists; not proved | `OPEN` |
| **(E4)** Cluster property | `s10:os-axioms` proof lines 200-211 → `thm:mass-gap(iii)` (sec09 lines 4803-4836) | words `A,B∈A_+`, coordinate directions `e=±e_i`; assumes `hyp:terminal` with rate m>0 | `PROVED-CONDITIONAL` (E ⇒ E4_coord); unconditional `OPEN` |
| E4 other directions / arbitrary words | sec09 line 4837 ff. | "Items (ii) and (iii) for the coordinate directions … use in addition only translation invariance and B₄ covariance"; non-coordinate directions need rotation-covariant words (`thm:mass-gap(iii)` line 4818-4819), i.e. E1; arbitrary words need E1 | `OPEN` with extra E1 |
| **Hypothesis 10.16 (`hyp:terminal`)** | sec09 line 834; seed remark lines 4352-4367 | "This paper does not prove it"; sufficient seed `D_N(h;ℓ₀) ≤ 2/137` for every N≥K (or continuum `D_∞<2/137`, or one-cutoff `D_K≤3/274` with `C_B e^{-dK}≤1/274`), plus twist/neutral etc. reductions | `OPEN` |
| **Wightman reconstruction** `s10:reconstruction-thm` | sec10 lines 446-471 | assumes `hyp:terminal` + rate m>0; operator-valued tempered distributions for each `O∈D_0` on `H_0`, common dense invariant domain `D∋Ω`; Wightman axioms | `PROVED-CONDITIONAL`; unconditional `OPEN` |
| **Sharp-time fields / contacts** | sec10 lines 560-583 | time-smoothing `ρ_ε` limit gives equal-time *Schwinger/Wightman values* away from spatial coincidences; "This proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields." | `OPEN`; not a consequence (Lemma C below) |

### 4.2 Exact certificates (script `e1_e4_certificate.py`, 24 PASS / 0 FAIL)

**(A) `COUNTEREXAMPLE` to the full-`B_4` covariance claim of report Lemma A - `PROVED` exact.**
report Lemma A takes `ω_λ(p)² = m² + |p|² + λ Σ_{i=1}^3 p_i⁴` on spatial `p`, Fock Hamiltonian `H=∫ω_λ a†a`, and Gaussian Schwarz functions from covariance `C_λ`. Checked on all `2^4·4! = 384` signed permutation matrices of `R^4`:
- the symbol `F(P)=m²+P₀²+Σ_{i=1}^3 P_i²+λΣ_{i=1}^3 P_i⁴` is invariant under exactly **96** elements of `B_4` for generic `P=(1,2,3,5)` (and equals the subgroup `B_4^sp` fixing the time axis 0 setwise: time sign × spatial signed permutations `2·2³·3! = 96`);
- the `B_4` transposition `0↔1` sends `P` to `(2,1,3,5)` and changes the λ-coefficient by `p₀⁴−p₁⁴ = 1−16 = −15 ≠ 0`; at `P=e₀`, `F(e₀)=m²+1` vs `F(swap₀₁e₀)=m²+1+λ`;
- the rational matrix `R` with `cos=3/5`, `sin=4/5` in the (0,1)-plane satisfies `RᵀR=I₄`, `det R=1` (`SO(4)`), and `F(Re₀)=m²+1+256λ/625 ≠ F(e₀)`.
- `B_4` is checked closed under composition (384² products) and orthogonal; `B_4^sp` invariance is exact on rational `P`.

Conclusion: the family satisfies E0, E2, E3/Wick symmetry, translations, **`B_4^sp` (96 elements)**, mass gap/time clustering, coordinate E4 (for λ>0 small), but **not full `B_4`** (which includes time-space swaps). Therefore:
- `PROVED`: E1 does not follow from E0,E2,E3 + translation + **`B_4^sp`** + mass gap + coordinate E4. (Lemma A repaired by restricting the symmetry group.)
- `OPEN`: whether E1 follows once full `B_4` is imposed. report Lemma A must not be cited as a full-`B_4` counterexample.

**(B) `PROVED`: E4 is not a consequence of E0-E3 + E1 + translation.** Massless free Euclidean scalar in 4D has `C₀(t,x)=c/|(t,x)|²`, `c=1/(4π²)`, O(4) covariance (E1), RP, translations, B4; `S₂(λe₁,0)=c/λ²` is not `O(e^{−mλ})`. Exact rational check: `9<π²<10 ⇒ 1/40<c<1/36`; for any `m>0` choose integer `N>6/(c m²)` (`N=⌊240/m²⌋+⌊1⌋+1` sample formula); then `c m²/N² > 6/N³ > e^{−N}` because `e^N > N³/6`. Checked for `m=1,2,1/2,1/3,5` with exact fractions (e.g. m=1, N=241: `1/2323240 > 6/13997521`).

**(C) `PROVED`: sharp-time operator fields do not follow from OS/Wightman axioms even with E1+E4+unique vacuum.** For `:φ²:` in massive free 4D scalar, Fock norm squared of `:φ²:(ρ⊗g)Ω` with `ρ=δ₀` reduces (with `P=p+q`, `K=(p−q)/2`) to `C∫d³P |ĝ(P)|² ∫ d³K/(ω_pω_q)`. On `|P|≤1/2, |K|≤R`: `ω_p,ω_q ≤ m+1/4+R`, so inner integral `≥ (4π/3)R³/(m+R+1/4)² ≥ (π/3)R → ∞` using exact factorization `4R³−R(R+c)² = R(R−c)(3R+c) ≥ 0` for `R≥c=m+1/4` (checked on 30 rational samples). Hence no vector `:φ²:(0,g)Ω∈H`, no sharp-time operator field on a domain containing `Ω`. (The analytic reduction is from report; its elementary bound/factorization is re-certified here.)

---

## 5. External-artifact audit (integrating report; raw evidence read from disk, no refetch)

| Artifact | Verified here from raw | Claims not replayed here (`CLAIMED`) | Supplies any Opening-34 lock? |
|---|---|---|---|
| **an external public claim Oct package**, `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25T14:43:55Z), Apache-2.0 | `gh_ym_tree_319ecd5.json`: full tree 10,600 entries, **9,564 .lean**, 9,789 blobs, truncated=False; `submissions/openai-20261028/submission/` subtree 10,259 entries, **9,477 .lean, 9,508 blobs, 97,489,911 bytes (97.49 MB)** (matches report headline); commit sha/date match; license Apache-2.0. README: Wightman QFT from Wilson for every simple compact G; "does not prove that the infinite-volume limit is unique or that there is a mass gap." | Lean build/Comparator replay; 9,477-file count is subtree, not whole repo | **No.** Different construction/dictionary; no Balaban (B4)/β_B/Remark 4.7 theorem, no Smith (I1)/(I2)/E1/E4 bridge. Existence comparison only (`PROVED` non-transfer at statement level per report). |
| **Shoal** `shoal/yang-mills-mass-gap` issues #8/#11 | raw HTML strings: #8 "Landrun", "development mode", "second party", "verify.py all"; #11 "12,591 Lean files", "12,589" modules, "9 小时 54 分钟" (~9h54m), "propext/Classical.choice/Quot.sound", "YangMills.wilson_subsequence", "SU(2)", "subsequence" | verdict summaries from report snapshot 02:33Z | Verification-protocol reference only; no gap input |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` | tree **12,591 .lean** files; license `None`; pushed 2026-11-21T01:22:29Z | full build/axioms (report/Shoal #11 only) | **Cite only; no files copied.** No gap |
| **Goldstein-Guevara scalar QED₃** `marikgoldstein/qed3-mass-gap`, Apache-2.0, pushed 2026-12-22T23:23:48Z | tree 441 entries, **396 .lean**, 406 blobs, truncated=False; `lean/Balaban/` **28 .lean files**; README: Lean 4.35.0-rc2, ~194,300 lines, "no `sorry`, only the axioms `propext`, `Classical.choice`, `Quot.sound`", "without hypotheses", reuses 28 files of `scottnarmstrong/balaban-lean`; "What is not claimed": uniqueness/subsequence, gap size, scattering, strong coupling, not shown to be standard abelian Higgs action | 396-file build, no-sorry, axioms = README/paper claims (no local clone/build here) | **No 4D YM input.** 3D abelian Higgs; method/Lean infrastructure only. |
| **Armstrong `balaban-lean`** `scottnarmstrong/balaban-lean`, Apache-2.0 | repo created 2026-10-13, pushed 2026-10-22; license Apache-2.0 | formalization scope not replayed | Apache-2.0 template only |
| **bharathsrivats `fisher-lorentz-formalization`**, Apache-2.0 | README strings: "664 theorems", "Zero `sorry`", area law + exponential clustering for strong coupling `|β_W|<1/(4(d−1))` (d=4 SU(2): `β_W<1/12`), "Turning it into a spectral gap of the transfer matrix needs reflection positivity, which is not formalised", "nothing about the continuum limit, a mass gap" | build/gate claims not replayed | **No.** Strong-coupling area law/clustering only, not gap |
| report survey (external researcher, `ses_d5f1dca3affewLXmpfuU4Clcn5`) | Triaged external frontier read via `the working archive` and `external_research/HANDOFF.md` | all external claims remain authors' claims | **No external proof supplies β_B, Remark 4.7, Balaban B4, E1/E4, or Smith dictionary.** Adjacent results (Goldstein 3D, Francescato 3D SU(2), Misumi R²×T², rStation/AI preprints, etc.) are not 4D weak-coupling YM inputs. |

Credit/licence lines are repeated in §9.

---

## 6. Print-lock ledger (all Opening-34 locks and exact patches)

| ID | Lock | Evidence / status | Patch |
|---|---|---|---|
| PL-1 | Smith (B4) displayed hypothesis cites two-sided `(0.31)` and omits `0<β_B` and (2.6) | `PROVED` sec03.tex:213-228 lacks β_B; β_B only at 2673; Thm 4.8(v)/Prop. 4.30 use Remark 4.7 reading | In (B4) add: "in the form of Remark 4.7: `β_B∈(0,1/7]` as in Prop. 4.30 (comparisons (2.6), summation (2.46)), proved there from (B1)-(B3); cite Bal88b p.255 (2.6) and Bal89b p.389". Keep Remark 4.7 labelled a reading, not printed theorem. |
| PL-2 | Page 246 vs 248 for the second ε₀ choice | `PROVED` OCR: `0.33` offsets 9368/49341; first lies after p.246 header (offset 8812) and before p.247 header (11343); p.248 header exists at 13831 with no `0.33`. Smith Remark 4.7 says p.246 (correct). Public `L10_RECONCILIATION.md` lines 114/131 still say "p.248 vs p.246" and "secondary only" | Erratum to `research/L10_RECONCILIATION.md`: page = **246** (resolved); UV-transfer/B4/β_B evidence upgraded by report + report to primary-OCR-supported (`PROVED-CONDITIONAL` reading), not "secondary only"; remove "then print-check page 246 vs 248". |
| PL-3 | p.248 unrelated control | `PROVED`: p.248 header is normal pagination, not the `(0.33)` locus | None needed |
| PL-4 | β₀ (CRE (2.6)) vs β₀ (LF2 (1.89)/(1.94)-(1.95)) collision | `PROVED`: CRE p.255 β₀ arbitrary small; LF2 p.389 β₀=1/7; Smith uses β_B vs β₀ | Add notation note near (B4)/Prop. 4.30: "β_B denotes the constant β₀ of Bal88b (2.6); the β₀ of Bal89b (1.89) is a separate constant fixed to 1/7 in Prop. 4.35." |
| PL-5 | Remark 4.7 not a printed theorem; literal lower half of (0.31) on last n₀ steps | `PROVED` sec03.tex:590-595 says so explicitly; our Prop. 4.30 certificate proves the algebra *conditional* on band/increment inputs | Keep wording "reading … not a printed statement"; do not claim full (0.31) or unconditional Thm 4.8(v) |
| PL-6 | Finite exponent list in CRE (2.7)-(2.9) derived from (2.6) | `OPEN`: presence on pp.255-256 verified, but no line-by-line derivation of all exponents/powers | Specialist page-image check; state as residual in any public summary |
| PL-7 | E_± scope/independence and OCR `fe` vs `k` | `PROVED` text: CRE Cor 3 p.264 depends on g_k; LF2 Thm 1+(0.1) p.355-356 independent of k,T_η,U_k; Smith (B4) line 226 matches LF2. LF2 OCR "independent of fe" = k | Cite both locators in (B4) note; human page-image spot check of LF2 p.356 (`k`, `T_η`, `U_k`) |
| PL-8 | (B1) cites `Bal85b` only | `PROVED` sec03.tex:137 `\cite{Bal85b}`; variational existence/minimality/analyticity is `Bal85v` (CMP 102, 277-309, Thm 1 & §G) | Add `\cite{Bal85v}` to (B1) alongside `Bal85b` |
| PL-9 | (B2) citation over-broad; (3.132) printed without proof; `C^{-1}` walk expansion unprinted | `PROVED` OCR: Thm 3.12 covariant-Laplacian exception; (3.132) follows "…we will not repeat…"; Smith says "Theorems 3.1-3.12" | Narrow to Theorems 3.1-3.4, 3.9-3.11 (3.12 with explicit Δ-exception); replace literal `C^{-1}` walk clause by O1-derived kernel decay (bypasses (3.132)); or attach Sussman reconstruction with `CLAIMED` label |
| PL-10 | report Lemma A full-`B_4` claim | `COUNTEREXAMPLE` exact (B4 order 384, stabilizer 96, time-space swap breaks symbol; SO(4) rational rotation breaks) | Correct report/public copies: replace `B_4` by `B_4^sp` (96 elements) or label full-`B_4` E1-independence `OPEN`; do not cite as full-`B_4` counterexample |
| PL-11 | Sharp-time operator fields / contacts | `PROVED` sec10.tex:560-583 disclaimer; Lemma C exact re-derivation | Keep "equal-time Wightman values away from spatial coincidences" separate from "sharp-time operator fields" (do not report time-smoothing limit as operator fields) |
| PL-12 | External artifacts scope | `PROVED` counts/strings + README quotes | Always state: an external public claim Oct 319ecd5 = existence/Wightman, no uniqueness/gap, no Balaban B4; qed3 = 3D abelian Higgs, README claims unreplayed here; bharathsrivats = strong-coupling area law/clustering, not gap; Alpöge cite-only no license; Shoal #8/#11 protocol |
| PL-13 | Archived Lean companion B4C/RGIn (`0≤β_B` vs current TeX `β_B>0`) | Not rebuilt/audited here; grep of archived `the working archive:339` shows `0 ≤ βB`; report/SMITH_LEAN_AUDIT record `RGIn.hβB : 0 < p.b4c.βB` as extra input | `OPEN`/formal target: add `0<β_B≤1/7` from CRE p.255 + LF2 p.389 to Balaban package/B4C and drop extra `hβB`; rebuild and `#print axioms` (not done here) |

---

## 7. Claim ledger (PROVED / PROVED-CONDITIONAL / OPEN / RED FLAG)

| ID | Claim | Status |
|---|---|---|
| L1 | CRE `0.33` occurs exactly twice: p.246 (second ε₀) and p.262 (Thm 1) | `PROVED` OCR count/page check |
| L2 | Smith Remark 4.7 locators: p.246, (2.6)-(2.9), (2.46) from (2.44) p.263, "reading not printed statement" | `PROVED` TeX locator; semantic reading `PROVED-CONDITIONAL`/OPEN for full line audit |
| L3 | Prop. 4.30 algebra: band + `D'γ²≤T1(β_B)`, `2Eγ²≤T2(β_B)` ⇒ (2.6); T1(1/7)=15/49, T2(1/7)=15/64; sharp boundary equalities; β_B=0 fails | `PROVED` exact (`remark47_certificate.py`) |
| L4 | β_B∈(0,1/7] supported by CRE p.255 + LF2 p.389 primary OCR | `PROVED` locator; `PROVED-CONDITIONAL` UV transfer |
| L5 | E_± independence: CRE Cor 3 (depends on g_k) vs LF2 Thm 1+(0.1) (independent k,T_η,U_k); Smith (B4) matches LF2; Thm 4.8(v) independent k,N,ℓ,h | `PROVED` text; `PROVED-CONDITIONAL` for Thm 4.8(v) |
| L6 | β_B vs β₀ notation collision in Balaban papers, resolved by Smith's renaming | `PROVED` text |
| L7 | E1 scalar: E + I2 ⇒ E1_scalar on `S_{n,≠}`; frame E1 needs extra (SD), Ward, (AN) | `PROVED-CONDITIONAL` edges; premises `OPEN` |
| L8 | E4 coordinate: E (`hyp:terminal`) ⇒ E4_coord; other directions need E1; seed `D_N≤2/137` not proved in Smith | `PROVED-CONDITIONAL` edges; premises `OPEN` |
| L9 | E1 ⇏ from E0,E2,E3+translation+`B_4^sp`+mass gap+coordinate E4 | `PROVED` (anisotropic Gaussian; 96-element symmetry exact) |
| L10 | E1 ⇏ from E0,E2,E3+translation+**full `B_4`**+mass gap+coordinate E4 | `OPEN` (report Lemma A's family fails full B4: `COUNTEREXAMPLE`) |
| L11 | E4 ⇏ from E0-E3+E1+translation | `PROVED` (massless free scalar; exact rational inequality check) |
| L12 | Sharp-time operator fields ⇏ from OS/Wightman+E1+E4+unique vacuum | `PROVED` (exact lower-bound/factorization check; report Lemma C reduction) |
| L13 | an external public claim 319ecd5 counts 9,477/9,508 in submission subtree, 9,564/9,789 full tree; no uniqueness/gap; no β_B/B4/Remark 4.7 theorem | `PROVED` counts/README; non-transfer `PROVED` at statement level |
| L14 | qed3 Lean 396 files / 28 Balaban files; Apache-2.0; README no-sorry/axioms/no-hypotheses claims | `PROVED` counts/license; `CLAIMED` README claims not replayed |
| L15 | bharathsrivats area law/clustering strong coupling, not gap | `PROVED` README quotes; `CLAIMED` build/gate not replayed |
| L16 | Unconditional 4D SU(2) Wilson gap or existence proof from any of the above | `OPEN` / no - `RED FLAG` if claimed |

`RED FLAG`s: describing Remark 4.7 or (0.31) as printed theorem; claiming `β_B=0` suffices for Prop 4.30; treating CRE Cor 3 E_± as independent of g_k without LF2's uniform γ hypothesis; citing report Lemma A as full-`B_4` counterexample; claiming an external public claim 319ecd5 or qed3 Lean proves 4D YM gap or supplies Balaban (B4); describing bharathsrivats as mass gap; reporting sharp-time time-smoothing limit as operator fields.

---

## 8. Reproduce

From `[redacted]/yang-mills`:

```sh
python3 the working archive
python3 the working archive
python3 the working archive
```

Expected: `locator_audit.log` `155 PASS / 0 FAIL`; `remark47_certificate.log` `107 PASS / 0 FAIL`; `e1_e4_certificate.log` `24 PASS / 0 FAIL`. Inputs are read-only; SHA-256 prefixes of OCR/TeX sources are printed in Part 0 of `locator_audit.log`. Decimal displays are `NUMERICAL` only; all assertions use exact integers/Fractions or exact string/count checks.

**Residual limitations / OPEN blockers:**
1. All Balaban checks are on publisher-PDF OCR extracts (`the working archive`), not page images; human print check still needed for (2.6)-(2.9) finite exponent list, (2.46), (3.116)-(3.117), (3.132), (2.2)-(2.2)-(2.11), LF2 p.356 OCR `k`/`fe`.
2. No Lean build, Comparator replay, or lake build of any external/companion Lean artifact was performed here; qed3/an external public claim/Alpöge/bharathsrivats formal claims remain `CLAIMED` (report raw evidence counts/strings checked only).
3. Full-`B_4` E1 independence remains `OPEN` after the Lemma A correction.
4. All mass-gap foundations (`E`/Hyp. 10.16, `(I1)`, `(I2)`, frame E1, sharp-time fields, contacts, uniqueness) remain `OPEN`.

---

## 9. Credits and licences (external work used)

- **Shoal** `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues **#8** (V-2 isolated rerun/mode protocol) and **#11** (V-5 Alpöge-Sussman build 12,589 modules ~9h54m, axioms `propext`, `Classical.choice`, `Quot.sound`, SU(2), one observable, subsequence); credit per report raw snapshots.
- **an external public claim**, October 2026 Yang-Mills Lean construction package archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), folder `submissions/openai-20261028/submission`; README assessment: Wightman QFT from Wilson lattice for every simple compact G, **no unique infinite-volume limit, no mass gap**; KITP statements 3-4 via report.
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (12,591 Lean files; **no license file - cite only, no files copied**), main theorem `YangMills.wilson_subsequence` per Shoal #11/report.
- **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files; 3D abelian Higgs/scalar QED₃, not pure 4D YM), Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); **S. Armstrong**, `scottnarmstrong/balaban-lean` (Apache-2.0; 28 files reused in qed3 `lean/Balaban/`).
- **B. G. Srivats**, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling Wilson area law/exponential clustering, 664 theorems README claim, not mass gap).
- **T. Balaban**, Comm. Math. Phys. **98** (1985) 17-51; **99** (1985) 389-434; **102** (1985) 255-275 and 277-309; **109** (1987) 249-301; **116** (1988) 1-22; **119** (1988) 243-285; **122** (1989) 175-202 and 355-392 (OCR extracts from publisher PDFs via report; not page images).
- **Smith**, unrefereed preprint/TeX `the working archive,sec07,sec08,sec09,sec10.tex` + `refs.tex`; prior internal audits report `BALABAN_INPUT_VERIFY.md`, report `UV_OS_PROOF.md`, report `SMITH_45_AUDIT.md`, `L10_RECONCILIATION.md` (stale pages noted in PL-2).
- **report** external researcher survey (`the working archive`, `external_research/HANDOFF.md`) and raw evidence (`the working archive`), snapshot 2026-12-23 04:20Z.

No unlicensed material was copied; no shared or public files were edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
