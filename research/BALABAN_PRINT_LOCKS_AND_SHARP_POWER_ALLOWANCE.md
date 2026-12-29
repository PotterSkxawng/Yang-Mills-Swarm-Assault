# Primary page-image closure of Balaban LF2/RG1 locks, class-sharp band criteria, and the exact sharp power-sum allowance

## Integrator card

- **Exact claims and labels.**
  1. **QUOTE (PAGE IMAGE) + PROVED (hashes).** First direct page-image readings of Bałaban, *Large Field Renormalization. II* (LF2), Comm. Math. Phys. **122** (1989) 355-392, pp. 355, 356, 389, and of Bałaban, *Renormalization Group Approach to Lattice Gauge Field Theories. I* (RG1), Comm. Math. Phys. **109** (1987) 249-301, p. 259, from the real publisher PDFs in the open-access Project Euclid archive. Exact printed statements: LF2 Theorem 1, the sentence containing "basic inequality (0.31) [II] ... has not been published yet", and eq. (0.1); LF2 p. 356 "with the constants E_-, E_+ independent of k, T_eta, U_k."; LF2 p. 389 the smallness inequality with -2(1+beta_0)^{-1} p_0(g_k) + 1 + 2 kappa (100 R_k)^d <= -(3/2) p_0(g_k) and the example beta_0 = 1/7; RG1 Theorem 2 and the exact printed inequality (0.31); RG1 p. 259 "A proof of this theorem, based on perturbative calculations, will be given in a separate paper". This closes the last OCR-only page-image locks of the print-lock package.
  2. **PROVED (page-image erratum, citation slip).** LF2 p. 355 prints "(0.31) [II]". LF2 p. 392 lists [I] = Comm. Math. Phys. 109 (1987) 249-301 (RG1) and [II] = Comm. Math. Phys. 116 (1988) 1-22 (RG2); (0.31) is printed in [I] (RG1 p. 259), while RG2 (22 pages, full text checked) contains no equation (0.31). The printed "[II]" is therefore a citation slip for "[I]". Smith's `Bal87` citation resolves correctly to Comm. Math. Phys. 109.
  3. **PROVED (source-lock status).** RG1 p. 259 states Theorem 2 with proof deferred to "a separate paper"; LF2 p. 355 (1989) states that the proof of Theorem 2 "has not been published yet". So the printed (0.31) remains a theorem statement without a printed proof in these primary sources. LF2 p. 389 confirms beta_0 = 1/7 is offered as an example in a sufficient smallness inequality, not as an algebraic necessity: at beta_0 = 1/7, -2(1+beta_0)^{-1} = -7/4 and -7/4 + 3/2 = -1/4, exactly the printed parenthetical.
  4. **PROVED (class-sharp band criteria).** Let S1 be the Smith-admissible class: band-admissible histories u_j = g_j^{-2} with floor u_j >= gamma^{-2} and terminal h = u_N >= h_1 = gamma^{-2} + 2E. Let D' = 3A_L/2 + 2E, eps = max(2E - A_L/2, 0), delta = min(A_L/2, 2E), U = gamma^{-2} + delta, G = 1/U, R1 = beta(2+beta). On S1, comparison 2 (g_m <= (1+beta) g_n for all m < n) holds for every history iff eps G <= R1; comparison 1 (g_n <= (1+beta)(n-m)^{1/2} g_m) holds for every history iff D' G <= R1; both hold for every history iff D' G <= R1. On the floor-only class S0 (band + floor, no terminal condition), comparison 2 holds for every history iff eps gamma^2 <= R1, comparison 1 iff D' gamma^2 <= R1, and both iff D' gamma^2 <= R1. Hence the earlier consumer correction "(C2) eps gamma^2 <= R1" is exact and sharp for S0, but on S1 the sharp (C2) is eps G <= R1, strictly weaker. Exact rational separators are given below.
  5. **PROVED (sharp feasibility ceiling).** On S1, D' G <= R1 is equivalent to gamma^2 <= R1/(D' - delta R1), with D' - delta R1 > 0. Smith's printed sufficient system uses D' gamma^2 <= R1, i.e. gamma^2 <= R1/D', and 2E gamma^2 <= R2 = R1/(1+beta)^2. Exact separator A_L = 1, E = 3, beta = 1/7, gamma^2 = 1/24: D' G = R1 = 15/49 holds with equality, while D' gamma^2 = 5/16 > 15/49 and 2E gamma^2 = 1/4 > 15/64 both fail. Pure band-lock algebra; the separate smallness condition gamma <= e^{-10} is not imposed.
  6. **PROVED + ERRATUM (exact sharp power-sum allowance over all admitted prefixes).** For every admitted history (band + floor, no terminal restriction) and every real nu >= 6, the least uniform allowance in sum_{j<=n} g_j^nu <= theta g_n^{nu-6} is exactly Theta_nu^adm = (m+1) gamma^6 + gamma^{6-nu} sum_{i=m+1}^infty (gamma^{-2} + (A_L/2)i - 2E)^{-nu/2}, m = floor(4E/A_L), approached as n grows by the admissible envelope u_{n-i} = max(gamma^{-2}, gamma^{-2} + (A_L/2)i - 2E). The earlier sharp-ceiling report evaluated the supremum only over the restricted class h >= h_1; at E > 0 that value is strictly smaller than Theta_nu^adm. At A_L = E = 1, gamma = 1/2, nu = 6 the earlier value lies in [35/648, 29/432] = [0.05401, 0.06713], while the corrected exact allowance lies in [661/5184, 9/64] = [0.12751, 0.14063], still strictly below Smith's allowance (gamma^2 + C_6) gamma^4 = 17/64 = 0.26563. The improvement over Smith at this witness is a factor in [1.89, 2.08], not about 4.4. Thus kappa = 6 still works and remains the least integer giving a uniformly bounded right side, but the sharp constant and the stated improvement factor must be corrected.
- **Scope.** All results are page-image readings of printed sources, exact band-trajectory algebra, or certified rational/finite computations. **No actual 4D SU(2) Wilson existence, UV-OS transfer, continuum-limit, mass-gap, (I1), (I2), seed E, or Wightman/Clay claim is made.** The kappa = 6 / Theta claims concern only the third power-sum condition of the Smith-Bałaban lock system. No finite, model or source result is promoted to actual Wilson.
- **Constants.** R1(1/7) = 15/49, R2(1/7) = 15/64; D' = 3A_L/2 + 2E; delta = min(A_L/2, 2E); G = gamma^2/(1 + delta gamma^2); eps = max(2E - A_L/2, 0); sharp S1 ceiling gamma^2 <= R1/(D' - delta R1); S1 comparison-2 threshold eps G <= R1; S0 threshold eps gamma^2 <= R1; exact allowance formula with m = floor(4E/A_L); witness A_L = E = 1, gamma = 1/2: Theta_6^adm in [661/5184, 9/64], earlier restricted constant in [35/648, 29/432], Smith 17/64.
- **Artifacts and checks.** `REPORT.md`; `checks.py` (pure Python 3 standard library, deterministic, read-only inputs; **128 PASS / 0 FAIL**); `checks.log`; `work/scans/lf2_gview.pdf` (4,012,519 bytes), `work/scans/rg1_gview.pdf` (5,473,440 bytes), `work/scans/rg2_gview.pdf` (2,267,099 bytes); rendered page PNGs and crops under `work/pages/`; text extracts and `pdfinfo` records under `work/extract/`; retrieval helper `get_gview.py`.
- **One-line public summary.** Direct publisher-scan readings close the last OCR-only Bałaban LF2/RG1 source locks (including a printed citation slip), and exact band algebra gives class-sharp comparison thresholds plus the exact sharp power-sum allowance over all admitted prefixes, correcting the restricted-class kappa = 6 constant.
- **Opening exploited.** Earlier campaign audits left LF2 pp. 355-356, 389 and RG1 p. 259 OCR-only because the local copies were Wayback HTML shells; the genuine open-access Project Euclid PDFs of both papers (and of RG2 for the citation check) were located, retrieved, hashed, rendered and read directly. On the theory side, the earlier sharp band criterion and sharp power-sum ceiling were restricted to terminal h >= h_1 and did not distinguish the floor-only and Smith-admissible classes.
- **Ledger item moved.** The print-lock / band-criterion / beta_B / E_pm / kappa allowance package moves from residual OCR-only page images and class-ambiguous thresholds to a page-image-closed source verdict plus exact class-sharp thresholds and an exact all-prefix power-sum allowance (with a corrected kappa = 6 constant). Residual OPEN: the unpublished proof of Theorem 2 / (0.31), the absence of a Lean upper bound beta_B <= 1/7, and all actual-Wilson analytic inputs.

---

## 1. Primary page-image audit of LF2 pp. 355, 356, 389 and RG1 p. 259

### 1.1 Provenance, method, and hashes

The two target papers are open access in the Project Euclid Communications in Mathematical Physics archive. The current Project Euclid PDF endpoints were retrieved as genuine PDFs (`%PDF-1.2`, ABBYY FineReader paper scans with a searchable OCR layer); page images were rendered with `pdftoppm` at 220 dpi (full pages) and 400-600 dpi (crops), and read directly. The OCR text layer was used only as a search anchor and cross-check, never as the primary evidence for a printed symbol.

| Artifact | SHA-256 | Size / pages |
|---|---|---|
| `work/scans/lf2_gview.pdf` | `2439d6602b8bf29a0110c42c83d8a4619a3f2f2cee13e37f0f7b909182052460` | 4,012,519 bytes; 38 pp. = printed 355-392 |
| `work/scans/rg1_gview.pdf` | `744262cb3f4a6a4f9cc7c806c993e2fac773591ebc1dd3c261e10dab4abcedb7` | 5,473,440 bytes; 54 PDF pp.; printed 249-301 |
| `work/scans/rg2_gview.pdf` | `5ce83489877f4315a831899d2460e1941caaa9a5620111eef04666b351c5cb47` | 2,267,099 bytes; 22 pp. = printed 1-22 |

Printed-page to PDF-page map: LF2 printed p. 355 = PDF page 1, p. 356 = PDF page 2, p. 389 = PDF page 35, p. 392 = PDF page 38; RG1 printed p. 259 = PDF page 11, p. 249 = PDF page 1. Rendered full-page PNGs: `lf2_p355-01.png`, `lf2_p356-02.png`, `lf2_p389-35.png`, `rg1_p259-11.png` (1320 x 2090 at 220 dpi, except p. 389 at 1324 x 2090); crops: `lf2_p355_thm1_crop-01.png`, `lf2_p355_eq031_ref_crop-01.png`, `lf2_p356_Epm_crop-02.png`, `lf2_p389_beta0_crop-35.png`, `rg1_p259_eq031_crop-11.png`. `checks.py` verifies all scan and PNG SHA-256 hashes and the PNG IHDR dimensions.

### 1.2 LF2 p. 355: Theorem 1, "(0.31) [II]", unpublished proof, eq. (0.1)

Page-image reading of LF2 p. 355 (journal header `Commun. Math. Phys. 122, 355-392 (1989)`, `© Springer-Verlag 1989`):

- **Theorem 1.** "If the sequence of the effective coupling constants is contained in an interval ]0, gamma] with a sufficiently small positive gamma, then the effective densities rho_k have the form, and satisfy all the conditions and bounds, described in Sect. 2 [III]."
- The following paragraph prints: "Theorem 2 of [I] allows us to remove the assumption on the effective coupling constants in the above theorem, because this assumption follows from the basic inequality (0.31) [II], which is the result of Theorem 2. The proof of Theorem 2, which is based on second order perturbative calculations, is very awkward and long in the context of the renormalization group approach to lattice gauge field theories, and has not been published yet, so we have Theorem 1 with the assumption."
- Equation (0.1) prints: `chi_k exp[ -g_k^{-2} A(U_k) - E_- |T_eta| ] <= rho_k <= exp E_+ |T_eta|`.

**Citation slip.** The printed bracket after "(0.31)" is `[II]` (confirmed on the page image and in the OCR layer). LF2 p. 392 reference list: `[I] Balaban, ... Renormalization group approach to lattice gauge field theories. I. Commun. Math. Phys. 109, 249-301 (1987)`; `[II] ... II. Commun. Math. Phys. 116, 1-22 (1988)`; `[III] ... Convergent renormalization expansions ... 119, 243-285 (1988)`; `[IV] Large field renormalization. I. ... 122, 175-202 (1989)`. Equation (0.31) is printed in [I] at RG1 p. 259 (Section 1.5 below). The full text of [II] (RG2, CMP 116, 22 pages) contains no equation numbered (0.31); its displays are numbered (1.x) and (2.x), and its Section 0/Introduction has no numbered display. Hence `[II]` on LF2 p. 355 is a printed citation slip for `[I]`. This agrees with Smith's bibliography (`Bal87` = CMP 109, 249-301), so the Smith citation of (0.31) is correct.

### 1.3 LF2 p. 356: constants E_-, E_+ independent of k, T_eta, U_k

Page-image reading of the top line of LF2 p. 356 (continuation of (0.1)): "with the constants E_-, E_+ independent of k, T_eta, U_k." This confirms the exact quantifiers used in the two-sided large-field bound (B4): the constants are uniform in the step k, the torus T_eta and the configuration U_k (the printed inequality (0.1) uses |T_eta|). The OCR text layer prints "£ _ , E+" for E_-, E_+; the page image resolves the symbols.

### 1.4 LF2 p. 389: beta_0 = 1/7 as an example in a smallness inequality

Page-image reading of LF2 p. 389 (inside the derivation of (1.95)-(1.97)):

`-2(1+beta_0)^{-1} p_0(g_k) + 1 + 2 kappa (100 R_k)^d <= -(3/2) p_0(g_k)`

followed by "(for example, take beta_0 = 1/7, then this means that -(1/4)p_0(g_k) + 1 + 2 kappa (100 R_k)^d <= 0, and before we had stronger restrictions on p_0(g_k)). Combining together all the estimates we obtain" and (1.95). Exact arithmetic at beta_0 = 1/7: -2(1 + 1/7)^{-1} = -7/4 and -7/4 + 3/2 = -1/4, which is exactly the printed parenthetical. Thus the page image confirms both the formula and that beta_0 = 1/7 is a sufficient choice/example in this smallness bound, not an algebraic ceiling. (The OCR layer prints `β0 = 1/7` and `-(l/4)p o(gf Λ)`; the page image gives beta_0, 1/4 and p_0(g_k).)

### 1.5 RG1 p. 259: Theorem 2, exact (0.31), and deferred proof

Page-image reading of RG1 p. 259 (page header `Renormalization Group Approach to Lattice Field Theories`, printed 259):

- Setting on the page: "For the effective action corresponding to the unit lattice, where k = K = log_L 1/epsilon, ...".
- **Theorem 1** prints the interval `]0, gamma]` and formulas (0.22)-(0.24) with terms satisfying (0.29).
- **Theorem 2** prints: "Let d = 4, G = SU(2), and let gamma be a sufficiently small positive constant, then for a sufficiently small positive g there exists a bare coupling constant g_0 = g_0(epsilon, g) such that the sequence of the effective coupling constants g_k is contained in the interval ]0, gamma], and g_K = g. Moreover, there exist constants beta, beta', 0 < beta <= beta', such that g_k satisfy the inequality

  `1/g^2 + beta log(L^k epsilon)^{-1} <= 1/g_k^2 <= 1/g^2 + beta' log(L^k epsilon)^{-1}.   (0.31)`

- Immediately after: "A proof of this theorem, based on perturbative calculations, will be given in a separate paper, where more precise asymptotic behavior will be proved."

The OCR layer garbles (0.31) into `# 4 S K βg(y 1. (0.31)`; the page image supplies the first exact transcription. Since k = K = log_L(1/epsilon), `L^k epsilon = L^{k-K}`, so `log(L^k epsilon)^{-1} = (K-k) log L`, and (0.31) is the two-sided linear bound on u_k = 1/g_k^2 with terminal u_K = 1/g^2. This is exactly a comparison of every g_k with the terminal coupling only, as noted in the earlier source reading.

### 1.6 Page-image residuals closed and remaining status

The page images for LF2 pp. 355, 356, 389 and RG1 p. 259 are now read from real publisher scans and hashed. What the page images do not do is prove Theorem 2: RG1 p. 259 defers its proof to a separate paper, and LF2 p. 355 (1989) states that the proof "has not been published yet". The printed inequality (0.31) therefore remains a theorem-stated bound without a printed proof in these sources, and the Smith reading that replaces (0.31) by explicit comparisons plus the summation inequality remains a derived reading, not a verbatim printed implication.

---

## 2. Class-sharp comparison criteria

### 2.1 Setting and definitions

Let A_L > 0, E >= 0, gamma > 0 with 4E gamma^2 <= 1 (so gamma^{-2} >= 4E), and set

- h_1 = gamma^{-2} + 2E,
- D' = 3A_L/2 + 2E,
- eps = max(2E - A_L/2, 0),
- delta = min(A_L/2, 2E),
- U = gamma^{-2} + delta,
- G = 1/U = gamma^2/(1 + delta gamma^2),
- R1(beta) = beta(2+beta) = (1+beta)^2 - 1, R2(beta) = R1/(1+beta)^2.

A finite real sequence u_0, ..., u_N (N >= 1) is **band-admissible** if for all 0 <= k <= n <= N,

  (A_L/2)(n-k) - 2E <= u_k - u_n <= (3A_L/2)(n-k) + 2E.   (Band)

It is in the **floor-only class S0** if it also satisfies u_j >= gamma^{-2} for all j. It is in the **Smith-admissible class S1** if in addition h := u_N >= h_1. Write g_j = u_j^{-1/2}. The two comparisons are:

- (C1) `g_n <= (1+beta)(n-m)^{1/2} g_m` for all 0 <= m < n <= N, equivalently `u_m <= (1+beta)^2 (n-m) u_n`;
- (C2) `g_m <= (1+beta) g_n` for all 0 <= m < n <= N, equivalently `u_n <= (1+beta)^2 u_m`.

### 2.2 Envelope and one-step bounds

**Lemma 2.1 (S1 envelope).** Every history in S1 satisfies u_k >= U = gamma^{-2} + delta for all 0 <= k <= N.

*Proof.* For k = N, u_N = h >= h_1 = gamma^{-2} + 2E >= gamma^{-2} + delta because delta <= 2E. For k < N, apply (Band) with n = N: u_k >= u_N + (A_L/2)(N-k) - 2E >= (gamma^{-2} + 2E) + A_L/2 - 2E = gamma^{-2} + A_L/2 >= gamma^{-2} + delta because delta <= A_L/2. QED.

**Lemma 2.2 (pair bounds).** For 0 <= m < n in any band-admissible history,

  u_m - u_n <= D' (n-m),        u_n - u_m <= eps.   (2.1)

*Proof.* The first is the upper half of (Band). The second is the lower half: u_n - u_m <= 2E - (A_L/2)(n-m) <= 2E - A_L/2, and it is <= 0 when 2E <= A_L/2; in both cases it is <= eps. QED.

### 2.3 Theorem 2.3 (class-sharp criteria)

**(a) On S1:** (C2) holds for every history in S1 iff eps G <= R1; (C1) holds for every history in S1 iff D' G <= R1; both hold for every history in S1 iff D' G <= R1.

**(b) On S0:** (C2) holds for every history in S0 iff eps gamma^2 <= R1; (C1) holds for every history in S0 iff D' gamma^2 <= R1; both hold for every history in S0 iff D' gamma^2 <= R1.

*Proof of (a), (C2).* Sufficiency: by Lemma 2.1 u_m >= U, and by (2.1) u_n/u_m = 1 + (u_n - u_m)/u_m <= 1 + eps/U = 1 + eps G <= 1 + R1 = (1+beta)^2, which is (C2). Necessity: if eps G > R1, then eps > 0, so 2E > A_L/2, delta = A_L/2, U = gamma^{-2} + A_L/2 and h_1 = U + eps. Take N = 2 and

  u_0 = U + A_L/2,  u_1 = U,  u_2 = U + eps = h_1.

Check (Band): on [0,1], u_0 - u_1 = A_L/2 lies between A_L/2 - 2E < 0 and D'; on [1,2], u_1 - u_2 = -eps = A_L/2 - 2E is the lower bound; on [0,2], u_0 - u_2 = A_L/2 - eps = A_L - 2E is the lower bound for two steps and is <= 3A_L + 2E. The floor holds since U > gamma^{-2} and u_0 > U, and u_2 = h_1. Thus the history is in S1, and at (m,n) = (1,2), u_2/u_1 = 1 + eps G > 1 + R1 = (1+beta)^2, so (C2) fails.

*Proof of (a), (C1).* Sufficiency: let t = n-m >= 1. By (2.1) and Lemma 2.1,

  u_m/u_n = 1 + (u_m - u_n)/u_n <= 1 + D' t / U = 1 + D' G t <= 1 + R1 t <= (1 + R1) t = (1+beta)^2 t,

so `g_n^2/g_m^2 = u_m/u_n <= (1+beta)^2 t`, i.e. (C1). Necessity: if D' G > R1, there are two cases. If 2E <= A_L/2, then delta = 2E, U = gamma^{-2} + 2E = h_1; take N = 1, u_1 = U, u_0 = U + D'. Then u_0 - u_1 = D' is the upper bound in (Band), the floor holds and h = h_1. If 2E > A_L/2, then delta = A_L/2, U = gamma^{-2} + A_L/2; take N = 2, u_2 = h_1, u_1 = U, u_0 = U + D'. Then on [1,2] u_1 - u_2 = A_L/2 - 2E is the lower bound, on [0,1] u_0 - u_1 = D' is the upper bound, and on [0,2] u_0 - u_2 = D' + A_L/2 - 2E = 2A_L satisfies A_L - 2E <= 2A_L <= 3A_L + 2E; the floor holds and h = h_1. In both cases the history is in S1, and for t = 1, u_0/u_1 = 1 + D' G > 1 + R1 = (1+beta)^2, so (C1) fails at (0,1).

*Proof of (a), both.* Since eps = max(2E - A_L/2, 0) < 3A_L/2 + 2E = D' (A_L > 0, E >= 0), D' G <= R1 implies eps G <= R1, so the two criteria combine to D' G <= R1.

*Proof of (b).* The same arguments with U replaced by gamma^{-2} (the floor alone): for (C2) sufficiency, u_n/u_m <= 1 + eps gamma^2 <= 1 + R1; necessity, if eps gamma^2 > R1 then eps > 0 and the sequence u_0 = gamma^{-2} + A_L/2, u_1 = gamma^{-2}, u_2 = gamma^{-2} + eps is in S0 (the same (Band) check as above with U = gamma^{-2} and h = gamma^{-2} + eps) and u_2/u_1 = 1 + eps gamma^2 > (1+beta)^2. For (C1) sufficiency, u_m/u_n <= 1 + D' t gamma^2; necessity, if D' gamma^2 > R1 then N = 1, u_1 = gamma^{-2}, u_0 = gamma^{-2} + D' is in S0 and u_0/u_1 = 1 + D' gamma^2 > (1+beta)^2. Since eps < D', both combine to D' gamma^2 <= R1. QED.

### 2.4 Corollaries, separators, and the sharp ceiling

**Corollary 2.4 (sharp gamma ceiling on S1).** Since delta <= A_L/2 and R1 <= 15/49 < 1 for 0 < beta <= 1/7, D' - delta R1 >= 3A_L/2 - (15/49)(A_L/2) + 2E > 0. Hence on S1,

  D' G <= R1  <=>  gamma^2 <= R1/(D' - delta R1).   (2.2)

Smith's printed sufficient first condition D' gamma^2 <= R1 gives only gamma^2 <= R1/D' < R1/(D' - delta R1). The printed second condition 2E gamma^2 <= R2 is also not implied by (2.2).

**Separator 2.5 (S1 versus S0 for (C2)).** Take A_L = 1, E = 3/4, beta = 1/10, gamma = 9/19. Then eps = 1, delta = 1/2, gamma^{-2} = 361/81, G = 162/803, R1 = 21/100, R2 = 21/121, and 4E gamma^2 = 243/361 <= 1. Here eps G = 162/803 <= 21/100 = R1, so by Theorem 2.3(a) comparison (C2) holds for every history in S1, even though eps gamma^2 = 81/361 > 21/100, which violates the exact S0 threshold. The S0 history u = (803/162, 361/81, 442/81) = (gamma^{-2} + A_L/2, gamma^{-2}, gamma^{-2} + eps) is band-admissible with floor gamma^{-2} and fails (C2) at (1,2): u_2/u_1 = 442/361 > 121/100. This proves that the earlier consumer correction "(C2) eps gamma^2 <= R1" is sharp only for S0; on S1 it is not necessary, and the class label must be carried.

**Separator 2.6 (printed (4.28) versus sharp S1 criterion).** Take A_L = 1, E = 3, beta = 1/7, gamma^2 = 1/24. Then 4E gamma^2 = 1/2 <= 1, delta = 1/2, D' = 15/2, G = (1/24)/(1 + 1/48) = 2/49, so D' G = 15/49 = R1 exactly. By Theorem 2.3(a) both comparisons hold for every history in S1. Yet Smith's printed first condition fails: D' gamma^2 = 5/16 > 15/49; and the printed second condition fails: 2E gamma^2 = 1/4 > 15/64 = R2. The exact sharp ceiling (2.2) gives R1/(D' - delta R1) = (15/49)/(15/2 - 15/98) = 1/24, while R1/D' = 2/49 < 1/24. This is pure lock algebra: it does not impose the separate smallness bound gamma <= e^{-10}.

**Witnesses separating (C1) and (C2) on S1.** (i) A_L = 1, E = 2, beta = 1/10, gamma = 1/5, h = 29: u = (31, 51/2, 29) is in S1; D' G = 11/51 > 21/100 = R1, eps G = 7/51 <= R1; (C1) fails at (0,1) (u_0/u_1 = 62/51 > 121/100) while (C2) holds. (ii) A_L = 1, E = 2, beta = 1/10, gamma = 1/3: U = 19/2, eps = 7/2, u = (10, 19/2, 13) is in S1; (C1) holds on this history while (C2) fails at (1,2) since u_2/u_1 = 26/19 > 121/100; here eps G = 7/19 > R1. These confirm that the two comparison thresholds D' G and eps G are distinct on S1 and together collapse to the single criterion D' G <= R1.

---

## 3. Exact sharp power-sum allowance over all admitted prefixes

### 3.1 The sharp envelope and the exact allowance

Let A_L > 0, E >= 0, gamma > 0 with 4E gamma^2 <= 1. An **admitted prefix** of length n is a sequence u_0, ..., u_n satisfying (Band) and the floor u_j >= gamma^{-2} for 0 <= j <= n (no terminal condition h >= h_1). This is exactly the class of histories through n to which the power-sum hypothesis of the Smith-Bałaban system is applied.

**Lemma 3.1 (sharp pointwise lower envelope).** For every admitted prefix and every 0 <= i <= n,

  u_{n-i} >= max( gamma^{-2}, u_n + (A_L/2) i - 2E ).   (3.1)

Moreover the extremal sequence `u_{n-i} = max(gamma^{-2}, gamma^{-2} + (A_L/2)i - 2E)` (0 <= i <= n) is band-admissible with floor, has u_n = gamma^{-2} and attains every inequality (3.1) with equality.

*Proof.* Lower bound (3.1) is the floor and the lower half of (Band) applied to [n-i, n]: u_{n-i} - u_n >= (A_L/2) i - 2E. For admissibility of the extremal sequence write i > j >= 0 for the indices from the end (so n-i < n-j). If both entries are in the linear regime, u_{n-i} - u_{n-j} = (A_L/2)(i-j), which lies in the band. If both are at the floor, i, j <= 4E/A_L, so the distance i-j <= 4E/A_L and 0 >= (A_L/2)(i-j) - 2E, while 0 <= (3A_L/2)(i-j) + 2E. If i > 4E/A_L >= j (earlier entry linear, later entry floor), then u_{n-i} - u_{n-j} = (A_L/2)i - 2E; this is >= (A_L/2)(i-j) - 2E, and it is <= (3A_L/2)(i-j) + 2E because at the worst boundary i -> 4E/A_L+ and j = 4E/A_L the difference of the right side and the left side tends to 2E >= 0. The remaining case (earlier entry floor, later entry linear) is impossible because the floor regime is i <= 4E/A_L. This proves admissibility; equality in (3.1) is immediate from the definition. QED.

**Theorem 3.2 (exact sharp allowance for all admitted prefixes).** For every real nu >= 6,

  sum_{j=0}^n g_j^nu <= Theta_nu^adm g_n^{nu-6},   (3.2)

with

  Theta_nu^adm = (m+1) gamma^6 + gamma^{6-nu} sum_{i=m+1}^infty ( gamma^{-2} + (A_L/2) i - 2E )^{-nu/2},   m = floor(4E/A_L).   (3.3)

The constant is exact: for every theta < Theta_nu^adm there exist n and an admitted prefix with sum_{j=0}^n g_j^nu > theta g_n^{nu-6}. Equivalently, with theta_shift = 2E - (A_L/2)m in [0, A_L/2) and c = gamma^{-2} - theta_shift > 0,

  Theta_nu^adm = (m+1) gamma^6 + gamma^{6-nu} sum_{j=1}^infty ( c + (A_L/2) j )^{-nu/2}.   (3.4)

*Proof.* By Lemma 3.1, for t = u_n >= gamma^{-2},

  sum_{j=0}^n g_j^nu = u_n^{-nu/2} + sum_{i=1}^n u_{n-i}^{-nu/2} <= F_nu(t) := t^{-nu/2} + sum_{i=1}^infty max(gamma^{-2}, t + (A_L/2)i - 2E)^{-nu/2}.

For nu >= 6, t^{(6-nu)/2} is nonincreasing in t and so is F_nu(t) (each term is a nonincreasing function of t); hence the product H_nu(t) = t^{(6-nu)/2} F_nu(t) is nonincreasing and its supremum over t >= gamma^{-2} is at t = gamma^{-2}. Since sum_{j=0}^n g_j^nu = g_n^{nu-6} · g_n^{6-nu} sum_j g_j^nu and g_n^{6-nu} = u_n^{(6-nu)/2}, the bound (3.2) follows with theta = H_nu(gamma^{-2}) = F_nu(gamma^{-2}) at nu = 6 and gamma^{6-nu} F_nu(gamma^{-2}) at nu > 6. At t = gamma^{-2}, the i = 0 term is gamma^nu, and the i = 1, ..., m terms are equal to gamma^nu because (A_L/2)i <= 2E; for i = m+1, ..., the argument is gamma^{-2} + (A_L/2)i - 2E = c + (A_L/2)j with j = i - m. Multiplying by gamma^{6-nu} gives (3.3)-(3.4). Sharpness: the extremal envelope of Lemma 3.1 at t = gamma^{-2} has g_n = gamma (admissible: u_n = gamma^{-2}) and, as n -> infty, sum_{j=0}^n g_j^nu increases to F_nu(gamma^{-2}); after multiplying by gamma^{6-nu} the supremum Theta_nu^adm is approached from below. Hence no smaller theta works. QED.

### 3.2 Closed form at nu = 6, and the correction to the restricted h >= h_1 constant

At nu = 6, (3.3) reads

  Theta_6^adm = (m+1) gamma^6 + sum_{i=m+1}^infty ( gamma^{-2} + (A_L/2)i - 2E )^{-3},   (3.5)

and is the least uniform theta for sum_{j<=n} g_j^6 <= theta (g_n^0 = 1) over all admitted prefixes. For every nu >= 6, the earlier sharp-ceiling result evaluated the analogous supremum only over histories with terminal h >= h_1. That restricted constant is F_nu(h_1) (for nu = 6, F_6(h_1) = h_1^{-3} + sum_{i>=1} (gamma^{-2} + (A_L/2)i)^{-3}); since gamma^{-2} < h_1 when E > 0, and H_nu is nonincreasing, it is strictly smaller than Theta_nu^adm. The Smith-Bałaban summation hypothesis is applied to every admitted history through N, including prefixes with u_n < h_1 when 2E > A_L/2, so the all-prefix constant Theta_nu^adm is the one required for that hypothesis.

**Exact rational test at A_L = 1, E = 1, gamma = 1/2 (h_1 = 6, m = 4, c = 4).** Writing f(y) = (4 + y/2)^{-p} and using the integral comparison `int_1^infty f < sum_{j>=1} f(j) < int_0^infty f` gives rigorous rational enclosures:

- nu = 6 (p = 3): `Theta_6^adm` in `[5/64 + 1/(9/2)^2, 5/64 + 1/4^2] = [661/5184, 9/64] = [0.127508, 0.140625]`.
- The restricted `h >= h_1` constant (the earlier sharp-ceiling value) lies in `[1/216 + 1/(9/2)^2, 1/216 + 1/4^2] = [35/648, 29/432] = [0.054012, 0.067130]`.
- Exact strict separation: `Theta_6^adm > 661/5184 > 29/432 > F_6(h_1)` (661/5184 - 29/432 = (661 - 348)/5184 = 313/5184 > 0).
- Smith's printed allowance for nu = 6 is `(gamma^2 + C_6) gamma^4` with `C_6 = 2^{4}/(A_L(6-2)) = 4/A_L = 4`, equal to `(1/4 + 4)(1/16) = 17/64 = 0.265625`. Thus `Theta_6^adm < 9/64 < 17/64`, with improvement ratio `(17/64)/Theta_6^adm` in `[17/9, 17*5184/(64*661)] = [1.8889, 2.0832]`, not about 4.4 (the about 4.4 factor came from the smaller restricted constant).
- nu = 8 (p = 4): `Theta_8^adm` in `[5/64 + 4*(2/3)*(9/2)^{-3}, 5/64 + 4*(2/3)*4^{-3}] = [0.078125 + 0.029264, 0.078125 + 0.041667] = [0.107389, 0.119792]`, below Smith's `(gamma^2 + C_8) gamma^4 = (1/4 + 16/3)/16 = 67/192 = 0.348958`.

The script also verifies four further parameter sets `(A_L, E, gamma) = (3/2, 1, 1/2), (2, 1/4, 1/2), (1, 0, 1/3), (5/7, 3/2, 1/4)` for nu = 6, 8: each has `0 < lower < upper < Smith allowance`, the envelope sequences for n = 12 and 24 are band-admissible with floor and u_n = gamma^{-2}, their finite sums lie below the rigorous upper bounds, and the partial sums strictly increase with n; at A_L = 1, E = 1, gamma = 1/2 the n = 40 envelope gives sum u^{-3} = 0.131279 inside [661/5184, 9/64].

### 3.3 What survives for kappa = 6

For a fixed exponent nu, write the third summation condition as `sum_{j<=n} g_j^nu <= theta_B g_n^{nu-6}`. For nu >= 6, the right side's allowance theta_B can be chosen independent of h and n, and the least such theta_B is exactly Theta_nu^adm above. For nu < 6, `g_n^{nu-6} = u_n^{(6-nu)/2}` is not bounded above as u_n -> infty, so the right side is not uniformly bounded in h; the least integer exponent giving a uniformly bounded allowance is therefore kappa = 6 (matching the earlier kappa classification). What changes here is the sharp constant: for kappa = 6 the correct least allowance over all admitted prefixes is Theta_6^adm in (3.5), not the restricted F_6(h_1) value. All conclusions that only require some constant theta_B strictly below Smith's 17/64 at this witness survive; the exact factor of improvement and the named sharp constant must be updated. At beta = 1/7, the printed `kappa_0 >= 7` (CRE p. 263) and Smith's `kappa_* > 6` remain consistent sufficient choices; kappa = 6 is the sharp integer threshold for a bounded right side.

---

## 4. Reproduction, credits, and final labels

### 4.1 Reproduction

Run `python3 checks.py` (pure Python 3 standard library; deterministic; no network). It reads only local read-only files under `work/` and the Smith TeX source snapshot `sec03.tex` and `refs.tex`; it prints PASS/FAIL lines and a final total. **Result: 128 PASS, 0 FAIL** (see `checks.log`). Sections: hashes/sizes of the three publisher PDFs and rendered PNGs; pdfinfo page counts; text-extract anchors for LF2 pp. 355, 356, 389, 392 and RG1 pp. 249, 259 and RG2; Smith bibliography and citation anchors; exact arithmetic for beta_0 = 1/7 and (0.31); class-sharp criteria and all separators/witnesses; exact sharp allowance bounds and finite envelope checks for five parameter sets at nu = 6, 8.

### 4.2 Files

`REPORT.md`; `checks.py`; `checks.log`; `work/scans/{lf2_gview.pdf,rg1_gview.pdf,rg2_gview.pdf}`; `work/pages/` (rendered full pages and crops with hashes recorded in `checks.py` and `checks.log`); `work/extract/` (OCR text extracts and pdfinfo records used only as search anchors); `get_gview.py` and `get_gview_rg2.py` (retrieval helpers for the open-access PDFs).

### 4.3 Credits and source scope

- T. Bałaban, *Large Field Renormalization. II. Localization, Exponentiation, and Bounds for the R Operation*, Comm. Math. Phys. **122** (1989) 355-392, DOI 10.1007/BF01238433 (open-access scan via Project Euclid; printed pages 355, 356, 389, 392 read directly from page images).
- T. Bałaban, *Renormalization Group Approach to Lattice Gauge Field Theories. I. Generation of Effective Actions in a Small Field Approximation and a Coupling Constant Renormalization in Four Dimensions*, Comm. Math. Phys. **109** (1987) 249-301, DOI 10.1007/BF01215223 (open-access scan via Project Euclid; printed pages 249, 259 read directly from page images).
- T. Bałaban, *Renormalization Group Approach to Lattice Gauge Field Theories. II. Cluster Expansions*, Comm. Math. Phys. **116** (1988) 1-22, DOI 10.1007/BF01239022 (open-access scan via Project Euclid; full-text check for absence of (0.31)).
- A. T. Smith, Zenodo 24094979 (CC-BY-4.0, unrefereed) for the TeX/Lean snapshot; the printed-source readings above are taken from the publisher scans, not from Smith's transcription.
- No external files copied into the public repository; no shared ledger, dossier, or public showcase file was edited by this work.

### 4.4 Final labels

- **QUOTE (PAGE IMAGE):** LF2 pp. 355, 356, 389 (Theorem 1, "(0.31) [II]", the unpublished-proof sentence, eq. (0.1), the E_-, E_+ independence line, the beta_0 = 1/7 smallness inequality); RG1 p. 259 (Theorem 1, Theorem 2, exact (0.31), the deferred-proof sentence).
- **PROVED:** scan/PNG hashes and page mapping; the LF2 p. 355 "[II]" citation slip for "[I]" with RG2 text check; beta_0 = 1/7 arithmetic; class-sharp criteria and sharp gamma ceiling; exact all-prefix allowance Theta_nu^adm and its sharpness; the rational enclosures and the correction of the restricted h >= h_1 kappa = 6 constant.
- **OPEN:** actual 4D SU(2) Wilson existence, UV-OS transfer, continuum construction, Wightman/E1 fields, mass gap, uniqueness, Clay problem; the unpublished proof of RG1 Theorem 2 / (0.31); literal printed proof of the summation condition; Lean build and a formal `beta_B <= 1/7` upper bound; all analytic inputs (I1), (I2), E, and step invariance.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
