# Hostile audit of the Balaban (B1)-(B6) package for the 4D SU(2) Wilson existence chain

**Scope.** This is an adversarial source-and-constant audit of the Balaban structural input `(B1)-(B6)` used in the weak-coupling existence chain for four-dimensional SU(2) Wilson lattice gauge theory (Smith's structural theorem and the cited CMP papers of Balaban, 1984-1989). It proves no new actual-Wilson theorem or counterexample: 4D SU(2) Wilson existence, UV-OS completeness, uniqueness, continuum mass gap, Wightman fields and the Clay problem remain **open**. Nothing toy, finite, model-class or conditional is promoted to an actual-Wilson result.

## 1. Bottom line

- **Line-locked inventory.** Every clause of the structural theorem `(B1)-(B6)` was mapped to its printed Balaban source, its patch status, its load-bearing existence-path use, and its kill-test relevance. Reference counts across the 23 TeX files of the paper: `(B1)-(B6)` occur 8, 3, 44, 8, 10 and 12 times; the added-family lemma `s03:lem:added`, the enlarged-reserve lemma `s03:lem:reserve`, the property lemma `s03:lem:F14` and the coupling-hypothesis remark `s03:rem:B4coupling` occur 13, 8, 6 and 6 times; the printed-without-proof operator bound `(3.132)` occurs **zero** times.
- **Strict kill-test outcome.** The unprinted `(B5)` extension of the small-field second-stage expansion to an *added family of activities* is load-bearing for the main existence theorem (explicitly invoked in the theorem statement and in the marked-family, fixed-box and source-representation constructions) and is not implied by the coupling-hypothesis reading `R47` + `UV_FEAS`. The printed `(B1)-(B3)` core, by contrast, closes conditionally with uniform constants. A literal `B1-B3` reading of the atom name and the package-wide `(B1)-(B6)` scope therefore give different verdicts and must both be reported.
- **New source-fidelity finding: companion metadata contradiction.** The paper's generated companion table lists `Lemma added`, `Lemma reserve`, the coupling remark and `Lemma F14` among items "**not used by Theorem 1.1**", directly contradicting the main theorem statement ("used through the reading of its coupling hypothesis (B4) … and through Lemmas added, reserve and F14") and the proofs (which invoke them at the marked-family, coupling-response and fixed-box steps). The paper text and proof bodies govern; this is generated-metadata drift and does not reduce load-bearingness.
- **New primary-text confirmation.** Balaban's CMP 122 paper (Theorem 1 and eq. (0.1), p. 356) prints that the two-sided energy constants `E_-`, `E+` are independent of the torus variable and the configuration. This upgrades an earlier "not print-verified" caveat on the torus-uniformity clause of `(B4)` to OCR-text support (page-image spot check still advisable).
- **No circularity; exact constants verified; one residual on `(B3)(b)`.** The operator-bound lemma that closes the `(B3)(b)` Gaussian margin uses only printed PBG Theorems 3.1-3.3 and 3.11 and neither the margin itself nor `(3.132)`. The complex identity `Re C^{-1} = C^{-1}(Re C)(C^{-1})^*` holds exactly with the Hermitian-part convention; `S_4(1/2)=81`, `B_C=1296`, `K_0=1/1679616`, `2a+theta=9K_0/10<=K_0`. However, the margin's step "`V_U` vanishes to order >=3 and is holomorphic on `|z| < epsilon_1` with uniform constants, hence its quadratic coefficient obeys `a(epsilon_1) <= C epsilon_1`" is not valid from shrinking-disk holomorphy alone: the toy family `V_epsilon(z)=z^3/epsilon^2` is holomorphic on `|z|<epsilon` and cubic yet has `sup |V_epsilon|/|z|^2 = 1/(2 epsilon)`, which grows as `epsilon -> 0`. The step needs an extra reading - a fixed holomorphy radius `r_1>0` with bound `C` independent of `epsilon_1`, giving `a(epsilon_1) <= 2 C epsilon_1 / r_1^3`. The `(B3)(b)` margin is therefore conditional on the operator-bound lemma plus a uniform third-order coefficient bound, not on the printed statement alone. The corrected `UV_FEAS` cap (adding the missing second comparison `2E gamma^2 <= 15/64` at `beta_B=1/7`) passes on a 75-point exact rational grid; the old single cap fails at `(A_L,E,D',gamma^2)=(1/4,1,19/8,120/931)`.
- **Hostile qualification of the report added-family line-audit.** A line-by-line check of `s03:lem:added` against Balaban CMP 116 Section 2 finds no failing printed inequality and closes the five bookkeeping obligations at reading level. It does **not** yet earn an unqualified conditional-proof label: (a) the lemma's own hypotheses - Gaussian domination of the exponential of quadratic parts on distinct domains, and total quadratic growth `<= (1/8) theta ||B||^2` - are not verified for the actual marked/regular-birth families fed by the marked-family proposition; (b) the OCR extract of CMP 116 is fragmentary at key displays (2.18)-(2.25), (2.28), (2.32)-(2.34) and no page-image check exists; (c) the upgrade from `(1/2)E_0` to `E_0` is a threshold re-definition, not a printed line; (d) the meta-claim that CMP 116 Section 2 uses the input only through the listed bounds remains a reading (as Smith states).
- **Kill-witness mapping corrected.** The coupling-hypothesis reading `R47` is explicitly granted by the kill predicate (which reads "nor implied by R47 + UV_FEAS") and cannot serve as its own violating hypothesis; the property lemma `F14` (linearity of the irrelevant-remainder bound (0.29) in CMP 109 Section 5) is a derived-lemma reading, not a literal `(B1)-(B6)` clause. After accepting the added-family lemma at reading level, the surviving literal `(B1)-(B6)` witness is the `(B6)` later-birth bound (1.82), printed only for `j=1` with a "same computation" sketch for `j>1`, which is load-bearing for large-field components born at every step and is not implied by `R47 + UV_FEAS`.

## 2. Load-bearing clause table

| Clause | Printed/derived status | Load-bearing use and audit note |
|---|---|---|
| `(B1)` background minimizers: existence, uniqueness, minimality, analyticity, compatibility | printed (CMP 102 variational theorem; CMP 109 (1.1), (2.2)-(2.3)) | citation patch: add CMP 102 alongside CMP 99; no math gap |
| `(B2)` propagators `K, M_a, C, C'`: positivity, bounded inverses, kernel decay/walks | printed (PBG Theorems 3.1-3.4, 3.9-3.11, Cor. 3.5-3.6) | literal `C^{-1}` bound (3.132) is printed without proof (PBG p. 422) but not load-bearing: zero occurrences, kernel decay derived from weighted coercivity; Theorem 3.12 excludes the covariant-Laplacian inequality (3.42) |
| `(B3)(a)` localized effective action, analyticity, decay, sum bound | printed (CMP 109 Theorem 3; CMP 116 Lemmas 3, (2.38)/(2.41)) | no gap |
| `(B3)(b)` fluctuation integral, packaging `W=g^{-2}V_U(gB)+W_U(gB)`, margin `C^{-1} >= (2a+theta)1` | printed integral + derived packaging + margin proved conditionally | closed from the operator-bound lemma **plus** a uniform third-order coefficient bound (or fixed analytic radius) for `V_U`, which is a reading not printed in the `(B3)(b)` statement; no PBG Theorem 3.15 constant and no (3.132) used |
| `(B3)(c)` Gaussian factor walk expansion | printed (CMP 102 (63) p. 272; CMP 116 p. 21) | no gap |
| `(B3)(d)` increments, torus limit, second moment, irrelevance | printed (CMP 109 (1.20)-(1.22), (5.1)-(5.10), (5.37)-(5.43)) | no gap |
| `(B4)` complete-density two-sided bound, `E_pm` independent of step/torus/configuration | printed (CMP 122 Theorem 1, (0.1), p. 356) | literal coupling bound (0.31) is not printed as a theorem; replaced by the Remark 4.7 reading `R47` + `UV_FEAS`, proved conditional by the ultraviolet-stability proposition |
| `(B5)` printed two-stage fluctuation expansion | printed (CMP 116 Lemmas 1-3, (1.33)-(1.43), (2.1)-(2.41)) | no gap |
| `(B5)` added-family extension `s03:lem:added` | **not printed** (theorem explicitly says "not part of the printed statement"; proof "not printed in [Bal88a] … rests on the reading of (2.1)-(2.41)") | load-bearing: main theorem statement, marked-family/fixed-box/source constructions; line-audit closes obligations at reading level with residuals listed above |
| `(B6)` large-field histories core: factorization, positivity, reserve, size recursion, (1.89), resolution time | printed (CMP 122 (1.71)-(1.89), Section 2) | no gap |
| `(B6)` all-`j` birth bound (1.82) | printed for `j=1` only; `rem:B6(b)` "same computation" sketch | load-bearing for step-`j` large-field births; secondary strict witness |
| `s03:lem:F14` (F1)-(F4) | F1 linearity explicitly "a reading of [CMP 109 Section 5]" | derived lemma, load-bearing for fixed-box/marked uniformity; secondary witness |
| `R47` coupling-hypothesis reading | explicitly "not a printed statement" | granted by kill predicate; owned separately |

## 3. Exact checks (pure stdlib, deterministic, 129/129 pass)

Pinned source digests (23 TeX files, 10 OCR extracts), clause/line anchors, the companion contradiction, CMP 122 `E_pm` independence, exact `Fraction` constants, and 10 corruption controls were checked by a single script (exit 0):

- `R1(1/7)=15/49`, `R2(1/7)=15/64`; UV_FEAS witnesses `(A_L,E,D',gamma^2)=(1/4,1,19/8,120/931)` and `(1,10,43/2,30/2107)` fail the second comparison `2E gamma^2 <= R2`; repaired cap `min{15/(49D'), 15/(128E), ...}` passes on 75 exact rational parameter points; threshold `A_L/E >= 20/49`.
- Complex rational 3×3 check of `Re C^{-1}=C^{-1}(Re C)(C^{-1})^*` (Hermitian part), with two corruption controls (dropping the conjugate transpose; entrywise real part) both failing as required.
- `S_4(1/2)=81`, termwise `2|m|_2 >= |m|_1` verified on `[-6,6]^4`, `B_C=1296`, `K_0=1/1679616`, `2a+theta=9K_0/10 <= K_0`.
- Toy third-order-coefficient witness: `V_epsilon(z)=z^3/epsilon^2` gives `a(epsilon) >= 1/(2 epsilon)` at `z=epsilon/2` (ratio 5 at `epsilon=1/10`), while a fixed radius `r_1=1/2` with bound 1 gives `a(epsilon) <= 16 epsilon`.
- Kill-witness independence: with fixed `R47+UV_FEAS` data, the added-family bound `delta_* > 2 C_init m rho` can fail (`delta_*=1/10 < 2`) or hold (`delta_*=3`) without changing the coupling data, so the added-family condition is not implied by `R47+UV_FEAS`.

## 4. Dual-scope verdict

| Scope | Verdict |
|---|---|
| Literal `(B1)-(B3)` printed core | `PROVED-CONDITIONAL` with uniform constants, conditional on the operator-bound lemma and a uniform third-order coefficient bound for `(B3)(b)`; citation patches only; no kill |
| Frozen `(B1)-(B6)` strict printed package | strict kill fires on the unprinted load-bearing `(B5)` added-family extension (secondary: `(B6)` all-`j` birth bound); after the report line-audit the `(B5)` item is a `PROVED-CONDITIONAL (reading)` candidate with residual conditions (a)-(d) above |
| Patched / accepted-reading package | conditional closure `PROOF SKETCH WITH GAPS` on `{R47, L_ADD, L_F1, R_B6b}`; no unconditional closure |

All actual-Wilson targets remain **open**. No row is promoted.

## 5. Errata

1. Companion table "not used by Theorem 1.1" contradicts the theorem statement and proof bodies for the added-family lemma, reserve lemma, coupling remark and `F14`; paper text governs.
2. CMP 122 p. 356 prints `E_pm` independent of the torus and configuration (OCR-garbled first token `fe`; page-image spot check advised).
3. Scope labels must always distinguish "strict printed package" (kill fires) from "patched package" (conditional closure); the historical alias `BALABAN_B1_B3` covers the whole `(B1)-(B6)` package.
4. Post-added-family kill-witness mapping: `R47` is exempt by the kill predicate and `F14` is a derived-lemma reading; the remaining literal `(B1)-(B6)` witness is the `(B6)` all-`j` birth bound (1.82).
5. Any `PROVED-CONDITIONAL` label on the added-family lemma must carry the four residuals: unverified Gaussian-domination/quadratic-growth hypotheses for actual marked families; OCR-only CMP 116 displays without page-image checks; the `(1/2)E_0 -> E_0` re-definition; and the meta-reading of CMP 116 Section 2.
6. Uniform third-coefficient gap in the `(B3)(b)` margin: "holomorphic on `|z|<epsilon` with uniform constants" does not imply `a(epsilon) <= C epsilon` for a shrinking disk (toy `V_epsilon=z^3/epsilon^2`); a fixed-radius/uniform-third-order-coefficient reading is required (gap shared with the parallel adversarial audit).

**Limitations.** Primary Balaban texts are publisher-PDF OCR extracts, not human page-image checks; the line-by-line re-derivation of CMP 116 Section 2 under the added family belongs to separate lanes; no actual 4D SU(2) Wilson theorem, mass gap or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
