# Boundary cases and counterexamples for the (CB0)/(CB1)/(UCA) bridges

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (abstract positive-partition class):** exact zero-action finite-box `(CB0)` support criterion. For a box-side set `B`, a scalar-stripped positive family with `log I_N(S)=0` on `B` and `D_N(S)=0` on `B` can violate `(R_0)` **iff `B∪2B ≠ N`** (i.e. some side `S*` lies outside `B∪2B`). If `B∪2B=N`, then `I=0` on `B` and `D=0` on `B` force `I(2S)=0` for all `S∈B`, hence `I≡0` and `D≡0`, so `(R_0)` holds with `C_0=0`. This **refutes the cofinite-limit subclaim** of the predecessor X3 report Prop. 4: `B={n≥2}` is cofinite with `B∪2B=B≠N` and admits an explicit bounded `G_N∈[0,1/16]` witness with `D_N(1)∈{0,1}` alternating, violating `(R_0)` for every `C_0`. Cofiniteness is neither necessary nor sufficient; the criterion is algebraic (`B∪2B=N`).
  2. **PROVED (abstract positive-partition class):** if only `D_N=0` on `B` is imposed (no zero-action restriction on `B`), separation holds for **every proper `B⊊N`**; if `B=N`, `D≡0` and `(R_0)` holds trivially. Explicit nested-doubling ("ancestor-chain") witness for `B=N\{2}`.
  3. **PROVED (abstract positive-transfer class):** sharp gap-multiplicity-purity CB1 theorem. For a terminal normalized positive transfer spectrum with at most `M` excited eigenvalues and normalized gap `≥b` at time `T` (`y:=e^{-bT}`), the maximal purity `ψ=2log(1+s)−log(1+q)` is
     `Ψ_M(y)=2log(1+M y)−log(1+M y²)`,
     attained by `M` equal excited weights `r_i^T=y`. With box-log budget `C`, the fine trace bound `X_f≤x=1/8192` holds for every compatible final spectrum **iff** `Ψ_M(y)+C≤g(x)=2x−ε_c`. Equivalently, for `θ=g(x)−C>0`, `M≤z_+(θ,y)/y` where `z_+` is the positive root of `z²+(2−e^θ y)z+1−e^θ=0`. This repairs the gap parenthetical exactly: `M=2,bT=10` passes the old X-gap criterion (`X_c≈9.08×10⁻⁵<x`) but fails the sharp CB1 condition at `C=1/4097` (`Ψ₂≈1.8159×10⁻⁴`, `Ψ₂+1/4097≈4.2567×10⁻⁴>g(x)`), with explicit final rank-one witness `y_f=1/8190` (`X_f>x`, `|ψ_f−ψ_c|≈6.258×10⁻⁵≤1/4097`).
  4. **PROVED (abstract positive-transfer class):** sharp mixed-observable terminal theorem. If terminal coarse data satisfy `s_c=Σ r_i^T≤S` and `q_c=Σ r_i^{2T}≥η` (`0≤η≤S²`), then `sup ψ_c=2log(1+S)−log(1+η)`. With budget `C`, final `X_f≤x` is guaranteed **iff** `2log(1+S)−log(1+η)+C≤g(x)`. In X-form (`X_c≤x−δ`, feasible `η≤(e^{x−δ}−1)²`), the exact allowed budget is
     `C_max(δ,η)=2δ−ε_c+log(1+η)`;
     the purity floor `η` buys exactly the additive budget `log(1+η)`, and `η=0` recovers the sharp X-form threshold of the predecessor X3 report Theorem 2. Certified: `δ` at `S=x` gives `C_max(S=x,η=0)<0` and `C_max(S=x,η=10⁻⁸)∈(9.996×10⁻⁹,9.997×10⁻⁹)`.
  5. **COUNTEREXAMPLE / ERRATUM (abstract positive-partition class):** the predecessor X3 report Prop. 4's sentence that cofinite `B` marks the exact limit of the disjoint-orbit construction is false as written; its sufficient condition (infinitely many doubling orbits outside `B∪2B`) is non-sharp, replaced by the exact criterion above. All the predecessor X3 report Theorems 1-2 remain valid and are special cases of Claim 4 (respectively the ψ-form theorem).
  6. **Re-certification (abstract model):** literal `(UCA)` counterexample `D=256 log(1.01)=2.547284698…>2/137` and common-activity `D=0` identity re-certified; no new `(UCA*)` counterexample is found. Actual 4D SU(2) Wilson `(CB0)/(CB1)/(UCA*)/(UPT)/(R_p)/E/mass gap` remain **`OPEN`**.
- **Scope:** exact positive-transfer/positive-partition-function algebra; abstract positive-partition and positive-transfer countermodels only. **Not actual 4D SU(2) Wilson theorems or counterexamples.**
- **Constants:** `x=1/8192`, `ε_c=log(1+(e^x−1)²)=1.49029802017345881963…×10⁻⁸`, `g(x)=2x−ε_c=2.44125722019798265412…×10⁻⁴`, `g(x)−1/4097=4.46871162…×10⁻⁸`, `y=e^{-10}=4.539992976248485…×10⁻⁵`, `Ψ₂(y)=1.815873526273…×10⁻⁴`, `Ψ₃(y)=2.723748464157…×10⁻⁴`, `C_max(S=x,η=10⁻⁸)=9.996968394…×10⁻⁹`, `C_max(S=x,rank-one)=1.489812953…×10⁻⁸`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log`.
- **One-line public summary:** exact boundary theorems and explicit counterexamples for the (CB0) box-support criterion, the sharp gap-multiplicity-purity CB1 threshold, and the mixed-observable CB1 budget; cofinite is not the finite-box boundary.
- **Opening / seed exploited:** the predecessor X3 report Proposition 3 (gap parenthetical), Proposition 4 (finite-box `(CB0)` support), Theorems 1-2 (sharp CB1 threshold); the sharp B°/M° transfer-envelope report exact `ε_c` and positive-transfer envelope; the finite-box (CB0) separation report Theorem 4 prime-coordinate `(CB0)` separation; the constructive-RG common-specification report D2/D5 `(UCA*)/(CB0)/(CB1)`; the consumer-bridge report §5.3.
- **Ledger item moved:** `C15-L5` (`(CB0)/(CB1)/(UCA)` exact bridges and background-seed requirements) - exact zero-action support criterion, refutation of the cofinite-limit claim, exact gap-multiplicity-purity CB1 threshold with failure witness, and exact mixed `(S,η)` budget. Actual-Wilson leaves remain `OPEN`.

---

## 1. Setting and exact positive-transfer identities

Let `T≥1` and let the normalized positive trace-class transfer operator have simple top eigenvalue `1` and excited eigenvalues `r_i∈[0,1)`, `i=1,…,M` (finite `M` or `M=∞`). Put
\[
x_i:=r_i^T,\qquad s:=\sum_i x_i,\qquad q:=\sum_i x_i^2,\qquad
X:=\log(1+s),\quad X^{(2)}:=\log(1+q),
\]
\[
\psi:=2\log(1+s)-\log(1+q)=2X-X^{(2)},\qquad
x:=\frac1{8192}.
\tag{1.1}
\]
Positivity gives `0≤q≤s²` and `ψ≤2X`; the rank-one lower envelope is
\[
g(u):=2u-\log\!\bigl(1+(e^u-1)^2\bigr),\qquad g(X)\le\psi\le 2X,
\tag{1.2}
\]
with `g` strictly increasing on `[0,\log 2]` and
\[
\varepsilon_c:=2x-g(x)=\log\!\bigl(1+(e^x-1)^2\bigr)=1.4902980201734588\ldots\times10^{-8},
\quad g(x)=1/4096-\varepsilon_c.
\tag{1.3}
\]
The approximate-RG box-log telescope gives, for terminal coarse purity `ψ_c`, fine purity `ψ_f`, and box-error budget
\[
C:=\sum_r(2\varepsilon_{r,1}+\varepsilon_{r,2}),\qquad
|\psi_f-\psi_c|\le C.
\tag{1.4}
\]
The target is `X_f≤x` (one-box trace bound); `E` enters only through the named strong-coupling/terminal-landing bridge and is not an actual-Wilson conclusion here.

---

## 2. Sharp gap-multiplicity-purity theorem and exact CB1 threshold

### 2.1 Extremal purity with finite multiplicity and gap

> **Proposition 1 (`PROVED`, abstract positive-transfer class).** Let `0≤x_i≤y<1` for `i=1,…,M`, `s=Σx_i`, `q=Σx_i²`. Then
> \[
> \psi=2\log(1+s)-\log(1+q)\ \le\ \Psi_M(y):=2\log(1+My)-\log(1+My^2),
> \tag{2.1}
> \]
> with equality iff `x_1=…=x_M=y`. Moreover `Ψ_M(y)` is strictly increasing in `M` and in `y`.

**Proof.** By Cauchy-Schwarz `q≥s²/M`. Since `ψ` decreases in `q` and increases in `s`,
\[
\psi\le 2\log(1+s)-\log\!\bigl(1+s^2/M\bigr)=:h_M(s).
\]
Differentiating,
\[
h_M'(s)=\frac{2}{1+s}-\frac{2s}{M+s^2}
=\frac{2(M-s)}{(1+s)(M+s^2)}\ge0\quad(0\le s\le M).
\]
Also `s≤My<M`, so `h_M` is strictly increasing on `[0,My]`; hence `h_M(s)≤h_M(My)=Ψ_M(y)`. Equality requires `s=My` and `q=s²/M=My²`, i.e. all `x_i=y`. ∎

**Interpretation.** `x_i=r_i^T≤e^{-bT}=:y` is exactly normalized transfer gap `≥b` at time `T` with at most `M` excited eigenvalues. Thus Proposition 1 gives the sharp purity bound under the gap parenthetical, not merely the trace bound `X≤log(1+My)` of the predecessor X3 report Prop. 3.

### 2.2 Exact CB1 gap-multiplicity theorem

> **Theorem 2 (`PROVED` in the abstract positive-transfer class).** Fix `T≥1`, `b>0`, `M≥1`, `y=e^{-bT}`, `C≥0`. Assume the terminal coarse spectrum has at most `M` excited eigenvalues and normalized gap `≥b`, the box-log budget is `C`, and `C` is realized as in (1.4). Then every compatible final positive-transfer spectrum satisfies `X_f≤x` **if and only if**
> \[
> \Psi_M(e^{-bT})+C\ \le\ g(x)=2x-\varepsilon_c.
> \tag{2.2}
> \]
> Equivalently, for `θ:=g(x)−C>0`, write `z:=My`. Then (2.2) is
> \[
> \frac{(1+z)^2}{1+zy}\le e^\theta
> \iff z^2+(2-e^\theta y)z+(1-e^\theta)\le0,
> \tag{2.3}
> \]
> whose unique positive root is `z_+(θ,y)`; hence the sharp maximal multiplicity is
> \[
> M_{\max}(\theta;b,T)=\frac{z_+(\theta,e^{-bT})}{e^{-bT}}.
> \tag{2.4}
> \]
> For small `θ` and `y`, `M_{\max}\sim (\theta/2)e^{bT}`. If `θ<0`, no nonempty terminal spectrum satisfies the guarantee.

**Proof of sufficiency.** By Proposition 1, `ψ_c≤Ψ_M(y)`. By (1.4), `ψ_f≤ψ_c+C≤Ψ_M(y)+C≤g(x)`. If `X_f>x`, then since `g` is increasing on `[0,\log 2]`, either `X_f≤\log 2` gives `g(X_f)>g(x)` contradicting `g(X_f)≤ψ_f`, or `X_f>\log 2` gives `ψ_f≥X_f>\log2>g(x)`. Hence `X_f≤x`.

**Proof of necessity.** Suppose `Ψ_M(y)+C>g(x)`. Pick `ψ_f∈(g(x), Ψ_M(y)+C)` with `ψ_f>g(x)` (if `g(x)≥\log2` this is vacuous; here `g(x)<2x<\log2`). Choose a final positive spectrum with `X_f>x` and purity `ψ_f'∈(g(x), min(ψ_f, Ψ_M(y)+C))` within any prescribed `δ>0`; this is possible because attainable `ψ` values with `X>x` contain an interval `(g(x), log2)` via rank-one excited weights (`g(X)` continuous increasing from `g(x)` to `log2`), and values above via many equal tiny weights (`ψ=2X−O(1/N)` with `X=ψ/2>x`). Choose `ψ_c:=max(0,ψ_f'−C)`. Then `ψ_c≤Ψ_M(y)`; by continuity and strict monotonicity of `t↦Ψ_M(ty)` from `0` to `Ψ_M(y)`, there exists `t∈[0,1]` such that the terminal spectrum with `M` equal weights `x_i=ty` has exact purity `ψ_c` (with `t=0` for the empty terminal spectrum). Then `|ψ_f'−ψ_c|≤C`. As in the predecessor X3 report Theorem 1, choose the top-eigenvalue shift `a=−ΔX^{(2)}/2` so that `ε_2=0` and `2ε_1=|Δψ|≤C`; all budget hypotheses hold while `X_f>x`. ∎

**Certified boundary witness (`checks.py` S1).** Take `b=1,T=10` (`y=e^{-10}`), `M=2`, `C=1/4097`. The old trace-gap criterion of the predecessor X3 report Prop. 3 passes: `2≤(e^x−1)e^{10}` (ratio `0.743787<1`, `X` bound holds). But
\[
\Psi_2(e^{-10})=1.815873526273\ldots\times10^{-4},\qquad
\Psi_2(e^{-10})+\tfrac1{4097}=4.256683875\ldots\times10^{-4}>g(x)=2.441257220\ldots\times10^{-4}.
\]
An explicit final rank-one spectrum with excited weight `y_f=1/8190` has `X_f=\log(1+y_f)>x` and `ψ_f=g(X_f)` with `ψ_f−ψ_c=6.258308…×10⁻⁵≤1/4097`, so `(CB1)`'s one-box trace conclusion fails while all gap/multiplicity and budget hypotheses hold. At `M=3`, `Ψ_3(e^{-10})=2.723748464…×10⁻⁴>g(x)` even with `C=0` and `X_c` already exceeds `x`. Thus `M=2` is the exact threshold at `bT=10, T=10` for `C=0`; any `C≥g(x)−Ψ_2(e^{-10})≈6.25×10⁻⁵` breaks it. This repairs the gap alternative exactly.

---

## 3. Sharp mixed-observable terminal theorem and purity floor

> **Theorem 3 (`PROVED` in the abstract positive-transfer class).** Suppose terminal coarse data satisfy
> \[
> s_c=\sum_i x_i\le S,\qquad q_c=\sum_i x_i^2\ge \eta,
> \qquad 0\le\eta\le S^2,
> \tag{3.1}
> \]
> and the box-log budget is `C≥0`. Then `sup ψ_c=2\log(1+S)−\log(1+\eta)`, and every compatible final spectrum satisfies `X_f≤x` **if and only if**
> \[
> 2\log(1+S)-\log(1+\eta)+C\ \le\ g(x)=2x-\varepsilon_c.
> \tag{3.2}
> \]
> If `η>S²` the terminal class is empty (vacuous, analog of the `δ>x` branch).

**Proof.** Since `ψ=2log(1+s)−log(1+q)` is increasing in `s` and decreasing in `q`, (3.1) gives `ψ_c≤2log(1+S)−log(1+η)`. Sufficiency is immediate as in Theorem 2. Sharpness: when (3.2) fails, the pair `(S,η)` is approachable by finite spectra with `s→S`, `q→η` (equal weights with `N≈S²/η` approximate `q=s²/N`, and arbitrary `η∈(0,S²]` is a limit); choose a terminal spectrum in the class with `ψ_c+C>g(x)`, then a final spectrum with `X_f>x` and `|ψ_f−ψ_c|≤C` as in Theorem 2, using the box-error realization with cost `|Δψ|`. ∎

**X-form corollary.** Taking `S=e^{x−δ}−1` (terminal `X_c≤x−δ`) and feasible `η≤S²`,
\[
X_f\le x\ \text{for all compatible final spectra}
\iff C\le C_{\max}(\delta,\eta):=2\delta-\varepsilon_c+\log(1+\eta),
\tag{3.3}
\]
with the vacuous branch `δ>x` as in the predecessor X3 report Theorem 2. Thus the sharp X-form threshold is unchanged at `η=0`, and a terminal purity/second-moment floor `η` adds exactly `log(1+η)` to the allowed box budget. The rank-one case `η=S²` gives `C_{\max}=2δ−ε_c+\log(1+(e^{x−δ}−1)^2)`; at `δ=0` this is `C_{\max}=0`, and at `S=x` one has `C_{\max}=1.489812953…×10⁻⁸` versus `C_{\max}(η=0)<0`.

**Certified values (`checks.py` S2).** With `S=x=1/8192`,
\[
2\log(1+x)-\log(1+10^{-8})=2.441157250514\ldots\times10^{-4},
\quad C_{\max}(x,10^{-8})=9.996968394\ldots\times10^{-9}>0,
\]
so `C=5×10⁻⁹` holds and `C=2×10⁻⁸` fails; for `η=0`, `C_{\max}(x,0)≈−3.032×10⁻¹²<0` (fails even at `C=0`), confirming the predecessor X3 report Theorem 2's boundary. This also identifies the background-seed budget: any certified lower bound on the terminal second moment (`q_c≥η`, or a reference purity floor) enters additively as `log(1+η)`; absent such a seed bound one must use `η=0`.

---

## 4. Exact `(CB0)` support boundaries

Use the abstract positive-partition representation of the finite-box (CB0) separation report/the predecessor X3 report:
\[
\log Z_N(S)=v_N S^4+\log I_N(S),\qquad
D_N(S)=16\log Z_N(S)-\log Z_N(2S)=16\log I_N(S)-\log I_N(2S),
\tag{4.1}
\]
with `v_N` independent of the side `S`, `I_N(S)>0`, `G_N(S):=\log I_N(S)`. `B` is a set of positive integer box sides.

### 4.1 Exact zero-action criterion

> **Theorem 4 (`PROVED`, abstract positive-partition class).** Consider the zero-action class on `B`: `G_N(S)=0` for all `S∈B` and all `N`, and `D_N(S)=0` for all `S∈B` (so `(CB0)` holds trivially on `B`, with `X=0≤1/8192` on the listed boxes).
> 1. If `B∪2B=N`, then `I_N(S)=1` for every `S∈B` and `D_N(S)=0` force `I_N(2S)=1` for every `S∈B`, hence `I_N≡1` on `B∪2B=N` and `D_N≡0` identically. Then `(R_0)` holds with `C_0=0`.
> 2. If `B∪2B≠N`, choose `S*∉B∪2B` and set `G_N(S*)=a_N` with any bounded nonzero sequence `a_N` (e.g. `a_N=1/16` for `N` even, `0` for `N` odd), and `G_N(S)=0` for all `S≠S*`; put `v_N=0`. Then `D_N(S)=0` for every `S∈B`, `G_N∈[0,1/16]` is bounded (`o(S⁴)`), yet `D_N(S*)=16 a_N` oscillates `0,1`, so `D_{K+1}(S*)−D_K(S*)=±1` for all `K`, and `(R_0)` fails at side `S*` for every finite `C_0` (since `1>C_0 S*^0 x_K` for large `K` for any rate `x_K→0`, e.g. `x_K=3^{-K}`).

**Proof.** (1) For `S∈B`, `0=D_N(S)=16·0−G_N(2S)` gives `G_N(2S)=0`; hence `G_N=0` on `B∪2B=N`. Then `D_N≡0`. (2) For `S∈B`: `S≠S*` (as `S*∉B`) and `2S≠S*` (as `S*∉2B`), so `G_N(S)=G_N(2S)=0` and `D_N(S)=0`. At `S*`: `2S*≠S*`, so `G_N(2S*)=0` and `D_N(S*)=16a_N`. Also for `S=S*/2∈N` one has `S∉B` since `S*∉2B`, so no constrained side is affected. The alternation and `(R_0)` contradiction follow. ∎

**Corollary 5 (refutation of the cofinite-limit claim; `COUNTEREXAMPLE`).** the predecessor X3 report Proposition 4 states that cofinite `B` marks the exact limit of the finite-box separation. This is false as written: `B={n≥2}` is cofinite and `B∪2B=B≠N`; the profile above with `S*=1`, `G_N(1)=1/16` for even `N` and `0` for odd `N`, `G_N(S)=0` for `S≥2`, satisfies `D_N(S)=0` for every side `S≥2` and every `N`, has `G_N∈[0,1/16]` bounded, and makes `D_N(1)∈{0,1}` alternate. Hence `(R_0)` fails for every finite `C_0`, while all zero-action `(CB0)` data on the cofinite set `B` hold. Conversely, cofinite `B=N\{2}` satisfies `B∪2B=N` and is protected; a non-cofinite protected family is `B=N\{2^{2k+1}:k≥0}` (each missing `2^{2k+1}` is `2·4^k∈2B`). Thus cofiniteness is neither necessary nor sufficient; the exact algebraic boundary is `B∪2B=N`. the predecessor X3 report's "infinitely many doubling orbits outside `B∪2B`" is a valid but non-sharp sufficient condition.

### 4.2 Exact criterion when only `D_N=0` is constrained

> **Theorem 6 (`PROVED`, abstract positive-partition class).** If `(CB0)` on `B` is read only as `D_N(S)=0` for `S∈B` (no zero-action condition on `B`), then separation from `(R_0)` holds for **every proper** `B⊊N`. If `B=N`, then `D_N(S)=0` for all `S,N`, hence `(R_0)` holds with `C_0=0`.

**Proof.** `B=N` is immediate. For `B⊊N`, let `s_0:=min(N\B)` and write `s_0=2^k m` with `m` odd. Define `a_N∈{0,1/16}` alternating, and
\[
G_N(s_0)=a_N,\qquad G_N(s_0/2^j)=a_N/16^j\quad(1\le j\le k),\qquad G_N(S)=0\ \text{otherwise}.
\tag{4.2}
\]
All sides `s_0/2^j` (`j≥1`) are `<s_0`, hence in `B` by minimality. For `S=s_0/2^j∈B` (`1≤j≤k`), `16G_N(S)−G_N(2S)=16(a_N/16^j)−a_N/16^{j-1}=0`. For any other `S∈B`, neither `S` nor `2S` is on the chain (if `2S=s_0/2^j`, then `S=s_0/2^{j+1}<s_0` lies on the chain), so `D_N(S)=0`. At `S=s_0∉B`, `D_N(s_0)=16a_N−0` alternates `0,1`; `(R_0)` fails at `s_0`. Boundedness `G_N∈[0,1/16]` and positivity hold. For example `B=N\{2}` (`s_0=2,k=1`): `G_N(2)=a_N`, `G_N(1)=a_N/16`, `D_N(1)=16(a_N/16)−a_N=0`, `D_N(2)=16a_N` alternates `0,1`. ∎

**Certified checks (`checks.py` S3).** The script verifies the cofinite `B={n≥2}` witness for `N=2..11` and `C_0=1,10,100,10^6`; protected `B=N\{2}` and `B=N\{2,8,32,128}` cover finite windows; four explicit `B` sets (finite, two cofinite, sparse dyadic) find `S*∉B∪2B` and verify `D=0` on `B`, `D(S*)` alternating; the `D`-only `B=N\{2}` ancestor-chain witness verifies `D_N(1)=0` for all `N` and `D_N(2)` alternating.

---

## 5. `(UCA)`/`(UCA*)` re-certification

The literal fixed-scale `(UCA)` counterexample is re-certified exactly (`checks.py` S4): `n_0=2,a=1,θ_*=0.1≤a/4`, single-site activity `u=0.01` on the `n_0` torus and `0` on the `2n_0` torus satisfy both separate KP bounds (`u e^a≈0.0272<0.1`), yet
\[
D=16n_0^4\log(1+u)=256\log(1.01)=2.547284698\ldots>2/137=0.01459854\ldots
\]
(exact rational lower bound `256(1/100−1/20000)=2.5472>2/137`). With one common single-site activity on both tori, `Z_n=(1+u)^{n^4}` gives `D=(16n_0^4−(2n_0)^4)\log(1+u)=0` identically. Thus the fixed-reference/common-specification clause of `(UCA*)` is load-bearing; the predecessor X3 report's conclusion (no new `(UCA*)` counterexample; actual-Wilson `(UCA*)` `OPEN`) survives audit. The wrapping arithmetic `16+2^4=32` is the conservative combination constant; `17` requires `e^{-can}≤1/16` (unchanged).

---

## 6. Reproducibility and checks

All files are in this slot directory. Run:
```sh
python3 checks.py > checks.log
```
Pure Python 3 stdlib (`fractions`, `decimal`, `sys`), deterministic, reads no files. `checks.log` records **SUMMARY: PASS=64 FAIL=0**. Exact `Fraction` Taylor/alternating bounds certify every displayed inequality; `Decimal` (100-digit) values are display only. Sections:
- **S0:** `ε_c`, `g(x)`, exact slack `g(x)−1/4097>0`.
- **S1:** gap-multiplicity-purity extremum on a rational grid, `M=2` vs `M=3` at `bT=10`, old X-gap passage at `M=2`, sharp CB1 failure at `C=1/4097` with explicit final rank-one witness `y_f=1/8190`.
- **S2:** mixed `(S,η)` boundary at `S=x`, `η=10^{-8}`, `η=0`, rank-one `η=S²`; monotonicity in `s,q`.
- **S3:** cofinite `B={n≥2}` zero-action witness, protected `B=N\{2}` and `B=N\{2,8,32,128}`, generic `B∪2B` search, `D`-only ancestor-chain witness.
- **S4:** literal `(UCA)` counterexample, common-activity `D=0`, wrapping arithmetic `32`.

**Limits.** Every new positive theorem is exact algebra in the abstract positive-transfer or positive-partition class; every counterexample is a positive-partition/positive-transfer model. No actual 4D SU(2) Wilson `(CB0)/(CB1)/(UCA*)/(UPT)/(R_p)/E`, mass gap, or Clay statement is proved or refuted. No external source was used; no shared/public files edited.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
