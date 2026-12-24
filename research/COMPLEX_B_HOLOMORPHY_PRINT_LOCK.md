# Complex-B holomorphy in Balaban RG2: page-image print lock and independent reconstruction from the printed proof

## Integrator card

- **Exact claims / labels.** (1) **Page-image print lock (`PROVED`/`QUOTE`):** the published Balaban paper, Comm. Math. Phys. **116** (1988) 1-22, prints Lemma 1 on p. 9 and Lemma 2 on p. 11 saying that the localized fluctuation activities `V'_k(Y,U,J,B)`, `V_k(Y,U,J,B)` are "defined and analytic on the space" (1.34), where (1.34) is `𝔘^c_{k+1}(Y,(1+β)α₀,(1+β)α₁,α₀) × {B: |B| < ε₁ g_k^{-1} on Y}`; the proof body prints analyticity in `B'`/`B` on pp. 6 and 10 with complex Cauchy contours in the localization parameters on pp. 5, 7, 10. (2) **Sharp print obstruction (`COUNTEREXAMPLE` to an explicit-symbol claim):** the printed page does **not** put a superscript `c` on `B` (or on `B'`) in (1.34) or on p. 10; only `𝔘` carries the printed `c`. The earlier OCR display was faithful on this point. (3) **Complex-B holomorphy (`PROVED` from the printed statements under the standard meaning of "analytic" on the complexified space; otherwise `PROVED-CONDITIONAL` on that single reading):** `V'_k` and `V_k''` are holomorphic in complex `B` on (1.34); this follows independently from the printed contraction/Cauchy proof and does **not** need the missing secondary reconstruction note. (4) **Constant accounting (`PROVED`):** the missing note's only addition, `C₁→2C₁`, is absorbed into Smith's `a'` (replace `a'` by `2a'`); no exponent or decay rate changes. **Strict literal-symbol reading:** if one demands an explicit printed `B∈𝔤^ℂ` glyph, that glyph is absent and the gap is notational only; the full-radius statement remains a reading, not a printed glyph.
- **Scope.** Primary-source page-image audit of Balaban RG2 (CMP 116, 1988, pp. 1-22) and the complex-`B` input to Smith `(B3)(b)`/`(A1-C)`. No actual 4D SU(2) Wilson closure, no `c₂^∞=B_L`/`B_eff` evaluation, no mass gap, no Clay claim.
- **Constants.** Publisher PDF: 2,267,099 bytes, SHA-256 `5ce83489877f4315a831899d2460e1941caaa9a5620111eef04666b351c5cb47`, 22 pages; page images at 200 dpi with hashes in `src/sha256.txt`. Printed symbolic constants `C₁,C₂,C₃,q,ε₁,g_k,κ₁,a₁,δ,β,α₀,α₁`; `C₁→2C₁` absorbed into `a'`; no numerical exponent changes (`N_b³g⁴`, log powers `20/32`, decay rates unchanged).
- **Files.** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (`SUMMARY PASS=25 FAIL=0 TOTAL=25`), `rg2.pdf`, `src/pg-05.png` … `src/pg-11.png`, `src/p{6,7,9,10,11}.txt` (page text extracted from the PDF), `src/sha256.txt`, `NOTES.md`.
- **One-line public summary.** A page-image audit of Balaban's published RG2 paper confirms the printed analyticity statements for the localized fluctuation activities on the complexified configuration space times the B-ball, shows that the printed text has no complex superscript on B itself, and independently reconstructs complex-B holomorphy without the missing secondary note.
- **Opening exploited.** Prior residual R1/seed reading: complex-`B` holomorphy rested only on an OCR reading of RG2 Lemmas 1-2 and Smith `(B3)(b)`, with no page-image or line-level lock and with the `BP_RG2_COMPLEX_B.md` citation dangling.
- **Ledger item moved.** C11-L2 (complex-`B` holomorphy from primary sources and line-level print lock): moves from OCR-only `PROVED-CONDITIONAL`/strict print-only `OPEN` to a page-image line-locked primary-source verdict: printed analyticity in `B` is locked; the explicit complex-superscript strengthening is refuted; complex-`B` holomorphy follows from the printed proof and the only missing-note constant is absorbable.

---

## 1. Primary source and page-image evidence

Source: T. Balaban, *Renormalization group approach to lattice gauge field theories. II. Cluster expansions*, Commun. Math. Phys. **116** (1988), 1-22, DOI `10.1007/BF01239022`, Project Euclid `cmp/1104161193` (open access). The publisher PDF (ABBYY FineReader text layer) was obtained in full and hashed; pages 5-11 were rendered at 200 dpi with `pdftoppm` and inspected as page images. The PDF is **not** redistributed; all page images and text extracts are local evidence.

Page-image files and hashes (SHA-256 in `src/sha256.txt`):

| printed page | image | role |
|---|---|---|
| 5 | `src/pg-05.png` | contraction in complex `s`, `X` arbitrary `𝔤^c`-valued, complex Cauchy formula |
| 6 | `src/pg-06.png` | `H_k(s(Y₀),B')` analytic in `s(Y₀),B'`; `H_k(s(Y₀),B')` analytic in `s(Y₀),B` for `|s|≤e^{κ₁}`, `g_k|B|<ε₁` |
| 7 | `src/pg-07.png` | complex `t_□`/`σ` contour circles; (1.21)-(1.25); analyticity of terms in `U,J` |
| 8 | `src/pg-08.png` | bounds (1.26)-(1.30) and summation |
| 9 | `src/pg-09.png` | Lemma 1, (1.33)-(1.36), domain (1.34) |
| 10 | `src/pg-10.png` | analytic function of `(U,J)` and of `B'` on domain `{B': e^{16κ₁}|B'|≤a₁}`; analytic in `σ(Y)` on polydisc; (1.38)-(1.40) |
| 11 | `src/pg-11.png` | Lemma 2, (1.41)-(1.43), analytic on (1.34), `G^c`-valued gauge invariance |

---

## 2. Line-locked printed statements

Line numbers below are the `pdftotext -layout` line indices in `src/p{6,7,9,10,11}.txt` (reproducible from the hashed PDF).

### 2.1 Lemma 1 and (1.34), printed p. 9

- `src/p9.txt:13-15`: "At first we notice that each term is defined and analytic on the corresponding space (1.3.16) restricted to the domain `Y`. All these spaces contain the subspace `𝔘^c_{k+1}(Y,(1+β)α₀,(1+β)α₁,α₀)`, and all the terms are defined and analytic on it."
- `src/p9.txt:33-38`: "**Lemma 1.** The second expression in the fluctuation field action in (I.2.13) is represented as the sum ... For each term in the sum there exists a function `V'_k(Y,U,J,B)`, defined and analytic on the space"
- `src/p9.txt:40` (printed (1.34)):
  `𝔘^c_{k+1}(Y,(1+β)α₀,(1+β)α₁,α₀) × {B: |B| < ε₁ g_k^{-1} on Y},   (1.34)`
- `src/p9.txt:44-46`: absolute constants `C₁,C₂,q` and bound (1.36):
  `|V'_k(Y,U,J,B)| ≤ E₀ ε₁ C₁ M^q exp C₂κ₁ exp(−(1−2δ)κ d_k(Y))`.

**Print-lock finding (literal glyph):** the printed (1.34) carries the superscript `c` on `𝔘` (complexified configurations `U,J`) but **no** superscript `c` on `B`. The statement says "analytic on the space (1.34)" without writing `B∈𝔤^ℂ`.

### 2.2 Lemma 2, printed p. 11

- `src/p11.txt:16-21`: "**Lemma 2.** The fluctuation field action is represented as the sum ... For each term in the sum there exists a function `V_k(Y,U,J,B)`, defined and analytic on the space (1.34), and satisfying the corresponding equality (1.35). This function is a sum of two terms ... (1.42)"
- `src/p11.txt:24-31`: bound (1.43) for the quadratic-form matrix elements `Q(Y,B,b')` with constant `C₃`; `V''_k(Y,B)` satisfies (1.36); and "The functions `V_k(Y,U,J,B)`, and both terms in (1.42), are gauge invariant ... for `G^c`-valued transformations `u` in a sufficiently small neighborhood of all `G`-valued transformations."

Again the printed text has no explicit `c` on `B` in (1.42)-(1.43).

### 2.3 Proof body: analyticity in `B` and complex contours

- p. 5 (`src/pg-05.png`): "`X` is an arbitrary `𝔤^c`-valued function on `Y₀^{(k)}`, the parameters `s(Y₀)` are complex valued"; "the fixed point is an analytic function of `A',s(Y₀)`".
- p. 6 (`src/p6.txt:31-33`): "It is an analytic function of `s(Y₀),B'`, satisfying the bound `|H_k(s(Y₀),B')| ≤ 4B₀ e^{16κ₁}|B'| < ...`" (1.18).
- p. 6 (`src/p6.txt:45-46`): "Gathering together the above statements and estimates we obtain that `H_k(s(Y₀),B'))` is an analytic function of `s(Y₀),B`, for `|s(Y₀)|≤e^{κ₁}` and `g_k|B|<ε₁`."
- p. 7 (`src/pg-07.png`, `src/p7.txt:26-27`): "the `t_□`-integration is over the circle (1.22), and the `σ(Δ)`-integrations are over the circles `|σ(Δ)|=e^{κ₁}`"; (1.23) is an explicit product of complex Cauchy integrals.
- p. 10 (`src/p10.txt:34-38`): "It is an analytic function of `(U,J)` in the space `𝔘^c_{k+1}(T_η,α'_0,α'_1)`, and of `B'` in the domain `{B': e^{16κ₁}|B'|≤a₁ on Y}`, as it follows from the considerations of the beginning of the section. The underintegral expression is analytic in `σ(Y)` on the polydisc `|σ(Y)|≤e^{κ₁}`."
- p. 10 (`src/p10.txt:40-49`): expansion of (1.38) in `B'` to second order with derivatives `∂²/∂B'_μ(x)∂B'_ν(y)` and bound (1.40), using complex contour (1.38).

---

## 3. Verdict on the explicit complex-`B` marker

**Sharp print obstruction (`COUNTEREXAMPLE` to "the printed page displays `B^c`").** The page-image shows the exact printed (1.34) and p. 10 `B'` domain contain no `c` superscript on `B` or `B'`, and RG2 nowhere writes `B∈𝔤^ℂ` in these pages. Therefore any statement that the printed page-image has an explicit complex-`B` superscript is false; the OCR transcription was accurate on this glyph. This is a notational/textual obstruction, not an analytic counterexample to holomorphy.

**What is printed is still an analyticity statement.** Lemma 1/2 say `V'_k,V_k` are "defined and analytic on the space (1.34)"; p. 6 explicitly calls `H_k(s(Y₀),B')` "an analytic function of `s(Y₀),B'`" and then of `s(Y₀),B`; p. 10 explicitly calls (1.38) "analytic ... of `B'` in the domain `{B': e^{16κ₁}|B'|≤a₁}`", and its proof body works in `𝔤^c`-valued fields with complex Cauchy contours. Under the standard meaning of "analytic on a complex domain" (which is also the meaning used in the printed p. 5 contraction, where `s` is complex and `X` is `𝔤^c`-valued), these printed sentences are precisely joint holomorphy in complex `(s,B')` and `(s,B)`.

---

## 4. Independent reconstruction from the printed proof (no secondary note)

The following route uses only printed equations and bounds; it does not use `BP_RG2_COMPLEX_B.md`.

1. **Complexified fixed point (printed pp. 5-6).** For fixed complex `s(Y₀)` with `|s|≤e^{κ₁}`, the operators `H(s),G(s),H₀(s)` are analytic in `s` and bounded by (1.11). The map `D(H(s),A')` of (1.3) is a contraction on `{X: |X|<4C₂ε₂²}` in the complex Banach space of `𝔤^c`-valued fields (`X` arbitrary `𝔤^c`-valued on p. 5; estimates (1.13)-(1.14) use only the absolute bounds, no reality). Its fixed point is holomorphic in `(A',s)`.
2. **`H_k` holomorphic in `B'` (printed p. 6).** Equation (1.4) with `H(s),G(s),H₀(s)` has a fixed point `A₀(s,H₀(s)B')` holomorphic in `(B',s)` on `|B'|<ε₃` by the same contraction (`(1.15)-(1.16)` use only absolute bounds). Substituting into (1.17) gives `H_k(s,B')` holomorphic on `|s|≤e^{κ₁}`, `|B'|<ε₃`, printed (1.18).
3. **Substitute `B'` from `B` (printed p. 6 (1.19)-(1.20)).** `B'=g_k C B − h\tilde D(g_k C B)` is a composition of holomorphic polynomial/functional operations; with `g_k|B|<ε₁` and `|B'|≤C₁g_k|B|<C₁ε₁` (printed (1.20), with `C₁ε₁` small), `H_k(s,B')` is holomorphic in `(s,B)` for `|s|≤e^{κ₁}`, `g_k|B|<ε₁` - exactly the printed conclusion at the bottom of p. 6.
4. **Cauchy representation and uniform limits (printed pp. 7-11).** `V'_k` and `V_k` are obtained by finite sums of terms (1.23)/(1.38) expressed as contour integrals over complex `t_□` and `σ(Δ)` circles, with compositions of `E`, `H_k`, and quadratic-form coefficients. The bounds (1.24), (1.29), (1.36), (1.39), (1.43) are absolute and uniform in `U,J,B` on the domain; the sums converge uniformly. Uniform limits of holomorphic functions are holomorphic, and `(U,J,B)↦(U,J,B')` is holomorphic; hence `V'_k` and `V_k''` are holomorphic in complex `B` on (1.34) and obey (1.36)/(1.43) with the printed constants `C₁,C₂,C₃,q`.

**Conclusion.** Complex-`B` holomorphy of `V'_k` and `V_k''` (and the quadratic form) follows from the printed RG2 statements and proof with `C₁,C₂,C₃,q` exactly as printed. The missing secondary note is not needed for the analyticity statement; its only role was a conservative factor `C₁→2C₁` when complexifying a real-`B` reading. This factor is absorbed into Smith's `a'` by replacing `a'` with `2a'` (or into the sum over `Y∋b`); since `a'` enters `(B3)(b)` only in the additive per-bond bound `|W_U(z)|≤a'N_b`, no `N_b` or `g` exponent or log power changes.

**If a strict reader insists on real-`B` analyticity only.** The same printed proof already works on `𝔤^c`-valued `X,A',B'` with no reality hypothesis, so the real-only reading is not forced. Even so, the standard real-analytic-to-holomorphic complexification gives a holomorphic extension on a smaller complex ball `{|B|<ε₁'}` with `ε₁'<ε₁` and a finite adjusted constant; it cannot preserve the explicit printed radius without the complex reading, but no mathematical counterexample to `(A1-C)` results.

---

## 5. Consequence for the ledger item / Smith `(B3)(b)` and `(A1-C)`

- **Printed analyticity lock:** RG2 p. 9 Lemma 1 (1.34), p. 11 Lemma 2 (1.41)-(1.43), p. 6 analyticity in `B`, p. 10 analyticity in `B'` are now verified from page images, not OCR.
- **No printed complex superscript:** the explicit `B^c`/`B∈𝔤^ℂ` glyph is absent; the print-lock verdict records this sharp notational obstruction instead of silently claiming a printed symbol.
- **Conditional front:** `(A1-C)`/Smith `(B3)(b)` holomorphy in complex `B` is `PROVED` from the printed RG2 proof under the standard meaning of printed "analytic"; if one refuses that reading, the exact residual is the notational demand for an explicit `B∈𝔤^ℂ` glyph, while the real-analytic complexification alternative remains available on a smaller ball.
- **No actual-Wilson claim:** this report closes only the source-lock item; actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, `c₂^∞=B_L`, history independence, `B_eff=B_L`, mass gap and Clay remain `OPEN`.

---

## 6. Reproducibility

From this directory:
```sh
python3 checks.py    # 25 PASS / 0 FAIL -> checks.log
```
`checks.py` verifies the PDF magic/size/SHA-256, page-image hashes for pp. 5-11, the presence of Lemma 1/(1.34)/Lemma 2/(1.34) in the extracted printed page texts, the absence of an explicit `c` on `B` in the (1.34) line, the printed `B`/`B'` analyticity and complex-circle statements, and the exact constant absorption `C₁→2C₁→2a'` with unchanged exponents. `pdftotext -f N -l N -layout rg2.pdf` reproduces `src/p{6,7,9,10,11}.txt`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
