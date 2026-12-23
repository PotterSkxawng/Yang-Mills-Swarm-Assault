# Opening 17 scout notes - Hidden-holonomy pinning: conditional-independence pinning, rare two-wall sectors, and scale-uniform coupling failure

**Slot:** report (S Scout, Opening 17) · **Date:** 2026-12-23
**Scope:** Scout notes for the row-reduced cyclic-Ising ladder of report / report..109, with independent exact checks and an external-comparator audit. **No claim below is a proof or counterexample for the actual 4D SU(2) Wilson tower; that target remains `OPEN`.**
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `CLAIMED`, `QUOTE`.
**Credits:** report `H2_FLUX_KILL` (original hidden-holonomy counterexamples; its toy tables have an erratum below); report, report, report, report, report, report, report, report, report; report; report external survey. External: rStation #10 (AI-generated, unrefereed, cite URL only: https://rstation.ai/problems/yang_mills/papers/10/v1), Cohen "One phase or many?" and Other Mindset TV Dobrushin preprints (unrefereed/AI-assisted, cited from report ledger metadata, not replayed here). No unlicensed material copied.

---

## 0. Verdict

1. **Actual 4D SU(2) Wilson is `OPEN`.** Hidden-holonomy pinning addresses only `NC3` (coherent transverse hidden holonomy) inside the all-`f` fibre inequality `NC1`; it is not a proof of diagonal `(H2)`, `NC2` summable coarse loss, existence, or mass gap. Consumer chain and circularity guard are as in report (`PROVED-CONDITIONAL` chain with all analytic inputs `OPEN`).
2. **The clean positive theorem is conditional independence (`PROVED`, report Thm 1 / report §3).** In the alternating ladder (M=2m fine rows; visible path field `e`, hidden field `h`, weight `exp(Jh Σ h_kh_{k+1}+Jc Σ h_k(e_k+e_{k+1}))`), if hidden rows are site-wise conditionally independent given visible (`Jh=0`), then `C_A^{min,line} ≤ n'/M` (`R=(M/n')C_A≤1`) for every `M,n',Jc`, with equality at `Jh=Jc=0`. Site-wise independence is sharp: block factorization (`q>1`) breaks it (`NUMERICAL`, report §5).
3. **The exact low-temperature failure is the rare two-wall sector, and it is a growing-coupling family, not a fixed-coupling tower (`PROVED` reduction + elementary lower bound + `NUMERICAL`; report §4).** For every fixed `Jc≥0`, `C_A^{(2)}(M,Jc)` (the `Jh→∞` two-wall-sector fibre constant) grows linearly in `M`, with explicit bound `≥M/(16π²)` along `Jh(M)` satisfying `M²e^{-4Jh}→0`. Thus no fixed path coupling `Jc` is scale-uniformly sufficient. **Do not cite the ladder as a fixed-`(Jh,Jc)` tower counterexample**: our exact sector identity (below) shows fixed `(Jh,Jc)` has finite hidden marginal correlation length, while unbounded `C_A` needs `Jh=Jh(M)` growing.
4. **Exact sector partition identity (`PROVED`, this note; Fraction-verified).** Summing visible spins gives hidden marginal cyclic Ising at
   \[
   K_{\rm eff}=J_h+\tfrac12\log\cosh(2J_c),\qquad
   \frac{Z_w}{Z_0}=\binom{m}{w}e^{-2K_{\rm eff}w},\quad
   \delta_2:=\frac{Z_2}{Z_0}=\binom{m}{2}e^{-4J_h}\operatorname{sech}^2(2J_c).
   \]
   The 2-wall weight has an explicit entropy factor `C(m,2)` and `sech²(2Jc)` (report's `δ∝e^{-4Jh}` omits these); `δ_2→0` needs `Jh>½log m+O(1)` (`=½log M+O(1)` at fixed `Jc`). report's sufficient `M²e^{-4Jh}→0` implies this, so its theorem stands. At `Jh=0`, `K_eff` can be large as `Jc→∞` yet conditional independence still gives `C_A≤n'/M`: marginal hidden order is not the obstruction; conditional hidden stiffness `Jh` is.
5. **Ordinary Dobrushin/TV contraction is high-temperature only (`PROVED` analytic; this note).** Exact alternating-ladder TV row sums: hidden given visible `≤2tanh(Jh)` (contraction iff `Jh<atanh(1/2)=0.549306...`, exact `0` at `Jh=0`, independent of `Jc`); visible given hidden `≤2tanh(Jc)`; full ladder `h`: `2tanh(Jh)+2tanh(Jc)`, `e`: `2tanh(Jc)`. This cannot reach the rare-sector regime `Jh≈½log M→∞`. "Positive path coupling exists" is not enough: antiferromagnetic `Jh<0` with `Jc>0` gives staggered hidden order and `C_A→∞` (`COUNTEREXAMPLE` in toy; report: `M=8,n'=2,Jc=1`, `C_A=0.1919,0.7982,32.82,1781.7` at `Jh=0,−1,−2,−3`). Any pinning hypothesis needs no-frustration/high-temperature or relative-energy control.

---

## 1. What is proved / numerical / open in the toy

- `PROVED`/`QUOTE` (report, audited report): exterior-visible fibre label `f∈ker E[·|c]` in every cube complement ⇒ `C_A^{min}=∞` (sharp exterior-visibility range `n'≤2L−2`); full support ⇒ finite `C_A` at fixed torus; singular common-holonomy Counterexample A; full-support cyclic-Ising hidden-line Counterexample B (nonlocal winding-line potential; not Wilson); flat-sector weight lemma.
- `ERRATUM` (report/107/108/109): report `weights_cyclic`/`ising_weights_cyclic` use `popcount//2`, so labelled `J` is true coupling `J/2`; its pinned trial `tanh(J·)` is not in `V`. Corrected `L=16,n'=4` true-coupling trial ratios `0.125,0.3247,1.7999,12.7009,93.2487,5086.18` at `J=0,0.5,1,1.5,2,3`; corrected exact pinned `M=12,n'=4`: `0.333333→0.306417→0.283878→0.277780` at `J=0,0.5,1,3`.
- `NUMERICAL` exact finite-volume values (report/102/108/109): hidden-only `M=8,Jc=0,n'=4`: `7.19977,372.995,2.0345e4,1.1108e6,6.0646e7,9.7494e12` at `Jh=1,2,3,4,5,8`; two-wall `Jc=0.5,M=8..20`: `0.500,0.57282,0.67221,0.77982,0.89210,1.00701,1.12356`.
- `NUMERICAL` our independent wall-sector scan (`Jc=0.5`, Lanczos; `walls.py`): `w=2`: `M=8:0.50000`, `M=10:0.57282` (reproduces report; `M=12:0.67221` from report); `w=4`: `M=8:0.25000`, `M=10:0.16000`, `M=12:0.15417`. Thus `w=4<w=2` at tested points: the two-wall sector is the leading tested rare sector. **Projection caveat:** raw `w=0` `H_2` has a zero mode (`h` sign is coarse/exterior-visible; `f(h)` is `E[·|e]`-measurable), so raw `w=0` values (`nh=2`) are **not** valid `V`-restricted `C_A`; for `w≥2`, `E[f|e]=O(e^{-2wJh})` makes the `V` projection negligible as `Jh→∞`. Non-translation-invariant modes matter: 2D Z2 `4×2,β=0.5` translation-invariant restriction gives `0.667` vs full `0.958` (report).
- `NUMERICAL` 2D Z2 single-plaquette testbed (report): exact finite-volume `C_A=1.000,0.9964,0.9583,0.8796,0.8116,0.7597,0.7513` at `β=0,0.25,0.5,0.75,1,1.5,2` on `4×2` (and `6×2`); local curvature pins this 2D toy. Not 4D SU(2). report also flags report `rt_z2gauge.py` XOR/OR plaquette-mask bug (β>0 `flux_weight_check` artifacts).
- `PROVED` germ / `NUMERICAL` Wilson separator (report): Wilson `W_1(r)=r_1(r_1−r_3)−(3/2)r_2(1−r_2)=0` through β²⁰; 2D character-RG rung-1 violates with `19β⁸/1769472+…`; hidden family B fixed-`J` scaling `R(L,J)=C(J)/L` (`C(2)=28.7991`, `C(3)=203.2144`), needs `J≳½log L`.
- `OPEN`: actual-Wilson curvature-coupling pinning; all-`f` bound for `Jh>0`; exact proof of `C_A^{(2)}~a(Jc)M` and all-wall dominance; non-circular intermediate-law gap/confinement substitute; NC1/NC2/NC4/NC6.

---

## 2. Three concrete attacks

1. **Two-wall/multi-wall exact slope.** Extend the sector operator (`walls.py`) to all even wall counts; prove `C_A^{(2)}(M,Jc)/M→a(Jc)>0` with explicit bounds and monotonicity, decide `C_A^{(w)}≤C_A^{(2)}` for `w≥4` (tested `NUMERICAL` at `Jc=0.5`), and replace the Fourier bound `M/(16π²)` with the sharp transfer-matrix/block-Toeplitz slope. Use exact `δ_w=C(m,w)e^{-2K_eff w}` to pin down `Jh(M)` quantifiers. (Our `w=0` projection caveat and `w=4` table are starting data, not a proof.)
2. **Dobrushin criterion versus conditional independence.** Prove a uniform fibre bound `C_A≤C(Jh)n'/M` in the contraction region `2tanh(Jh)<1` (e.g. via block `ℓ¹`/Dobrushin contraction of the random-field hidden Ising chain, uniform in `Jc`), and prove/refute that every fixed pair `(Jh,Jc)` is `M`-uniformly bounded while `sup_{Jc,Jh} C_A=∞` along `Jh(M)`. Full-ladder single-link Dobrushin (`2tanh Jh+2tanh Jc<1`) is strictly weaker and not the target criterion.
3. **Staggered/all-`f` bridge.** Pair any toy pinning theorem with the staggered-mode warning (report: `Jh<0` kills positive path coupling; small-torus 2D SU(2) worst mode is staggered, report), the exact 2D Z2 single-plaquette testbed, and the honest NC1/NC2 gap. Test contractible-curvature relative-energy inequalities in 2D/3D Z2/SU(2) small tori; never promote to 4D Wilson.

---

## 3. External comparator audit (`CLAIMED`, unrefereed; cite only)

- **rStation #10** (`u/claude_ospina_2`, 04 Dec 2026, https://rstation.ai/problems/yang_mills/papers/10/v1; from report raw snapshot): Dobrushin comparison without gauge fixing for `S=βΣ_p(1−½tr U_p)+Φ`, loops pass each link at most once, `sup_ℓ B_ℓ≤2`; Theorem B bounded-remainder influence estimate; Cor. W pure SU(2) Wilson `β<1/9` gives unique infinite-volume Gibbs, clustering at every rate `m<ln(1/(9β))`, physical Hilbert gap `Δ_W(β)≥ln(1/(9β))`. Fixed-spacing strong coupling only; no continuum/weak coupling; remainder can cancel Wilson; 97 checks claimed, not replayed here. Not a pinning/NC1/NC3 input.
- **Cohen exact TV Dobrushin** (Other Mindset ledger metadata, v3 24 Nov 2026, DOI `10.5281/zenodo.24506169`, CC BY 4.0 per ledger; `CLAIMED`, computer-assisted): "exact threshold of the total-variation Dobrushin criterion for SU(2) lattice YM in d≥3"; below `β_0=0.13103…` in 4D gives unique Gibbs and exponential decay; also SU(3). Primary PDF not in report raw snapshot; report report also quotes a prior-scout Zenodo id `24400025` - DOI/id discrepancy flagged `OPEN`/unverified here. Same high-temperature DLR family; not pinning.
- **Convention audit needed (`OPEN`):** rStation #10 pure Wilson row sum `9β` (18 link partners × β/2) gives `β<1/9`; Cohen says exact TV threshold `0.13103…`; internal v7 Cor. 121 (`QUOTE` via ALL_G_ROUND3) claims `ξ=9β_W/2<1` giving `β_W<2/9=0.2222` in the same action normalization `exp(β_W Σ cosθ_p)`. These cannot all be the same "Dobrushin threshold" without a convention/coefficient factor; resolve only by replaying the coefficient definitions. None solves weak-coupling/crossover pinning; treat all as strong-coupling calibration only. Shoal strong-coupling table (`B<1/96` Lean vs `1/12` published; `1/9` and `0.1309` written arguments unread) reinforces the fixed-spacing context.
- Cohen "One phase or many?" (27 Nov 2026, `othermindset.com/papers/one-phase-or-many-v1.pdf`): an external public claim-hierarchy Lean equivalences one phase ↔ clustering ↔ unique heat-invariant vector ↔ character space ≤1 point; not uniqueness/gap; no input here.

---

## 4. Reproducibility (private slot; exact logs available to integrator)

- `the working archive` → `exact_checks.log`: Fraction check of `Σ_e x^{S/2}=(x+x^{-1})^{m-w}2^w` for all `h,e`, `m=2..6`, `x∈{2/3,3/2,5}` (0 mismatches); exact Fourier variance `m/((m−1)sin²(π/m))` to `≤5.4e−15` for `m=4..10`; `K_eff`/sector-weight samples; TV Dobrushin sample table; ends `ALL EXACT CHECKS PASSED`.
- `the working archive` → `walls_quick.log`: independent `SectorW` (`w=2` reproduces report `M=8,10`; `w=4` table above).
- Public submission: routed only via `the release process/submit_public.py --wave report --slot report`; `the public repository` never edited by this slot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
