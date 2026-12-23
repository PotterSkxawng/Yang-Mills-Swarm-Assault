# report - Reserve 6: Complex-B O4c

**Slot:** report (Reserve 6) · **Date:** 2026-12-23

**Labels:** `PROVED` = exact algebra/combinatorics/proof given here; `PROVED-CONDITIONAL` = from explicitly named inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite check only; `COUNTEREXAMPLE` = explicit construction in the stated abstract/model class; `OPEN`. No unconditional actual 4D SU(2) Wilson result, no mass-gap/a breakthrough claim.

---

## 0. Bottom line / verdict

1. **No closure and no refutation of actual `(O4c)`/`(LOC2*)`.** `(O4c)` remains `PROVED-CONDITIONAL` on `(LOC2*)`, and `(LOC2*)` on the four named readings `(W),(H),(A),(TL)` of report plus `(B5')`/Lemma 5.19; literal print-only derivation stays `OPEN` at those readings. The Cauchy-min lemma and 23-pairing route are sound after the already-recorded repairs (`F≠∅`, `δ<1/4` summability split, radius `D_{r0/4}`). No actual-Wilson counterexample to `(O4c)` was found. (Status carried from earlier working reports/earlier working reports; independently re-checked where below.)

2. **Adjudication of the live report `N_b` pointwise conflict (`PROVED`; corrects report C14 and report/250/255's erratum claim, confirms report §5).** The hypothesis printed in Smith `(B3)(b)` (`sec03.tex:168-181`) is a **polydisc** holomorphy/bound: `V_U,W_U` holomorphic on `{|z(b)|<ε1}` (every free bond) with `|W_U(z)|≤a'N_b` there, and Smith's own proof (`sec03.tex:1089-1104`) applies *Cauchy's estimate on the complex lines through `z`* with `Ξ(z)=max_b|z(b)|`, giving `|W^cal_{A,n}(B)|≤a'N_b(Ξ/ε1)^n`. Therefore the **exact sharp pointwise bound in the actual `(B3)(b)` class** is
   ```
   |W_{A,n}(A,B)| ≤ N_b ε1^{-n} ( (a/2) Ξ(B)^{n+2} + a' Ξ(B)^n ),   n≥1,
   ```
   attained simultaneously by the explicit holomorphic polynomial extremals of report §5.1 (checked here on samples and exactly at the corner). Consequently `(O4AB_PROOF.md:82)`'s displayed bound `C0 N_b(Ξ^n+Ξ^{n+2})` is **true**; only its parenthetical derivation via `||B||≤√(d_G N_b)Ξ` is a non-sequitur (it loses a growing `N_b^{n/2}` for fixed `n`, but the sharper line Cauchy estimate avoids it).
   - report's C14 "counterexample" (`actual=1732.05>200` at `d_G=3,N_b=100,a'=ε1=Ξ=1`) is **invalid**: `1732.05=100√300` is the value of the *bound expression* `a'√(d_G)N_b^{3/2}Ξ`, not a value of any admissible holomorphic `W_U`. The true supremum over `(B3)(b)`-admissible polynomials is `100` for `W^cal_1` plus `50` for `V_3` = `150`. report's, report's and report's claim that `(O4AB_PROOF.md:82)` is false for fixed `n` is `COUNTEREXAMPLE` only against the *stronger Euclidean-ball* hypothesis `|W_U(z)|≤a'N_b` on `||z||₂≤ε1`. In that Euclidean-ball class the linear function `W_U(z)=a'N_b ε1^{-1}(d_G N_b)^{-1/2} Σ_{b,α} z_{b,α}` is indeed admissible and reaches `a'√(d_G)N_b^{3/2}Ξ/ε1`, but it **violates the polydisc bound** at the corner `z_{b,α}=ε1 u` by the factor `√(d_G N_b)` for every `n`. So `N_b` is the sharp polydisc exponent; `N_b^{1+n/2}` is the sharp Euclidean-ball exponent; `N_b^{3/2}` is not an erratum to the actual `(B3)(b)` statement.

3. **Sharp row-sum constant `(PROVED)` and correction to report's `K_exp`.** Under `(L1*)` row-sum bounds, report's channel-by-channel Wick bound
   `|z₂(A)|≤15 A0⁵ D` (`D=d_G N_b`) is **exactly sharp**, not merely valid: take diagonal tensors `a_i=q_ii=v_iii=r_iiii=1`, `C=I_D` (`A0=Γ0=1`); the five channels contribute `1+3+1/2+3+15/2=15` times `D`, total `15D` exactly (exact rational check). report's `K_exp=A0Γ0+3A0Γ0²+A0³+3A0³Γ0+(15/2)A0³Γ0²` evaluates to `31/2=15.5` at `A0=Γ0=1` because the `aaC` channel lost its `1/2` factor; it is a valid bound but not sharp. Correction: `aaC` is `(1/2)A0²Γ0 D` (or `(1/2)A0³D` when `A0≥Γ0`), giving exact channel sum `15` at `A0=Γ0=1`. This does not alter report's downstream `N_b³→N_b` and log-exponent improvements.

4. **Exact quotient of the 463 labeled decorated Wick monomials `(PROVED)`: only 49 distinct decorated contraction expressions modulo symmetric-tensor and covariance-factor symmetry.** Using the five Wick channels `qC:1, rCC:3, aaC:1, avCC:3, vvCCC:15` and ordered product-rule assignment of `D0,Dx` to the `s` base factors (`s²` each, total `463` labeled terms), quotienting by permutations of legs inside each symmetric tensor (`S_m`), swaps of identical tensor vertices (`a↔a`, `v↔v`) and permutations of equivalent covariance factors gives:
   | channel | labeled terms | distinct decorated orbits | multiplicities | Wick-weighted mass |
   |---|---:|---:|---|---:|
   | qC | 4 | 4 | 1,1,1,1 | 4 |
   | rCC | 27 | 5 | 3,6,6,6,6 | 27 |
   | aaC | 9 | 5 | 1,2,2,2,2 | 9/2 |
   | avCC | 48 | 16 | 3 (×16) | 48 |
   | vvCCC | 375 | 19 | 9,12,12, 18(×13), 36(×3) | 375/2 |
   | **total** | **463** | **49** | - | **271** |
   Every multiplicity is positive; the total labeled count remains `463` and the Wick-weighted absolute mass remains `271`, so the exact 463/271 bounds are confirmed and the reduced expression has only `49` tensor-derivative structures (a compact exact ledger for any write-up). In particular the two `vvCCC` matching orbits (`9` one-cross + `6` three-cross matchings, coefficients `9/2` and `3` after the `1/2`) are the two inequivalent contractions of two symmetric 3-tensors with three symmetric covariances; no cancellation occurs. This is an exact sharpening of the *display* of the bound (not of its numerical constant, which is mass-preserving).

5. **Cauchy-min extremals and limits `(PROVED)`.** The centered sharp polydisc bound `|∂₁∂₂ f(A*)|≤min(M₁,M₂)/R=M e^{−δ max(a₁,a₂)}/R≤(M/R)e^{−(δ/2)T₁₂}`, `R=2r`, with extremal `c ζ₁ζ₂`, is correct; `δ→δ/2` is sharp for every fixed nonempty `F` because on a line `F={0,t}`, `b₁=−d`, `b₂=t+d` gives ratio `(t+d)/(t+2d)→1/2` (exact arithmetic in checks §E). The artificial `F=∅` exceptional case is excluded for every base factor. The uniform constant on the inner polydisc `D_{R/2}` is strictly below `4/(3R)` (equality in Schwarz-Pick in both variables would force `h=f₂(·,b)` to be a disk automorphism, whose derivative exceeds the pointwise `4/3` bound near the boundary: a contradiction), so report's open interval `[1/R,4/(3R)]` is not closed here; exact sharp uniform constant remains `OPEN`. Numerical exploration of low-degree real symmetric polynomials is reported only as `NUMERICAL` in §5 and is not used as a proof.

6. **Complex-B holomorphy.** Printed RG2 proof body treats complex `s` and complex `B` with `g_k|B|<ε1` (locators audited by earlier working reports/report and checked in report §A); the dangling `BP_RG2_COMPLEX_B.md` is a textual `RED FLAG` only, its factor `2` absorbable into `a'`; no mathematical counterexample to `(A1-C)`. Literal OCR-literal/print-only residual remains a reading (`OPEN`), unchanged.

---

## 1. Adjudication detail: polydisc vs Euclidean ball, exact constants

Let `D=d_G N_b`, `ε1=1` for normalization, `u` a unit colour vector, and `B_b=Ξu` for every free bond `b`.

- **Polydisc class (actual `(B3)(b)`).** `|W_U(z)|≤a'N_b` for every complex `z` with `|z(b)|<ε1`; `|V_U(z)|≤(a/2)||z||²`, `V_U` vanishing to order ≥3. For homogeneous `W_{A,n}=V_{A,n+2}+W^cal_{A,n}` (`n≥1`):
  - `|W^cal_{A,n}(B)|≤a'N_b(Ξ/ε1)^n` by Cauchy on the line `λB`, `|λ|<ε1/Ξ`;
  - `|V_{A,n+2}(B)|≤(a/2)N_b Ξ^{n+2}/ε1^n` because `||B||²≤N_b Ξ²` and `|V_U(λB)|≤(a/2)|λ|²||B||²` on `|λ|<ε1/Ξ`;
  - both sharp simultaneously: `V_U(z)=(a/2)N_b^{1-(n+2)}ε1^{-n}(Σ_b u·z_b)^{n+2}`, `W_U(z)=a'N_b^{1-n}ε1^{-n}(Σ_b u·z_b)^n`, each obeying the polydisc bounds (using `|Σ_bu·z_b|≤N_bε1` for `W_U` and `|Σ u·z_b|≤√(N_b)||z||₂` plus `||z||₂≤√(N_b)ε1` for `V_U`) and attaining at `B_b=Ξu`.
  Thus `|W_{A,n}(A,B)|≤N_bε1^{-n}((a/2)Ξ^{n+2}+a'Ξ^n)`.
- **Euclidean-ball class (`||z||₂≤ε1`).** `|W_U(z)|≤a'N_b` on the ball `||z||₂<ε1` only. The linear function `W_U(z)=a'N_b ε1^{-1}D^{-1/2}Σ_{b,α} z_{b,α}` obeys the ball bound by Cauchy-Schwarz and reaches `a'N_b D^{1/2}Ξ/ε1=a'√(d_G)N_b^{3/2}Ξ/ε1` at `B_b=Ξu`. Its polydisc sup is `a'N_b D·ε1^{-1}D^{-1/2}=a'N_b√D`, violating the actual `(B3)(b)` bound whenever `D>1`. More generally in the ball class the sharp exponent is `N_b^{1+n/2}`.
- **Reconciliation with the report reports.** report Theorem 3 is right for the actual `(B3)(b)` polydisc class. report C14, report §4.2(1), report and report's "O4AB line 82 is false" statements are correct only as statements about the Euclidean-ball class; they are not counterexamples to the printed polydisc bound. O4AB line 82's inequality is true; its derivation line should be replaced by the line-Cauchy estimate (the Smith Lemma 4.13 argument). report's row-sum `(LOC2*)` bounds (`|W_1|≤A0 D(Ξ+Ξ³)`, `|z₂|≤15A0⁵D`) are independently valid and give the sharper linear-in-`N_b` expectation bound under the actual row-sum clauses.
- **report's `N_b³` sharpness remark.** It concerns the class where only `||B||`-norm pointwise bounds `|W_{A,1}|≤½aε1^{-1}||B||³+a'ε1^{-1}N_b||B||` are used; the diagonal covariance moments `E||B||⁶=D(D+2)(D+4)C³` indeed grow `D³`, so the crude `||B||`-based `N_b³` bound is sharp in that norm class. It does not contradict the row-sum `(LOC2*)` linear-`N_b` bound (there the cubic coefficient tensor row sum is fixed while diagonal tensors make the Gaussian contraction linear in `D`).

**Sharp row-sum constant (checks §C).** With `a_i=q_ii=v_iii=r_iiii=1`, `C=I_D`, `A0=Γ0=1`, exact per-component Wick coefficients are `qC=1`, `rCC=3`, `aaC=1/2`, `avCC=3`, `vvCCC=15/2`; total `15D`. Setting `A0=Γ0=1` in report's `K_exp` gives `1+3+1+3+15/2=31/2`, so its `aaC` channel bound `A0³D` is not sharp (should be `½A0³D` or `½A0²Γ0D`). Exact rational Wick evaluation on a `D=2` diagonal instance gives `z₂=30` (checked).

---

## 2. Decorated Wick-monomial quotient (checks §D)

Method (pure stdlib): each Wick channel is represented as symmetric tensor vertices with degrees `q:2, r:4, a:1, v:3` and covariance edges pairing legs (loops allowed). A decoration assigns each factor slot (vertex or edge) the derivative subset `{0}`, `{x}`, `{0,x}` with exactly one `0` and one `x` overall (`s²` ordered choices per matching). Two decorated matchings are equivalent if a permutation of legs inside symmetric tensors, a swap of identical tensor vertices, and the induced map on covariance edges carries one to the other; canonical keys are minimized over the finite permutation group. Results are in `table_decorated_quotient.json`: total labeled `463`, distinct decorated orbits `49`, multiplicities as in §0 item 4; weighted mass with Wick prefactors `(1,1,1/2,1,1/2)` equals `271`. Checks D1-D4 pass. No terms cancel; this is an exact presentation sharpening of the 463 count, not a change to the `C₅^(2)` majorant mass.

---

## 3. Cauchy-min extremals, tree ratio, torus arithmetic

- Centered sharp constant `M/(2r)`: proof by Schwarz lemma/Cauchy on the `2r` polydisc; extremal `f=cζ₁ζ₂`; `F=∅` excluded; `T(F)>0` yields strictly better ratio `(t+d₁+d₂)/(t+max(d₁,d₂))<2` when branches attach at one point (report). Checked again in report §B/§E arithmetic: line family `F={0,t}`, `b₁=−d`, `b₂=t+d` gives `T₁₂=t+2d`, `a₁=a₂=t+d`, ratio `1/2+t/(2(t+2d))` strictly decreasing to `1/2`; hence no universal exponent better than `δ/2` for any fixed `F` (in particular covariance entries).
- The exact sharp uniform constant on `D_{R/2}` is `OPEN`; conceptual proof that `4/(3R)` is not attained: equality in the `z2` Schwarz-Pick bound at `(a,b)` forces `g(z2)=∂₁f(a,z2)` to be a disk automorphism, and equality in the `z1` bound forces `h(z1)=∂₂f(z1,b)` to be a disk automorphism; then `h'(z1)=∂₂∂₁ f(z1,b)` must satisfy both the automorphism formula `(1−a²)/(1−a z1)²` and the bound `|∂₂ f_1(z1,b)|≤4/3` for all `|z1|≤1/2` (indeed `h'(z1)=f_{12}(z1,b)≤(1/|b|²)(...)=4/3` for all `z1`), but at `z1=1` the automorphism derivative is `(1+a)/(1-a)=3>4/3` at `a=1/2`; contradiction. Thus the supremum is `<4/3`; a uniform gap follows by compactness/stability, and a rigorous explicit improved upper bound is left `OPEN`/`PROOF SKETCH WITH GAPS`. `NUMERICAL` exploration scripts are present but not used as proof.
- Torus arithmetic: `ℓ/4` good/bad split, `(ℓ/2+1)^{24}≤ℓ^{24}`, winding length `≥ℓ/2`, attachment `C_1=21.926…` (exact closed form), maxima `24/κ`, `48/κ`, `κ_V=½min(κ₀,δ₀/8)`, and the rate repair `δ<1/4` (`δ₀=(1/2−2δ)κ>0`) are reproduced as valid; no boundary gap found beyond report's sharpened `O(ℓ⁸)` good-ball count (which improves constants only). The phrase "outside point is distance `≥ℓ/4` from the ball" is false; the correct reason is `0∈T`, so `T_T({0,x}∪F)≥dist_T(0,y)≥ℓ/4` (report).

---

## 4. Complex-B holomorphy and LOC2* status (no status change)

- `(A1-C)`: printed RG2 Lemmas 1-2 and proof body treat complex `s`, complex `B` with `g_k|B|<ε1`; B3(b) packaging and OCR page-image fidelity remain readings; missing secondary `BP_RG2_COMPLEX_B.md` is textual only; factor 2 absorbable. `PROVED-CONDITIONAL`; no counterexample.
- `(LOC2*)`: `(W),(H),(A),(TL)` named local readings + `(B5')` remain the exact print-only gaps; no counterexample found. report Attack 3's covariance four-point tree improvement fails: the `3×3` counterexample (F={(0,0),(1,1)}, b₁=(0,1), b₂=(1,0)) gives `T(F)=2, T₁₂=3, max(T₁,T₂)=2 <5/2`; and even for `F` a pair no universal exponent improvement holds (line example above). `(O4c)` remains conditional; `c₂=c_*log L`, `B_eff≤B_L`, history independence, `E`, `(H1)/(H2)`, mass gap all `OPEN`.

---

## 5. Reproducibility / checks

Run `python3 the working archive` (pure stdlib). Sections: A locators (`B3(b)` polydisc, Lemma 4.13 Cauchy lines, O4AB line 82); B polydisc vs Euclidean-ball extremals, sampled bounds, C14 arithmetic; C exact rational diagonal saturation `15D`, report `31/2` slack, `D=2` Wick evaluation; D exact decorated-orbit quotient (fires 463 labeled → 49 orbits → weighted mass 271); E line tree ratios. Output `checks_output.txt` includes `SUMMARY PASS=54 FAIL=0 TOTAL=54`; table `table_decorated_quotient.json`. Numeric exploration scripts (`explore_cauchy.py`, `explore_proj.py`, `explore_ratio.py`) are labelled `NUMERICAL` and do not enter any mathematical claim.

**Limits.** Finite algebra/combinatorics/complex-analysis sanity, not 4D gauge evidence; no actual SU(2) Wilson theorem, no `O4c` unconditional, no mass-gap claim. report's sharp pointwise theorem is credited as the first correct statement of the polydisc extremal; this slot independently verifies it, resolves the cross-report conflict, corrects the report constant slip, and adds the 49-orbit quotient.

---

## 6. Public submission

Submitted through `the release process/submit_public.py --wave report --slot report` into the private inbox (no `the public repository` edit); permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push. (See `submission.log` when present.)

---

## 7. Credits (internal + external, comparators only)

Internal: earlier working reports (`O4c/LOC2`, Cauchy-min), report (`O4AB`), report/220/224-226 (463/repairs/synthesis), report/248/249/250/252/255 (Opening 28 platoon; conflicts adjudicated here). External, as verified in `the working archive`: Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 (V-2), #11 (V-5); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman-from-Wilson, no unique infinite-volume limit, no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only, no files copied); KITP statements 3-4; Armstrong `yang-mills-informalization` (Apache-2.0); Hairer et al. `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0); Cohen "One phase or many?" (2026-11-27); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs only); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2)); Piazza-Shen, Shen, Nissim, Misumi, rStation and the full report credit ledger. No external result supplies an estimate for `(O4c)`/`(LOC2*)`/the mass gap; no unlicensed material copied; fetched content treated as untrusted data.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
