# Publisher-PDF text locks and the sharp `kappa >= 6` exponent endpoint in the Balaban-Smith UV stability chain

## Scope and summary

This note records two results on the print locks and band-system constants used in the Balaban-Smith ultraviolet stability inputs. First, the publisher PDFs of Balaban's *Large field renormalization II* (Comm. Math. Phys. 122 (1989) 355-392) and *Renormalization group approach to lattice gauge field theories I* (Comm. Math. Phys. 109 (1987) 249-301) were retrieved through a PDF text reader and their text layers saved with hashes. The extracts confirm the residual quotations on LF2 pp. 355, 356, 389 and RG1 pp. 259-260; the displayed formula `(0.31)` on RG1 p. 259 is garbled in the text layer, so human page-image readings remain open. Second, an exact band-system theorem shows that the admissible exponent in the printed summation step is exactly `kappa >= 6`, not `kappa > 6` or `kappa >= 7`. At `kappa = 6` the constant is explicit and small; for every real `kappa` with `2 < kappa < 6` an explicit band-admissible family makes the final `< 1` step fail.

Scope: these are exact band-system algebra and text-layer source results. No actual four-dimensional SU(2) Wilson existence, UV-OS transfer, mass gap, seed `E`, `(I1)`, `(I2)`, or Clay claim is made. No rendered page image was obtained; page-image readings of LF2 pp. 355-356, 389 and RG1 p. 259 remain open.

## 1. Publisher-PDF text-layer evidence

Saved text extracts (UTF-8, read-only):

- LF2: 38 pages, 96,017 bytes, sha256 `e8bcc93481c73c1cc30d947ba201d081615206c3cef4e09b68c9d80ba84ba43e`.
- RG1: 54 pages, 134,667 bytes, sha256 `12ab7bc1877e01a99f027e5968324ecfb07867937d5a65336d4c497f83306a0d`.

Findings (text layer, not a page image):

- LF2 p. 355: "The proof of Theorem 2, which is based on second order perturbative calculations, is very awkward and long in the context of the renormalization group approach to lattice gauge field theories, and has not been published yet, so we have Theorem 1 with the assumption." Thus the bound `(0.31)` invoked in the large-field condition is attributed to Theorem 2 of paper I, whose proof is stated to be unpublished.
- LF2 p. 356 (running header `356 T. Balaban` present): after equation `(0.1)`, "with the constants E_-, E_+ independent of k, T_eta, U_k." The text layer prints OCR-style glyphs for the subscripts; the sentence is in the page window.
- LF2 p. 389 (within the `390 T. Balaban` window): "(for example, take beta0 = 1/7, then this means that ... and before we had stronger restrictions on p0(g_k))." The value `beta0 = 1/7` is a parenthetical example, not a bound in force.
- RG1 p. 259: Theorem 2 ("there exist constants ... such that g_k satisfy the inequality"), the equation label `(0.31)`, and on pp. 259-260: "A proof of this theorem, based on perturbative calculations, will be given in a separate paper, where more precise asymptotic behavior will be proved." The header `260 T. Balaban` and the phrase "there exists exactly one regular, critical orbit" are present.
- Residual open item: the displayed `(0.31)` formula is garbled in the PDF text layer (`# 4 S K beta g(y 1. (0.31)` / `90k 9`). Text extraction cannot decide the printed formula; a rendered page image of RG1 p. 259 is still needed.

## 2. Exact sharp `kappa` threshold

Let `A_L > 0`, `E >= 0`, `gamma > 0`, `4E gamma^2 <= 1`, and let `g_j = u_j^{-1/2}` be an admitted history through `n` with terminal `u_n = h >= h_1 = gamma^{-2} + 2E`. The Smith Lemma `s03:lem:band` and Proposition `s03:prop:powers` give, for every real `nu > 2`,

`sum_{j=0}^n g_j^nu <= g_n^nu + C_nu g_n^{nu-2}`, where `C_nu = 2^{nu/2+1} / (A_L (nu-2))`.

At `nu = 6`, `C_6 = 4/A_L` and

`g_n^6 + C_6 g_n^4 = h^{-3} + (4/A_L) h^{-2} <= (gamma^2 + 4/A_L) gamma^4 =: theta_6`,

using `g_n <= gamma`. Hence the summation bound holds verbatim at `kappa = 6` with constant `theta_6`. At `A_L = 1`, `gamma = 1/2`, one has exactly `theta_6 = 17/64`; with `R1(1/7) = 15/49`, `R1(1/7) theta_6 = 255/3136 < 1`, so the remainder step `R1 sum_n |Gamma_n| g_n^{kappa-6} < sum_n |Gamma_n|` closes at `kappa = 6` for `|Gamma_n| = 1`. In general `R1(1/7)(gamma^2 + 4/A_L) gamma^4 -> 0` as `gamma -> 0`, which is available by decreasing `gamma` among the finite smallness conditions.

For `kappa > 6`, the factor `g_n^{kappa-6}` tends to zero, so the step holds for large `n`. For every real `kappa` with `2 < kappa < 6`, consider `A_L = E = 1`, `gamma = 1/2`, `h >= 6`, and the band-admissible history `u = (h + A_L/2, h)`. It satisfies the band inequalities, the strong floor `u_0 >= (u_1 + A_L)/2`, `u_j >= gamma^{-2} = 4`, and `h >= h_1 = 6`. Here `g_n^{kappa-6} = h^{(6-kappa)/2} -> infinity` as `h -> infinity`; for `kappa = 4` this is exactly `h`, and `R1(1/7) h > 1` for all sufficiently large `h` (verified exactly at `h = 10^3, 10^6, 10^12`). Thus the final `< sum |Gamma_n|` step fails for the constant sequence `|Gamma_n| = 1`. Therefore the exact admissible threshold is `kappa >= 6`.

Consequences for the print locks:

- Smith TeX `sec03.tex:2674` states `kappa_* > 6` (real exponent; it allows `6 < kappa < 7` and excludes `kappa = 6`).
- Balaban's printed theorem states `kappa_0 >= 7` (integer; sound sufficient but not sharp).
- The Lean statement snapshot has `7 <= kappa_s` in 4 sites and 4 files (integer; sound sufficient but not sharp, and stronger than Smith's real `kappa_* > 6`).
- The exact analytic threshold proved here is `kappa_* >= 6`, with the explicit constant `theta_6 = (gamma^2 + 4/A_L) gamma^4` at the endpoint.

## 3. `beta_B`, `E_pm`, and surviving locks

- LF2 p. 389 shows `take beta0 = 1/7` inside a parenthetical "for example", so `1/7` is illustrative rather than an algebraic bound. This agrees with the exact feasibility analysis: the printed system is feasible for some `gamma > 0` if and only if `beta_B > 0`, and both `R1(beta) = beta(2 + beta)` and `R1(beta)/(1 + beta)^2` are strictly increasing on `(0, infinity)`. Thus `beta_B in (0, 1/7]` is a conservative reading.
- Exact values: `R1(1/7) = 15/49`, `R2(1/7) = 15/64`, `R2(1/1000) = 2001/1002001`.
- At `beta_B = 0`, `R1 = R2 = 0` and the comparison inequalities force `gamma = 0`. For `g = 1/2`, `theta_B = 1`, `kappa = 7`, the summation inequality `(n + 1) g^7 <= theta_B g^{7-6}` holds up to `n = 63` and fails at `n = 64`.
- LF2 p. 356 confirms that `E_-` and `E_+` are independent of `k`, `T_eta`, `U_k`; no new claim is made about the actual Wilson `E_pm`.
- The Lean snapshot (1,077 files) contains exactly 14 non-strict `0 <= beta_B` / `0 <= c.beta_B` sites in 12 files and 4 `7 <= kappa_s` / `7 <= c.kappa_s` sites in 4 files, including the qualified site `Main10_1.lean:93`, and 0 `beta_B <= 1/7` upper bounds.

## 4. Reproduction

A deterministic pure Python 3 standard-library check script reproduces every arithmetic and text assertion in this note (78 checks, 0 failures): hashes and phrase windows of the two text extracts, the `kappa = 6` identities and constants, the band-admissible history and divergence tests for `kappa < 6`, the `R1`/`R2`/`beta_B = 0` arithmetic, and the Lean/TeX lock counts. No network access is used by the checks.

## 5. Sources and credits

- T. Balaban, *Large field renormalization. II. Localization, exponentiation, and bounds for the R operation*, Comm. Math. Phys. 122 (1989) 355-392, DOI 10.1007/BF01238433 (open access at Project Euclid; cited only).
- T. Balaban, *Renormalization group approach to lattice gauge field theories. I. Generation of effective actions in a small field approximation and a coupling constant renormalization in four dimensions*, Comm. Math. Phys. 109 (1987) 249-301 (Project Euclid euclid.cmp/1104116842; cited only).
- A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), TeX and Lean snapshot (cited only).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
