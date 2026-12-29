# earlier report - Red-Team 3 (X3), Campaign C15: spectral-positivity and background-seed audit of the (CB0)/(CB1)/(UCA) bridges

## Integrator card

- **Exact claims / labels.**
  1. **COUNTEREXAMPLE (enlarged abstract positive-transfer class; not actual Wilson) to the CB1 sufficiency theorems of earlier report/earlier report.** The sharp `ψ`-form threshold `θ+C≤g(x)=2x−ε_c` and the X-form region `2δ−C≥ε_c` rely essentially on the hypothesis that the excited transfer eigenvalues are **nonnegative** (`r_i∈[0,1]`, equivalently a PSD/reflection-positive transfer operator in the relevant spectral sector). Dropping only spectral positivity while retaining entrywise-positive, self-adjoint, rational, finite-rank transfer matrices with simple Perron eigenvalue `1`:
     - For odd `T` (concrete `T=1`), explicit symmetric nonnegative `4×4` matrices give terminal `X_c≤x−δ`, final `X_f>x`, `|ψ_f−ψ_c|≤C`, `ψ_c≤θ`, while **both** safe conditions hold strictly: `θ+C<g(x)` (margin `1.226×10^{-6}`) and `2δ−C≥ε_c` (margin `1.85×10^{-7}`). Both earlier report Theorem 1 and Theorem 2 conclusions fail inside their claimed sufficient regions.
     - For even `T` (concrete `T=2`), explicit nonnegative `6×6` matrices with complex eigenvalues also violate both safe regions (`θ=0`, `C=10^{-6}`, `δ=x`); membership positivity alone does not save even `T` when the operator is not self-adjoint.
  2. **PROVED (enlarged real-symmetric class).** Exact parity dichotomy: for real self-adjoint signed spectra, the envelope `q≤s²` (hence `g(X)≤ψ≤2X`) survives verbatim for even `T` (since `r_i^T=|r_i|^T≥0`) and fails completely for odd `T`. For `T=1` at fixed `X>0`, the attainable `ψ` is the entire half-line `(−∞,2X)`; consequently **no pair `(θ,C)`** (even `C=0`, even `θ=0`) implies the CB1 one-box conclusion on this enlarged class.
  3. **PROVED (stated positive-spectrum class; robustness).** Unified two-margin finite-rank CB1 frontier: terminal constraints `X_c≤x−δ`, `ψ_c≤θ` and terminal rank `≤N` imply `X_f≤x` iff `C+min(θ,h_N(x−δ))≤g(x)` for `0≤δ≤x`, where `h_N=g_N` for finite `N` and `h_N=2X` for `N=∞`; this recovers earlier report Thm 1 (`θ+C≤g(x)`), Thm 2 (`2δ−C≥ε_c`) and earlier report's `C≤B_N(δ)` as boundary/rank cases. The sharp budget depends only on the **upper directional error** `C^+=sup(ψ_f−ψ_c)`; a lower-bound-only comparison never suffices.
  4. **COUNTEREXAMPLE / QUALIFICATION (gap alternative).** The "or gap `≥b`" equivalence `X(T)≤x ⇔ bT≥a_*+log M` in earlier report Prop. 3 fails under signed spectra (take the `2×2` nonnegative matrix with eigenvalues `1,−e^{-b}`: `X(T)=log(1−e^{-bT})<0≤x` for every `b>0`, contradicting the threshold for small `bT`), while the safe inequality `X(T)≤log(1+M e^{-bT})` survives and still yields a valid sufficient condition.
  5. **ERRATA / qualifications (proof wording only; statements survive under their stated hypotheses).** (i) "Positivity gives `q≤s²`" in earlier report/earlier report must explicitly name nonnegative excited spectrum (PSD/reflection positivity); entrywise positivity alone does not imply it. (ii) earlier report Prop. 4 item 3 writes `3^K>17C_0` with rate `x_K=3^{-K}` for a general disjoint-orbit sequence `S_K`; the general statement is `S_K>17C_0`, `x_K=S_K^{-1}` (or choose `S_K=3^K` when it avoids `B∪2B`). (iii) earlier report Thm 1 necessity says for `ψ_f>log2` "any `X_f>x` with small enough `X_f` works"; positive spectra require `2X_f≥ψ_f`, so one must take `X_f≥ψ_f/2` (or `X_f=g^{-1}(ψ_f)` when `ψ_f≤log2`). No statement changes.
  6. **OPEN (actual Wilson).** Actual 4D SU(2) Wilson `(CB0)/(CB1)/(UCA*)/(UPT)/(R_p)/E` and the mass gap remain `OPEN`; nothing here proves or refutes the physical Wilson transfer spectrum is PSD or not.
- **Scope:** exact finite-dimensional nonnegative-matrix/positive-transfer algebra and abstract positive-partition statements. Not actual 4D SU(2) Wilson proofs or counterexamples.
- **Constants:** `x=1/8192`; `ε_c=log(1+(e^x−1)²)∈(1.4902980201734588×10^{-8},1.4902980201734589×10^{-8})`; `g(x)=2x−ε_c∈(2.441257220197982×10^{-4},2.441257220197983×10^{-4})`; `g(x)>1/4097`, slack `>4.4687×10^{-8}`. Odd witness: `s_c=1/16384`, `s_f=1/8190`, `q_c=(d_c²+2s_c²)/6` with `d_c=1/400`, `q_f=(d_f²+2s_f²)/6` with `d_f=3/1000`; certified `X_c≈6.103329×10^{-5}`, `ψ_c≈1.210237×10^{-4}`, `X_f≈1.220927×10^{-4}>x`, `ψ_f≈2.426804×10^{-4}`; `δ=6.1×10^{-5}`, `C=1.218×10^{-4}`, `θ=1.211×10^{-4}`. Even witness: `q_c=1/4`, `ψ_c=−log(5/4)≈−0.22314355`; `s_f=1/8100`, `X_f≈1.234492×10^{-4}>x`, `q_f=1/90^4+4(500154/10^6)^4`, `|ψ_f−ψ_c|≤10^{-6}`, `C=10^{-6}`, `δ=x`.
- **Files:** `the working archive/earlier report/REPORT.md`, `CLAIM.md`, `checks.py` → `checks.log` (pure Python 3 stdlib, deterministic, reads no files, **68 PASS / 0 FAIL**, 8 corruption tests).
- **One-line public summary:** The sharp (CB1) threshold and gap bridges require nonnegative/PSD excited transfer spectrum, not merely positivity-preserving transfer: explicit rational nonnegative matrices defeat the claimed safe regions at zero/tiny budget when spectral positivity is dropped, while a unified finite-rank two-margin frontier and directional-budget condition prove robustness inside the stated positive-spectrum class.
- **Opening / seed exploited:** earlier report accepted boundary theorems (`ψ`-form/X-form thresholds, gap alternative, finite-box `(CB0)` criterion, literal-`(UCA)` counterexample); earlier report finite-rank frontier `B_N(δ)`; earlier report §1-§2 positive-transfer envelope, `ε_c`, zero-budget `C=0` distinction; earlier report Thm 4 / earlier report §5.3 / earlier report Prop. 4 `(CB0)/(CB1)/(UCA)` bridges; `research/RG_CROSSOVER_ATTACK.md` §5; earlier report D1-D7 (`(UCA*)`).
- **Ledger item moved:** `C15-L5` (`(CB0)/(CB1)/(UCA)` exact bridges and background-seed requirements) - identifies the load-bearing spectral-positivity/reflection-positivity and background-reference hypotheses, supplies sharp rational counterexamples to the CB1 bridges inside claimed safe regions when spectral positivity is dropped, proves the exact parity/feasibility statement and a unified finite-rank two-margin frontier with directional-budget sharpness, and records proof-wording errata. Actual-Wilson leaves stay `OPEN`.

---

## 1. Setting and the load-bearing spectral-positivity hypothesis

Let `T≥1` and let `R` be a finite-dimensional (or trace-class) transfer operator normalized so its top eigenvalue is simple and equal to `1`, with excited eigenvalues `r_i`, `|r_i|<1`. Put
\[
Z_1=\operatorname{Tr}R^T=1+s,\qquad Z_2=\operatorname{Tr}R^{2T}=1+q,\qquad s=\sum_i r_i^T,\ q=\sum_i r_i^{2T},
\]
\[
X=\log Z_1,\qquad \psi:=2X-\log Z_2=2\log(1+s)-\log(1+q).
\tag{1.1}
\]
The positive-spectrum class used in earlier report/earlier report/earlier report further assumes `r_i∈[0,1]`. Under that assumption, `0≤q≤s²` (termwise `r_i^{2T}≤r_i^T` and squaring) and hence
\[
g(X):=2X-\log\!\bigl(1+(e^X-1)^2\bigr)\ \le\ \psi\ \le\ 2X,\qquad X\le\psi,\qquad g(x)=2x-\varepsilon_c,
\tag{1.2}
\]
with `x=1/8192`, `ε_c=log(1+(e^x−1)²)`. The whole CB1 threshold computation (earlier report §2, earlier report Thm 1-2, earlier report `B_N(δ)`) is built from (1.2).

**Where positivity enters.** "Positive trace-class transfer operator" (entrywise nonnegative `R≥0` with simple Perron root `1`) does **not** imply `r_i≥0`: `R≥0` may have negative or complex subdominant eigenvalues. The implication `q≤s²` requires
\[
r_i^T\ge0\quad\text{for all }i,
\tag{1.3}
\]
which holds for reflection-positive/PSD transfer operators (nonnegative spectrum) and, for real self-adjoint signed spectra, automatically when `T` is even (`r_i^T=|r_i|^T≥0`), but fails for odd `T` with negative eigenvalues and for complex eigenvalues. Thus earlier report/earlier report's phrase "positivity gives `q≤s²`" silently uses spectral positivity, not just preservation of positivity. Section 2 exhibits sharp rational witnesses.

---

## 2. Counterexample for odd `T`: symmetric nonnegative matrices defeat both CB1 safe regions

### 2.1 The elementary block

For `0<c<1` define the `2×2` symmetric nonnegative matrix
\[
B(c)=\frac12\begin{pmatrix}1-c&1+c\\[2pt]1+c&1-c\end{pmatrix},
\qquad \operatorname{spec}B(c)=\{1,-c\},\quad B(c)\ge0.
\tag{2.1}
\]
Indeed `tr B=1−c`, `det B=−c`, and `B(c)1=1`. For `0<p<1` put
\[
M(c,p):=\operatorname{diag}(B(c),\,p,\,p),
\qquad \operatorname{spec}M=\{1,-c,p,p\}.
\tag{2.2}
\]
`M(c,p)` is entrywise nonnegative, symmetric, has rational entries when `c,p∈Q`, and has simple top eigenvalue `1` (all other eigenvalues have modulus `<1`). For `T=1`:
\[
s=\operatorname{Tr}M-1=2p-c,\qquad q=\operatorname{Tr}M^2-1=c^2+2p^2.
\tag{2.3}
\]
Conversely, for any rational `s≥0` and `d>s`, setting
\[
c=\frac{d-s}{3},\qquad p=\frac{s+c}{2},\qquad q=\frac{d^2+2s^2}{6}
\tag{2.4}
\]
gives `2p−c=s` and `c²+2p²=q` **exactly** (verified symbolically in `checks.py` S1.1-S1.9). Conditions `0<c,p<1` hold whenever `0<d−s<3` and `0<s+c<2`, satisfied by all witnesses below. Crucially, `q=(d²+2s²)/6` is of order `d²/6`, arbitrarily larger than `s²`; the `q≤s²` envelope fails.

### 2.2 Rational witnesses inside both claimed safe regions

Take (`T=1`):
- **Terminal spectrum `M_c=M(c_c,p_c)`:** `s_c=1/16384`, `d_c=1/400`, so `c_c=(d_c−s_c)/3`, `p_c=(s_c+c_c)/2`, `q_c=(d_c²+2s_c²)/6`. Certified rational log bounds give
  `X_c=log(1+s_c)∈(6.10332936×10^{-5},6.10332937×10^{-5})`, `ψ_c=2X_c−log(1+q_c)∈(1.21023679×10^{-4},1.21023680×10^{-4})`.
- **Final spectrum `M_f=M(c_f,p_f)`:** `s_f=1/8190` (the rational weight already used in earlier report S1.1), `d_f=3/1000`, `c_f=(d_f−s_f)/3`, `p_f=(s_f+c_f)/2`, `q_f=(d_f²+2s_f²)/6`. Certified:
  `X_f∈(1.22092668×10^{-4},1.22092669×10^{-4})`, so **`X_f>x=1.220703125×10^{-4}`**; and `ψ_f∈(2.42680368×10^{-4},2.42680369×10^{-4})`.
- **Rational margins:** `δ=61/10^6`, `C=1218/10^7`, `θ=1211/10^7`. Exact `Fraction` comparisons (`checks.py` S1.14-S1.19) certify:
  \[
  X_c\le x-\delta,\qquad |\psi_f-\psi_c|\le C,\qquad \psi_c\le\theta,
  \]
  \[
  \theta+C=\frac{2429}{10^7}<g(x)\quad(\text{margin }1.226\times10^{-6}),
  \qquad 2\delta-C=2\times10^{-7}\ge\varepsilon_c\quad(\text{margin }1.851\times10^{-7}),
  \]
  yet `X_f>x`. Both matrices are symmetric, entrywise nonnegative, rational, `4×4`, with simple Perron eigenvalue `1`.

**Consequence.** Both earlier report Theorem 1 (`θ+C≤g(x) ⇒ X_f≤x`) and Theorem 2 (`0≤δ≤x`, `2δ−C≥ε_c ⇒ X_f≤x`) are false when the spectral-positivity hypothesis is dropped, even with a strict interior margin in both claimed sufficient regions. Neither entrywise positivity, self-adjointness, rationality, nor `T=1` finite rank protects the threshold; the required input is nonnegative excited spectrum (PSD/reflection positivity).

### 2.3 Complete failure at fixed `X>0` (`T=1`, symmetric signed spectrum)

**Proposition A.** For every rational (indeed real) `s>0` and every `q>0` there exists a finite symmetric nonnegative matrix with simple Perron eigenvalue `1` and `Tr M=1+s`, `Tr M²=1+q`. Consequently, at `X=log(1+s)>0`, `ψ` ranges over `(−∞,2X)`, and for every `θ≥0`, `C≥0` and every `δ∈[0,x]` there are finite symmetric nonnegative matrices with `X_c≤x−δ`, `ψ_c≤θ`, `|ψ_f−ψ_c|≤C`, and `X_f>x`. In particular **no pair `(θ,C)` implies the CB1 conclusion on this enlarged class**; the exact safe set is empty.

*Proof sketch.* For `0<q<1`, choose `c∈(0,√q)` so close to `√q` that `R:=q−c²∈(0,(s+c)²]`; split the positive number `s+c` into finitely many positive summands `p_j` with `Σp_j=s+c` and `Σp_j²=R` (possible since squares of positive summands with fixed sum fill `(0,(s+c)²]`). Then `M=diag(B(c),p_1,…,p_m)` works. For `q≥1`, add finitely many blocks `ρ_j B(c_j)` with `ρ_j<1`, `c_j→1`; each contributes `ρ_j(1−c_j)` to the trace and `ρ_j²(1+c_j²)` to `Tr M²`; taking `ρ_j(1−c_j)` small and summing enough blocks makes `q` arbitrarily large while the main block `B(c_0)` (with `c_0<1`) cancels the added trace down to the target `s>0`; positive scalars tune it exactly. Since `ψ=2X−log(1+q)` ranges over `(−∞,2X)` at fixed `X`, and the terminal `ψ_c` can be chosen equal to `ψ_f` for any final `X_f>x`, the zero-budget counterexample exists for every terminal datum. ∎

---

## 3. Even `T`: parity dichotomy for real symmetric spectra and a complex-spectrum witness

### 3.1 Real symmetric signed spectra: exact parity dichotomy (`PROVED`)

If `T` is even and `r_i∈[−1,1]` is real, then `r_i^T=|r_i|^T≥0` and `r_i^{2T}=(r_i^T)²`, so `0≤q≤s²` and `0≤q≤s` still hold; hence `g(X)≤ψ≤2X`, `X≤ψ`, and all proofs and constants of earlier report, earlier report and earlier report remain valid verbatim. If `T` is odd, Section 2 gives counterexamples. Thus for real self-adjoint (symmetric) nonnegative transfer matrices the CB1 threshold has a sharp parity dichotomy: **even `T` = robust positive-spectrum behaviour; odd `T` = no nonvacuous threshold without spectral positivity.** (`checks.py` S3.1-S3.2 verify sample signed spectra.)

### 3.2 Entrywise nonnegative but non-self-adjoint: even `T=2` fails via complex eigenvalues

Let `P_4` be the `4×4` cyclic permutation matrix (eigenvalues `1,i,−1,−i`; `tr P_4=tr P_4²=0`, `tr P_4⁴=4`), and `ρ<1`. Block matrices `diag([1],ρP_4)` are entrywise nonnegative with simple Perron eigenvalue `1` (the `ρP_4` block has spectral radius `ρ<1`) but have complex eigenvalues. For `T=2` (`R²` and `R⁴` traces):
- **Terminal** `R_c=diag([1],(1/2)P_4)`: `Tr R_c²=1`, `Tr R_c⁴=5/4`; hence `X_c=log 1=0`, `q_c=1/4`, `ψ_c=−log(5/4)≈−0.22314355`.
- **Final** `R_f=diag([1],[1/90],ρ_f P_4)` with `ρ_f=500154/1000000`: `Tr R_f²=1+1/8100` (since `Tr P_4²=0`), so `X_f=log(1+1/8100)≈1.234492×10^{-4}>x`; `q_f=1/90^4+4ρ_f^4`, and certified bounds give `|ψ_f−ψ_c|≤10^{-6}` (`checks.py` S2.1-S2.9).
- With `δ=x`, `C=10^{-6}`, `θ=0`: `X_c=0≤x−δ`, `ψ_c≤0=θ`, `|ψ_f−ψ_c|≤C`, `θ+C=10^{-6}<g(x)`, `2δ−C=2x−10^{-6}≥ε_c`, yet `X_f>x`. Thus even `T` can fail for merely entrywise-positive operators; the decisive hypothesis is nonnegative/PSD spectrum (reflection positivity), not positivity preservation or self-adjointness alone.

---

## 4. Robustness inside the stated positive-spectrum class

### 4.1 Unified two-margin finite-rank CB1 frontier (`PROVED`)

For `N∈{1,2,…}` define `g_N(X):=2X−log(1+(e^X−1)²/N)` (as in earlier report), and `h_N:=g_N`; set `h_∞(X):=2X`. For excited rank `≤N` in the positive-spectrum class, Cauchy-Schwarz gives `s²≤Nq` and hence `g(X)≤ψ≤h_N(X)` (`g_∞=g` is the lower envelope, `h_∞=2X` the unbounded-rank upper envelope); for finite `N` both endpoints are attained.

> **Theorem U.** Let `x=1/8192`, `0≤δ≤x`, `θ≥0`, `C≥0`, `N∈{1,…,∞}`. Restrict terminal spectra to rank `≤N`, assume `X_c≤x−δ` and `ψ_c≤θ`, and let the final spectrum be any positive-spectrum operator with `|ψ_f−ψ_c|≤C`. Then every compatible final spectrum satisfies `X_f≤x` **if and only if**
> \[
> C+\min\bigl(\theta,\,h_N(x-\delta)\bigr)\le g(x).
> \tag{4.1}
> \]
> (For `δ>x` the terminal hypothesis `X_c≤x−δ<0` is vacuous since `X_c≥0`.) Equivalently, the sharp budget is `C≤g(x)−min(θ,h_N(x−δ))`.

**Proof.** *Sufficiency.* Terminal `X_c≤x−δ<x<log2` and the positive-spectrum upper bounds give `ψ_c≤h_N(X_c)≤h_N(x−δ)`, while `ψ_c≤θ`; hence `ψ_c≤min(θ,h_N(x−δ))`. Thus `ψ_f≤ψ_c+C≤g(x)`. If `X_f>log2`, then `q≤s` gives `X_f≤ψ_f` (earlier report (1.2)), so `ψ_f>log2>g(x)` (as `g(x)<2x<log2`), contradiction; hence `X_f≤log2`. Monotonicity of `g` on `[0,log2]` and `g(X_f)≤ψ_f≤g(x)` give `X_f≤x`.

*Necessity.* Suppose `C+H>g(x)` with `H:=min(θ,h_N(x−δ))`. The attainable terminal `ψ` values with `X_c≤x−δ` and rank `≤N` form `[0,h_N(x−δ)]` (at fixed `X` they fill `[g(X),h_N(X)]`; as `X` increases these intervals exhaust `[0,h_N(x−δ)]`), so choose a terminal spectrum with `X_c≤x−δ` and `ψ_c=H`.
- If `H>g(x)`: choose a final rank-one spectrum with `X_f>x` and `ψ_f=H` (rank-one gives `ψ=g(X)`, and `g` maps `[x,log2]` increasingly onto `[g(x),log2]`; here `H≤h_N(x−δ)≤2x<log2`). Then `|ψ_f−ψ_c|=0≤C` and `X_f>x`.
- If `H≤g(x)`: since `H+C>g(x)`, choose `ψ_f∈(g(x),min(H+C,log2))`; take final rank-one `X_f=g^{-1}(ψ_f)>x`. Then `0<ψ_f−H≤C` and `X_f>x`.
In both cases the hypotheses hold while `X_f>x`. ∎

**Corollaries (all in the positive-spectrum class).** (i) Taking `N=∞`, `C+min(θ,2(x−δ))≤g(x)`: if `2(x−δ)≥θ` this is earlier report Thm 1; if `θ→∞` it is `2δ−C≥ε_c` (Thm 2). (ii) Taking `θ→∞`, `N<∞`: `C+g_N(x−δ)≤g(x)`, i.e. `C≤B_N(δ)=g(x)−g_N(x−δ)`, earlier report Thm 1. (iii) Taking `N<∞`, `X_c≤x` with `ψ_c≤θ` sharpens the terminal upper bound from `2(x−δ)` to `g_N(x−δ)`. `checks.py` S3.3-S3.7 verify the block algebra, derivative identity `g_N'(X)=2(N−s)/(N+s²)`, monotonicity and boundary reductions.

### 4.2 Directional budget and the wrong-direction obstruction (`PROVED`)

The telescope of earlier report bounds `|ψ_f−ψ_c|`, but sufficiency for `X_f≤x` uses only the **upper** bound `ψ_f−ψ_c≤C^+`. With `C^+:=Σ_r(2ε^+_{r,1}+ε^-_{r,2})` (where `ε^+` bounds the positive part of `Δlog Z_{Λ1}` and `ε^-` the negative part of `Δlog Z_{Λ2}`), the exact criterion remains `C^+ + min(θ,h_N(x−δ))≤g(x)`; lower-side errors are irrelevant to sufficiency and to the necessity construction (which only increases `ψ`). Conversely, if only a **lower** bound `ψ_f−ψ_c≥−C^-` is available, no finite `(θ,C^-)` implies `X_f≤x` even in the positive-spectrum class: take a terminal spectrum with `ψ_c≤θ`, `X_c≤x−δ`, then a large-`X_f` positive spectrum with `ψ_f=2X_f` (many tiny weights) so `ψ_f≥ψ_c−C^-` and `X_f>x`. The correct directional upper comparison is therefore load-bearing in the CB1 budget.

---

## 5. Gap alternative, `(CB0)` support/rate, and `(UCA)` status

- **Gap alternative (`COUNTEREXAMPLE / QUALIFICATION`, signed class).** earlier report Prop. 3 proves (under spectral positivity) the exact equivalence `X(T)≤x ⇔ bT≥a_*+log M` for rank `≤M` and normalized gap `≥b`. Under signed spectra the safe inequality survives: `s=Σr_i^T≤Σ|r_i|^T≤M e^{-bT}`, so `X≤log(1+M e^{-bT})` always holds and gives a valid sufficient condition. The converse "only if" fails: the `2×2` nonnegative matrix `B(1/2)` with `T=1` has spectrum `{1,−1/2}`, normalized gap `b=log2`, yet `X=log(1−1/2)=−log2<0≤x` even though `bT=log2<a_*=9.01085…`. More generally eigenvalues `−e^{-b}` produce `X=log(1−e^{-bT})<0≤x` for every `b>0`. Spectral positivity is necessary for the "iff" reading; the inequality reading is robust (`checks.py` S4.1-S4.4).
- **Finite-box `(CB0)` support criterion and rate notation (`ERRATUM` in wording).** earlier report Prop. 4's disjoint-orbit mechanism and its extension to side sets `B` with infinitely many doubling orbits outside `B∪2B` are correct (`checks.py` inherits the exact profile identities). Item 3 of Prop. 4 states `3^K>17C_0` with `x_K=3^{-K}` while the construction chooses general `S_K` outside `B∪2B`; the general statement is `S_K>17C_0` with `x_K=S_K^{-1}` (or set `S_K=3^K` when it avoids `B∪2B`). The cofinite-`B` limit noted in earlier report remains open for non-disjoint mechanisms; no new claim is made here.
- **`(UCA)` / `(UCA*)`.** earlier report's literal-`(UCA)` counterexample and the common-specification/fixed-reference requirement of `(UCA*)` (earlier report D1-D2) are not affected by the spectral-positivity issue (they are partition-function/KP statements, not transfer-spectrum thresholds). `checks.py` S0/S1 re-certify the shared constants `x`, `ε_c`, `g(x)` and `g(x)>1/4097` exactly; no new `(UCA*)` counterexample is claimed.

---

## 6. Errata / qualification register (line-locked to seeds)

| ID | Target | Finding | Action |
|---|---|---|---|
| E-294-1 | earlier report §1; earlier report §1 line "Positivity gives `0≤q≤s²`" | Requires nonnegative excited spectrum `r_i^T≥0`; entrywise-positive or self-adjoint signed transfer operators with odd `T` (or complex eigenvalues) violate `q≤s²`; explicit rational `4×4`/`6×6` witnesses defeat both CB1 safe regions. | Add hypothesis "nonnegative spectrum (PSD/reflection-positive transfer operator)" to the CB1 positive-transfer class; keep earlier report conclusions only under that hypothesis. |
| E-294-2 | earlier report Prop. 4 item 3 | `3^K>17C_0`, `x_K=3^{-K}` for a general disjoint-orbit sequence `S_K`; general form uses `S_K>17C_0`, `x_K=S_K^{-1}`. | Notation fix; statement survives. |
| E-294-3 | earlier report Thm 1 necessity proof, final-spectrum realization | For `ψ_f>log2`, "any `X_f>x` with small enough `X_f`" is infeasible since positive spectra obey `ψ_f≤2X_f`; take `X_f≥ψ_f/2` (large `X_f`, many tiny weights) or `X_f=g^{-1}(ψ_f)` when `ψ_f≤log2`. | Proof-wording fix; theorem statement unchanged. |
| E-294-4 | earlier report Prop. 3 (gap alternative) | "iff" threshold uses nonnegative spectrum; signed cancellation (eigenvalue `−e^{-b}`) gives `X<0≤x` for all `b,T`. The upper bound `X≤log(1+M e^{-bT})` survives. | Add positivity hypothesis to the `iff`; keep inequality as safe sufficient condition. |
| Q-294-5 | earlier report Thm 1-2; earlier report Thm 1 | Under the stated positive-spectrum hypothesis all constants and thresholds survive; unified frontier `C+min(θ,h_N(x−δ))≤g(x)` recovers all three seed results. | Confirm survival; add unified theorem and directional budget. |

---

## 7. Reproducibility, checks and limits

From `the working archive/earlier report/`:
```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=68 FAIL=0
```
Pure Python 3 stdlib (`fractions`, `decimal`, `sys`); deterministic; reads no files; all verdicts are exact `Fraction` comparisons using Taylor bounds for `exp` (`0≤u≤20`, geometric tail) and alternating-series bounds for `log(1+v)` (`0≤v<1`); `Decimal` is display only. Sections:
- **S0:** master constants `x`, `δ=e^x−1`, `ε_c`, `g(x)`, `g(x)>1/4097`, refinement sanity.
- **S1:** odd-`T` symmetric rational witnesses `M_c,M_f`: nonnegativity, eigenvalue structure via trace/determinant, trace-square identities, exact `X_c<x`, `X_f>x`, `q>s²`, lower-envelope failure, budget/margin certificates, and combined counterexample check.
- **S2:** even-`T=2` nonnegative complex-spectrum witnesses `R_c,R_f`: nonnegativity, exact power traces, `X_f>x`, `|Δψ|≤10^{-6}`, both safe regions and combined counterexample check.
- **S3:** parity samples, block-feasibility identities, `g_N` derivative, finite-rank monotonicity and boundary reductions of Theorem U.
- **S4:** signed gap counterexample/qualification.
- **S5:** `g(log2)=log2` symbolic identity, `g(x)<2x<log2`, Thm 1 proof-wording check `ψ≤2X`.
- **S6:** 8 corruption tests (mutated assertions all rejected).

**Limits.** Every positive theorem is exact finite-dimensional nonnegative-matrix/positive-transfer algebra or abstract positive-partition algebra; every counterexample is an explicit finite rational nonnegative matrix in the abstract transfer class, not an actual 4D SU(2) Wilson measure. No claim is made about whether the physical Wilson transfer operator has PSD spectrum (reflection positivity is the standard source; its transfer-matrix realization is a separate input). No actual-Wilson `(CB0)/(CB1)/(UCA*)/(UPT)/(R_p)/E`, mass-gap or Clay statement is proved or refuted. No external source was used; no shared/public files edited.

---

## 8. Ledger status change and consumer notes

- **Seed state (C15-L5 inherited ABS):** `(CB1)` sharp `ψ`-form threshold `θ+C≤g(x)`, X-form region `2δ−C≥ε_c`, gap alternative, finite-box `(CB0)` separation, literal-`(UCA)` refutation.
- **This report:** these theorems are **conditional on nonnegative excited transfer spectrum** (PSD/reflection positivity); without it, explicit rational entrywise-positive symmetric matrices defeat both CB1 safe regions strictly inside their claimed margins (and non-self-adjoint complex spectra defeat even `T`). Inside the stated class, the unified rank/two-margin frontier `C+min(θ,h_N(x−δ))≤g(x)` and upper-directional budget are sharp; gap "iff" and proof-wording errata recorded. Actual-Wilson leaves remain `OPEN`.
- **Consumer guidance:** any citation of the CB1 threshold must state "nonnegative excited spectrum / reflection-positive transfer operator"; for merely entrywise-positive or non-PSD transfer matrices the bridge has no nonvacuous `(θ,C)` threshold; for finite-rank PSD terminal data use `C+min(θ,g_N(x−δ))≤g(x)`; asymmetric comparison estimates should propagate the upper directional error only.

*End of earlier report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
