# P2 independent method: sharp monotone forcing frontier, coboundary stability, autonomous B_eff pathology, and certified O4c constants

**Role:** P2 Proof/Breach 2 (independent second method) · **Campaign C16:** O4c/LOC2, c2^inf=B_L, history independence, B_eff.
**Reproducibility files (all in `the working archive`):** `REPORT.md`; `checks.py` (pure Python 3 stdlib, exact `Fraction`/integer arithmetic); `checks.log` (**67 PASS / 0 FAIL**); `table_constants.csv`; `table_wick.csv`.
**Labels (strict):** `PROVED` = complete elementary proof or exact arithmetic/combinatorics here; `PROVED-CONDITIONAL` = proved from named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit sequence/dynamical/analytic-class construction, never a refutation of actual 4D Wilson; `OPEN`.

---

## 0. Bottom line (P2 independent verdict)

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`; Clay problem unsolved; no breakthrough result.** All theorems below are exact statements about the shooting/weighted functional, abstract sequence spaces, a compact autonomous shift system, finite combinatorics, and holomorphic extremals. None closes actual Wilson `(O4c)` print-only, `c2^∞=B_L`, history independence, `B_eff=B_L`, or the mass gap.

2. **New sharp monotone forcing theorem (`PROVED`, §2).** Let `δ_0 ≥ δ_1 ≥ ... ≥ 0` be a nonincreasing excess sequence, `S_N = Σ_{m=1}^N 1/(h+A m)`, and
   ```
   H_N(δ) = Σ_{j=0}^{N-1} δ_j / (h + A(N-j)),      0 < h, A < ∞.
   ```
   Then for every `N ≥ 1`:
   ```
   δ_{N-1} S_N  ≤  H_N(δ)  ≤  δ_{⌈N/2⌉} S_N + δ_0/A.                                   (1)
   ```
   Consequently
   ```
   sup_N H_N(δ) < ∞   ⇔   sup_N δ_{N-1} log(N+1) < ∞.                                    (2)
   ```
   and if `δ_j → 0`, then automatically `H_N(δ)/S_N → 0` (i.e. `B_eff` equals the base coefficient `B_L`), **even when the shooting residual `H_N(δ)` diverges**. Explicit two-sided example: `δ_j = 1/√(log(j+2))` is monotone, `δ_j→0`, `B_eff = B_L`, yet `H_N(δ) ≍ √(log N) → ∞`. Thus `B_eff = B_L` (log coefficient equality) is **strictly weaker** than bounded pinning/two-sided tuning; the exact condition is the bounded weighted residual `(W-B_eff)` of a prior report (`Σ_{m≤N}(c2(N-m)-B_L)/(h+Am)=O_h(1)`), and for monotone excesses this is exactly `δ_N log N = O(1)`.

3. **New exact coboundary-stability theorem (`PROVED`, §3).** For any bounded sequence `g=(g_j)_{j=0}^N`, `|g_j| ≤ G`, and every `h,A>0`,
   ```
   Σ_{j=0}^{N-1} (g_{j+1}-g_j)/(h+A(N-j))
     = g_N/(h+A) - g_0/(h+AN) + Σ_{i=1}^{N-1} g_i [1/(h+A(N-i+1)) - 1/(h+A(N-i))],
   ```
   hence
   ```
   |Σ_{j=0}^{N-1} (g_{j+1}-g_j)/(h+A(N-j))| ≤ 2G/(h+A),                                (3)
   ```
   and the constant `2/(h+A)` is attained by `g_0=...=g_{N-1}=-G`, `g_N=+G`. Therefore a coboundary `Δg = g_{j+1}-g_j` never affects the log coefficient `B_eff` and changes the shooting error `e_N` by at most the explicit `O(1)` constant `2G/(h+A)`. This is the exact elementary mechanism behind scheme covariance and the tail-dependent `s(R)/u` coboundary used in an earlier campaign/the prior campaign.

4. **New autonomous dynamical counterexample to “ergodic/Birkhoff data ⇒ B_eff/history independence” (`COUNTEREXAMPLE`, §4).** Let `X={0,1}^N` be the one-sided full shift, `σ` the left shift (continuous on the compact Cantor space), and `c(ω)=ω_0`. Take `N_k=4^k`, `L_k=⌊N_k/k⌋`, and the orbit `ω*` equal to `1` on `∪_k [N_k-L_k, N_k-1]` and `0` elsewhere. Then:
   - the ordinary Cesàro (Birkhoff) mean of `c(σ^j ω*)` exists and equals `0` (`≤4/(3k)` at `N_k`);
   - along `N=N_k`, `H_N/S_N → 1`; along `N=N_k+2L_k`, `H_N/S_N ≤ (17/18)/(k/4) → 0`;
   - hence `B_eff(ω*)` **does not exist** (`limsup=1`, `liminf=0`), while the all-zero orbit `ω'≡0` has the same Cesàro/Birkhoff mean `0` and `B_eff(ω')=0`.
   Thus even in a single compact autonomous continuous system where each orbit’s ordinary time average exists and two orbits share that average, `B_eff` can fail to exist and is not determined by the invariant/empirical measure. Any proof of history independence must use more than Cesàro/ergodic averaging: it needs contraction/attractor structure, exclusion of visible neutral modes, or direct control of the recent-weighted functional.

5. **Sharp Cauchy-min constant on the smaller polydisc (`PROVED`, §5).** If `f` is holomorphic in the two background variables on the bidisc of radius `R` and `|∂_{b_j} f| ≤ M e^{-δ a_j}` there (`j=1,2`), then for every `|z|≤R/2`,
   ```
   |∂_{b_1}∂_{b_2} f(z)| ≤ (4M/(3R)) e^{-δ max(a_1,a_2)} ≤ (4M/(3R)) e^{-(δ/2)U},     (4)
   ```
   and `4/(3R)` is attained by the Blaschke derivative `g(w)=M(a-w/R)/(1-a w/R)` with `a=1/2`, `f'=g` (exact rational check). With outer radius `R=r_0/2` and output radius `r_0/4` (`R/2`), this is `8M/(3r_0)`, improving the `4M/r_0` simple Cauchy constant used in a prior report by `2/3` and closing the `[1/R,4/(3R)]` interval recorded as open in the the prior campaign review as sharp `4/(3R)`. It weakens, by a factor `3`, the constant absorbed into `A_0` in the `p=2` step of `(LOC2*)` (all downstream `(O4c)` conclusions and exponents unchanged).

6. **Independent certified exact checks (`PROVED` arithmetic/combinatorics, §6).** `checks.py` passes **67/67**:
   - exact rational enclosures (`<10^-70` π width) for `c_G=11/(3π²)=0.3715110067…`, `c_*=17/(3π⁴)=0.0581738994…`, `γ₂=51/121`, `B_L/A_L=17/(11π²)`, `A_L(3)=0.408146557324…`, `B_L(3)=0.063910560808…`, `B_L(13)∈(0.149213105997,0.149213105999)`, `149/1000<B_L(13)<3/20`, `B_L(3)<B_L(5)<B_L(13)`, exact `c_G²γ₂=c_*`;
   - `1+3+1+3+15=23` Wick pairings, all factor graphs connected, `9` one-cross + `6` three-cross `vvCCC` pairings, `4+27+9+48+375=463` product-rule monomials (`101` same-factor + `362` distinct-factor; `23·25=575≤1024`), exact `(m,n)` distribution `{(2,2):1,(3,4):3,(3,2):1,(4,4):3,(5,6):15}`;
   - `3×3` grid Steiner-tree check: `T({b1,b2}∪F)≤T({b1}∪F)+T({b2}∪F)` for all `729` singleton-`F` and `48` pair-`F` configurations, and exact `F=∅` failure `T({(0,0),(2,2)})=4>0+0`; worst-case exponent halving `U=2max=2` attained at `F=center`;
   - exact scheme covariance `C'=C+B c_0-A c_1`, `A'=A`, `B'=B` by truncated Laurent inversion; exact coboundary identity/sharpness; exact monotone lower/upper inequalities for `δ_j=1/(j+1)^p`, `p=1,2,3`; exact finite checks of the spike-block counterexample and `H_N/S_N` bounds.

7. **Agreement with P1/E threads and exact residual for actual Wilson.** Agrees with prior reports on `(LOC2*)⇒(O4c)` (`PROVED-CONDITIONAL` on readings `(W),(H),(A),(TL),(B5')`; print-only `OPEN`), with prior reports on constants and `23/463` counts, and with prior reports on the weighted-average calculus, spectral neutral modes, scheme covariance and finite-jet obstructions; it **extends** the forcing frontier to an exact iff for all monotone excesses and adds an autonomous dynamical obstruction. Remaining actual 4D Wilson obligations are unchanged and explicit: (i) discharge `(W),(H),(A),(TL),(B5')` from printed sources; (ii) actual tail contraction/invariant ball and exclusion of visible neutral modes (`λ=1` and unit-circle quadratic channels); (iii) actual bounded weighted residual `Σ(c2-B_L)/u_j=O_h(1)` (or monotone `δ_N log N=O(1)`) and coefficient matching `c2(R_*)=B_L`; all are `OPEN` for actual Wilson.

---

## 1. Setup, labels, and independent method

Smith’s exact-shooting decomposition (quoted from the audited corpus: `SHOOTING_ERROR`, `C2_TAIL`, a prior report §1) is
```
e_N := u_0 - h - A_L N = δ_N^{1-loop} - Σ_{j<N} r_j + Σ_{j<N} c_2^{(N)}(j)/u_j,
u_{j+1}=u_j-A_L-c_2^{(N)}(j)/u_j-r_j,   |r_j|≤C_r u_j^{-2}(1+log u_j)^M,  u_N=h,
```
with bounded cumulative one-loop forcing and `u_j = h+A_L(N-j)+O_h(1+log(1+N-j))`. Define the linearized-weight functional
```
W_N(f)=Σ_{m=1}^N f(N-m)/(h+A_L m),   S_N=Σ_{m=1}^N 1/(h+A_L m)=(1/A_L)log N+O_h(1),
H_N(δ)=W_N(δ),   B_eff(f)=lim_N W_N(f)/S_N   (when the limit exists).
```
The method here is independent of P1’s linear-regime/generating-function route: (a) direct two-sided sequence inequalities for monotone excess; (b) exact summation-by-parts for coboundaries; (c) an explicit compact autonomous shift orbit; (d) holomorphic Schwarz-Pick extremal; plus exact finite arithmetic verification. No shared file, other slot, or `the public repository` was edited; no auxiliary workers.

---

## 2. Theorem 1 - exact monotone forcing frontier (`PROVED`)

**Theorem 1.** Let `h>0, A>0`, `δ_0 ≥ δ_1 ≥ ... ≥ 0`, `δ_j→0`, and `W_N(δ)=H_N(δ)` as above. Then:

1. For every `N≥1`,
   ```
   δ_{N-1} S_N ≤ H_N(δ) ≤ δ_{⌈N/2⌉} S_N + δ_0/A.                                     (2.1)
   ```
2. `sup_N H_N(δ) < ∞` iff `sup_{j≥0} δ_j log(j+2) < ∞` (equivalently `δ_N log(N+2)=O(1)`).
3. `H_N(δ)/S_N → 0` whenever `δ_j→0`; hence for `c_2(j)=B_L+δ_j`, `B_eff(c_2)=B_L` always.
4. If `δ_j log(j+2)→∞` (while `δ_j→0`), then `H_N(δ)→∞` along all `N`: the shooting residual `e_N-(B_L/A_L)log N` is unbounded even though `B_eff=B_L`. Explicitly `δ_j=1/√log(j+2)` gives `B_eff=B_L` and `H_N(δ) ≍ √log N`.

**Proof.** Lower: for `0≤j≤N-1`, monotonicity gives `δ_j≥δ_{N-1}`, so `H_N(δ)≥δ_{N-1}Σ_{m=1}^N1/(h+Am)=δ_{N-1}S_N`.
Upper: split `m≤N/2` and `m>N/2` in `H_N=Σ_{m=1}^N δ_{N-m}/(h+Am)`.
- For `m≤N/2`, `j=N-m≥N/2`, so `δ_j≤δ_{⌈N/2⌉}` and the contribution is at most `δ_{⌈N/2⌉}S_N`.
- For `m>N/2`, `1/(h+Am)≤1/(Am)≤2/(AN)` and `Σ_{j<N/2}δ_j≤(N/2)δ_0`, so the contribution is at most `δ_0/A`.
This proves (2.1).

Since `S_N = (1/A)log N+O_h(1)`, (2.1) gives: bounded `H_N` implies `δ_{N-1}log N=O(1)`. Conversely, if `δ_j log(j+2)≤C`, then for `N≥4`, `log N ≤ 2 log(⌈N/2⌉+2)` (check: `N≤(N/2+2)^2/2` etc.; exact rational check in `checks.py` for `N=4..199` and elementary for all larger), so `δ_{⌈N/2⌉}S_N≤C'` and `H_N≤C'+δ_0/A`. This gives (2).

For (3): from the middle split, `H_N(δ)/S_N ≤ δ_{⌈N/2⌉} + δ_0/(A S_N)` (actually using upper bound divided by `S_N`), which tends to `0` as `δ_j→0` and `S_N→∞`. For (4): lower bound `δ_{N-1}S_N≍δ_{N-1}log N` diverges; for `δ_j=1/√log(j+2)`, `δ_j log(j+2)=√log(j+2)→∞`; and upper bound shows `H_N≤C√log N`. ∎

**Consequence for C16/L10.** A prior report §0(2)/Thm 1 gave the frontier table (`(log j)^{-q}`: divergence, bounded, vanishing). Theorem 1 upgrades the `q=1` frontier to an exact iff valid for every nonincreasing excess, and shows the sharp statement for pinning: `B_eff=B_L` (log coefficient) does not imply `e_N-(B_L/A_L)log N=O_h(1)`. The exact additional requirement is boundedness of `H_N(δ)`, equivalent to `δ_j log j=O(1)` in the monotone class; this must be added to any actual-Wilson `B_eff=B_L ⇒ bounded two-sided pinning` claim.

---

## 3. Theorem 2 - exact coboundary stability (`PROVED`)

**Theorem 2.** For any `h,A>0` and any sequence `g_0,...,g_N`,
```
Σ_{j=0}^{N-1} (g_{j+1}-g_j)/(h+A(N-j))
 = g_N/(h+A) - g_0/(h+AN) + Σ_{i=1}^{N-1} g_i (1/(h+A(N-i+1)) - 1/(h+A(N-i))).      (3.1)
```
If `|g_i|≤G`, then the absolute value is at most `2G/(h+A)`, and equality is attained by `g_0=...=g_{N-1}=-G`, `g_N=+G`.

**Proof.** Expand the left side, shift the first sum to `i=j+1`, and collect the `g_N` and `g_0` endpoints; `Σ_{i=1}^{N-1}|1/(h+A(N-i+1))-1/(h+A(N-i))|=1/(h+A)-1/(h+AN)`. Then `G[1/(h+A)+1/(h+AN)+1/(h+A)-1/(h+AN)]=2G/(h+A)`. ∎

**Consequences.** A sequence shift `c2(j)→c2(j)+(g_{j+1}-g_j)` is invisible to `B_eff` and shifts `e_N` by `O_h(1)` with exact sharp constant `2G/(h+A)`. This is the elementary content of the tail-coordinate/`s(R)/u` coboundary and scheme covariance; it isolates that history dependence of `B_eff` must come from a non-coboundary component (visible fixed/neutral mode or recent-weight anomaly), not from bounded coordinate changes. All downstream statements in prior reports remain consistent.

---

## 4. Theorem 3 / Counterexample - autonomous shift pathology (`PROVED` finite orbit; `COUNTEREXAMPLE` in compact autonomous continuous dynamical class)

**Construction.** Let `X={0,1}^{N_0}` with product topology (compact Cantor space), `σ` the left shift `(σω)_j=ω_{j+1}` (continuous), and `c(ω)=ω_0` (continuous). For a one-sided infinite sequence, `c(σ^jω)=ω_j`.

Choose `N_k=4^k` and `L_k=⌊N_k/k⌋`, `k≥1`, and define `ω*_j=1` iff `j∈[N_k-L_k,N_k-1]` for some `k`; let `ω'` be the all-zero sequence.

**Claim.** With `h=1,A=1` (equivalently any fixed `h,A>0` up to constants):
1. The ordinary Cesàro mean `(1/N)Σ_{j<N} c(σ^jω*) → 0`; likewise for `ω'`.
2. Along `N=N_k`, `H_N(c∘ω*)/S_N → 1`; along `N=N_k+2L_k`, `H_N/S_N ≤ (17/18)/(k/4) → 0`.
3. Hence `B_eff(ω*)` does not exist (limsup `1`, liminf `0`), while `B_eff(ω')=0`; both orbits have the same ordinary Cesàro/Birkhoff average `0`.

**Proof (elementary bounds; finite checks in `checks.py` §G).**
(1) The blocks are disjoint and ordered (`N_k+2L_k < N_{k+1}` for `k≥1`; verified for `k≤7`, and `L_k≤N_k/k`, `N_k=4^k`). Up to `N=N_K`, total ones `≤Σ_{k≤K}N_k/k≤(4/3)N_K/K`; divide by `N_K` gives `≤4/(3K)→0`.

(2) At `N=N_k`, the terms with `m=N-j∈[1,L_k]` all have `j∈[N_k-L_k,N_k-1]`, so
`H_{N_k}≥Σ_{m=1}^{L_k}1/(1+m)≥∫_1^{L_k+1}dx/(1+x)=log((L_k+2)/2)~log N_k`, while `S_{N_k}≤1+log N_k`; hence `liminf` of the ratio along `N_k` is at least `1` (and at most `1` since `H_N≤S_N` for `f≤1`). So `H_N/S_N→1` along `N_k`.
At `N=N_k+2L_k`:
- spike-`k` terms have `m=N-j∈[2L_k+1,3L_k]`; sum `≤L_k/(2L_k)≤1/2`;
- earlier spikes have `j≤N_{k-1}=N_k/4`; total ones `≤Σ_{i<k}N_i/i≤N_k/3`; each denominator `m≥N-N_{k-1}≥3N_k/4`; contribution `≤(N_k/3)/(3N_k/4)=4/9`;
- no later spikes occur before `N`.
Thus `H_N≤17/18<1`, while `S_N≥floor(log_2 N)/4≥k/4` (dyadic grouping `Σ_{m=2^{r-1}+1}^{2^r}1/(1+m)≥2^{r-1}/(1+2^r)≥1/4`), so `H_N/S_N≤(17/18)/(k/4)→0`. This proves (2) and (3). ∎

**Meaning.** `B_eff` is the recent-weighted harmonic transform, not a Banach/Cesàro limit: sparse blocks of density `O(1/k)` at scales `4^k`, of logarithmic length `log L_k~log N_k`, drive the weighted average to `1` at their endpoints and to `0` in between, while the time average is `0`. This refutes in the autonomous compact continuous class:
- “existence of a Cesàro/Birkhoff average ⇒ existence of `B_eff`”;
- “equal invariant/empirical average across histories ⇒ equal `B_eff`”;
- any proof strategy that treats `B_eff` as a function of the invariant measure alone.
It does not contradict the conditional contraction/attractor theorems (which assume tail convergence to a fixed point or spectral exclusion): in those classes `c_2(F^j x)→c_2(R_*)` pointwise, and pointwise convergence does force `B_eff=c_2(R_*)` (split at `N/2`). It sharpens the residual list: actual Wilson history independence needs either convergence/attractor structure or an explicit non-neutral/oscillation bound, not merely ergodic averaging.

---

## 5. Sharp Cauchy-min constant on the inner polydisc (`PROVED`)

**Lemma (Schwarz-Pick / Blaschke sharp constant).** Let `f` be holomorphic in two variables on the bidisc `|z_1|,|z_2|<R`, and suppose for `j=1,2` and all `|z|<R`,
`|∂_{z_j}f(z)|≤M e^{-δ a_j}` (`M,δ>0`, `a_j≥0`). Then for `|z_1|,|z_2|≤r:=R/2`,
```
|∂_1∂_2 f(z)| ≤ (M/(R(1-(r/R)^2))) e^{-δ max(a_1,a_2)}
              = (4M/(3R)) e^{-δ max(a_1,a_2)}                                      (5.1)
             ≤ (4M/(3R)) e^{-(δ/2)T({b_1,b_2}∪F)}.
```
The constant `4/(3R)` is sharp: take `g(w)=M(a-w/R)/(1-a w/R)` with `a=1/2` and `f(z_1,z_2)=z_1 g(z_2)` (or the one-variable primitive `∫ g` in the repeated variable). On `|w|=R`, `|g|=M` by the exact identity `|a-w/R|^2=|1-a w/R|^2` when `|w/R|=1`, and `|g'(R/2)|=M/(R(1-a^2))=4M/(3R)`.

**Proof.** For fixed `z_1`, `g(z_2)=∂_1 f(z_1,z_2)` maps the disc of radius `R` into the disc of radius `M e^{-δa_1}`; the Schwarz-Pick derivative bound at `|z_2|≤R/2` gives `|∂_2 g(z_2)|≤M e^{-δa_1}/[R(1-1/4)]`. Interchanging variables gives the minimum, i.e. `e^{-δ max(a_1,a_2)}`. The tree inequality `max(a_1,a_2)≥T({b_1,b_2}∪F)/2` for `F≠∅` was checked in prior reports and rechecked on a `3×3` grid here. ∎

**Application to `(LOC2*)`/`(O4c)` (`PROVED` constant improvement).** In a prior report §4.4/a prior report §4 the input single-derivative bound holds on `D_{r_0/2}` (`R=r_0/2`) and the output is needed on `D_{r_0/4}=D_R/2`. Lemma 5.1 gives constant `4M/(3R)=8M/(3r_0)` instead of a prior report’s `4M/r_0` (simple Cauchy on `ρ=r_0/4`) and a prior report’s `8M/r_0`. Thus the `A_0` absorbed in `(L2*)` for `p=2` improves by a factor `3` (relative to a prior report) / `3/2` (relative to a prior report); exponents, torus-split powers and all `(O4c)` conclusions are unchanged. The the prior campaign review’s open interval `[1/R,4/(3R)]` for the uniform `D_{R/2}` constant is resolved at the upper endpoint `4/(3R)` (sharp, exact rational Blaschke extremal in `checks.py` §D).

---

## 6. Certified exact checks and reconciliation (`PROVED` arithmetic/combinatorics)

Run from `the working archive`: `python3 checks.py` → `checks.log` **SUMMARY PASS=67 FAIL=0**; writes `table_constants.csv`, `table_wick.csv`.

- **Constants (`checks.py` §A).** Machin alternating-series rational enclosures for `π` (width `<10^-70`, bracket inside `(3.141592653589793, 3.141592653589794)`) and atanh-series for `ln 3, ln 5, ln 13` give exact intervals:
  `c_G=11/(3π²)∈(0.3715110066,0.3715110068)`, `c_*=17/(3π⁴)∈(0.0581738994,0.0581738995)`, `γ₂=51/121`, `B_L/A_L=17/(11π²)∈(0.156587283810,0.156587283811)` (rejecting the stale half-value `17/(22π²)`), `A_L(3)≈0.408146557324`, `B_L(3)≈0.063910560808`, `B_L(13)∈(0.149213105997,0.149213105999)`, exact `149/1000<B_L(13)<3/20`, strict `B_L(3)<B_L(5)<B_L(13)`, interval overlap `c_G²γ₂=c_*`. These agree with prior reports.
- **Wick combinatorics (`checks.py` §B).** Brute-force perfect matchings reproduce `23` pairings (`1,3,1,3,15`), all connected, `9` one-cross + `6` three-cross `vvCCC` pairings, `463` product-rule monomials (`4+27+9+48+375`), `101` same-factor and `362` distinct-factor assignments, exact `(m,n)` distribution `{(2,2):4,(3,4):27,(3,2):9,(4,4):48,(5,6):375}` (counts weighted by pairings), and `23·25=575≤1024`. Confirms prior reports; no conflict.
- **Tree inequality (`§C`).** On the `3×3` grid with exact Steiner length by subset enumeration: `T` of opposite corners is `4`; `T({b1,b2}∪F)≤T({b1}∪F)+T({b2}∪F)` holds for all `729` singleton-`F` and `48` pair-`F` configurations tested; fails at `F=∅` (`4>0+0`); worst-case halving `U=2max=2` attained (`F=center`, `b1,b2` opposite neighbors).
- **Blaschke extremal (`§D`).** Exact algebra `|a-w|²-|1-aw|²=(1-a²)(1-|w|²)`; derivative value `(1-a²)/(1-a²)²=4/3` at `a=1/2`; sharp `8/(3r_0)<4/r_0`.
- **Coboundary (`§E`).** Exact identity and bound for `N=1,2,5,10`, equality at `N=3,7`.
- **Monotone inequalities (`§F`).** Exact `Fraction` lower/upper bounds for `δ_j=1/(j+1)^p`, `p=1,2,3`, `N<40`; exact rational check `N≤(N/2+1)^2` for `N=4..199`; float illustration `δ_j=1/√log(j+2)` growth.
- **Autonomous counterexample (`§G`).** Disjoint ordered blocks, density bound `≤2/k`, lower ratio `≥0.08` at `N_k`, exact `H_N≤17/18` at `N_k+2L_k`, and `ln4<2` certified by rational atanh interval.
- **Scheme covariance (`§H`).** Exact truncated Laurent inversion on rational sample `(A,B,C,c0,c1)=(3/7,-5/11,13/5,2/3,-4/9)` gives `A'=A`, `B'=B`, `C'=C+B c_0-A c_1` through `v^{-2}` (confirms a prior report erratum `C'=C+Bc_0-Ac_1`, rejecting the stale `C+Bc_0-Ac_1` sign/coefficient variants).
- **Neutral/Jordan identities (`§I`).** `λ=-1` weighted transient bounded `<1/50` at `N=100,400`; Jordan `λ=1` size-2 `c2_j=j(j-1)/2` weighted sum positive and superlinear (`S_40/S_20>4`), agreeing with a prior report.

---

## 7. Consumer bridge and exact residual for C16/L10

| Result | Consumer / downstream | Exact effect |
|---|---|---|
| Theorem 1 monotone iff `H_N(δ)` bounded ⇔ `δ_N log N=O(1)`; `δ→0 ⇒ B_eff=B_L` | L10 pining / `B_eff≤B_L`/`B_eff=B_L` | `B_eff=B_L` alone does not bound `e_N-(B_L/A)log N`; a monotone excess `1/√log j` has `B_eff=B_L` but divergent residual `~√log N`. Actual Wilson pinning needs bounded weighted residual or `δ_N log N=O(1)`. |
| Coboundary stability (sharp `2G/(h+A)`) | Scheme covariance, tail coordinate changes, `s(R)/u` | Bounded coboundaries are invisible to `B_eff` and only shift `e_N` by `O_h(1)`; history dependence must come from non-coboundary/visible modes. |
| Autonomous shift pathology | History independence proofs, invariant-measure arguments | Equal ordinary Birkhoff/Cesàro averages do not imply equal/existing `B_eff`; measure-only/ergodic arguments are insufficient in the autonomous compact continuous class. |
| Sharp `8M/(3r_0)` Cauchy-min on `D_{r0/4}` | `(LOC2*)` p=2, `(O4c)` kernel bound | Improves `A_0` by factor `3` (vs a prior report) / `3/2` (vs a prior report); leaves `δ_1^{(2)}=δ_0/2`, torus exponents and all conditional implications unchanged. |
| Exact checks (constants, `23/463`, tree, `F=∅`, scheme covariance) | `(O4b+)`, `(O4c)` 23/463 bookkeeping, consumer constants | Independent certification with no errata found; confirms prior reports values. |

**Remaining actual-Wilson OPEN items (exact, unchanged):**
1. Printed-source discharge of `(W),(H),(A),(TL),(B5')` for `(LOC2*)`; `(O4c)` print-only remains `OPEN`/`PROOF SKETCH WITH GAPS` (our conditional agreement with prior reports stands).
2. Actual tail contraction/invariant ball, visible-neutral-mode exclusion (`λ=1`, unit-circle quadratic channels), and attractor `R_*` control for the Balaban/Smith 4D tail map; `c2^∞=B_L` and `B_eff=B_L` remain `OPEN` even conditionally at the 4D level.
3. Bounded weighted residual `Σ_{j<N}(c2^{(N)}(j)-B_L)/u_j=O_h(1)` (or monotone `δ_N log N=O(1)`) and coefficient matching `c2(R_*)=B_L`; necessary and sufficient for bounded/two-sided pinning once the shooting decomposition is granted. Actual 4D values/signs remain unproved.

---

## 8. Reproducibility, labels, limits

**Reproduce:** from `the working archive`, `python3 checks.py` (pure stdlib; deterministic; all certificate arithmetic exact `Fraction`/int except one labelled float illustration and one float check of `log N≤2log(N/2+1)` plus an exact rational substitute check). Output `checks.log` (`67 PASS / 0 FAIL`), `table_constants.csv`, `table_wick.csv`.

**Label table:**
| Item | Label |
|---|---|
| Theorem 1 monotone forcing iff and `B_eff=B_L` vs bounded residual | `PROVED` (exact sequence theorem) |
| Theorem 2 coboundary identity and sharp norm | `PROVED` |
| Autonomous shift counterexample (`N_k=4^k`, `L_k=⌊N_k/k⌋`) | `PROVED` construction / `COUNTEREXAMPLE` to ergodic-mean-only implications in compact autonomous continuous class |
| Sharp `4/(3R)` Cauchy-min and Blaschke extremal | `PROVED` |
| `23/463/101/362`, constants, tree, `F=∅`, scheme covariance checks | `PROVED` exact arithmetic/combinatorics |
| `(LOC2*)⇒(O4c)` conditional on `(W),(H),(A),(TL),(B5')` | `PROVED-CONDITIONAL` (unchanged; agrees with P1/E threads) |
| Actual 4D Wilson `(O4c)` print-only, `c2^∞=B_L`, history independence, `B_eff=B_L`, mass gap | `OPEN` |

**Limits / non-claims.** Theorems 1-2 are statements about the deterministic weighted shooting functional, not about the actual 4D Balaban/Smith RG map without the named inputs. Theorem 3 is a counterexample in an abstract compact autonomous continuous dynamical system (one-sided full shift), not a construction of a gauge-invariant 4D Wilson RG step, and does not contradict conditional contraction/attractor theorems. The Blaschke result is an abstract holomorphic extremal for the base-factor class and does not independently prove `(LOC2*)` or improve the exponent `δ_0`. No breakthrough, Clay, or mass-gap claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
