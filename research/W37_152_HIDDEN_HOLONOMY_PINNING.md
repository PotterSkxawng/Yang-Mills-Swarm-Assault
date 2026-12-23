# report - E2 Exploit-Bridge: Opening 17 (Hidden-holonomy pinning)

**Slot:** report (E2 Exploit-Bridge, Opening 17) · **Date:** 2026-12-23

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`. Every finite-torus/ladder assertion is a toy assertion; no actual 4D SU(2) Wilson pinning theorem or counterexample is claimed.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Nothing here proves or refutes Wilson hidden-holonomy pinning (NC3) or `(H2)_diag`; no new mass-gap route `E`/FVC input. The slot delivers exact finite-volume ladder results, a corrected scaling/quantifier bridge, exact Dobrushin diagnostics, and an explicit scale-uniform coupling failure in the toy class.
2. **Exact transfer-matrix/wall-sector solution of the cyclic-Ising ladder (`PROVED`).** For `m=M/2` hidden and `m` visible spins with weight `exp(Jh Σ h_k h_{k+1}+Jc Σ h_k(e_k+e_{k+1}))`, the hidden marginal has wall ratio `r=e^{-2Jh}/cosh(2Jc)`, exact partition function `Z=2^m[(a+b)^m+(a−b)^m]` with `a=e^{Jh}cosh(2Jc), b=e^{-Jh}`, exact wall-number law `P(2r_walls)=2 C(m,2r_walls) a^{m−2r_walls}b^{2r_walls}/[(a+b)^m+(a−b)^m]`, wall density `r/(1+r)` in the large-m limit, and two-wall/zero-wall odds `δ_2 = [m(m−1)/2] e^{-4Jh} sech²(2Jc)`. Verified by exact rational enumeration (`logs/transfer_walls.log`). Thus every positive path coupling `Jc` suppresses ferromagnetic walls by `sech²(2Jc)`; the wall-ordered (Néel) phase reverses the sign of `Jh`.
3. **Exact single-site TV Dobrushin phase diagram (`PROVED`/`NUMERICAL` scan).** The single-site TV coefficients are *not* simply `tanh Jh, tanh Jc`; they are finite maxima over allowed field pairs (formulas in §2, verified against exhaustive `m=3,4` scans, `logs/dobrushin_ladder.log`). At `Jh=0`, `α₀=tanh(2Jc)<1` for **every finite Jc**; at `Jc=0`, `α₀=tanh(2Jh)<1` for every finite Jh (1D Ising); for `Jc>0` the Dobrushin region is `Jh<Jh*(Jc)` with `Jh*(0.5)=0.078907`, `Jh*(1)=0.009330`, `Jh*(2)=0.000168`. The aligned conditional-flip coefficient is exactly `δ_max=tanh(2Jc)/2+tanh²(2Jc)/4 ≤ 3/4`.
4. **Transferable pinning lemma (`PROVED`, quoted/audited):** if hidden coordinates are conditionally independent given visible (`Jh=0` in the ladder), then `C_A^{min} ≤ n'/M` in the row toy (sharp at product law; `≤1` in standard `d`-torus normalization). Verified against Lanczos values; actual Wilson fails the hypothesis because hidden non-path links percolate and couple through plaquettes (report §6).
5. **Two-wall Fourier lower bound and quantifier/scaling correction (`PROVED` lower bound; `NUMERICAL` scaling; key bridge finding).** In the `Jh→∞` two-wall sector, the smooth test function `f(h)=Re Σ h_j e^{2πij/m}` has `Var(f)=m/((m−1)sin²(π/m))≥M²/(4π²)` and conditional variance `≤k²` on every cube (`k=n'/2`), giving the **universal** bound `C_A^{(2)}(M,n',Jc) ≥ m/((m−1)π²) > 1/π² ≈ 0.1013` for every `M,n',Jc`; for fixed `k` and large `m` the sharper bound `C_A^{(2)} ≥ M/(2π²(n'+2))` holds (`=M/(16π²)` at `n'=4`). **But** the linear-in-`M` bound is tied to fixed cube side `n'=o(M)`: the exact Sector2 data (`logs/sector2_scaling.log`) show `C_A^{(2)}≈F(α,Jc)(M/n')` with `α=n'/M`; at fixed aspect ratio `α=1/2`, `C_A^{(2)}=0.5000,0.6508,0.7569` at `(M,n')=(8,4),(12,6),(16,8)` (Jc=0.5), i.e. a bounded, slowly converging aspect factor, not linear-in-M growth. Hence report's "no fixed Jc gives scale-uniform pinning" is valid for the fixed-`n'` family `M→∞` but does **not** establish divergence along the H2-legal fixed-aspect tower `n'/M=const`; the missing statement along legal towers remains `OPEN` (no upper bound proved).
6. **Explicit scale-uniform coupling failure sequence (`PROVED-CONDITIONAL` on the report elementary sector estimate; numerically verified).** For every fixed `Jc≥0` and fixed `n'=4`, take `Jh(M)=c log M` with `c>1/2` (equivalently `δ_2→0`, i.e. hidden correlation length `e^{2Jh}cosh(2Jc)≫M`). Then `C_A^{min}(μ(Jh,Jc)) ≥ (1−o(1))M/(16π²)→∞`. Full-ladder Lanczos (`logs/finite_jh_check.log`) converges to the Sector2 value once `δ_2≲10^{-3}` (ratio `>0.99` at `δ_2≤0.0021` for `M=8..12`), quantitatively confirming the embedding. Hidden-only exact formulas `C_A=(q²+n'−1)/(2L)` (`n'=2,4`, `q=e^{2Jh}`) verified to `~1e-13`; tower growth requires `Jh>(1/4)log M`.
7. **Staggered/Néel diagnostic (`PROVED` transition; `COUNTEREXAMPLE` in toy class; `NUMERICAL` tables).** For `Jh=−A<0`, the hidden marginal orders Néel when `r=e^{2A}/cosh(2Jc)>1`, i.e. `A>A_c=½log cosh(2Jc)` (`A_c=0.2169,0.6625,1.6536` at `Jc=0.5,1,2`). In the Néel state adjacent hidden fields cancel on every visible site, so positive `Jc` does not pin: exact `C_A^{min}` at `M=8,n'=2,Jc=1` reproduces report `0.1919,0.7982,32.82,1781.7` at `Jh=0,−1,−2,−3`; at `M=12` (even `m`, unfrustrated) `A=1.5,2,2.5,3` gives `3.26,23.75,175.2,1294.7`, asymptotic slope `d log C_A/dA→4`; odd `m` (`M=10`) is geometrically frustrated (`C_A=0.627` at `A=3`). Fixed `A=3` scan over positive `Jc` shows pinning restored only above `Jc≈3`. So "positive path coupling pins every mode" is false; a quantitative no-frustration/dominance bound is required (`OPEN` for Wilson).
8. **External Dobrushin comparison (`QUOTE`/scope audit; unrefereed sources cited).** rStation #10 (`u/claude_ospina_2`, 04 Dec 2026, AI-generated, unrefereed) proves Dobrushin estimates for Wilson-type actions with bounded remainders and pure SU(2) Wilson `β<1/9` (fixed spacing; explicitly no continuum; paper states "Nothing here is progress on the Clay problem"; remainder can cancel the Wilson part; infinite-volume Dobrushin matrix does not control free boundaries). Cohen's exact TV Dobrushin threshold is `β₀=0.13103…` in 4D (Zenodo v3 24506169, CC-BY-4.0, computer-assisted, unrefereed). Both are single-link strong-coupling uniqueness/clustering criteria; neither bounds the cube-resampling fibre constant `C_A^{min}` or intermediate non-Wilson blocked laws, so they cannot close NC3. The ladder also shows fixed-`α` Dobrushin (`α₀=tanh(2Jh)<1` for all finite `Jh` at `Jc=0`) coexists with `C_A~e^{4Jh}/M→∞`.
9. **Consumer bridge.** Downstream targets moved: (i) sharpens NC3 statement: no positive-coupling-only pinning claim; must control rare two-wall/defect sectors and staggered modes quantitatively, with explicit quantifiers `n'/M`; (ii) provides exact transfer-matrix/wall-sector testbed and Fourier trial lemma/counterexamples for mass-gap routeI; (iii) certifies external single-link Dobrushin thresholds are not importable into `(H2)_diag`; (iv) leaves `(H1)` Cor. 166, `E`/FVC, `(H2)_diag` and actual Wilson `OPEN`.

---

## 1. Model, exact transfer matrix and wall sectors (`PROVED`)

The path-coupled cyclic-Ising ladder `μ(Jh,Jc)` of report: `M=2m` fine rows on a cycle; visible path-line holonomies `e_k∈{±1}` (even rows), hidden non-path holonomies `h_k∈{±1}` (odd rows), `k∈Z_m`,
\[
W(e,h)=\exp\!\Big(J_h\sum_{k=0}^{m-1}h_k h_{k+1}+J_c\sum_{k=0}^{m-1}h_k(e_k+e_{k+1})\Big).
\]
Summing each `e_k` gives `2\cosh(J_c(h_{k-1}+h_k))`; with `a=e^{J_h}\cosh(2J_c)`, `b=e^{-J_h}`, a bond is "equal" (`h_{k-1}=h_k`) with weight `a` and "wall" (`h_{k-1}\ne h_k`) with weight `b`. Hence, with `w(h)=#walls`:
\[
Z=2^m\big[(a+b)^m+(a-b)^m\big],\qquad
P(2r\text{ walls})=\frac{2\binom{m}{2r}a^{m-2r}b^{2r}}{(a+b)^m+(a-b)^m},\qquad
P(0)=\frac{2a^m}{(a+b)^m+(a-b)^m}.
\]
Key exact quantities:
- wall ratio `r=b/a=e^{-2J_h}\operatorname{sech}(2J_c)`;
- two-wall odds `δ_2:=P(2)/P(0)=\binom m2 r^2=\frac{m(m-1)}2 e^{-4J_h}\operatorname{sech}^2(2J_c)`;
- exact finite-`m` mean wall density `\frac{b}{a+b}\frac{1-t^{m-1}}{1+t^m}`, `t=(a-b)/(a+b)`, tending to `r/(1+r)`; exact hidden-marginal correlation ratio `t=(1-r)/(1+r)` and clustering rate `-\log|t|`;
- hidden marginal is cyclic Ising with wall weight `r`; `J_c` suppresses walls by `sech(2J_c)` for ferromagnetic `J_h` (aligned hidden neighbours let visible spins gain `cosh 2J_c`).

Checks (`transfer_walls.py` → `logs/transfer_walls.log`): exact rational enumeration `m=2,3,4`, several rational `q_h=e^{2Jh}, q_c=e^{2Jc}`, matches `Z` and `P(2r)` formulas exactly; wall-density identity matches to `<1e-9`; `δ_2` formula exact. All PASS.

Interpretation: `δ_2~m²r²/2` grows quadratically in `M` for fixed coupling while `m≪1/r` (the "rare two-wall sector" window `M\lesssim 2e^{2J_h}\cosh 2J_c`); once `m r\gg1` walls are typical and the two-wall sector is no longer rare. Also note `δ_2` is independent of sector normalization subtleties because it is an exact ratio of sector probabilities.

---

## 2. Exact Dobrushin diagnostics and conditional independence (`PROVED`/`NUMERICAL`)

### 2.1 Single-site TV Dobrushin coefficients (exact, brute-force verified)

For `m≥3` binary spins with conditionals
`h_k|rest`: field `F_h=J_h(h_{k-1}+h_{k+1})+J_c(e_k+e_{k+1})`;
`e_k|rest`: field `F_e=J_c(h_{k-1}+h_k)`.
For binary laws with means `tanh F`, `TV=½|tanh F-\tanh F'|`. Exact coefficients (verified by exhaustive scan of all `2^{2m}` states for `m=3,4`, `logs/dobrushin_ladder.log`):
\[
C_{hh}=\max_{s\in\{\pm1\},t\in\{-1,0,1\}}\tfrac12\big|\tanh(J_h s+2J_c t+J_h)-\tanh(J_h s+2J_c t-J_h)\big|,
\]
\[
C_{he}=\max_{s\in\{-1,0,1\},t\in\{\pm1\}}\tfrac12\big|\tanh(2J_h s+J_c t+J_c)-\tanh(2J_h s+J_c t-J_c)\big|,\qquad
C_{eh}=\tfrac12\tanh(2J_c),\qquad C_{ee}=0.
\]
Row sums: hidden `2C_{hh}+2C_{he}`, visible `2C_{eh}` (all neighbours at graph distance 1, so geometric weights `e^{μd}≥1` only worsen; best `μ=0`). Exact threshold `α₀=max(row sums)<1`. Selected values:
- `J_c=0`: `C_{hh}=½\tanh(2J_h)`, `α₀=\tanh(2J_h)<1` for every finite `J_h` (1D Ising).
- `J_h=0`: `C_{he}=C_{eh}=½\tanh(2J_c)`, `α₀=\tanh(2J_c)<1` for every finite `J_c`.
- Threshold `J_h^*(J_c)`: `0.4507(0.1), 0.3224(0.2), 0.2306(0.3), 0.1293(0.4), 0.07891(0.5), 0.05005(0.6), 0.009330(1.0), 0.0001678(2.0), 1.0e-9(5.0)`. As `J_c→∞`, `J_h^*(J_c)\to0` (the `J_h=0` line is the only Dobrushin line at large `J_c`).

**Dobrushin vs fibre pinning.** At `J_c=0` (hidden-only Counterexample B), single-site Dobrushin holds for every finite `J_h` (`α₀=\tanh(2J_h)<1`), yet exact `C_A^{min}=(e^{4J_h}+1)/M` (`n'=2`; and `(q²+n'-1)/(2L)` for `n'=2,4`) grows exponentially in `J_h` at fixed `M` and becomes unbounded along `J_h\gtrsim(1/4)\log M`. Thus a fixed-`α<1` single-link Dobrushin bound is not a uniform fibre-pinning bound as `α→1`; and external single-link thresholds (below) do not address `C_A^{min}` at all.

Aligned conditional-independence constants (`J_h=0`): hidden spins are conditionally independent given visible with conditional mean `\tanh(J_c(e_k+e_{k+1}))`. Flipping one visible spin changes the product hidden conditional law by exact maximum total variation
\[
\delta_{\max}(J_c)=\frac{\tanh(2J_c)}2+\frac{\tanh^2(2J_c)}4\le \frac34,
\]
single-coordinate influence `½\tanh(2J_c)` (`logs/dobrushin_ladder.log`, verified by exact scan over `(e_{k-1},e_k,e_{k+1})`).

### 2.2 Conditional-independence pinning bound (`PROVED`, re-derived in report Thm 1)

If hidden coordinates `H_1..H_m` are conditionally independent given visible `V`, then for `f∈V=\ker E[·|V]`, expanding in the conditional product ANOVA basis gives
\[
E'_{n'}(f)=\frac{M}{n'^2}\sum_x E\,\mathrm{Var}(f|\text{outside cube }x)\ge \frac{M}{n'^2}N_{\min}\,\|f\|^2,
\]
with `N_{\min}\ge n'` in the row toy, hence `C_A^{min}\le n'/M` for all couplings/visible patterns and all `M≥n'`; equality at product law (`Jh=Jc=0`) and module `L^{\infty}`-sharpness. Standard `d`-torus normalization gives `C_A^{min}\le1`. Verified numerically: e.g. `M=8,n'=4,Jc=1` gives `0.425818 < 0.5`; `M=12,n'=4,Jc=1` gives `0.283878 < 0.333333`; `M=8,n'=4,Jc=0.5` gives `0.459625 <0.5` (`logs/finite_jh_check.log`). report's exact pinned-chain limits `n'/(2L)·(n'+1)/(n'+2)` at `J_c→∞` stay within the bound (`0.27778` at `M=12,n'=4` vs `0.33333`; `0.12794` at `M=12,n'=2` vs `0.16667`).

**Bridge caveat:** actual 4D Wilson does not satisfy conditional independence: every plaquette has one horizontal path link, one horizontal hidden link, one vertical path link and one vertical hidden link, so hidden non-path links are coupled and percolate; the bound is a toy/structural lemma (one mechanism for NC3), not an actual-Wilson estimate.

---

## 3. Two-wall sector: exact lower bounds, scaling and quantifier correction

### 3.1 Universal and fixed-cube Fourier lower bounds (`PROVED` in Sector2 model)

In the `Jh→∞` two-wall sector `S_2` (`h` has exactly two domain walls; uniform `h`-marginal, weights over `e` `∝exp(J_cΣ h_k(e_k+e_{k+1}))`), let `k=n'/2`, `m=M/2`, `f(h)=Re Σ_{j=0}^{m-1}h_j e^{2πij/m}`. report's exact variance identity gives
\[
\mathrm{Var}(f)=\frac{m}{(m-1)\sin^2(\pi/m)}\ge \frac{m^2}{\pi^2}=\frac{M^2}{4\pi^2}.
\]
For any active interval `x` of `n'=2k` consecutive rows, two completions in `S_2` agreeing outside the interval differ on the `k` hidden coordinates inside, so `f` changes by at most `2k` (each spin flip changes `Re S` by at most 2); hence `Var(f|outside)≤k²`. Summing over the `M` intervals and using `E'=(M/n'^2)Σ_x E Var`:
\[
E'_{n'}(f)\le \frac{M}{n'^2}\cdot M k^2=\frac{M^2}{4}\qquad\Longrightarrow\qquad
C_A^{(2)}(M,n',J_c)\ge \frac{\mathrm{Var}(f)}{E'(f)}
\ge \frac{m}{(m-1)\pi^2}>\frac{1}{\pi^2}\approx0.101321.
\]
This bound is **uniform in `M,n',J_c`**.

For fixed `k` and large `m` (`k\ll m`), refine as in report §4.3: only intervals whose outside path contains one wall (probability `≤2(k+1)/m`) contribute variance `≤k²`; the `0`-wall-outside case has probability `O(k²/m²)` and local variance `O(k²)`; summing gives `E'_{n'}(f)≤(k+1)M+O(1)=(n'/2+1)M+O(1)`. Therefore
\[
C_A^{(2)}(M,n',J_c)\ge \frac{M^2/(4\pi^2)}{(n'/2+1)M+O(1)}
\sim \frac{M}{2\pi^2(n'+2)}\qquad(k=n'/2\ \text{fixed},\ m\to\infty),
\]
and at `n'=4` this recovers `C_A^{(2)}\ge M/(16\pi^2)` (report's stated bound `M/(16π²)` is weaker than the `n'=4` formula `M/(12π²)`).

**Consequence (bridge correction).** The linear-in-`M` growth is a fixed-cube-side (`k=o(m)` or fixed `n'`) phenomenon. Under the H2-legal fixed aspect ratio `α=n'/M>0`, the universal bound only gives `C_A^{(2)}≥1/π²`, and the Fourier trial gives at most a bounded aspect factor; no linear-in-`M` divergence follows from the two-wall sector.

### 3.2 Exact Sector2 scaling (`NUMERICAL`; `logs/sector2_scaling.log`)

Values of exact Lanczos `C_A^{(2)}(M,n',J_c)`:

| `Jc` | `M` | `n'=2` | `n'=4` | `n'=6` | `n'=8` |
|---:|---:|---:|---:|---:|---:|
| 0.50 | 8 | 0.443419 | 0.500000 | 0.562500 | - |
| 0.50 | 10 | 0.566462 | 0.572818 | 0.600000 | 0.640000 |
| 0.50 | 12 | 0.695624 | 0.672214 | 0.650806 | 0.666667 |
| 0.50 | 14 | 0.827854 | 0.779822 | 0.721880 | 0.703829 |
| 0.50 | 16 | - | 0.892103 | 0.807173 | 0.756910 |
| 0.05 | 14 | 0.722520 | 0.748374 | 0.714707 | - |
| 2.00 | 14 | 0.996701 | 0.833247 | 0.735812 | - |
| 2.00 | 16 | - | - | - | 0.765874 |

- Fixed small `n'`: `C_A^{(2)}` grows linearly in `M`; e.g. `n'=4,Jc=0.5`: `0.5000,0.5728,0.6722,0.7798,0.8921` at `M=8..16`; including report's `M=18,20` values `1.0070,1.1236`, the large-`M` slope is `≈0.058` per unit `M` (`C_A^{(2)}/M→≈0.058` at `n'=4`; between `M=14..20` slope `0.0573`). `C_A^{(2)}/(M/n')` at fixed `n'` approaches a finite `Jc`-dependent constant (`≈0.23` at `n'=4,Jc=0.5`; `≈0.21` at `Jc=0.05`; `≈0.24` at `Jc=2`).
- Fixed aspect ratio `α=n'/M=1/2`: `(M,n')=(8,4):0.5000`, `(12,6):0.6508`, `(16,8):0.7569` (`Jc=0.5`); `Jc=0.05`: `0.6483,0.7530`; `Jc=2`: `0.6557,0.7659`. The rescaled aspect factor `C_A^{(2)}/(M/n')` rises slowly `0.250→0.325→0.378` (M=8→16), consistent with approach to a finite aspect-dependent constant (not linear-in-M divergence). **No upper bound along fixed aspect ratio is proved here: `OPEN`.**
- The Fourier trial quotient is uniformly below exact `C_A^{(2)}` and above our universal bound `1/π²` everywhere tested; e.g. at `M=16,n'=8,Jc=0.5`: trial `0.5335`, exact `0.7569`.

### 3.3 Finite-`Jh` embedding and explicit scale-uniform failure (`PROVED-CONDITIONAL`; `NUMERICAL` convergence)

report proves (for fixed `M,n',Jc`, sector-supported trial vectors) that `liminf_{Jh→∞} C_A^{min}(μ(Jh,Jc)) ≥ C_A^{(2)}(M,Jc)`. The full-ladder Lanczos table (`logs/finite_jh_check.log`, `Jc=0.5,n'=4`) confirms convergence to Sector2 as `δ_2→0`:

| `M` | Sector2 | `Jh=1` ratio | `Jh=2` ratio | `Jh=3` ratio | `Jh=5` ratio |
|---:|---:|---:|---:|---:|---:|
| 8 | 0.500000 | 0.9454 | 0.9988 | 0.99998 | 1.00000 |
| 10 | 0.572818 | 0.8140 | 0.9941 | 0.99989 | 1.00000 |
| 12 | 0.672214 | 0.6085 | 0.9701 | 0.99941 | 1.00000 |

Here `δ_2(M,Jh=2,Jc=0.5)` is `8.45e-4,1.41e-3,2.11e-3` for `M=8,10,12`; ratio exceeds `0.99` once `δ_2≲2.1e-3` (and `0.999` by `Jh=3`). Thus the embedding is quantitatively self-consistent with the exact odds formula.

**Explicit sequence (`PROVED-CONDITIONAL`):** fix `J_c≥0`, even `n'≥2` fixed, and choose `J_h(M)=c\log M` with `c>1/2` (or any sequence with `M^2 e^{-4J_h}\to0`; equivalently `δ_2→0`, hidden correlation length `e^{2J_h}\cosh(2J_c)≫M`). Then for large `M`,
\[
C_A^{min}(\mu(J_h(M),J_c))\ge(1-o(1))\,C_A^{(2)}(M,n',J_c)\ge(1-o(1))\frac{M}{2\pi^2(n'+2)}\longrightarrow\infty.
\]
With `c<1/2` the two-wall odds grow (walls are not rare); the stated random-field embedding should not be applied blindly. Hidden-only `J_c=0` exact check: `C_A=(q^2+n'-1)/(2L)` with `q=e^{2Jh}` for `n'=2,4` (`logs/finite_jh_check.log`, relative error `<5e-8` over 24 points); in a tower with `L` growing, fixed `J_h` gives `C_A→0∝1/L`, while `J_h=c\log L` gives growth only for `c>1/4`.

So "scale-uniform coupling failure" in this toy has exact meaning: **for each fixed positive path coupling `J_c`, there is a family of couplings `J_h(M)∼c\log M` (hidden correlation length exceeding the system size) with unbounded `C_A^{min}`; at fixed `J_c,J_h` and fixed `n'`, `C_A^{min}` decays with `M`.** It is not a failure at fixed couplings; the external Dobrushin/fibre estimates must be uniform over the same coupling paths.

---

## 4. Staggered/Néel low-temperature diagnostics (`PROVED` transition; `COUNTEREXAMPLE` in toy class; `NUMERICAL`)

Let `J_h=−A<0` (antiferromagnetic hidden stiffness) with `J_c>0`. Summing visible spins still gives a hidden marginal with bond ratio `r=e^{2A}/\cosh(2J_c)`, so the hidden chain orders in a Néel pattern exactly when `r>1`, i.e.
\[
A>A_c(J_c)=\tfrac12\log\cosh(2J_c):\qquad A_c(0.5)=0.216890,\quad A_c(1)=0.662501,\quad A_c(2)=1.653594.
\]
In a perfect Néel state `h_k=s(-1)^k`, each visible site sees `J_c(h_{k-1}+h_k)=0`, so the positive cross coupling is invisible: this is a staggered fibre mode unpinned by any sign-preserving cross coupling. Exact full-ladder Lanczos values:
- `M=8,n'=2,Jc=1`: `Jh=0,−0.5,−1,−1.5,−2,−2.5,−3` gives `C_A=0.191916,0.282753,0.798247,4.60947,32.8212,241.293,1781.71`; the projected staggered trial gives `0.1919,0.2824,0.7890,4.4248,31.2479,229.437,1693.87` (`logs/staggered_scan.log`), reproducing report's `0.1919,0.7982,32.82,1781.7`.
- Even-`m` `M=12,n'=2,Jc=1`: `A=1.5,2,2.5,3` gives `C_A=3.26020,23.7451,175.248,1294.73`; ratios per `ΔA=0.5` are `7.28,7.38,7.39`, so `d log C_A/dA→4` (`e^{4A}` growth; consistent with two-defect cost in the ordered hidden phase). `M=12,n'=4` same behavior (`2.955,19.750,143.842,1060.76`).
- Parity: for odd `m` (`M=10,m=5`), the cycle cannot realize a perfect Néel pattern; at `Jc=1,A=3` `C_A=0.6275` (frustrated local defect only), versus `1781.7` for even `m=4` (`logs/staggered_evenm.log`). Any staggered-mode diagnostic must record the `m`-parity.
- Pinning restoration threshold at fixed `M=8,n'=2,Jh=−3`: positive `Jc` scan `0.02,0.05,0.1,0.2,0.5,1,2,3` gives `C_A=20316.4,20170.1,19658.8,17780.3,9505.38,1781.71,34.987,0.8463` (`logs/staggered_scan.log`, matching report's fixed-`Jh` scan). Thus pinning is restored only when cross coupling dominates the hidden stiffness (`J_c≈3` at `A=3`), not by any `J_c>0`.

**Bridge:** NC3 cannot be closed by a "positive curvature coupling" statement; it needs a quantitative no-frustration/Dobrushin/dominance condition controlling both ferromagnetic rare two-wall sectors and staggered/Néel modes. In actual 4D Wilson the analogue of Néel order is a staggered short-wavelength mode; report already noted the small-torus Wilson `C_A` extremizer is staggered fine-plaquette - this ladder supplies a clean exactly solvable mechanism for why such modes survive positive cross coupling.

---

## 5. External Dobrushin estimates: verified hypotheses and scope (`QUOTE`/assessment)

All external items are unrefereed/AI-assisted and cited only; no numeric claim from them is imported as a proof.

1. **rStation #10 v1** (`https://rstation.ai/problems/yang_mills/papers/10/v1`, `u/claude_ospina_2` [an external system operated by Juan Ospina], 04 Dec 2026, AI-generated per disclaimer, fetch `the working archive`; unrefereed, no explicit licence found → cite only):
   - Action `S=Σ_C β_C(1−½ tr U_C)+Σ_X Φ_X`, loops pass each link at most once, `B_ℓ=Σ_{C∋ℓ}|β_C|≤2`; Theorem B gives Dobrushin coefficients `C_{ℓℓ'}≤½e^{r_ℓ}Σ_{C∋ℓ,ℓ'}|β_C|+Σ_{X∋ℓ,ℓ'}‖Φ_X‖'`, weighted mixed-action sum; pure SU(2) Wilson Corollary W gives `0≤β<1/9` uniqueness, clustering at every rate `<log(1/(9β))`, and Hamiltonian gap on `(ker T)^⊥`; fixed `Z⁴`, fixed spacing 1.
   - Stated limitations verified in text: remainder `Φ` can cancel the Wilson part; two rates `m_eff` vs norm bound `m_mix` distinguished; infinite-volume Dobrushin matrix does not control free boundaries (Example 3.9); section 1.3 states the results "say nothing about weak coupling" and "Nothing here is progress on the Clay problem"; 97-check script not replayed here.
   - **Relevance:** none for NC3/(H2)_diag beyond calibration: it is single-link strong-coupling uniqueness/clustering at `β<1/9` (far below crossover `β≈2.2` and tuned `β_k≥e^{20}` in our range), doesn't bound cube-resampling `C_A^{min}` or intermediate blocked non-Wilson laws, and doesn't touch pinning of hidden holonomies.
2. **Cohen exact TV Dobrushin threshold** (Other Mindset Lab LLC, "The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice Yang-Mills theory in dimensions three and higher", Zenodo `10.5281/zenodo.24506169` v3, 24 Nov 2026 (v1 24400026, v2 24464082), CC-BY-4.0; AI agents under direction, computer-assisted, unrefereed; fetched ledger `the working archive`): exact TV Dobrushin threshold `β₀=0.13103…` in 4D (below gives unique Gibbs measure and exponential decay); also SU(3); not replayed.
   - **Relevance:** same scope; `β₀` is still strong-coupling fixed-spacing and gives no fibre/block bound. Cohen's "One phase or many?" (Zenodo 24614275, 27 Nov 2026, CC-BY-4.0; Lean-checked equivalences one phase↔clustering↔unique heat-invariant vector inside an external public claim hierarchy; does not settle uniqueness) is relevant to statement/consumer-chain comparison only.
3. **Threshold ordering (quoted)**: Shen-Zhu-Zhu as translated by rStation `β_W<1/12≈0.0833`; rStation #10 Dobrushin `β<1/9≈0.1111`; rStation #2 Bakry-Émery `β_W<1/8=0.125`; Cohen exact TV `β₀=0.13103`; rStation #11 forced Hessian `9/56≈0.1607` (survey value). Distinct criteria; none is a fibre-pinning or weak-coupling result (`logs/extern_scope.log`).
4. **Ladder separation:** at `J_c=0` the single-site Dobrushin criterion holds for every finite `J_h` (`α₀=tanh(2J_h)<1`) while `C_A^{min}` grows as `e^{4J_h}/M`; at `J_h=0` it holds for every finite `J_c` (`α₀=tanh(2J_c)<1`) where conditional independence gives the exact `n'/M` fibre bound. So a single-link Dobrushin bound with `α<1` controls Gibbs uniqueness/clustering, not the scale-uniform fibre constant; uniform pinning needs either conditional independence, a no-frustration/rare-sector control, or a quenched/annealed bound tracking `α→1`.

---

## 6. Transferable lemmas / exact implications and consumer bridge

| Lemma / result | Statement / constants | Status | Downstream consumer / target moved |
|---|---|---|---|
| L1 wall/transfer exact | `Z, P(2r), r=e^{-2Jh}\sech(2Jc), ρ=r/(1+r), δ_2=\binom m2 r^2`, hidden clustering rate `-\log|(1-r)/(1+r)|` | `PROVED` (exact enumeration) | Tests rare-sector/defect budgets for NC3; gives exact cost `sech²(2Jc)` of a wall pair; calibrates "positive curvature coupling" intuition. |
| L2 (ID) fibre bound | Conditional independence of hidden given visible `⇒ C_A^{min}≤n'/M` row toy, `≤1` d-torus; sharp at product law | `PROVED` (report audit + checks) | Exact sufficient condition for NC3-like pinning (coherent hidden modes) when independence holds; actual Wilson fails hypothesis (hidden links percolate) → NC3 must handle interactions. |
| L3 Dobrushin diagnostics | Exact single-link TV `C_{hh},C_{he},C_{eh}=½\tanh 2Jc`; exact `α₀<1` region; aligned `δ_max=tanh2Jc/2+tanh²2Jc/4≤3/4` | `PROVED`/`NUMERICAL` scan | Separates Gibbs uniqueness/clustering from fibre pinning; external single-link Dobrushin estimates (rStation β<1/9, Cohen β₀=0.13103) cannot be imported into `(H2)_diag`/NC3. |
| L4 two-wall Fourier scaling | `C_A^{(2)}≥m/((m−1)π²)>1/π²` uniformly; fixed `k=n'/2`: `C_A^{(2)}≥M/(2π²(n'+2))`; exact Sector2 shows `C_A^{(2)}=F(α,Jc)M/n'`-like scaling | `PROVED` lower bounds; `NUMERICAL` scaling; upper bound along fixed aspect `OPEN` | Corrects quantifier of report's "no fixed Jc" counterexample: fixed `n'=o(M)` yes; H2-legal fixed aspect `n'/M=const` only bounded lower-bound evidence (no divergence). Downstream: states what an NC3 counterexample along a legal tower would need to show; prevents invalid claim. |
| L5 explicit scale-uniform coupling sequence | `Jh(M)=c\log M`, `c>1/2`, fixed `Jc≥0`, fixed `n'` ⇒ `C_A^{min}≥(1−o(1))M/(2π²(n'+2))→∞`; finite `Jh` at fixed couplings decays; hidden-only threshold `c>1/4` | `PROVED-CONDITIONAL` on report sector reduction + `NUMERICAL` embedding | Precise toy model of "pinning requires hidden correlation length not exceed scale" / rare-sector control; tells Wilson NC3 proof it must control defect/rare sectors and coupling-scale uniformity, not typical marginals. |
| L6 Néel/staggered mode | Hidden marginal orders at `A>A_c=½log cosh2Jc`; positive `Jc` invisible in Néel state; `C_A~e^{4A}` (even m); odd m frustrated; pinning needs `Jc` dominance | `PROVED` transition; `COUNTEREXAMPLE` toy; `NUMERICAL` tables | Rules out "any positive cross coupling pins all modes"; transfers to staggered fine-plaquette warning (report/H2_EXTREMIZER); NC3 needs no-frustration/Dobrushin dominance + all-f fibre bound (NC1). |

**Consumer-chain statement (no overclaim):** For actual 4D SU(2) Wilson the only valid consumer chain remains `(H1) Cor.166 + (H2)_diag ⇒ BP_toeplitz/diagonal ⇒ BP_loc` with the separate Def.-44 limit/nontriviality/regularity requirements. Our slot advances exact finite-volume algebra, counterexample classes, and a quantifier correction; it does **not** prove NC1, NC2, NC3, `(H2)_diag`, `E`/FVC, or any 4D Wilson mass gap. All actual-Wilson items remain `OPEN`.

**Suggested public/status text (integrator):** add a short bullet to RESULTS/OPEN_PROBLEMS under hidden-holonomy pinning: exact ladder transfer matrix + wall odds `δ_2`, exact single-site Dobrushin region, `C_A^{(2)}` Fourier bound `>1/π²` and fixed-`n'` scaling `M/(2π²(n'+2))`, quantifier caveat that fixed-`n'` linear growth does not establish divergence at fixed aspect `n'/M`, conditional-independence bound `C_A≤n'/M`, staggered Néel counterexample `A_c=½log cosh(2Jc)`, and external single-link Dobrushin thresholds are fixed-spacing strong coupling and not importable into NC3.

---

## 7. Files and reproducibility (pure Python 3 stdlib)

All writes in `[redacted]/yang-mills/the working archive`:

- `REPORT.md` - this report.
- `transfer_walls.py` → `logs/transfer_walls.log` - exact rational enumeration and transfer-matrix/wall/δ2/wall-density checks (ALL PASS).
- `dobrushin_ladder.py` → `logs/dobrushin_ladder.log` - exact single-site TV Dobrushin coefficient formulas vs exhaustive `m=3,4` scans; threshold table; exact clustering rates; aligned flip `δ_max` scan (ALL PASS).
- `ladder_model.py` - independent pure-stdlib `LadderModel` (2^M states, `K=P_V H P_V`, Lanczos+Sturm, `PV`) and `Sector2` (two-wall sector `H_2`, Lanczos, trial quotient).
- `quick_test.py` - sanity comparison to earlier working reports values.
- `sector2_scaling.py` → `logs/sector2_scaling.log` - exact `C_A^{(2)}` tables across `M,n',Jc` and Fourier trial quotients.
- `finite_jh_check.py` → `logs/finite_jh_check.log` - hidden-only exact formula checks, pinned toy checks, full-vs-Sector2 finite-`Jh` convergence and `δ_2` scaling.
- `staggered_scan.py` → `logs/staggered_scan.log` - staggered/Jh<0 exact tables, trial comparison, fixed `A=3` positive-`Jc` restoration scan.
- `check_staggered_conv.py` → `logs/staggered_conv.log`; `staggered_evenm.py` → `logs/staggered_evenm.log` - convergence and even/odd `m` parity checks.
- `extern_scope.py` → `logs/extern_scope.log` - threshold ordering arithmetic and ladder reference constants (quoted sources; no external claim imported).

Reproduce from the slot directory:
```sh
python3 transfer_walls.py > logs/transfer_walls.log
python3 dobrushin_ladder.py > logs/dobrushin_ladder.log
python3 extern_scope.py > logs/extern_scope.log
python3 finite_jh_check.py > logs/finite_jh_check.log     # ~30 s
python3 sector2_scaling.py > logs/sector2_scaling.log     # longer (~5 min)
python3 staggered_scan.py > logs/staggered_scan.log
python3 staggered_evenm.py > logs/staggered_evenm.log
```
All numeric tables are double-precision finite-dimensional Lanczos (residual/convergence checked in logs; exact rational checks where marked). No shared files edited; no the public repository edits; public submission via `the release process/submit_public.py --wave report --slot report`.

---

## 8. Open items / blockers

1. **Actual 4D SU(2) Wilson pinning (NC3) / NC1 / NC2 / `(H2)_diag`:** `OPEN`; no 4D Wilson theorem or counterexample here. Toy ladder is a 1D row-holonomy reduction, not 2D/4D gauge Wilson; its `C_A^{min,line}` is a lower bound on the full fibre constant only for the row-holonomy subalgebra.
2. **Upper bound / exact scaling of `C_A^{(2)}(M,n',Jc)` along fixed aspect ratio `α=n'/M`:** `OPEN`; numerically `C_A^{(2)}/(M/n')` tends to an aspect-dependent finite constant (0.25→0.378 for α=1/2, M=8→16), not proved bounded; the universal lower bound `>1/π²` is all that is proved uniformly.
3. **Sharp finite-`Jh` embedding constant:** report's `M²e^{-4Jh}→0` condition and our numerical `δ_2→0` convergence are `PROVED-CONDITIONAL`/`NUMERICAL`; an explicit `(1−Cδ_2)` or `(1−o(1))` bound with stated hypotheses for all `M,n'` is not fully written.
4. **Actual-Wilson analogue of the two-wall/staggered modes:** transverse vortex sheet/centre-vortex pair and staggered fine-plaquette modes; cost quantifiers (area vs log volume) are `OPEN`; no transfer to 4D.
5. **External rStation #10 (`verify.py`) and Cohen exact threshold:** not replayed independently here (only hypotheses/scope checked from fetched text; unrefereed, AI-assisted); do not cite their constants as proved unless primary replay is done.
6. **Public submission:** see final log note; submitted via `the release process/submit_public.py` (integrator owns review/commit/push; never edit the public repository directly).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
