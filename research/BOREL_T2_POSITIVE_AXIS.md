# Borel t=2 positive-axis criterion, 2D torus adjudication, and exact Opening-36 checks

**Slot:** report (E1 Exploit-Recent, Opening 36, Wave report) · **Date:** 2026-12-23
**Companion artifacts (private inbox):** `research/code/report.py`, `research/report.txt` (119 checks, 119 PASS, 0 FAIL).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Solvable/toy/finite-support claims are never presented as actual 4D SU(2) Wilson theorems.

---

## 0. Verdict

1. **Actual 4D SU(2) Wilson/H2 target remains `OPEN`; no breakthrough breakthrough.** Neither unconditional cancellation nor unconditional persistence of a `t=2` Borel branch in the exact finite-torus 4D H2 forms is proved. The Clay problem remains open.
2. **External survey integration.** The verified report survey (snapshot 2026-12-23 04:20Z; `research/GLOBAL_EXTERNAL_SURVEY.md`, 97 PASS/0 FAIL) shows Clay is still **Unsolved**, OpenAI October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) proves existence only (no unique infinite-volume limit, no mass gap), Alpöge-Sussman (no licence; cite only) is SU(2)/subsequential/one observable/no gap with standard axioms, Shoal issues #8/#11 are closed with no gap proof, and all external mass-gap claims/constructions are conditional, unrefereed, or lower-dimensional. **No external result supplies a `t=2`, complex-saddle, or legal-torus `a=2` input.**
3. **Exact finite-support/Borel algebra reproduced.** `B S_ν(t)=₂F₁(ν+½,½−ν;1;t/2)`, `C_ν=(-1)^{ν+1}/π`, `D_ν=-(ν²−¼)C_ν`; `C(R_j)=((-1)^{2j}−1)/π`, `E_u(R_j)=+3/π` (half-integer) or `−8j(j+1)/π` (integer); mixed cost-16 `−11520/π`, `−10752/π`; corrected cumulative `−666704/π` (bulk through area 14), `−663132/π` (`4^4`), `−688976/π` / `−685404/π` with mixed 16; every enumerated leading coefficient through cost 16 is negative. (`PROVED` arithmetic on quoted report enumeration.)
4. **Stale `-5008/π` superseded; corrected through-area-10 is `-13968/π`.** Old `G_{≤10}=2R⁴+32R⁸+224R¹⁰` (`G(1)=258`, `G'(1)=2504`) is superseded by `2R⁴+32R⁸+672R¹⁰` (`G(1)=706`, `G'(1)=6984`, `z¹=−10476`, lateral jump `27936 e^{-2β}`). Read-only scan still finds stale strings in `research/BOREL_CANCELLATION.md`, `research/4D_BOREL_REMAINDER.md`, `research/BLOCK_SERIES_SINGULARITY.md`, `research/BOREL_SADDLES.md`; integrator should annotate/patch (line pointers in report).
5. **2D SU(2) torus normalization conflict resolved.** Under Wilson weight `e^{-β(1−cosθ)}` per plaquette, `Z_n^{(2)}=e^{-βn²}Σ_{d≥1}[2I_d(β)/β]^{n²}` (drop `e^{-βn²}` for unnormalized `e^{βcosθ}`, report convention); defect `D_n=4log Z_n−log Z_{2n}` is unchanged. report/062/064/067 and report are consistent; **report's `e^{-βn²}Σ a_m^{n²}` with `a_m=2(m+1)I_{m+1}/β` is wrong** (extra `(m+1)^{n²}`). Its `D_3>2/137` crossing `β>1.12750` is a wrong-formula artifact; exact crossing is `β≈2.7251056` (`PROVED` character derivation + exact small-β series; `NUMERICAL` D-values). Exact `Z_1` series: `1,−3/4,5/12,−35/192,21/320`; wrong form: `1,−1/2,1/4,−5/48`.
6. **Constrained toy repairs.** report's `C_m` misses the global Boltzmann factor: `Z_m=e^{-mβ}Σ_j d_j² a_j^m`, so `Z_1=1` (not `e^β`), `Z_2=e^{-2β}I_1(2β)/β` (literal spin sum `=I_1(2β)/β` verified through `β¹²`). No-critical-value-2 Niven proof and nearest `4` for `m=2,3,4` stand (`PROVED` toy; scan `m≤200`). Exact `m=2` pushforward density `ρ_2(a)=√(a(4−a))/(2π)` places the nearest density branch at `t=4` with local form `√(4−t)/π`. report's statement “all odd derivatives of `c_x^P` at `0` vanish” is false: `∂_x I_x(β)|_0=−K_0(β)≠0` (`PROVED` order-continuation identity; verified numerically to `1.5e−11`); odd Euler-Maclaurin terms are `O(e^{-2β})` relative and only nonperturbative, so the endpoint coefficients `B_P=P2^{P/2−1}π^{-(P/2+1)}`, `D_P` (`P=1..6`) are unaffected.
7. **New positive-axis theorem (`PROVED`).** For compact real-analytic `M`, real-analytic `A,h`, positive-real-axis Borel singularities of `∫e^{-βA}h dμ` occur only at **real** critical values of `A` on `M`, not at values attained only by complex critical points of `A_C` or typical/atypical values at infinity of the noncompact complexification. On the finite torus `SU(2)^E`, positive-axis `t=2` cancellation requires a **real** critical point with `A=2` (plus nonlinear H2 coincidences after zero-mode separation); complex `A_C=2` on `SL₂(C)^E` matters only off-axis (disk-analyticity `B1`, contour deformation, uniform remainder rates).
8. **Legal-torus/real sectors.** Known real channels miss `2`: `{0,π}` cube-parity (single face forbidden; link-star 6 faces action `12`; wrapping plane action `2L²`, `128` at `L=8`); real constant-link `A≥2L⁴` (`≥8192`); 2D U(1) rational actions min `3`, values `<4.5` exactly `{3,4}`, no `2/Q` (report's extra `7/2` is an erratum; absent), no 2D U(1) lift to exact action `2`; constant abelian flux never exactly `2` (Niven + scan), square flux `16, 19.48684, 19.72336, 19.73822, 19.73915`; explicit 2D `(2,2)` single-`−I` saddle action `2` lifts to `2L₃L₄` (`128`), constant-link `(1,1,1,1)` lifts to `2L⁴` (`8192`). Non-`{0,π}` real critical points at `2`, nonconstant 4D U(1), nonabelian complex saddles remain `OPEN`/`PROOF SKETCH WITH GAPS`.
9. **Quantifier/consumer repairs.** Q1 rate `c∈(c_*,c_r]`; Q2 corrected neighbourhood-analyticity `(C2*)` with repaired accumulation example `S={√2,−1}` (the old `{1,−√2}` fails since `1+1=2`); Q3 add `(B0)` zero-mode/log separation; provider→consumer mismatches M1-M7. **New borderline correction:** in report Prop. 1.1 at `t_0=c_*`, `E_k=(c n_0/K)(sk)^p`: for `p<0`, `E_k→0` for every `c n_0/K` and passes eventually (not only when `c n_0/K<1`); `p=0` passes eventually iff `c n_0/K<1`; `p>0` fails.

---

## 1. Positive-axis Borel singularities are real critical values (`PROVED` theorem)

Let `M` be a compact real-analytic manifold without boundary, `dμ` a real-analytic positive measure, `A:M→R` real analytic with finitely many critical values, and `h:M→C` real analytic. Separate any zero-mode/log sector at `a=0` and write
`Z_h(β)=∫_M e^{-βA(x)}h(x)dμ(x)=∫_0^∞ e^{-βa}ρ_h(a)da`, `ρ_h(a)=∫_{A^{-1}(a)}h/|∇A|dσ_a` for regular `a`.

**Theorem (`PROVED`).**
(i) On every open interval containing no critical value of `A`, `ρ_h` is real analytic. Indeed the level sets form a proper smooth family of compact hypersurfaces and the level-set integral depends real-analytically on `a`.
(ii) Hence every positive-real-axis singularity of the analytic continuation of the Borel transform of `Z_h` is a critical value of `A` attained on the real manifold `M` (or an accumulation point of real critical values), not a value attained only by complex critical points of `A_C` on `M_C`. Complex critical values off the real domain may still limit the disk of convergence at `0` and obstruct a uniform disk-analyticity hypothesis such as `B1`; they do not create a positive-axis branch at a real regular value.
(iii) A nondegenerate real critical point with `A(c)=t>0` and `h(c)≠0` yields a nonzero local branch contribution of exponent `D/2−1` (logarithmic when `D/2−1∈Z_{≥0}`), unless local contributions over the same critical value cancel (e.g. `h` vanishes to sufficient order).

**Proof sketch (`PROVED`, details standard).** On an interval without critical values, compactness plus the implicit function theorem gives a finite cover by flow boxes in which `A` is a coordinate; the pushforward integral is real analytic on each chart. The Borel transform of the large-β Laplace integral is the analytic continuation of the pushforward density (or its primitive, by convention); along the real axis it agrees with the real-analytic `ρ_h` up to the first critical value. A complex critical point `z∈M_C\M` with `A_C(z)=2` does not affect the real level-set integral near `a=2`; the local holomorphic extension of `ρ_h` about the real point `2` is regular on the physical sheet. The Morse lemma gives the local exponent `D/2−1`. ∎

**Corollary for the actual finite torus (`PROVED`).** After `(B0)` separation and `(C2*)` nonlinear conditioning, the exact H2 integrals on `SU(2)^E` have no positive-axis `t=2` singularity unless there is a **real** critical point of `A` on `SU(2)^E` with action exactly `2` (or a nonlinear H2 convolution/zero/accumulation producing `2`). Thus the positive-axis legal-torus membership question is `2∈V_crit^R(Λ)={A(U):U∈SU(2)^E,dA(U)=0}`, not complexified `V_crit(Λ)`. Complex `A_C=2` values remain relevant to off-axis singularity exclusion for `B1`/contours and uniform Borel-Laplace remainders, not to the positive-axis `t=2` branch. The real membership question remains `OPEN`; no legal-torus real critical point at action `2` is known or excluded.

---

## 2. Exact checks and errata ledger

| Item | Old / printed | Corrected / verdict | Label |
|---|---|---|---|
| Area≤10 `G_{≤10}` | `224 R¹⁰`; `G(1)=258`, `G'(1)=2504`, `C=−5008/π`, jump `10016`, `z¹=−3756` | `672 R¹⁰`; `G(1)=706`, `G'(1)=6984`, `C=−13968/π`, jump `27936`, `z¹=−10476` | `PROVED` arithmetic; stale docs listed above |
| Bulk through 14 / `4^4` / mixed16 | old table | `c_R=(2,32,672,616,22784)`; cumulative `−666704/π`; `4^4` `−663132/π`; totals `−688976/π` / `−685404/π`; all negative | `PROVED` arithmetic on `QUOTE` report counts |
| `C_m` normalization (report) | `Z_m=Σ d_j²a_j^m`, `Z_2=I_1(2β)/β`, `Z_1=e^β` | `Z_m=e^{-mβ}Σ d_j²a_j^m`, `Z_2=e^{-2β}I_1(2β)/β`, `Z_1=1`; no-`2` critical-value proof unchanged; `m=2` density `√(a(4−a))/(2π)`, nearest `t=4` branch `√(4−t)/π` | `PROVED` repair (toy) |
| 2D torus formula (report vs report/062/064/067/275) | report `e^{-βn²}Σ[2(m+1)I_{m+1}/β]^{n²}`, crossing `1.12750` | `e^{-βn²}Σ[2I_d/β]^{n²}`, crossing `2.7251056`; exact series & `D_3` values reproduce report | `PROVED` exact/`NUMERICAL`; report incorrect |
| report odd derivatives | “all odd derivatives vanish at 0” | `∂_x I_x|_0=−K_0(β)≠0`; odd EM terms `O(e^{-2β})`, endpoint `B_P,D_P` unchanged (P=6 factor `−4/2835`) | `PROVED` identity; wording repair |
| report Prop 1.1 borderline | `t_0=c_*`: passes iff `p<0` and `c n_0/K<1` | `p<0` passes eventually for every `c n_0/K`; `p=0` iff `<1`; `p>0` fails | `PROVED` arithmetic correction |
| report 2D U(1) values `<4.5` | `{3,7/2,4}` | `{3,4}`; `7/2` impossible (`2M−|m|=7`, parity) | `PROVED` erratum |
| Q2 example (report/279) | `S={1,−√2}` | fails (`1+1=2`); use `{√2,−1}` | `PROVED` repair (report/326) |
| report double-well density | `1/(2s)[...]`, `~1/√(2−a)` | `1/(4s)[...]`, `~1/(2√(2−a))`; downstream limits stand | display erratum (report/326) |
| U(1) cube wording/toy | “two saddles”; novelty | two nondegenerate local minima; Hessian det `3/16` on 5D hyperplane; duplicates report/352 | `PROVED` toy; terminology fix |

Toy cross-checks: U(1) cube critical values `{0,3,4,6±2√2,8,9,12}`, `2` absent, nearest `3`; two-holonomy `t=4|cos(α/2)|` (`α=2π/3→2`, `α=π→0` entire, `α=5π/6→1.035<2`).

---

## 3. Legal-torus real-sector checks and `OPEN` items

- `{0,π}`: each plaquette lies in 4 elementary 3-cubes (L=4 incidence check); single `−I` face odd/forbidden; 6-face link star even on every cube, action `12`; wrapping plane support `L²`, action `2L²` (`128` at `L=8`).
- Real constant-link Gram/tight-frame spectra `m=2:{2}`, `m=3:{4,9/2,6}`, `m=4:{6,8,10,21/2,32/3}`; non-flat `A≥2L⁴` (`≥8192` at `L=8`).
- 2D U(1) rational actions (both sides `≥2`): min `3`, values `<4.5` exactly `{3,4}` (352 values through `M≤120`; Niven proof for general rational values); no `2/Q` (`Q≤99` checked) so no 2D U(1) lift to exact 4D action `2`. Nonabelian twisted-cycle 2D SU(2) critical classification remains `PROOF SKETCH WITH GAPS`.
- Constant abelian flux: no exact `A=2` (Niven + scan `M≤500`); square values `16, 19.48684, 19.72336, 19.73822, 19.73915` for `L=2,4,8,16,32`; thin `(3,3,1,1) 2.1056`, `(4,4,1,1) 1.2179`, `(16,2,2,2) 2.4595`, `(32,2,2,2) 1.2327`; aspect thresholds `Q/M>3/22` for `c_*`, `>1/π²` for `2`.
- Explicit action-2 saddles are non-legal: 2D `(2,2)` single-`−I` (`C=iσ₁,D=iσ₃,[C,D]=−I`) lifts `2L₃L₄` (`128` on `(2,2,8,8)`); constant-link `(1,1,1,1)` lifts `2L⁴` (`8192` on `L=8`).
- **OPEN:** real non-`{0,π}` (and nonconstant-U(1)) critical points at `A=2` on legal `L⁴`, `L≥8`; all complex off-axis critical values and disk-analyticity; nonlinear H2 convolutions/zeros/accumulations at `2`; zero-mode/log separation `(B0)`; uniform Stokes/all-chaos/large-cube inputs `(B1)-(B4)`; full-range `(H2)_diag` consumer (only a restricted weak-coupling-tail consumer along `β_k=sk, k≥k_0` is plausible after finite rungs, intermediate non-Wilson laws, and B0-B4 are supplied).

---

## 4. Quantifier and consumer summary

- `c_*=3π²/11=2.6917102912`, `s=log2/c_*=0.2575118068`; `t_0=2` dyadic excess `E_k=(c n_0/K)(sk)^p2^{(1−2/c_*)k}`: `47.50, 282.0, 9940.6` at `k=10,20,40` (`n_0=2,K=1/4,p=0,c=1`). At `t_0=c_*`, corrected borderline behavior as in §0 item 9.
- Q1 `c∈(c_*,c_r]`; Q2 `(C2*)`: analyticity in a neighbourhood of `2`, no singularity or accumulation; Q3 `(B0)` zero-mode/log separation. Provider gives only a tuned weak-coupling tail for one Wilson block map; consumer `(H2)_diag` needs all `k≥12`, all `0≤β_k≤k+2`, all intermediate non-Wilson laws `μ^{(j)}`, exponentially wide `L_{0,k}` range, uniform constants; bounded `β_k=2` shows no fixed exponential rate can cover the whole box. B3/B4 are target-adjacent all-`f` inputs; no logical circularity, but route is conditional packaging, not `(H2)` closure.

---

## 5. Credits and provenance

- Prior Opening-36 wave: report..280 platoon; concurrent report and report (exact replication, Q2/Q1/Q3 repairs, errata E1-E9; their checks independently pass). report series/enumeration tables (quoted; arithmetic rechecked).
- report verified external survey and handoff; baseline/provenance only.
- **CMI Clay page** (Unsolved); **KITP Yang-Mills Working Group** statements 3 (2026-11-09), 4 (2026-11-25); **Shoal** `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5); **OpenAI** 2026 Yang-Mills Lean package in `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), related `OpenAI-YM-20261028` `3456e5e`; **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only; no files copied); **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); **Francescato** Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); **Aronow-Lopatto** Hexagon `2610.00512v1` (CC-BY-4.0); **Grover** arXiv:2611.07400; **OpenAI Haldane gap** (2026-09-24); **Misumi** arXiv:2612.00849; **Piazza-Shen** arXiv:2610.35286; **Shen** arXiv:2611.39042; **Nissim** arXiv:2510.22788; **rStation** preprints <https://rstation.ai/problems/yang_mills/papers> (AI-generated, no explicit licence; cite only); **Smith** Zenodo 24094979; **One Cube** Hexagon `2610.00341v7`; **v4 six-author** Preprints 202611.1282.v4; **da Silva Jr** Zenodo 25508176 (MIT); **Maloney** Zenodo 24628312 (CC-BY-4.0); **Rémondière** Zenodo 24287758 (CC-BY-4.0); **George** Zenodo 23227070 (CC-BY-4.0); **Yi Yu** Zenodo 25530047 (no licence; cite only); **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0); **ColinBundschu/mass-gap** (Apache-2.0); **scottnarmstrong/yang-mills-informalization** (Apache-2.0), **hairer/humanise-yang-mills** (CC-BY-4.0); **Cohen**, “One phase or many?”; **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0). No external source supplies a 4D Wilson `t=2`/legal-torus `a=2` theorem.

**Limits.** Higher-area counts are quoted from report and rechecked only arithmetically. 2D U(1) rational enumeration is finite `M≤120` plus Niven proof; D-values/crossings are `NUMERICAL`. The positive-axis theorem is `PROVED` for compact real-analytic data; the legal-torus real critical-point question, nonlinear H2/zero-mode/uniform inputs, and full `(H2)`/mass gap remain `OPEN`. No a breakthrough/Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
