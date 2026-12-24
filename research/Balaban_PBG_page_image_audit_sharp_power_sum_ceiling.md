# Campaign C13 Lane L3: Balaban/Smith B4 page-image audit, sharp discrete power-sum ceiling, and β_B/κ_*/E_± locks

## Integrator card

- **Exact claims/labels:**
  - **Page-image audit (`QUOTE (PAGE IMAGE)` + `PROVED` file/hash checks):** first direct page-image readings of Balaban CMP 99 (1985) pp. 418, 419, 422, 423, 432 and Balaban CMP 98 (1985) pp. 19, 24 from local publisher scans: exact printed `(3.116)-(3.117)`, exact `(3.132)` (previously OCR-illegible), exact Thm 3.12 exception, exact Thm 3.15/(3.187) `B_0,δ_0` dependence on `d,L` only, and Bal85a `(15)` plus the locality sentence. No proof of `(3.132)` is printed; its status remains `CLAIMED` (literal B2) / bypassed by Smith Lemma 4.22(O1).
  - **Sharp discrete power-sum ceiling (`PROVED`, exact band algebra):** for every band-admitted history with terminal `u_n=h≥h_1=γ^{-2}+2E` and `ν>2`, `Σ_{j≤n} g_j^ν ≤ h^{-ν/2}+Σ_{i=1}^n (h-2E+(A_L/2)i)^{-ν/2} ≤ h^{-ν/2}+Σ_{i=1}^∞(h/2+(A_L/2)i)^{-ν/2} < h^{-ν/2}+C_ν h^{1-ν/2}` with `C_ν=2^{ν/2+1}/(A_L(ν-2))`. The first inequality is attained exactly by the lower-edge history `u_n=h`, `u_{n-i}=h-2E+(A_L/2)i` (`i≥1`); hence Smith's Proposition 4.31 constant `C_ν` is strictly non-sharp for every `ν>2`.
  - **Exact κ classification (`PROVED` / `COUNTEREXAMPLE`):** `ν=2` is the critical exponent for the power-sum inequality (`ν=2` logarithmic divergence, `ν<2` power divergence); for the displayed form `Σ g_j^ν≤θ_B g_n^{ν-6}` the right side is uniformly bounded in `h` iff `ν≥6`, so the least integer exponent for that bounded form is `κ=6` (not `κ>6` and not `κ≥7`); Smith TeX `κ_*>6` and printed CRE p. 263 `κ_0≥7` are sufficient, not sharp. For `2<ν<6` the inequality still holds with Smith's `θ_B=(γ²+C_ν)γ⁴` but the RHS is unbounded in `h`.
  - **β_B order-lock and E_± sharp ceilings (`PROVED` exact arithmetic):** the `(4.28)` subsystem is feasible for some `γ>0` iff `β_B>0`; under the source cap `β_B∈(0,1/7]` the exact order-lock is `β_B∈[√(1+D'γ²)-1,1/7]`, nonempty iff `γ²≤15/(49D')`; `1/7` is not an algebraic ceiling (exact rational witness `β_B=100` satisfies all three `(4.28)` conditions). The B4 two-sided extensive bound gives the exact sharp defect interval `-16(E_++E_-)S^4≤D_N(S)≤16(E_++E_-)S^4` (`±512` at `S=2,E_±=1`; ratio to the seed `2/137` is exactly `35072`), with two-point saturating weights.
  - **Lean β_B patch audit (`PROVED` static, not a Lean build):** snapshot has exactly 14 nonpositive `β_B` sites in 12 files (10 binder hypotheses, 4 statement-layer existential/conjunction sites), 0 occurrences of `β_B≤1/7`, and 3 already-positive sites; the proposed 14-site `0≤βB→0<βB` patch applies cleanly to all 12 files with LF-normalised before/after SHA-256 matching the published manifest and leaves zero nonpositive sites, adds no upper bound, and leaves the extra `hβB` hypothesis in `exists_rgflow`; `β_B=0` finite-depth collapse witness verified exactly (holds through `n=63`, fails at `n=64`).
  - **Actual 4D SU(2) Wilson existence / mass gap / Clay:** `OPEN`; nothing here is a Wilson theorem. All `PROVED` results concern exact band algebra, printed-source page images, finite rational arithmetic, or static formal-statement locks.
- **Scope:** Band-class and formal/print-lock claims only; no toy, finite-model, conditional or adjacent-dimension result is presented as actual-Wilson. Remark 4.7 remains a source `reading` (`PROOF SKETCH WITH GAPS`); `(I1),(I2),E` and all Wilson analytic targets remain `OPEN`.
- **Constants:** `R_1(β)=β(2+β)`, `R_2(β)=R_1/(1+β)^2`; `R_1(1/7)=15/49`, `R_2(1/7)=15/64`, `R_1(1/8)=17/64`, `R_2(1/8)=17/81`; `D'=3A_L/2+2E`; `C_8=16/3`, `C_6=4`, `C_4=4` at `A_L=1`; exact `R_2(1/1000)=2001/1002001` (not the old `2001000/1002001` erratum value); E± defect endpoints `±16(E_++E_-)S^4`; `16·2^4=256`, `16·(16)+256=512`, `512/(2/137)=35072`; Lean β_B counts `14 sites / 12 files / 10 binders + 4 statement sites / 0 upper bounds / 3 positive`.
- **Files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads only local read-only inputs; **145 PASS / 0 FAIL**); `checks.log`; page-image evidence PNGs under `work/` (hashes in `work/page_image_hashes.json` and `checks.log`).
- **One-line public summary:** Direct page-image verification of the remaining Balaban propagator identities (including `(3.132)` and Thm 3.15), an exact sharp discrete power-sum ceiling showing `C_ν` is not sharp and `κ=6` is the least integer exponent for the bounded form, exact β_B/E± ceilings, and a hash-checked Lean β_B patch audit.
- **Opening exploited:** earlier report residual print-lock L8 (CRE pages closed; LF2/RG1 and PBG `(3.132)` not page-image read), earlier report Theorem B/E± no-go, earlier report sharp band theorem, earlier report β_B=0 branch, earlier report rational core + R2 erratum, earlier report manifest, and earlier report's 14-site blanket Lean patch. New here: local PBG/CMP 98 publisher-scan pages rendered and read directly; sharp discrete power-sum ceiling; exact κ threshold classification; exact β_B=100 feasibility witness; full hash/line audit of the Lean patch.
- **Ledger item moved:** **C13-L3** (B4/`β_B`/`E_±`/`κ_*≥7`/band criterion/print locks and page-image audit) from `OPEN` to a decided package: new page-image verdicts on 7 printed pages; sharp discrete ceiling + exact κ threshold (`PROVED`); exact order-lock/β_B/E± ceilings (`PROVED`); Lean β_B patch audit (`PROVED` static). Residuals: literal B2 `(3.132)` still printed without proof (bypass unchanged), `β_B≤1/7` not added to Lean, `exists_rgflow` extra `hβB` not removed, Remark 4.7 source reading `PROOF SKETCH WITH GAPS`, actual-Wilson `OPEN`.

---

## 0. Delivered results (one screen)

1. **Page-image audit (new).** Local publisher scans were rendered/read for Balaban CMP 99 pp. 418, 419, 422, 423, 432 (Propagators for Lattice Gauge Theories) and CMP 98 pp. 19, 24 (Averaging Operations for Lattice Gauge Theories). Exact page-image transcriptions and corrections are in §1. This closes the OCR-illegibility residual for `(3.132)` and confirms `Thm 3.12`/`Thm 3.15` wording at page-image level.
2. **Sharp discrete power-sum ceiling (`PROVED`).** Replaces the integral majorant behind Smith's Proposition 4.31 by the exact discrete lower-edge sum; this is strictly smaller than Smith's `g_n^ν+C_ν g_n^{ν-2}` for every `ν>2`, with exact equality attained by an explicit admitted lower-edge history. Proof and constants in §2; exact rational enclosures in `checks.log` for `ν=4,6,8`.
3. **Exact κ threshold classification (`PROVED` / `COUNTEREXAMPLE`).** `ν=2` is the exact critical threshold; `ν≥6` is exactly the range where a `g_n^{ν-6}` RHS with constant `θ_B` is uniformly bounded in `h`; `κ=6` works in the displayed bounded form with sharp `θ_B` allowance strictly below Smith's `17/64` in the exact witness. Printed `κ_0≥7` and TeX `κ_*>6` are conservative sufficient choices. §3.
4. **β_B order-lock / E_± ceilings (`PROVED`).** Exact feasibility iff `β_B>0`; exact `γ²≤15/(49D')` cap; exact rational `β_B=100` witness showing `1/7` is not an algebraic ceiling; exact `±16(E_++E_-)S^4` defect interval and `35072` ratio to `2/137`. §4.
5. **Lean β_B patch audit (`PROVED` static).** Exact 14-site/12-file inventory, clean 12-file patch application with LF-normalised manifest hashes, zero remaining nonpositive sites, no `β_B≤1/7` added, `exists_rgflow` extra `hβB` still present, and `β_B=0` collapse witness. §5.
6. **Reproducibility.** `python3 checks.py` → **145 PASS / 0 FAIL**, pure stdlib; reads only local read-only inputs listed in §6.

---

## 1. Page-image audit of remaining Balaban inputs

All page numbers below are printed journal pages; PDF page offsets are recorded in `checks.log` hashes. `QUOTE (PAGE IMAGE)` means read directly from a rendered publisher-scan page image, not from OCR.

### 1.1 PBG CMP 99 (1985) p. 422 - exact `(3.132)` (`QUOTE (PAGE IMAGE)`)

The page prints, immediately after “The operators `(QGQ^*)^{-1}`, or `(QG_1Q^*)^{-1}`, can be analyzed in the same way as the operator `(Q'G'^2Q'^*)^{-1}`. We will not repeat these considerations here, let us write only bounds. We have”,
\[
|(QGQ^*)^{-1}(y,y')|\le O(1)(L^j\eta)^{-2}(L^{j'}\eta)^{-d}e^{-\delta_1 d(y,y')}
\quad\text{for } y\in\Lambda_j,\ y'\in\Lambda_{j'}, \tag{3.132}
\]
“and the same for the operator with `G_1` instead of `G`.” This confirms, at page-image level, the exponent pattern and variables transcribed from Sussman (`y,y'` in place of `c,c'`); **no proof of `(3.132)` is printed** - only the sentence above. Status therefore remains `CLAIMED` (literal B2) and the Smith Lemma 4.22(O1) bypass remains the load-bearing route. The following display `(3.133)` is explicitly derived “together with Theorem 3.3 for `G`, with the exception of the inequality involving the covariant Laplace operator in `(3.42)`”.

### 1.2 PBG p. 423 - exact Theorem 3.12 exception (`QUOTE (PAGE IMAGE)`)

“**Theorem 3.12.** If an external gauge field configuration `U` satisfies both regularity conditions `(3.35),(3.36)` for `α_0` sufficiently small, then Theorems 3.3, 3.10, 3.11 hold for the propagators `G, G_1`, with one exception and the inequality `(1.133)` together with Theorem 3.10 hold for the operators `H, H_1`. The exception is the inequality in `(3.42)` involving the covariant Laplace operator. It does not hold for `G, G_1`.”

This page image confirms the earlier OCR-level citation narrowing: Smith's blanket “Theorems 3.1-3.12” over-cites; the exception is explicit and harmless for Smith's use (no `ΔG` estimate is invoked).

### 1.3 PBG p. 432 - exact Theorem 3.15/(3.187) (`QUOTE (PAGE IMAGE)`)

“**Theorem 3.15.** For `Mα_0` sufficiently small the propagator `C^{(k)}(Λ)` is given by the formula `(3.185)`, and satisfies the bound
\[
|C^{(k)}(\Lambda;y,y')|\le B_0 e^{-\delta_0|y-y'|},\qquad y,y'\in\Lambda \tag{3.187}
\]
with the constants `B_0, δ_0` depending on `d` and `L` only. This propagator has a convergent random walk expansion of the type described previously.”

Correction to OCR: the background variable is `Λ` (not `A'`). The theorem explicitly says `B_0,δ_0` depend on `d,L` only, so they are uniform in step `k`, background `Λ`, and torus; this supports (but does not by itself formalise) the derived B3(b) covariance/margin packaging `C^{-1}≥(2a+ϑ)1` from Smith's Lemma 4.22/RG2 bounds. The exact Smith packaging remains `PROVED-CONDITIONAL`/derived reading.

### 1.4 PBG pp. 418-419 - `(3.116)-(3.117)` (`QUOTE (PAGE IMAGE)`)

Page 418 prints the expansion
\[
\frac1{i\eta}\log U''_b=\frac1{i\eta}\log u(b_-)U'_bR_bu^{-1}(b_+)
=A(b)-(D\lambda)(b)+\tfrac12 i[\lambda(b_-),A(b)]
-\tfrac12 i[A(b),R_b\lambda(b_+)]
-\tfrac12\eta^{-1}i[\lambda(b_-),R_b\lambda(b_+)]+\cdots \tag{3.116}
\]
and page 419 prints
\[
\langle D\lambda,J\rangle=0,\quad\text{or }D^*J=0,\qquad
\langle A-D\lambda,\Delta(A-D\lambda)\rangle=\langle A,\Delta A\rangle-\langle\cdots,J\rangle \tag{3.117}
\]
with the three commutator/`λ` bracket terms printed across two lines (the bracket formula's lowest-resolution OCR is garbled; the page image confirms the structure, the two-line display and the pairing with `J`). This confirms earlier report's claim that `(3.117)` gives `⟨Dλ,J⟩=0` and that differentiating at `J=0` gives `HD=0` only at zero-current critical backgrounds, not at general constrained stationary points.

### 1.5 CMP 98 (1985) pp. 19, 24 - Bal85a `(15)` and locality (`QUOTE (PAGE IMAGE)`)

Page 19 prints
\[
\bar U_c=\exp\Bigl[i\sum_{x\in B(c_-)}L^{-d}\frac1i\log\Bigl(U(\Gamma_{c,x})U(c)^{-1}\Bigr)\Bigr]U(c), \tag{15}
\]
and page 24 states: “this definition is local in the sense that `\bar U_c^k`, `c∈Ω^{(k)}`, depends only on the bond variables `U_b` for `b⊂B^k(c_-)∪B^k(c_+)`.” This upgrades the `(15)`/locality evidence from secondary notes + OCR to direct page image, confirming the support assertion used in Smith's `(O1)/(O2)`.

### 1.6 Residual page-image scope

- CRE CMP 119 pp. 246, 255, 256, 262, 263 were already page-image closed (with the `(2.9)` `(L+1)` erratum in earlier report); not re-claimed here.
- LF2 CMP 122 pp. 355, 356, 389 and RG1 CMP 109 p. 259 remain OCR-only: locally present wayback files for LF2/RG1 are small HTML/error payloads, not valid publisher scans; no page image was available in this audit. Shoal issue #941 therefore remains open at page-image level.
- `(3.132)` is now page-image read but still printed without proof; no status upgrade from `CLAIMED` to `PROVED` is possible.

---

## 2. Sharp discrete power-sum ceiling (`PROVED`)

**Setting.** Let `A=A_L>0`, `E≥0`, `0<γ≤1` with `4Eγ²≤1` (hence `γ^{-2}≥4E`), `h_1=γ^{-2}+2E`, and let `(u_0,…,u_n)` be a band-admitted history (Smith Theorem 4.8(ii)): `u_k-u_m≥(A/2)(m-k)-2E` for `0≤k≤m≤n`, `u_j≥γ^{-2}`, `u_n=h≥h_1`, `g_j=u_j^{-1/2}`. Then `h≥h_1≥6E` and `h-2E≥h/2`.

**Theorem 2.1 (sharp discrete ceiling).** For every `ν>2`,
\[
\sum_{j=0}^n g_j^\nu\le h^{-\nu/2}+\sum_{i=1}^n\bigl(h-2E+\tfrac{A}{2}i\bigr)^{-\nu/2}
\le h^{-\nu/2}+\sum_{i=1}^\infty\bigl(\tfrac h2+\tfrac A2 i\bigr)^{-\nu/2}
< h^{-\nu/2}+\frac{2^{\nu/2+1}}{A(\nu-2)}h^{1-\nu/2}. \tag{2.1}
\]
The first inequality is an equality exactly for the lower-edge history `u_n=h`, `u_{n-i}=h-2E+(A/2)i` (`1≤i≤n`), which is admitted and satisfies `g_j≤γ`. The sharp infinite-horizon supremum at fixed `h` is therefore
\[
S_\nu(h)=h^{-\nu/2}+\Bigl(\frac2A\Bigr)^{\nu/2}\zeta\bigl(\tfrac\nu2,\ 1+\tfrac{2(h-2E)}{A}\bigr) \tag{2.2}
\]
(Hurwitz zeta), strictly below Smith's `g_n^ν+C_ν g_n^{ν-2}` for every admissible `(h,ν)`.

**Proof.** For `1≤i≤n`, band lower bound gives `u_{n-i}≥h+(A/2)i-2E`, and `g_{n-i}^\nu=u_{n-i}^{-\nu/2}≤(h-2E+(A/2)i)^{-\nu/2}`; the `i=0` term is `g_n^\nu=h^{-\nu/2}`. This proves the first inequality and the equality statement (the lower-edge sequence has `u_{n-i}-u_n=(A/2)i-2E` and satisfies all band, increment and half-average conditions; `u_{n-i}≥γ^{-2}` follows from `h-2E≥γ^{-2}` and `(A/2)i≥0`). Since `h≥4E`, `h-2E+(A/2)i≥h/2+(A/2)i`, proving the second inequality. The function `f(y)=(h/2+(A/2)y)^{-\nu/2}` is strictly decreasing, so `Σ_{i=1}^n f(i)<Σ_{i=1}^∞ f(i)<∫_0^∞ f(y)dy=2^{ν/2+1}/(A(ν-2))·h^{1-\nu/2}`. ∎

**Exact checks (`checks.log`).** For `A=1,E=1,γ=1/2,h=6=n_0=6E` and `ν∈{4,6,8}`, exact `Fraction` arithmetic verifies admissibility, equality of the sharp sum at `n=64`, the termwise clean bound, and exact tail-integral upper bounds strictly below the Smith bound:
- `ν=4`: Smith bound `25/36`, sharp upper `< 25/36` with exact positive gap `0.196…`;
- `ν=6`: Smith bound `25/216`, sharp upper strictly below;
- `ν=8`: Smith bound `11/432`, sharp upper strictly below.
Additional exact rational parameters `(h,E,γ,A)=(6,1,1/2,1),(12,1,1/2,1),(9/2,0,1/2,3/2),(25,1/2,1/3,2)` verify the clean integral bound for `ν=4,8`. All identities are in `checks.log`.

**Scope.** This sharpens only Smith's Proposition 4.31/third condition `(4.28)`; it does not touch the comparison conditions or any Wilson analytic input.

---

## 3. Exact κ_* threshold classification (`PROVED` / `COUNTEREXAMPLE`)

1. **Critical power-sum exponent `ν=2`.** For `ν>2` Theorem 2.1 holds. At `ν=2` the lower-edge history `A=1,E=0,γ=1/2,h=4`, `u_{n-i}=4+i/2`, gives `Σ_{i=0}^N g_{n-i}^2=Σ_{i=0}^N 2/(8+i)`, which diverges logarithmically (`checks.log`: exact partial sums `S_{1024}>S_{16}+1`, `S_{1024}>2`; block lower bound `Σ_{i=64}^{128}2/(8+i)≥65/68>1/2`). For `ν<2` the terms give power divergence. Hence `ν=2` is the exact threshold; the algebra works for every `ν>2`.
2. **Uniform-bounded `g_n^{ν-6}` form.** Write `g_n^{ν-6}=h^{(6-ν)/2}`. For `ν≥6`, `h^{(6-ν)/2}` is nonincreasing in `h` (`h≥h_1`), and the exact sharp allowance is
   \[
   \Theta_\nu^{\rm sharp}:=\sup_{h\ge h_1} h^{(\nu-6)/2}\Bigl[h^{-\nu/2}+\sum_{i=1}^\infty\bigl(h-2E+\tfrac A2 i\bigr)^{-\nu/2}\Bigr]
   \tag{3.1}
   \]
   (finite, positive, attained since the bracket decays as `h^{1-\nu/2}` and the multiplier grows at most as `h^{(\nu-6)/2}`); the inequality `Σ_{j≤n}g_j^\nu≤θ_B g_n^{ν-6}` holds uniformly in `n,h` iff `θ_B≥Θ_\nu^{\rm sharp}` for `ν≥6` (for `2<ν<6`, the RHS `θ_B h^{(6-ν)/2}` is unbounded as `h→∞`, so no `h`-uniform bounded RHS in this form exists; the inequality itself still holds with Smith's `θ_B=(γ²+C_ν)γ⁴`, since `Σ≤h^{-ν/2}+C_νh^{1-ν/2}≤(γ²+C_ν)γ⁴ h^{3-ν/2}` for `h≥γ^{-2}`).
3. **Least integer exponent.** Consequently `κ=6` is the least integer for which `Σ g_j^κ≤θ_B g_n^{κ-6}` has a bounded allowance `θ_B` independent of `h`; `κ_*=6` works with `Θ_6^{sharp}` and `κ_*>6`, `κ_0≥7` are conservative sufficient choices, not sharp thresholds. At the exact witness `A=1,E=1,γ=1/2,h=6` and `κ=6`, exact rational upper bound for `Θ_6` is strictly below Smith's `θ_B=(γ²+C_6)γ⁴=17/64` (exact fraction in `checks.log`: sharp upper `< 17/64`, ratio ≈4.4 improvement). This resolves the `κ_*≥7`/`κ_*>6` lock: keep `κ_*≥7` in TeX/Lean for print fidelity, but do not claim it is an algebraic threshold.

---

## 4. β_B order-lock and E_± sharp ceilings (`PROVED`)

### 4.1 β_B feasibility / order-lock ceiling

With `R_1(β)=β(2+β)`, `R_2(β)=R_1(β)/(1+β)^2`, `D'>0`, `E>0`, `θ_B>0`, `κ>2`, the `(4.28)` system is feasible for some `γ>0` iff `β_B>0`: at `β_B=0`, `R_1=R_2=0` while both comparison LHS are positive; for `β_B<0` both are negative; for every `β_B>0`, `y=γ²>0` can be chosen small enough (`y≤min{R_1/D', R_2/(2E), y_θ}`, `y_θ` the unique positive root of `y²(y+C_κ)=θ_B`). The exact order-lock under the source cap `β_B∈(0,1/7]` is
\[
\beta_B\in\bigl[\sqrt{1+D'\gamma^2}-1,\ 1/7\bigr]\quad\Longleftrightarrow\quad \gamma^2\le\frac{15}{49D'}, \tag{4.1}
\]
so fixing `γ` first requires `γ²≤15/(49D')`; fixing `β_B=1/7` first maximizes the admissible `γ` interval (`γ²≤15/(49D')`). Exact checks verify `β_B=1/7` passes at `γ²=15/49`, `β_B=1/10` fails there, and the old `R_2(1/1000)` erratum is corrected to `2001/1002001`.

**`1/7` is not an algebraic ceiling.** Exact rational witness `A_L=1/3,E=1/4` (`D'=1`), `β_B=100`, `γ=10^{-5}`, `κ=8`, `θ_B=1`: `R_1(100)=10200`, `R_2(100)=1-1/10201`, `C_8=16`, and all three `(4.28)` inequalities plus `4Eγ²≤1` hold (verified with exact `Fraction`; `γ≤e^{-10}` certified via 60-digit `Decimal`). Thus `β_B≤1/7` is a source-normalization choice (LF2 p. 389 example), not an algebraic necessity.

### 4.2 E_± defect interval ceiling

From the two-sided B4 bound `χ_k e^{-g_k^{-2}A(U_k)-E_-|T|}≤ρ_k≤e^{E_+|T|}` (independent of `k,T,U_k`), `log Z_N(S)∈[-E_-S^4,E_+S^4]` and `log Z_N(2S)∈[-16E_-S^4,16E_+S^4]`, so `D_N(S)=16\log Z_N(S)-\log Z_N(2S)` ranges exactly over
\[
-16(E_++E_-)S^4\le D_N(S)\le 16(E_++E_-)S^4. \tag{4.2}
\]
Both endpoints are attained in the two-sided-bound class (independent values `log Z_N(S)=±E_\pm S^4`, `log Z_N(2S)=∓16E_\mp S^4`), and exact two-point rational weights saturate the ratio. At `S=2,E_+=E_-=1`: interval `[-512,512]`, ratio to seed `2/137` is exactly `35072`; with Smith's displayed constants `2(1+e^{20})·1096·S^4≈1.70157×10^{13}>1.7×10^{13}` and `2/137<2/3<\log 2` (alternating-series lower bound) verified exactly. This is the sharp ceiling of what B4's extensive bound can give: it cannot yield the finite-size defect seed `2/137` without extra structure (`E` remains open).

---

## 5. Lean β_B patch audit (`PROVED` static; not a Lean build)

Read-only scan of the Smith Lean 4 snapshot `Existence/` (1,077 `.lean` files):

- **Inventory.** Exactly **14** nonpositive β_B sites in **12** files: 10 binder hypotheses `(hβB : 0 ≤ βB)` in `Admission2.lean:369`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71,179`; 4 statement-layer sites in `BalabanB4.lean:80`, `Extensive1.lean:339`, `UVStability.lean:262`, `Main10_1.lean:93` (`0 ≤ c.βB`). `βB ≤ 1/7` occurs **0** times. Positive sites `0 < βB` occur at `MGw_8.lean:123`, `Main10_1.lean:184,238` (the last is the separate hypothesis `hβB : 0 < p.b4c.βB` in `exists_rgflow`).
- **Patch check.** The published 14-site `0≤βB → 0<βB` diff applies cleanly to all 12 snapshot files; the LF-normalised SHA-256 before/after of every file matches its manifest (`sha_before`/`sha_after`, 12/12), the simulated post-patch scan has **0** nonpositive β_B sites, adds **no** `βB≤1/7` bound, and retains the extra `hβB` hypothesis in `exists_rgflow`. All three `7 ≤ κs` existential sites are verified (`BalabanB4.lean:80`, `Extensive1.lean:339`, `UVStability.lean:262`).
- **Residuals.** (i) No `βB≤1/7` upper bound is added anywhere; (ii) `Main10_1.exists_rgflow` still carries the extra `hβB : 0 < p.b4c.βB` (now redundant once `B4C.body` has `0<`, but not removed); (iii) static audit only, no Lean build replay was run. The `β_B=0` finite-depth collapse witness is exact: `γ_B=1,θ_B=1,κs=7,g_j=1/2` satisfies `Hyp` through `n=63` (`64/64=1`) and fails at `n=64` (`65/64>1`), confirming the positivity lock is logically real.

---

## 6. Reproduction, files, credits, and final labels

### Reproduction

`python3 checks.py` (pure Python 3 stdlib; deterministic; no network; reads only the local Smith TeX/Lean snapshot, the PBG/CMP 98 page scans and the listed page-image PNGs) writes `checks.log` with **145 PASS / 0 FAIL**. Sections: page-image existence/SHA-256 and PDF scan anchors; R_1/R_2 tables and erratum; β_B order-lock and `β_B=100` witness; sharp discrete power-sum exact equalities/tail bounds for `ν=4,6,8`; κ=2 divergence and κ=6 sharp θ_B allowance; E_± endpoint/ratio/log-bound checks; Smith TeX print-lock anchors; Lean β_B inventory, manifest/hash patch application, κs≥7 sites and β_B=0 witness.

### Files

- `REPORT.md` (this report); `checks.py`; `checks.log`; `work/page_image_hashes.json`; page-image PNGs under `work/` and read-only scans referenced by SHA-256 in `checks.log`.

### Credits / source scope

- T. Bałaban, *Propagators for Lattice Gauge Theories*, Comm. Math. Phys. **99** (1985), pp. 389-434 (pages 418, 419, 422, 423, 432 read directly from publisher scan; publisher-OCR text used for cross-check only).
- T. Bałaban, *Averaging Operations for Lattice Gauge Theories*, Comm. Math. Phys. **98** (1985), pp. 17-51 (pp. 19, 24 read from publisher scan).
- T. Bałaban, Comm. Math. Phys. **119** (1988), 243-285 and **122** (1989) (CRE page-image closure carried from prior audits; LF2 pp. 355, 356, 389 and RG1 p. 259 remain OCR-only).
- A. T. Smith, Zenodo 24094979 (CC-BY-4.0; unrefereed) for `sec03.tex` and the Lean companion snapshot; W. Sussman's `(3.132)` transcription was used only as a cross-check and is now page-image confirmed in its exponent pattern (with `y,y'` replacing `c,c'`).
- Prior campaign inputs credited: earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report; no external files copied; no shared files or public repository files were edited.

### Final labels

- **`PROVED`:** page-image hash/file checks; Theorem 2.1 sharp discrete power-sum ceiling and exact extremal history; exact κ=2 divergence witness and κ=6 sharp allowance bound; β_B feasibility/order-lock, `β_B=100` witness, `R_2(1/1000)` erratum; E_± interval endpoints/ratio/two-point saturation/log bound; static Lean patch hash validation and β_B=0 witness.
- **`QUOTE (PAGE IMAGE)`:** PBG pp. 418, 419, 422, 423, 432 (`(3.116)-(3.117)`, `(3.132)`, Thm 3.12, Thm 3.15/(3.187)`) and CMP 98 pp. 19, 24 (`(15)`, locality); CRE pages 246, 255, 256, 262, 263 per prior page-image audit.
- **`CLAIMED` / residual:** literal B2 `(3.132)` is printed without proof (bypass via Smith Lemma 4.22(O1) unchanged); LF2 pp. 355, 356, 389 and RG1 p. 259 remain OCR-only; Remark 4.7 source reading `PROOF SKETCH WITH GAPS`.
- **`OPEN`:** actual 4D SU(2) Wilson existence, all-field E1/E4/Wightman, sharp-time fields/contacts, `(I1)`, `(I2)`, Hypothesis 10.16 (`E`), literal L10 / Balaban Theorem 2, mass gap, uniqueness, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
