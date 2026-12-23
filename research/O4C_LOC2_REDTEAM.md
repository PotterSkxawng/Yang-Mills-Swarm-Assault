# report - R1 Red-Team: Opening 28 (O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds)

**Slot:** report · **Role:** R1 Red-Team (hostile audit) · **Opening:** 28 / report Opening 25
**Date:** 2026-12-23 · **Work directory (all writes):** `[redacted]/yang-mills/the working archive`

**Labels (strict):** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `RED FLAG`.

---

## 0. Bottom line / verdict ledger

1. **No counterexample to actual `(LOC2*)`, `(O4c)`, or `(A1-C)` was found.** The conditional chain survives: `(LOC2*) ⇒ (O4c)` is `PROVED-CONDITIONAL` on `(LOC2*)`; `(LOC2*)` is `PROVED-CONDITIONAL` on `(W),(H),(A),(TL)` plus `(B5')`/Lemma 5.19; `(A1-C)` is `PROVED-CONDITIONAL` on the printed RG2 analyticity reading, with its cited secondary note absent. Print-only derivation remains `OPEN`; no 4D Wilson theorem, mass gap, `c₂^∞=B_L`, or a breakthrough claim is advanced.

2. **Exact Wick/product-rule count is `463`, not `575`, `437`, or `63` (`PROVED`).** The 23 pairings are `qC:1`, `rCC:3`, `aaC:1`, `avCC:3`, `vvCCC:15` (`1+3+1+3+15=23`), every pairing hypergraph is connected (`avCC` 3/3 one-cross; `vvCCC` 9 one-cross + 6 three-cross). Base-factor counts `2,3,3,4,5` give `1·4+3·9+1·9+3·16+15·25 = 4+27+9+48+375 = 463` two-derivative product-rule monomials; `23·25=575≤1024` is valid but loose. Exact rational brute-force Wick recursion on an independent `N=3` tensor set equals the 23-channel formula (`13944120599/69854400`).

3. **Two cross-report arithmetic/terminology errata on the exact count (`RED FLAG`, textual).**
   - `report REPORT.md:42` calls **63** the “exact” product-rule bound; `63=4+9+9+16+25` is the sum of `s²` over the five channels with multiplicity one, not the exact count over pairings. Correct: **463**.
   - `report REPORT.md:15,99` prints **437** (`1·2²+3·3²+1·2²+3·3²+15·5²`); this drops the third base factor of `aaC` (`2²` instead of `3²`) and the fourth base factor of `avCC` (`3²` instead of `4²`). Correct: **463**.
   - an earlier working report, an earlier working report, an earlier working report state **463** correctly.

4. **Cauchy-min lemma (`PROVED` with boundary qualifications).** report Lemma 1 is valid on the smaller polydisc, with exponent loss `δ→δ/2`, provided `F≠∅` for `b₁≠b₂`. The in-wave report sharp centered version (`M/(2r) exp(−δ max(a₁,a₂))`) is a valid improvement (constant factor 2 and `max` exponent; same `δ/2` worst case). Extremal `f=cζ₁ζ₂` attains the exponent loss exactly: with `M=3, r=1/2, q=1/2, D=4`, `|f_z|=|f_w|≤M q^D` holds with equality and `|f_zw(0)|=(M/r)q^D=2^D (M/r)q^{2D}` (violation factor `16=2^{T/2}`). Constant nuance: with first-derivative bounds on radius `2r_h`, the centered supremum is `M/(2r_h)q^D`; report’s uniform `M/r_h` has a harmless factor-2 slack at the center, while its exponent loss is sharp.
   - `F=∅` counterexample exact on 3×3 grid: `T({b₁})=T({b₂})=0`, `T({b₁,b₂})=4>0` (b₁=(0,0), b₂=(2,2)). All 729 single-`F` nonempty triples satisfy `T({b₁,b₂}∪F)≤T({b₁}∪F)+T({b₂}∪F)≤2max` (56 sharp equalities); e.g. `F=(1,0), b₁=(0,0), b₂=(2,0)`: `2=1+1`. Every actual base factor has `|F|∈{1,2,3,4}`, so no actual term meets `F=∅`.

5. **Internal-sum exponent `p₀`: `6` is false; `24` is correct (`PROVED` exact counterexample to the exponent-6 attachment argument; conclusion survives).** report `O4C_LOC2.md` (4.5) and the in-wave report report (lines 132, 213; check C5 is only `6<24`) claim up to six internal fluctuation indices give `(1+|x|)^6`. In 4D `Z⁴`, take `x=(D,D,D,D)`: every `y` in the box `[0,D]^4` (there are `(D+1)^4` of them, versus `|x|₁+1=4D+1` in a tube around one path) has `T({0,x,y})=|x|₁=4D`, because a monotone path through `y` has length `4D` and `dist(0,x)=4D` is a lower bound. Six coordinatewise-ordered tuples in the box number `C(D+6,6)^4` and all have `T=4D`; e.g. `D=10`: `C(16,6)^4=4.112×10^{15}` vs `(1+|x|)^6=4.750×10^9`, ratio `8.66×10^5` (and ratio `2.04×10^{21}` at `D=100`). Thus no constant `C_6` gives `(1+|x|)^6 e^{−δ|x|}`. The crude bound `(1+|x|)^{24} e^{−δ'|x|}` is valid (six 4D sums, as already stated in report §5.2 and report) and absorbs into `C_5^{(2)}e^{−δ_1^{(2)}|x|}` with unchanged conclusion. **Action:** correct report (4.5) and report lines 132/213; keep `p₀=24` (and do not cite `6<24` as a proof).

6. **Torus split and boundary terms (`PROVED-CONDITIONAL`, minor wording repair).** Good-ball count `ℓ^{24}` and `ℓ^4` volume; bad-ball tree distance `≥ℓ/4`; exact integer maxima `ℓ^{24}e^{−κℓ}=` at `ℓ=24/κ` and `ℓ^{24}e^{−κℓ/2}` at `ℓ=48/κ` (κ=1: 24 and 48). report §4.3’s phrase “summing over at most `Cℓ^{24}` choices of `F` on the torus and on `Z⁴`” is not literal for `Z⁴` (the complement of the `ℓ/4` ball is infinite). Repair (already in report §5.3): sum the infinite-volume outside-ball tail geometrically; exact shell tail `∑_{|y|∞>L} e^{−|y|∞}` at `L=4,8,12` is `1.315×10², 1.138×10¹, 5.832×10^{-1}`. No gap in the conclusion.

7. **Rate/radius repairs to report (`PROVED`, consistent with report/224).** `(B3)(a)` gives summability only for `κ'≥κ/2`, while `κ_B=(1−2δ)κ` gives `κ_B/2=(1/2−δ)κ<κ/2` for every `δ>0` (not only large `δ`; checked `δ=1/10, 3/10`). Correct split: `κ_B=κ/2+δ₀`, `δ₀=(1/2−2δ)κ>0` iff `δ<1/4`; then `(L2*) p=0,1,2` and row sums follow with rate `δ₀` (or `min(δ₀,δ_H)`, then half via Cauchy-min), `A₀` absorbing `c_Σ`. Cauchy-min gives `p=2` on `D_{r₀/4}` (`r=r₀/8`, `2r=r₀/4<r₀/2`), not `D_{r₀/2}`; replace `r₀/2` by `r₀/4` throughout. Harmless to `(O4c)`.

8. **Complex-B holomorphy: printed vs derived (`QUOTE` + `OPEN` at strict print-only level).** OCR `the working archive:190` (Lemma 1, (1.34)) and `:226` (Lemma 2) read “defined and analytic on the space … × {B: |B|<ε₁ g_k^{−1} on Y}” with the `(U,J)` space complex; the OCR B-factor shows **no explicit complex superscript**. Thus a natural reading supplies joint holomorphy in complex `B`, but a strict print-only audit can refuse the complex-`B` marker. The cited secondary note `the working archive` is **absent** from the workspace (glob confirms no copy); `the working archive:60` prints `SKIP missing BP_RG2` and still reports all-pass. No counterexample to `(A1-C)` exists; the exact residual is `(A1-C)` of O4AB §2.3 unless the complex-`B` reading is granted. earlier working reports’s “printed at lemma level” needs this OCR caveat.

9. **`N_b^3` expectation vs pointwise extremal - the key report correction: report C14 and report item 4.2.1 do not refute O4AB line 82.** O4AB §2.2 assumes `|W_U(z)|≤a'N_b` on the **polydisc** `{|z(b)|<ε₁}` (from RG2), not on the Euclidean ball `‖z‖₂≤ε₁`.
   - **Under the actual polydisc hypothesis, the O4AB pointwise bound `|W_{A,n}(B)|≤C₀N_b(Ξ^n+Ξ^{n+2})` is TRUE (`PROVED`).** For every homogeneous holomorphic degree-`m` component `f_m` of a holomorphic `f` bounded by `M` on `|z_b|<ε₁`, scaling `B` by `ε₁/Ξ(B)` into the polydisc gives `|f_m(B)|≤M(Ξ(B)/ε₁)^m`. For `W^{cal}_{A,n}` (`M=a'N_b`) this gives `a'N_b ε₁^{-n}Ξ^n`; for `V_{A,n+2}` (`|V_U(z)|≤½a‖z‖₂²≤½a d_G N_b ε₁²` on the polydisc) this gives `½a d_G N_b ε₁^{-n}Ξ^{n+2}`. Thus the `N_b` factor is valid. The parenthetical justification in O4AB line 82 (`‖B‖≤√(d_G N_b)Ξ, absorbed into N_b`) is **invalid** as written (it only yields `N_b^{1+n/2}`), but the displayed final inequality is correct and sharp: `W_U(z)=a'Σ_b z_{b,1}` has polydisc supremum `a'N_bε₁` and attains `a'N_bΞ` at `B_{b,1}=Ξ`.
   - **report item 4 / check C14 is not a counterexample.** C14 evaluates `W^{cal}_{A,1}=a'N_b‖B‖` at `B(b)=Ξ`, getting `1732.05Ξ` vs `100Ξ` (`d_G=3,N_b=100`). But `B↦‖B‖` is not complex-linear/homogeneous holomorphic; any linear functional bounded on the polydisc has `ℓ¹` coefficient norm `≤a'N_b/ε₁`, hence value at `B_b=Ξ` `≤a'N_bΞ` (exact sample: max valid linear value `100Ξ`, not `1732.05Ξ`). The extra factor `√(d_G N_b)` in C14 comes from misreading the loose line-norm Cauchy bound as an extremum.
   - **report item 4.2.1 is correct only for a *different* hypothesis.** For the weaker/stronger? domain condition `|W_U(z)|≤a'N_b` on the **Euclidean ball** `‖z‖₂≤ε₁` (a smaller domain than the polydisc, hence a strictly weaker assumption), `W_U(z)=cΣz` with `c=a'N_b/(ε₁√D)` is admissible and attains `cDΞ=a'N_b√D Ξ/ε₁ = a'√(d_G)N_b^{3/2}Ξ/ε₁`; exact check `D=100`: `polydisc sup=1000 > 100`, so this function **violates the O4AB polydisc bound** and is not a counterexample to O4AB. Classification: polydisc class → exponent `N_b`; Euclidean-ball class → exponent `N_b^{3/2}` (sharp); `(LOC2*)` row-sum class → linear `D=d_G N_b` pointwise (`A₀D(Ξ+Ξ³)`) and expectation (`|z₂|≤15A₀⁵D` in report Theorem 2, which is consistent with our Wick check).
   - **Expectation bound `|z₂|≤K₂^z N_b³` is valid (`PROVED` algebra).** Exact rational substitution verifies O4AB’s `K₂^z` five-term formula equals the `N_b³` coefficient of `E[Q₂]` under `E‖B‖^{2p}=(2p−1)!!(d_G C_C)^p N_b^p` (`p=1,2,3`: coefficients `1,3,15`); the `N_b²` terms are absorbed by `N_b²≤N_b³` (`N_b≥1`). Sample `a=2,a'=3,ε₁=5,d_G=3,C_C=7`: `K₂^z=74907/25`, `N_b²` coefficient `1386/25`, `N_b³` coefficient `73521/25`.
   - **Exponent chain exact:** `N_b³g²≤g^{13/8}`, `N_b⁶g⁴≤g^{13/4}`, `N_b⁹g⁶≤g^{39/8}`, `g‖B‖³≤g^{67/112}`, `gN_b‖B‖≤g^{83/112}`, `g⁵‖B‖⁷≤g^{65/16}`, `g⁵N_b‖B‖⁵≤g^{471/112}`, `g^{7·67/112}=g^{469/112}`, `j=6` net `39/8`.

10. **Consumer/status unchanged.** `c₂^∞=B_L`, `c₂^∞≤B_L`, history independence, `(LIN)`/`R_F1`, `B_eff` evaluation, `(I1),(I2)`, Smith `E`, v4 `(P)`, mass gap: `OPEN`. report hygiene items (canonical `research/report.md` vs duplicate `research/O4C_LOC2.md`; stale `O4AB` copy; absent `research/raw/smith_ym_2026-11-09.txt` path) remain valid.

---

## 1. Verdict table

| Item | Verdict | Exact residual / evidence |
|---|---|---|
| 23 Wick pairings, all connected | `PROVED` | matching enumeration; rational Wick recursion (`B1-B8`) |
| 463 differentiated product-rule monomials | `PROVED` | `4+27+9+48+375=463`; errata 63 (report), 437 (report) |
| Cauchy-min lemma / sharp centered form / extremals | `PROVED` with `F≠∅`, radius `D_{r₀/4}` | report Lemma 1; report §2; exact extremal `C4-C6` |
| Tree localization `(LOC2*)` | `PROVED-CONDITIONAL` | named readings `(W),(H),(A),(TL)` + `(B5')`/Lemma 5.19 |
| `(O4c)` kernel decay / second moment / torus comparison | `PROVED-CONDITIONAL` on `(LOC2*)` | `p₀=24`, not 6; torus split check `E1-E7` |
| Complex-B holomorphy `(A1-C)` | `PROVED-CONDITIONAL` / citation gap | rg2 OCR lines 190,226 (no explicit complex-B superscript); BP note absent; `OPEN` print-only |
| Pointwise `N_b` bound (polydisc class) | `PROVED` | homogeneous max-norm scaling; O4AB line 82 final bound true, its `‖B‖` justification flawed |
| Pointwise `N_b^{3/2}` (Euclidean-ball class) | `PROVED` different hypothesis | report counterexample valid there; violates polydisc bound |
| Expectation `|z₂|≤K₂^zN_b³`; row-sum `|z₂|≤15A₀⁵d_GN_b` | `PROVED` algebra | `K₂^z` five terms exact; report Thm 2 consistent |
| `c₂^∞=B_L`, history independence, L10/E/mass gap | `OPEN` | untouched |

---

## 2. Reproducibility

From this directory:
```sh
python3 w37253_checks.py > w37253_checks_output.txt 2>&1
```
Pure Python 3 stdlib, deterministic, no network. Output ends `SUMMARY PASS=49 FAIL=0 TOTAL=49` (checks A1-A12, B1-B8, C1-C6, D1-D3, E1-E7, F1-F7; table files written in this directory). The finite checks are combinatorial/algebraic/toy-model assertions; they are not 4D gauge-theory evidence and do not upgrade any conditional claim.

## 3. Limits

- OCR extracts (`rg2.txt`, `sec03.tex`) are text, not page-image print audits; the complex-`B` marker and all bibliographic locators remain subject to a print-copy audit.
- No line-by-line re-derivation of `(W),(H),(A),(TL)` or of the newer `(B5')`/Lemma 5.19 from PBG/RG2 was attempted here; we audited their stated content, consistency, and the exact combinatorics/constants that consume them.
- `p₀=24` is a worst-case polynomial count; sharper geometry could lower it but cannot lower it to 6 uniformly (box-chain lower bound).
- report’s external-comparator statements and all the public repository text were read only as context; no external source was used as a premise here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
