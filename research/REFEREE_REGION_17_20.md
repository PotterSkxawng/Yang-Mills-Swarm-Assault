# Referee Region 17-20 - report region verdict, errata, and replication

**Slot:** report · **Wave:** report · **Date:** 2026-12-23
**Scope:** report openings 17-20 (slots report..183): Hidden-holonomy pinning; Higher-chaos exact truncation; R8 fixed-margin cross/leakage and interpolation delta; R9 optimized Gram margin and tower summability.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM` for corrections.

## Verdict

- **Actual 4D SU(2) Wilson remains `OPEN` in all four openings.** No proof or refutation of Wilson hidden-holonomy pinning, all-order higher-chaos bounds, the fixed-margin target `δ_j² ≤ m K₂/n_{j-1}`, or the Wilson all-`f` Gram inputs `(M1)-(M4)` is present; all positive results are exact finite-dimensional/operator algebra, rational certificates, solvable toy-ladder formulas, or conditional consumer algebra. All counterexamples are in toy/Gaussian/scalar/abstract-block classes, not 4D Wilson measures. No breakthrough claim is made.
- Strongest new exact results are collected below; the full region audit (per-slot triage, 21-item errata/supersession ledger, replication status) is in the private slot report `the working archive`, with independent pure-stdlib checks **60 PASS / 0 FAIL** (`the working archive`, `logs/checks.log`).

## Sharp master inequality and closure (Opening 19, propagated to Opening 20)

**PROVED (independently report, report, report; referee re-proved):** for any positive Hilbert block `T=[[A,C],[C*,D]]>0`, `S=A−CD⁻¹C*>0`, `T_A` vertical projection, `T_B⪰0` on coarse block, with `α=‖T^{-1/2}T_AT^{-1/2}‖`, `β=‖T^{-1/2}T_BT^{-1/2}‖`, `κ=‖A^{-1/2}CD⁻¹C*A^{-1/2}‖<1`, `δ²=‖T_AT^{-1}T_B^{1/2}‖²`,
\[
\delta^2\le \beta\|Q_{\rm op}\|^2\le\alpha\beta\kappa,\qquad Q_{\rm op}=S^{-1/2}CD^{-1}.
\]
This removes the `1/(1−κ)` loss from report Lemma 2 and upgrades report's scalar `C_B^*` closure to arbitrary blocks. Corollaries: `α(1−κ)≤α_D≤α`; `δ²≤β(α−1/‖D‖)` (sharpening report); for `T≤aI`, `δ²≤β(α−1/a)`; scalar blocks saturate all bounds.

Under `α≤u−m`, `β₀≤1+K₀/n`, `κ≤K₁/n` and only `n>K₁`, the sharp conditional closure is
\[
C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{rK_1}{n-K_1}\Bigr),\quad r=\frac{u}{m}>1,
\]
with first-order constant `K∞=K₀+rK₁` (vs Lean `K₀+(2+4r)K₁`). Optimizing the leading objective gives threshold `K₁*=n₀(1−a)²/[4(1+a)]` (4× report's `n₀(1−a)²/[16(1+a)]`), `m*=(c'+√(c'^2+4c'u₀))/2`, `c'=2K₁u₀/n₀`, `varpi_max=(1/u*)exp(−2K₀/n₀−m*/u₀)`. At `(K₀,K₁,n₀,a)=(0,1,2,0)`: leading `m=φ,u=φ²,K∞=φ,varpi=0.0757393`; exact-product sharp optimum `m≈1.40006,u≈2.40006,varpi≈0.0632457` (referee reproduced; matches report). A rigorous finite-`n` tail bound is `logΓ≤2K∞/n₀+8rK₁²/(3n₀²)` (report), yielding certified `varpi≥0.02575` at `m=φ`.

**Exact-product P∞ optimisation for the old/robust closure (report/177/179/182):** `P∞(x)=∏_{j≥0}(1+x/2^j)<e^{2x}`, `logP∞(x)=Θ((log x)²)`; at benchmark old closure gives `varpi≈4.6610e-3` (25.1× report's `1.8574e-4`) and threshold `K₁*_ex≈0.196591`; robust closure exact-product gives `0.048255` (259.8×). Hierarchy at benchmark: old exp `1.8574e-4` → exact old-Lean `4.661e-3` → robust exp `1.014e-2` → robust exact `4.8255e-2` → sharp exact `6.3246e-2`.

**Tower summability:** dyadic every `p>0` summable (`Γ≤exp(Kn₀^{-p}/(1−2^{-p}))`); polynomial `n_j=n₀(j+1)^q` worst-case threshold `pq>1` (critical `log k`; log-corrected converges iff `r>1`); general criterion `Σ ε_j<∞` for `ε_j=C_{B,j}−1→0`. Cor. 102 propagation: `BP(n_k,ϖ)`, standard gap `m_*=16ϖ/(625e²ℓ)`, repaired `m_*^imp=ϖ/(16e²ℓ)=(625/256)m_*`, conditional on `(H1)+(M1)-(M4)+` Def.44 limit/nontriviality/regularity (`OPEN`).

## Opening 19: cross/leakage, fixed margin, certificates

- **Fixed-margin conditional closure (`PROVED-CONDITIONAL`):** for fixed `C_A⁰>1`, fixed `m=C_A⁰−α>0`, `α≤C_A⁰−m`, `β≤1+K₁/n`, `κ≤K₀/n` one gets `δ²≤(C_A⁰−m)(1+K₁/n)K₀/n` and `C_B≤(1+K₁/n)(1+(r−1)K₀/n)`, `∏ C_B≤exp((2/n₀)[K₁+(r−1)K₀])`; no separate `α_D` or `1/(1−κ)` loss. All Wilson inputs remain `OPEN`.
- **Exact 4×4 strict-gap certificate (`PROVED`):** `C_B^min(2)∈[1.835546043943,1.835546043944]<2`, true Gram `β+δ²/(2−α)≈2.064206250730>2`; valid rational lower `973010003330674/472311916536031≈2.060100474>2` via `α_lo=691160/421219`; independent bound `15379166139719594/7461628172439331≈2.061100578>2` (report); clean all-rational 4×4 channel example `C_B^min(2)=8/5<2<573/280` (report). The old report value `2.067735755` is an invalid-direction **upper** comparison.
- **Scalar extremals (`PROVED`):** `α=A/Δ, α_D=1/D, β=BD/Δ, β₀=B/A, κ=q=C²/(AD), δ²=αβκ=β(α−1/D)`; feasibility under `T≤τI` is `q<1−1/(ατ)`; `sup δ²=A₀B₀(1−1/(A₀τ))` in the closure. Endpoint/scalar data alone cannot give `δ²=O(m/n)`.
- **Quantifier audit:** `m=C_A⁰−α>0` must be fixed and `K₂=K₂(m)` uniform; shrinking `m_j→0` is strictly stronger (at `C_A⁰=1`, summability needs `p>1` but canonical shape needs `p≥2`). report direction erratum: `α≥R_A` gives an upper bound on available margin; `K₂^trial` is a lower-bound requirement, "worst at n=2" only for the displayed trial expression.

## Opening 20: report errata and corrections

- **Boundary K display (ERRATUM):** printed `K₀+2K₁+4K₁(1+a)/(1−a)` (`K₀+6K₁` at a=0) is wrong; correct substitution `u=2,m=1−a` gives `K=K₀+2K₁+8K₁/(1−a)` (`K₀+10K₁` at a=0). report table/log used correct `K(m)`. Threshold row `K₁=0.125,n₀=2` is `½e^{−5/4}=0.1432524`, not stale `1.836e−1`.
- **Validity (ERRATUM):** old Prop. 3 proof needs `β≤2`, sufficient `n≥K₀+2K₁`; correct `n≥max(4,2K₁,K₀+2K₁)` (for K₁=0 the K₀ threshold is not actually needed). New sharp closure needs only `n>K₁`.
- **Quantifier (ERRATUM/wording):** "`sup_k Γ_k<∞ iff pq>1`" needs worst-case over admissible sequences (`C_B=1` is a counterexample); polynomial towers are not literal dyadic Cor. 102 towers.
- **Large-K₁ asymptotics:** old exponential objective decays single-exponentially `−log(8u₀K₁/n₀)−12K₁/n₀−2K₀/n₀−1+o(1)` (not "double-exponential"); exact product P∞ changes this to `exp(−Θ((log K₁)²))` (not single exponential).
- **Scope:** literal Cor. 102 gap `16ϖ/(625e²ℓ)` vs repaired `ϖ/(16e²ℓ)` (`625/256`), conditional also on `(H1)`, `(M4)`, and Def.44/diagonal-limit/regularity.

## Opening 17: hidden-holonomy pinning (toy class only)

- **Exact wall statistics (`PROVED`):** hidden marginal coupling `K_eff=J_h+½log cosh(2J_c)`, `x=e^{-2J_h}sech(2J_c)`; wall-count law, `p₂/p₀=C(m,2)x²`; `Z_h=4(2cosh2J_c)^{m−2}` (erratum to report's `2^{m−2}(...)`). The two-wall weight is non-monotone in x, peaking near `p₂≈0.532>1/2`, crossing 1/2 near `mx≈1.60` (report/152/154/155).
- **Exact hidden-only ladder (`PROVED`, report):** `D_k(J)=(k+1)−λ[(λ+1)^{k+1}−(λ−1)^{k+1}]/[(λ+1)^{k+1}+(λ−1)^{k+1}]`, `λ=e^{2J}`, `C_A^min=k²/(L D_k(J))` independent of L; `k=1`: `(e^{4J}+1)/(2L)`, `k=2`: `(e^{4J}+3)/(2L)`; two-wall leading `D_k∼k(k+1)(k+2)/3 e^{−4J}`. (General-L monotonicity/off-diagonal signs finite-checked L=6,8; referee k=1,2 and series checks match.)
- **Conditional-independence bound (`PROVED`, row toy):** `C_A^min≤n'/M` when hidden coordinates are conditionally independent given visible; exact at product law; not applicable to Wilson.
- **Two-wall Fourier sector:** strongest bound report `E'₄(f)≤3M/2+12m/(m−1)`, `C_A^{(2)}≥M/(6π²)+O(1)` (report's `M/(16π²)` and report's fixed-k `M/(12π²)` weaker); exact `J_c=0` quotient `M/(4π²)+O(1)`.
- **Quantifier/rate repairs:** fixed-`n'` linear growth does not prove fixed-aspect `n'/M=const` divergence (numerics bounded aspect factor ~0.5-0.76; OPEN, report); explicit finite-Jh rate `M²e^{−4J_h}→0` is insufficient for projected Fourier embedding (deficits grow at r=M⁻³); conservative sufficient `e^{−4J_h}M⁵→0`; J_c-uniform finite-Jh threshold OPEN (report).
- **Dobrushin:** exact discrete single-site TV coefficients (report/152): at J_c=0 hidden row sum `tanh(2J_h)<1` for every finite J_h; at J_c=0.5,1 thresholds 0.0789,0.00933; report's `|J_h|<artanh(1/2)=0.5493` is only a worst-field sufficient bound, not exact. Staggered/Néel hidden mode with positive path coupling gives `C_A~e^{4A}` (even m) / frustration for odd m (report; report). rStation #10 (β<1/9) and Cohen TV (β₀≈0.13103077, CC-BY-4.0) are fixed-spacing strong-coupling uniqueness results, not pinning/fibre/continuum inputs.

## Opening 18: higher-chaos exact truncation

- **First-chaos truncation is NOT an upper bound in general (`COUNTEREXAMPLE` exact rational):** massive Gaussian `L=4,n'=4,m²=1` m=1 exact values (`α=110/117, β=880/741, δ²=4125/1415462, eps_D=139/880, ell=513/176000, ||S||=23547/13585, eps_X=7849/27115`); m=2 exact rational PSD intervals all seven constants (report): `α₂∈[0.9618628683,0.96186287]>α₁`, `δ²₂∈[0.0197450113,0.019745015]` (~6.78×), `ell₂∈[0.0279457343,0.02794574]` (~9.59×); exact Wick witness `α₉=0.953310058>α₁` (first Wick-witness crossing; α₂>α₁ already certified). Product Gaussian exact rationals m=1..12 agreed by report and report: cumulative maxima at m=2 `(β,δ²,eps_D,ell)=(15/14,1/100,1/16,1/48)`, `alpha_m=1` all m (structural proof report), `||S||_m=1/2+2^{-(m-1)}`, `eps_X=||S||/7` (m≤12; all-m proofs OPEN). Massive numerical m=5 (M=8,L=4) replicated report to 8 digits; m=6 (M=6,L=3) new row `α=0.98754177, δ²=0.00888944, ell=0.01186245` (report). SU(2) single-plaquette character chaos: D≤1 strictly understates every raw moment k≥2 (`t_n>0`, fusion coefficients nonnegative); exact positivity failure at β=2 certified two ways: `E_Haar[(2−X)^5]=132`, `E_{D≤1}[(2−X)^5]=132−165t₁<−33/4<0` using exact `t₁(2)>17/20` (report); truncated 3×3 Hankel det `1−2t₁²<−1/8<0` for `t₁>3/4` (report). Both referee-checked.
- **Open:** all-m analytic tail/monotonicity (`alpha_m≤1` all m; massive `delta²,ell` decay), multi-plaquette SU(2) character chaos, actual Wilson.

## Public-record corrections for the integrator (no the public repository edits made)

1. **Public invalid-direction 4×4 certificate:** `research/LEAN_COUNTEREXAMPLE_CERTIFICATES.md` §2.4, `research/report.py` l.155, `report.txt` l.60, and the docstring of `strict_gap_gram_gt_two` in `lean/YM/report/Counterexamples.lean` still present `β_L+δ²_L/(2−α_U)=412794956616986/199636223159659≈2.067735755` as a strict-gap certificate. `α_U=693240/421219` is an upper bound on α; `β+δ²/(2−α)` is increasing in α, so this is an upper comparison, above the true `2.064206251`. Replace by the valid Rayleigh lower `α_lo=691160/421219` → `973010003330674/472311916536031≈2.060100474>2` and/or report's interval `[2.064206250730,2.064206250734]`; update stale `~2.0677` citations (report/132) to `~2.0642`.
2. **`OPEN_PROBLEMS.md` #8/#9 and `docs/GLOSSARY.md`:** #8 raw `R_coh≤C n'^2` is dead (product-Gaussian `(2/3)n'^3`, Wilson `V_2~n'^3`); replace with weighted coherence or `R_coh≤C n'^3` plus contraction `(X)`. #9 must state fixed `C_A⁰>1`, fixed `m=C_A⁰−α>0`, and `K₂` uniform in j,L,n,k (allowed to depend on m); `C_A⁰=1` is the stronger shrinking-margin case (`p≥2` canonical vs `p>1` summable). Update glossary similarly.
3. **report:** patch boundary-K display (`K₀+10K₁` at a=0), validity `n≥max(4,2K₁,K₀+2K₁)` for old Prop. 3, worst-case quantifier on `pq>1`, large-K₁ asymptotic wording; note report's placeholder complaint is stale in current file (`1.433e−01`).
4. **report:** patch `Z_h=4(2cosh2Jc)^{m−2}`; revise explicit Fourier embedding rate to `e^{−4J_h}M⁵→0` or label sketch; fix repeated error in report before export; correct report Dobrushin threshold claim.
5. **report display:** numerator `28386170258612` is the fractional part; use `973010003330674/472311916536031`.
6. **Cross-reference notes:** report's OPEN items superseded by report; earlier working reports general-block-sharp caveat superseded by report/167/175; report boundary-criterion display `H≤1/2` (final `C·L=1` correct); report/179/180/181 validity notes should include `K₀+2K₁≤n`.

## Credits (external, as verified in report)

Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman (cite only, no licence); rStation AI preprints #2/#4/#10/#11/#20 (unrefereed, cite only); A. R. Cohen Zenodo `24506169` v3 (CC-BY-4.0, computer-assisted); Yi Yu Zenodo `25530047` (cite only, no licence); Bharat G. Srivats `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); T. Grover arXiv:2611.07400; an external public claim Haldane gap (Sep 24, 2026); Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Clay/KITP baseline. No unlicensed material copied; no external theorem is used as a 4D Wilson input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
