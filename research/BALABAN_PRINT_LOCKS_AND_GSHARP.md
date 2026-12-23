# Balaban print locks, E_+/- independence, and a counterexample to a g_*^2 relaxation

**Snapshot:** 2026-12-23. **Scope:** primary-text locator audit of Balaban (CMP 119, 1989; CMP 122, 1989; CMP 109, 1987; CMP 99, 1986), Smith's TeX and Lean statements, the UV-transfer algebra, and the stronger external Lean/verification packages. All finite claims are reproducible with pure Python 3 stdlib (`checks.py`, 140 PASS / 0 FAIL). Nothing here closes the 4D SU(2) Wilson mass gap; the Clay problem remains open.

## 1. Primary-text locators and E_+/- independence

The available primary evidence is publisher-PDF OCR text (not page images). Recomputing page positions from running headers gives:

| Witness | Locator | Status |
|---|---|---|
| CRE `(2.6)` label and `β0>0 can be chosen arbitrarily small` | CMP 119 p.255 | prose legible; displayed formula OCR-garbled |
| CRE `(2.7)-(2.9)` | CMP 119 pp.255-256 | labels present; formulas OCR-garbled |
| CRE literal `0.33` | exactly twice: p.246 (non-adopted second `ε0`) and p.262 (Theorem 1) | legible labels; `0.31` occurs zero times in CRE |
| CRE `(2.44)-(2.46)` and `κ0≥7` | CMP 119 p.263 | `(2.44)`,`(2.45)` and `κ0≥7` legible; `(2.46)` OCR-garbled |
| LF2 Theorem 1 and `(0.1)` | CMP 122 p.355 | label/page verified; display garbled |
| LF2 `E_-, E_+` independence | CMP 122 p.356: "with the constants E_-, E+ independent of k, Tη, U_k" | legible prose; key E_+/- independence witness |
| LF2 Theorem 2 proof "has not been published yet" | CMP 122 p.355 | legible; the second-order theorem remains unproved in print |
| LF2 `take β0 = 1/7` | CMP 122 p.389 | legible parenthetical example; `1 - 2/(1+1/7) = -3/4` |
| RG1 Theorem 2 and `(0.31)` | CMP 109 p.259 (not p.260) | legible; proof explicitly deferred |

Formula-level page-image verification and a line-by-line sweep of every use in CRE/LF1/LF2 remain open; labels, pages and prose are verified by OCR.

**E_+/- independence is load-bearing.** Smith's `(B4)` (sec03.tex:213-228) states
`χ_k exp[-g_k^{-2} A(U_k) - E_- |T^{(k)}|] ≤ ρ_k ≤ exp[E_+ |T^{(k)}|]`
with `E_\pm` independent of `k`, the torus and the configuration. With probability Haar, `eff = c_k ρ_k dHaar`, `c_k Z_k = 1`, `Z_k = ∫ρ_k`, and `I_k = ∫_{χ_k=1} exp(-g_k^{-2} A(U_k)) dHaar`, integrating both sides gives (proved elementary algebra):
`Z_k ≤ exp(E_+ |T^{(k)}|)`, `c_k ≥ exp(-E_+ |T^{(k)}|)`,
`Z_k ≥ exp(-E_- |T^{(k)}|) I_k`, `c_k ≤ exp(E_- |T^{(k)}|)/I_k`.
Thus E_+ independence is a uniform per-site upper free-energy bound and a uniform lower bound on the vacuum normalization; E_- independence gives the matching upper bound relative to the small-field integral. Smith uses the E_- bound at sec03.tex:3262-3266 (`ℓ_{S,h}` in the fixed-box comparison) and both bounds at sec04.tex:2356-2376 (`K_T = M_B^4(E_+ + E_- + c_A h + 4 log(1/ν_G(O)))`), with constants independent of `k,N,ℓ,h` at sec03.tex:676-682. Status: proved conditional on the OCR text of LF2 Theorem 1/(0.1); human page-image check open.

## 2. Exact UV-transfer algebra and print locks

Let `b = β_B > 0`, `q = γ²`, `D' = (3/2)A_L + 2E > 0`, `R1(b) = b(2+b) = (1+b)² - 1`, `R2(b) = R1(b)/(1+b)² = 1 - (1+b)^{-2}`, `C = C_{κ_*} = 2^{κ_*/2+1}/(A_L(κ_*-2))`, `κ_* > 6` (take `κ_* ≥ 7` from CRE p.263). The exact admissible set for the displayed conditions `(4.28)` of Proposition 4.30 is

`0 < q ≤ q_max(b) := min{ R1(b)/D', R2(b)/(2E) (or +∞ if E = 0), q_3 }`,

where `q_3` is the unique positive root of `q²(q + C) = θ_B`. Concatenating the remaining smallness conditions gives `(0, γ_adm(b)²]`. Exact consequences (all checked in rational arithmetic):
- `β_B = 0` fails: `R1(0) = R2(0) = 0`, so the first condition `D' q ≤ 0` is impossible for `q > 0`.
- `β_B = 1/7` is not an algebraic boundary: `R1,R2` are strictly increasing on `b > 0`; exact values `b=1/7: (15/49, 15/64)`, `b=1/8: (17/64, 17/81)`, `b=1/10: (21/100, 21/121)`; `q_max(b)/b → min(2/D', 1/E)` as `b ↓ 0`.
- Sharpness: at `q = R1/D'`, `t = 1` gives `1 + D'q = (1+b)²`; at `q = R2/(2E)`, `(1 - 2Eq)^{-1} = (1+b)²`; the polynomial identity `(1+b)² t - (1 + R1 t) = t - 1 ≥ 0` holds for all integers `t ≥ 1`.
- Rational witness `A_L=3/2, E=1/100, D'=227/100, C=32/9, θ_B=1, β_B=1/7, γ=10^{-5}` passes all conditions, first comparison for `t=1..64`, second comparison, power sums `n≤16`, and window `n_0 = ceil(8E/A_L) = 1`.

**Print locks (proposed patch bundle, not compiled).** Smith's Theorem 4.1(B4) still literally assumes the two-sided bound `(0.31)`, while section 4.6 uses `β_B ∈ (0,1/7]` and the Remark 4.7 reading (`sec03.tex:558-598`, which explicitly says "This is a reading of the proofs ... and not a printed statement"). The companion Lean sources contain 14 occurrences of `0 ≤ βB`: statement/body copies in `BalabanB4.lean:80`, `Main10_1.lean:93`, `UVStability.lean:262`, `Extensive1.lean:339`, and 10 lemma parameters `(hβB : 0 ≤ βB)` in `Admission2.lean:369`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71,179`. Separately `Main10_1.lean:238` and `MGw_8.lean:123` (`RGIn`) assume `0 < p.b4c.βB`, an extra hypothesis that the printed `(B4)` does not supply. Proposed mechanical patch: replace `0 ≤ βB` by `0 < βB ∧ βB ≤ 1/7` in the four statement/body copies, `(hβB : 0 ≤ βB)` by `(hβB : 0 < βB)` in the ten lemmas, delete the extra `exists_rgflow`/`RGIn` hypothesis after deriving it from `b4c_spec`, replace B4's literal two-sided `(0.31)` by the Remark 4.7 comparison/summation form (citing CRE p.255 `(2.6)-(2.9)` and LF2 p.389 `β0=1/7`), and correct the B4 citation for E_+/- to `[Theorem 1, (0.1), pp. 355-356]`. The Lean header claim "read on the page images" is unsupported by the shared OCR evidence and is recorded as a provenance caveat. The patch is proposed only and has not been compiled in Lean.

## 3. Counterexample to a g_*^2 relaxation

A previous audit proposed sharpening `(4.28)` by claiming that along the trajectory `g_n² ≤ g_*² := 1/h_1 < γ²` with `h_1 = γ^{-2} + 2E`, so `γ²` could be replaced by `g_*²` in both comparison conditions (and replacing `2E` by `(2E - A_L/2)^+` in the second condition). The second replacement is valid: for `t = n-m ≥ 1`, `u_m - u_n ≥ (A_L/2)t - 2E ≥ A_L/2 - 2E`. The first is false even in the band system used by the proof.

Exact counterexample (all rational arithmetic): `γ = 10^{-5}`, `γ² = 10^{-10}`, `A_L = 10^9`, `E = 2·10^9`, `D' = (11/2)·10^9`, `β_B = 1/5` (`R1 = 11/25`, `R2 = 11/36`), `h = h_1 = γ^{-2} + 2E = 14·10^9`, `N = 2`, and `(u_0, u_1, u_2) = (16·10^9, 21·10^9/2, 14·10^9)`. Then:
- `γ = 10^{-5} ≤ e^{-10}` (using `3^{10} = 59049 < 10^5`) and `4Eγ² = 4/5 ≤ 1`;
- both relaxed conditions hold: `D' g_*² = 11/28 ≤ 11/25 = R1` and `(2E - A_L/2) g_*² = 1/4 ≤ 11/36 = R2` (while the original first condition fails, `D'γ² = 11/20 > 11/25`);
- all band inequalities hold: `u_2 = h_1`, `u_k ≥ γ^{-2}`, `|u_1-u_0| = 5.5·10^9 = D'`, `|u_2-u_1| = 3.5·10^9`, pair differences within band bounds (equality at `u_1-u_2 = -3.5·10^9 = A_L/2 - 2E`), and `u_k ≥ (u_n + A_L(n-k))/2`;
- yet `g_1² = 1/u_1 = 2/(21·10^9) = (4/3) g_*² > g_*²`, and the first comparison of `(2.6)` fails at `(m,n) = (0,1)`: `(g_1/g_0)² = u_0/u_1 = 32/21 > 36/25 = (1+β_B)²`, excess `44/525`; even `1 + D'g_1² = 32/21 > 36/25`.

The earlier audit's own window witness (`A_L = E = 1, γ = 1/2, h = h_1 = 6, u_{N-1} = 9/2`) already violates `g_{N-1}² ≤ g_*²`: `2/9 > 1/6`. Scope: this is a counterexample within the band system used to claim the relaxation, not to Smith's actual ODE-selected trajectory `β_N(h)` (whether it can dip below `h` at `N-1` is open), and the original `(4.28)` remains a valid conditional sufficient condition.

## 4. OS E1/E4/Wightman dependency edges

Re-verified in Smith's TeX: Theorem 1.1 (`sec01.tex:79-178`) proves `(E0'),(E2),(E3)`, translations and `B_4` covariance, derivatives/contacts, local fields, OPE/stress (conditional on inputs `(I1)`/`(I2)`), Hilbert space and nontriviality, but states no E1 and no E4. Proposition `s10:os-axioms` (`sec10.tex:103-151`) adds E1 and E4 only after "Assume Hypothesis" at line 138. The E1 proof (`sec10.tex:194-198`) uses `thm:euclidean(ii)` (`sec08.tex:981`), where gap/F4 enters through the annulus theorem and `thm:ward` (`sec07.tex:2690`) requires `(I2)`; hence scalar E1 needs `E + (I2)`. The E4 proof (`sec10.tex:200-211`) uses `thm:mass-gap(iii)` (`sec09.tex:4803`), whose coordinate-direction case needs only translation invariance and `B_4` covariance beyond `hyp:terminal` (`sec09.tex:834`); hence coordinate E4 needs `E` only. The Wightman reconstruction theorem `s10:reconstruction-thm` (`sec10.tex:447`) is scalar `D_0` on `H_0`, conditional on `E + (I2)`. Nonscalar/frame E1, contacts, and all-field Wightman remain open. The an external public claim October package supplies per-phase component OS/Wightman statements in its own definitions but proves no uniqueness, no mass gap and none of Smith's `E`, `(I1)`, `(I2)` or Remark 4.7 reading.

## 5. External Lean and verification audit

- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; NOTICE preserved): the full tree has 10,600 entries / 9,789 blobs / 9,564 `.lean` files / 113,615,772 bytes; the `submissions/openai-20261028/submission/` subtree has 9,508 blobs / 9,477 `.lean` / 97,489,911 bytes (97.5 MB). Zero module paths contain "Balaban"; no `B4`/`β_B` module. README states the package does not prove uniqueness of the infinite-volume limit or a mass gap. Existence comparison only; no input to the open estimates above.
- **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap`, latest commit `ae798153` (2026-12-22), licence Apache-2.0: tree 441 entries / 406 blobs / 396 `.lean` / 12,458,102 bytes; 30 files under `lean/Balaban/`. README claims 396 files, about 194,300 lines, no `sorry`, only axioms `propext`, `Classical.choice`, `Quot.sound`, no hypotheses; these are author claims, not replayed here. It proves a mass gap for the 3D abelian Higgs / scalar QED3 model, not 4D pure Yang-Mills; README disclaims uniqueness, gap size, scattering and all coupling ratios. Credits `marikgoldstein/scalar-qed-existence` and Scott Armstrong's `balaban-lean` (Apache-2.0).
- **Scott Armstrong**, `scottnarmstrong/balaban-lean` (Apache-2.0, pushed 2026-10-22): in-progress Lean 4 formalization of Balaban's low-temperature RG for O(N) spin models, not Yang-Mills.
- **Bharath G. Srivats**, `fisher-lorentz-formalization` (Apache-2.0): README claims machine-checked Wilson area law and exponential clustering at strong coupling, `SU(N)`, every `d≥2`, `4n|β_W|<1`, 664 theorems, zero `sorry`, standard axioms; `YMStatement`/`YMReview` prototype explicitly not the Clay problem; fixed-spacing strong coupling only.
- **Shoal**, `shoal/yang-mills-mass-gap`, issues #8 (V-2) and #11 (V-5), snapshot via the global external-progress survey: mode-separated rerun protocol and the Alpöge-Sussman build/axiom/statement table; not rerun here. Alpöge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`) has no licence file: cite only, do not copy.

## 6. Reproducibility and open items

Files: `checks.py` (pure stdlib, 140 PASS / 0 FAIL), `checks.log`, `checks.json`; `make_locks.py` produces `print_locks.md`/`print_locks.json` with exact before/after patch lines and source hashes; source snapshots are hashed in `checks.log`.

Open items: human page-image verification and line-by-line proof sweep of CRE/LF1/LF2; Lean patch not compiled; actual selected-trajectory behaviour under the relaxed conditions open; Smith's `E` (Hypothesis 10.16), `(I1)`, `(I2)`, literal L10, nonscalar/frame E1, contacts, all-field Wightman, uniqueness and the continuum mass gap all open; external Lean packages not rebuilt or re-scanned for `sorry`/axioms beyond README and tree-count checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
