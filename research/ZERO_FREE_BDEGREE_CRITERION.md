# report - E2 Exploit-Bridge: Zero-free to B-degree criterion (Opening 6)

**Slot:** report (Opening 6, E2 Exploit-Bridge) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` statement below is finite-dimensional algebra/analysis or an explicit toy family; **no actual 4D SU(2) Wilson step is closed**; actual Wilson evaluation is `OPEN`, and `PROVED-CONDITIONAL` statements name their gap.

---

## 0. Verdict at a glance

1. **Two-state classification is exact (`PROVED`).** Let `T(β)` be a 2-state analytic primitive transfer family normalized so `λ0=1`, with nonnegative spectrum `λ1=r(β)∈(0,1)` for real `β`. Then `Z_N(β)=1+r(β)^N` and, at any tuning point `β_N`,
   \[
   (\mathrm{B^\circ})\quad X_N=\log Z_N(\beta_N)\le \frac1{8192}
   \iff r(\beta_N)^N\le \delta:=e^{1/8192}-1
   \iff -N\log r(\beta_N)\ge a_*:=\log\frac1\delta=9.010852311502\ldots .
   \tag{0.1}
   \]
   The proposed criterion `−N log(λ1/λ0) ≥ a_*+ε` is **sufficient for every ε≥0** (exact at ε=0) and **necessary only for ε≤0**; for ε>0 the window `a_*≤−N log r<a_*+ε` has B° true and the criterion false. Zero-free strips play no role in (0.1) beyond the separate report obstruction.
2. **Bare criterion is REFUTED for multi-state analytic PF families even under the strongest zero-free hypotheses (`COUNTEREXAMPLE`, toy).** For every ε>0 there is a finite-dimensional entire, symmetric, strictly positive (hence primitive/RP/PSD), analytically β-dependent transfer family with **maximal** zero-free strip `|Im β|<π/2`, uniform compact-strip spectral gap, and `−N log(λ1/λ0)=a_*+ε` along `β_N=log N`, yet `X_N>1/8192`. Explicit family: the `r`-fold tensor power `T_2(β)^{⊗r}` (`r>e^ε`) of the report two-state toy, with `Z_N=(1+e^{-aNe^{-β}})^r`; zeros stay exactly on `Im β=±π/2`, `λ1` has multiplicity `r`, and the exact threshold is `a_*(r)=log(1/(e^{1/(8192r)}−1))=a_*+\log r+O(1/r)`. Example: `ε=0.5`, `a=a_*+0.5`, `r=3` gives `X=2.2212×10^{-4}>1.2207×10^{-4}=1/8192` while the criterion holds with equality (check C4).
3. **Sharp multi-state classification (`PROVED`, positive spectrum).** For `M`-state diagonalizable `T(β_N)` with `1=λ0≥λ1≥…≥λ_{M−1}≥0`, put `g_k=−log λ_k` and `g_1=min_{k≥1}g_k`. Then
   \[
   (\mathrm{B^\circ})\iff N g_1-\log M_{\rm eff}(N)\ge a_*,
   \qquad M_{\rm eff}(N):=\sum_{k=1}^{M-1}e^{-N(g_k-g_1)}\in[1,M-1].
   \tag{0.2}
   \]
   Hence the top-gap criterion `N g_1≥a_*+ε` implies B° **iff** `M_{\rm eff}(N)≤e^ε`; uniformly over all `M`-state spectra **iff** `ε≥log(M−1)`. The sharp multiplicity-corrected criterion is `N g_1≥a_*+\log(M−1)+ε`; it is attained by equal gaps (`M−1` copies of `λ1`), whose zero-free strip is `|Im β|<arctan(π/\log(M−1))`. If `M` is allowed to grow with `N` (as in a QFT excitation tower), no single-gap criterion without a multiplicity/trace bound can work. For non-RP/complex spectra the modulus version `Σ_{k≥1}|λ_k/λ0|^N≤δ` is sufficient, not necessary.
4. **Actual Wilson tuning (`OPEN` for 4D; exact evaluations in 2D and rescaled toy).**
   - Along the actual asymptotic-freedom tuning `β_N≈c_1\log N`, `c_1=11/(3π^2)=0.371511`, with lattice box `T0` and lattice gap `Δ_lat=−log r_1`, the candidate is `T0 Δ_lat`. If the continuum gap scales as `Δ_lat=a_N m_{\rm phys}+o(a_N)`, `a_N~1/N`, then a fixed box (`T0=O(1)`) gives `T0Δ_lat→0` (so B° fails, matching v4 Prop. 108 `X→log2`), while a moving box `T0=τN` gives `T0Δ_lat=τm_{\rm phys}`. Thus along actual Wilson tuning the criterion is a **physical box-aspect × mass-gap condition** `τm_{\rm phys}≥a_*+ε` plus the `log M_eff` multiplicity correction; since `t_0` in `(B_tun)` is existential, it is feasible iff there is a uniform physical mass gap with thermal control. Proving it is the open infrared problem, not a zero-free input.
   - The AF-rescaled two-state toy `r(β)=exp(-a e^{-β/c_1})` has tuning `β_N=c_1\log N`, criterion `a≥a_*`, and **maximal zero-free strip `|Im β|<πc_1/2=11/(6π)=\delta^*=0.583568…`**, exactly the conformal-transport threshold of Opening 9 (`PROVED` identity; check E1). The unrescaled report toy tuned at `β=c_1\log N` has `N e^{-β_N}=N^{1-c_1}→∞` and passes B°; `β_N=\log N` is not the actual AF tuning.
   - **Exact 2D SU(2) Wilson heat-kernel testbed (`PROVED`/`NUMERICAL`):** `Z(x)=Σ_{m≥0}e^{-x m(m+2)/3}` and the candidate equals `TE_1=x`. B° holds iff `x≥x_B=9.0108526119`, while `a_*=9.0108523115`; the difference `x_B−a_*=3.00419×10^{-7}` equals `log M_eff(x_B)` (leading `m=2` term `e^{-5a_*/3}=3.00419×10^{-7}`). At `x=a_*`, `X(a_*)−c=3.6670×10^{-11}>0`: the bare `ε=0` criterion fails in an exact Wilson gauge theory, and the corrected criterion (0.2) is exact.
5. **Bridge/consumer verdict.** The corrected spectral-trace criterion (0.2) is the valid bridge from transfer-gap/multiplicity control to `(B_tun)` and then (via MAC(2), v4 Lemma 30/35 and B_ALONG_TUNING §2.4) to Smith `E`. The bare top-gap criterion is not a valid shortcut in any multi-state class. This report moves no mass-gap routeI (`(H2)/(BL)/(X_avg)`) target and closes no actual-Wilson target. External survey report finds no external theorem supplying `B_tun`, the 4D transfer spectrum, or a weak-coupling gap; all external reductions remain conditional/`OPEN`.

---

## 1. Setup and exact constants

Let `T(β)` be an `M×M` matrix family holomorphic in a tube around the real coupling axis, nonnegative and primitive for real `β` (Perron-Frobenius). Write `λ0(β)>|λ1(β)|≥…` for the eigenvalues at real `β`, normalized as `λ0=1` (i.e. `R=T/λ0`), and `Z_N(β)=Tr R(β)^N`. `X_N=log Z_N`. In the reflection-positive/positive-transfer class, `T` is symmetric/self-adjoint positive semidefinite (PSD) for real `β`, so all eigenvalues are real and `1=λ0≥λ1≥…≥λ_{M−1}≥0`; our explicit constructions lie in this class. In v4 notation `N` in `−N log(λ1/λ0)` is the temporal lattice extent `T0` (the same symbol as the box size in `X_{(2T_0)^3}(T_0;β_N)`); we write `N` below and `T0` when matching `B_ALONG_TUNING`.

**Lemma 1.1 (exact threshold constants, `PROVED`).** Put `c=1/8192`, `δ=e^c−1`, `a_*=\log(1/δ)`. Then
\[
c=1.220703125\times10^{-4},\quad
\delta=1.220777633837711\times10^{-4},\quad
a_*=9.010852311502157306\ldots,
\]
and for any `S≥0`, `\log(1+S)≤c ⇔ S≤δ ⇔ \log(S)≤−a_*` (for `S>0`). Moreover `X(a):=\log(1+e^{-a})≤c ⇔ a≥a_*`, with equality at `a=a_*`. (`PROVED` elementary monotonicity; Decimal verification A1-A7, `|X(a_*)−c|=1.08×10^{-70}`.)

**Remark 1.2 (scope of the criterion).** `B°` is the single-box trace bound `X≤1/8192`; `(B_tun)` allows an existential `t_0>0` and `T0∈[3,Nt_0]`. Thus a criterion at one tuning point is a sufficient input to `(B_tun)` only if it holds with the required quantifiers uniformly along the tuned sequence.

---

## 2. Two-state analytic PF families: exact classification

**Theorem 2.1 (two-state iff, `PROVED`).** Let `T(β)` be a 2-state analytic primitive family normalized `λ0=1`, with real eigenvalues `1` and `λ1(β)∈(-1,1)` for real `β`. Then `Z_N(β)=1+λ1(β)^N`.
(a) If `λ1(β_N)≥0`, put `r=λ1(β_N)`. Then
\[
X_N\le c \iff r^N\le\delta \iff -N\log r\ge a_*.
\]
In particular the criterion `-N\log(\lambda_1/\lambda_0)\ge a_*+ε` is sufficient for all `ε≥0`; it is necessary iff `ε≤0`; for any `ε>0` there is a window `a_*≤-N\log r<a_*+ε` where B° holds and the criterion fails.
(b) If `λ1(β_N)=-s<0`, then `X_N=\log(1+(-1)^N s^N)`; B° holds automatically for odd `N` (since `Z_N<1`) and, for even `N`, iff `-N\log s≥a_*`. The same criterion with `|\lambda_1|` is therefore necessary and sufficient on the even subsequence.
(c) If one restricts to reflection-positive/PSD transfer matrices, `λ1≥0` and (a) is the whole classification.

**Proof.** For a 2×2 nonnegative primitive matrix the two eigenvalues are real (`discriminant (a−d)^2+4bc≥0`); primitivity gives `|λ1|<λ0`. Normalizing `λ0=1` gives `Z_N=1+λ1^N`. Part (a) is Lemma 1.1 with `S=r^N` and strict monotonicity of `\log(1+S)`. Part (b) splits `N` parity. Part (c) is immediate because PSD matrices have nonnegative eigenvalues. `□`

**Corollary 2.2 (zero-free strips are orthogonal to the two-state criterion, `PROVED`).** Theorem 2.1 (a) uses only the value `λ1(β_N)` and `N`; it makes no analyticity or zero-free assumption. Hence appending any zero-free strip hypothesis to the 2-state criterion neither strengthens nor weakens the implication. The report family `T(β)=((1+r)/2,\ (1-r)/2;(1-r)/2,\ (1+r)/2)`, `r(β)=e^{-a e^{-β}}`, saturates all analytic hypotheses: entire, symmetric strictly positive for real `β`, eigenvalues `1,r(β)`, `Z_N=1+e^{-aNe^{-β}}`, zeros exactly `β=\log(aN/((2m+1)π))\pm iπ/2` (maximal strip `|Im β|<π/2`), uniform compact-strip gap, and at `β_N=\log N` the criterion reads `a≥a_*`. Checks B1-B4 reproduce zeros to `≤5.4×10^{-15}` and tuning values.

**Scope.** This theorem is a statement about the abstract 2-state transfer family; it is not an actual-Wilson result.

---

## 3. Multi-state analytic PF families: classification and refutation

### 3.1 Exact trace/free-energy classification

**Theorem 3.1 (positive-spectrum iff, `PROVED`).** Let `T(β)` be an `M`-state family, diagonalizable at real `β_N`, normalized `λ0=1`, with real eigenvalues `1=λ0≥λ1≥…≥λ_{M−1}≥0`. For `N≥1` put `g_k(N)=−log λ_k(β_N)≥0` (`k≥1`), `g_1(N)=min_{k≥1}g_k(N)` (so `g_1` is the top gap; relabel if ties), and
\[
M_{\rm eff}(N):=\sum_{k=1}^{M-1} e^{-N(g_k-g_1)}\in[1,M-1].
\]
Then
\[
(\mathrm{B^\circ})\quad X_N\le c
\iff \sum_{k=1}^{M-1} e^{-Ng_k}\le\delta
\iff N g_1(N)-\log M_{\rm eff}(N)\ge a_*. \tag{3.1}
\]
Consequently:
(i) the bare top-gap criterion `N g_1(N)≥a_*+ε` implies B° at that `(N,β_N)` iff `M_{\rm eff}(N)≤e^ε`;
(ii) if only `1≤M_{\rm eff}(N)≤M−1` is known, the implication holds for all spectra iff `ε≥\log(M−1)`, and the sharp uniform sufficient criterion is
\[
N g_1(N)\ge a_*+\log(M-1)+ε; \tag{3.2}
\]
(iii) if the spectrum is geometrically separated, `g_k−g_1≥(k−1)\eta` (`k≥2`), then `M_{\rm eff}(N)\le(1-e^{-N\eta})^{-1}` (or `≤1+(M-2)e^{-N\eta}` if only `g_k−g_1≥\eta`), giving a decaying correction;
(iv) `M_{\rm eff}(N)` depends on `N`; replacing it by a single `N`-independent value is legitimate only through the worst-case bound `M−1` or a spectral-gap hypothesis.

**Proof.** `Z_N=1+Σ_{k≥1}λ_k^N=1+e^{-Ng_1}M_{\rm eff}`, so `Z_N≤e^c=1+\delta ⇔ e^{-Ng_1}M_{\rm eff}≤\delta=e^{-a_*} ⇔ Ng_1−\log M_{\rm eff}≥a_*`. Bounds on `M_{\rm eff}` are immediate since `g_k−g_1≥0`, with equality only when all subdominant gaps are equal. `□`

**Remark 3.2 (non-RP/complex spectra).** If eigenvalues may be complex or `T` is non-symmetric, `Z_N=1+Σ_{k≥1}λ_k^N` is still real positive for nonnegative `T` and real `β`, but the terms can have either sign. The modulus criterion `Σ_{k≥1}|λ_k/λ_0|^N≤\delta` implies `|Z_N−1|≤\delta`, hence `X_N≤\log(1+\delta)=c`; it is sufficient but not necessary. If `T(β_N)` is defective (Jordan block of size `m_k` for `λ_k`), `Tr T^N=Σ_k λ_k^N p_k(N)` with `\deg p_k≤m_k−1`, so (3.1) acquires factors `p_k(N)`; any top-gap criterion then needs an additional `O(d\log N)` correction. Positive self-adjoint transfer matrices are diagonalizable, so this does not affect the RP class.

### 3.2 Refutation of the bare criterion in the unrestricted multi-state class

**Theorem 3.3 (tensor-power counterexample, `COUNTEREXAMPLE` toy; `PROVED` properties).** Fix `ε>0`, set `a=a_*+ε`, choose an integer `r>e^ε` (so `\log r>ε`), and let
\[
T(β)=T_2(β)^{\otimes r},\qquad
T_2(β)=\begin{pmatrix}\frac{1+r_2(\beta)}2&\frac{1-r_2(\beta)}2\\[2pt]\frac{1-r_2(\beta)}2&\frac{1+r_2(\beta)}2\end{pmatrix},\qquad
r_2(\beta)=e^{-a e^{-β}},
\]
of dimension `M=2^r`. Then:
1. `T(β)` is entire in `β`, symmetric, and strictly positive for real `β` (hence primitive, PSD, reflection-positive, eigenvalues in `(0,1]`).
2. `Z_N(β)=Tr T(β)^N=(1+e^{-aNe^{-β}})^r`. Its zeros are exactly
   \[
   \beta=\log\frac{aN}{(2m+1)\pi}\pm i\frac{\pi}{2}\quad(m\ge0),
   \]
   so `Z_N` is zero-free in the **maximal** strip `|Im β|<π/2` for every `N`, with zeros on both boundary lines, and has a uniform complex-`β` spectral gap on every compact substrip `{Re β≤B,\ |Im β|≤π/2−η}` (all non-Perron eigenvalue ratios are `r_2(β)^k`, `1≤k≤r`, with `|r_2(β)|≤e^{-a e^{-B}\sin η}<1`).
3. The eigenvalues are `r_2(β)^k` with multiplicity `C(r,k)`, `k=0,…,r`; in particular `λ0=1` and `λ1=r_2(β)` (multiplicity `r`), so along the tuning `β_N=\log N`,
   \[
   -N\log(\lambda_1/\lambda_0)=a=a_*+\varepsilon,\qquad
   X_N=\log Z_N(\log N)=r\log(1+e^{-a}).
   \]
4. B° fails whenever `r\log(1+e^{-a})>c`. For small `δ`, `\log(1+\delta e^{-ε})=\delta e^{-ε}(1+O(\delta))`, so this holds for every `r>e^ε` with a fixed positive margin; e.g. `ε=0.5`, `a=9.510852`, `r=3` gives `X=2.221235×10^{-4}>1.220703×10^{-4}=c` (ratio `1.820`; check C4), while the top-gap criterion holds with equality.
5. The exact threshold for this `r`-fold tensor family is
   \[
   a_*(r):=\log\frac1{e^{c/r}-1}=a_*+\log r+O(1/r)>a_*+\log r
   \]
   (strictly above `a_*+\log r` by `c/2(1−1/r)+O(r^{-2})`: at `r=3`, `a_*(3)=10.109505290826` vs `a_*+\log 3=10.109464600170`, difference `4.069×10^{-5}`; checks C5-C6). Thus `a_*+\log r` is a conservative corrected threshold.

**Proof.** Kronecker products of symmetric PSD matrices with positive entries are symmetric PSD with positive entries; eigenvalues multiply. For `T_2`, eigenvalues are `1,r_2(β)` and `Z_N=1+r_2(β)^N`; raising to the `r`-th tensor power gives `Z_N=(1+r_2(β)^N)^r=(1+e^{-aNe^{-β}})^r`. Zeros solve `e^{-aNe^{-β}}=-1` exactly as in report (the `r`-th power does not add zeros). Item 2 is immediate; `\operatorname{Re}β≤B, |\operatorname{Im}β|≤π/2−η` gives `|r_2(β)|=e^{-a e^{-\operatorname{Re}β}\cos(\operatorname{Im}β)}≤e^{-a e^{-B}\sin η}<1`. Items 3-5 are the definitions and monotonicity of `\log(1+S)`. `□`

**Corollary 3.4.** For every fixed `M≥3` and every `0<ε<\log(M−1)`, the equal-gap `M`-state family `T(β)=(1−r_2)J/M+r_2 I_M` (`J` all-ones, `r_2(β)=e^{-a e^{-β}}`) is entire, symmetric, strictly positive/primitive for real `β`, has eigenvalues `1` and `r_2` with multiplicity `M−1`, satisfies `-N\log(\lambda_1/\lambda_0)=a=a_*+ε` along `β_N=\log N`, yet `X_N=\log(1+(M−1)e^{-a})=\log(1+(M−1)\delta e^{-ε})>c`. Its zeros lie at `\operatorname{Re}β=\log(aN)-\tfrac12\log((\log(M−1))^2+(2m+1)^2\pi^2)`, `|\operatorname{Im}β|=\arctan(\pi/\log(M−1))<π/2`, i.e. the maximal zero-free strip width shrinks with multiplicity; the tensor construction of Theorem 3.3 instead keeps the strip maximal `π/2` at the cost of dimension `2^r`. Checks C8-C10 verify traces/zeros and sharpness of (3.2).

**Consequence.** The proposed criterion `−N\log(\lambda_1/\lambda_0)≥a_*+ε` is **false** as a general implication for multi-state analytic PF families, even for fixed `M≥3` when `ε<\log(M−1)`, and for arbitrary `M` for every `ε>0`. It is **true** for `M=2` (Theorem 2.1) and **true** for `M`-state positive spectra when corrected either by the exact effective count (3.1) or by `+\log(M−1)` (3.2).

---

## 4. Evaluation along actual Wilson tuning

### 4.1 4D SU(2) Wilson: scaling meaning of the criterion (`PROVED-CONDITIONAL` on continuum gap scaling; target `OPEN`)

In the v4 notation, `R_s=T_s/\|T_s\|`, `X_s(T;β_N)=\log Tr R_s^T`, spatial torus `(2T)^3`, temporal extent `T`. The top eigenvalue is `1`, the next `r_1(s;β_N)=e^{-Δ_{\rm lat}(s;β_N)}` where `Δ_lat` is the lattice energy gap. The candidate is
\[
-N\log(\lambda_1/\lambda_0)=T_0\,\Delta_{\rm lat}((2T_0)^3;\beta_N).
\]
Along the asymptotic-freedom tuning `β_N≈c_1\log N+O(\log\log N)`, `c_1=11/(3π^2)=0.3715110067`, the lattice scale is `a_N~1/N` (in v4 normalization; `N` labels the continuum scale, `β_N` the coupling at that scale). Assume the transfer gap has the continuum scaling
\[
\Delta_{\rm lat}((2T_0)^3;\beta_N)=a_N\,m_{\rm phys}(\ell)+o(a_N),\qquad \ell=2T_0a_N
\]
for a uniform physical mass gap `m_phys>0` at fixed physical spatial size `\ell` (finite-size correction absorbed into `m_phys(\ell)`). Then:
- **Fixed lattice box `T0=O(1)`:** `T_0Δ_lat=(T_0/N)m_phys+o(1/N)→0`, so the criterion fails for every `ε>0`. This is consistent with v4 Prop. 108 (`liminf_{β→∞}X(T;β)≥\log2` at fixed `T`): a fixed box always misses B° at weak coupling.
- **Moving box `T0=τN+O(1)` with `τ∈(0,t_0]`:** `T_0Δ_lat=τ m_phys(\ell)+o(1)` with `\ell=2τ`. The top-gap criterion becomes `τm_phys(2τ)≥a_*+ε`; including the excitation tower, the exact criterion (3.1) is `τm_phys(2τ)−\log M_{\rm eff}(N)≥a_*` with `M_eff` evaluated on spatial torus `(2τN)^3`.
- **Existential `t_0`:** since `(B_tun)` allows any fixed `t_0>0`, one may take `t_0> (a_*+\log M_{\rm eff}+\epsilon)/m_phys` if a uniform physical gap and uniform thermal-trace/multiplicity control exist. Conversely, if `m_phys=0` or `M_eff` grows faster than `e^{τm_phys}` (gapless/many low modes), the criterion fails. Thus along actual Wilson tuning the criterion is essentially a **physical-box vacuum-dominance/mass-gap condition**, not an analyticity condition.

**Status for actual 4D SU(2) Wilson:** `OPEN`. The only rigorous strong-coupling B° input covers `β_W≤0.3626` at fixed boxes (`T_9=1,036,288`, v4 Props. 40-41/107/113 via B_ALONG_TUNING §3), whereas the AF tuning exits `β_W=0.3626` at `N_exit=e^{0.3626/c_1}=2.65386` (check E7). No rigorous transfer gap or thermal/multiplicity bound exists along the weak-coupling tuning; `(P)` is `OPEN`, and fixed-box weak coupling fails. The criterion gives a precise sufficient statement and isolates the missing datum (uniform physical gap + excited-state control).

### 4.2 Asymptotic-freedom rescaled toy and the exact `δ*` identity

**Proposition 4.1 (`PROVED` toy + exact identity).** Replace the report toy exponent `e^{-β}` by the AF scaling `e^{-β/c_1}`:
\[
r_{\rm AF}(β)=e^{-a e^{-β/c_1}},\qquad
T_{\rm AF}(β)=\begin{pmatrix}\frac{1+r_{\rm AF}}2&\frac{1-r_{\rm AF}}2\\[2pt]\frac{1-r_{\rm AF}}2&\frac{1+r_{\rm AF}}2\end{pmatrix}.
\]
Then `Z_N(β)=1+e^{-aNe^{-β/c_1}}`, zeros at `β=c_1\log(aN/((2m+1)π))\pm iπc_1/2`, and
\[
\frac{\pi c_1}{2}=\frac{\pi}{2}\cdot\frac{11}{3\pi^2}=\frac{11}{6\pi}=\delta^*=0.583568124670\ldots,
\]
which is exactly the conformal-transport critical width of `E_ANALYTIC`/`ZEROS` §4.2 (`PROVED` identity; check E1, residual `1.5×10^{-16}`). Along the actual AF tuning `β_N=c_1\log N`, `r_{\rm AF}(β_N)^N=e^{-a}`, so the candidate `-N\log r_{\rm AF}=a` and B° holds iff `a≥a_*`. Checks E2-E3 verify zeros at `±δ*` (residual `≤2.1×10^{-15}`) and tuning values.

**Bridge to Opening 9.** The AF-tuned maximal zero-free strip has half-width exactly `δ*` (boundary), not `>δ*`; conformal transport requires strict width `>δ*`. Thus even the strongest two-state analytic toy at the actual AF scaling sits exactly on the transport threshold; no zero-free-strip improvement at fixed exponent can overcome an `O(1)` shortfall, while the criterion is the separate quantitative gap statement.

**Caution on tuning.** If one instead evaluates the unrescaled report toy at the actual AF tuning `β_N=c_1\log N` (rather than `\log N`), then `Ne^{-β_N}=N^{1-c_1}→∞`, so `-N\log r=aNe^{-β_N}→∞` and the toy **satisfies** B° for all large `N`. The obstruction of report is specific to the `β_N=\log N` tuning that matches the toy's unit exponential coefficient; power-counting in actual Wilson is `N e^{-β_N/c_1}`, which is `O(1)` along AF tuning (check E8).

### 4.3 Exact 2D SU(2) Wilson heat-kernel testbed (`PROVED` identities, `NUMERICAL` root)

In the exact 2D SU(2) Wilson heat-kernel model of `2D_ANALOG` (principal-like scaling `L_x=2Ns`, `L_t=Ns`, `β_N=4N^2/g^2`, `x=3g^2s^2/4`), the gauge-reduced transfer eigenvalues are `λ_m=e_m(β)^{L_x}`, giving
\[
X(x)=\log Z(x),\qquad Z(x)=\sum_{m=0}^\infty e^{-x\,m(m+2)/3},\qquad
-N\log(\lambda_1/\lambda_0)=T E_1=x
\]
(continuum limit; `T=L_t`). The exact B° threshold solves `Z(x_B)=e^{1/8192}`:
\[
x_B=9.0108526119\quad(\text{NUMERICAL, check D1}),\qquad
x_B-a_*=3.004185\times10^{-7}
=\log M_{\rm eff}(x_B),
\]
where `M_{\rm eff}(x)=\sum_{m\ge1}e^{-x(m(m+2)/3-1)}=1+e^{-5x/3}+\cdots`; the leading `m=2` term `e^{-5a_*/3}=3.004191×10^{-7}` reproduces the shift (checks D2-D3). At `x=a_*` the top-gap criterion holds at equality, yet
\[
X(a_*)-c=3.66699\times10^{-11}>0
\]
(equal to the `m=2` term `e^{-8a_*/3}=3.66745×10^{-11}` up to higher terms; check D4), so B° fails; at `x_B=a_*+\log M_{\rm eff}(x_B)` the corrected criterion holds exactly. This is a genuine Wilson gauge theory (2D, solvable) exhibiting the multi-state correction beyond the two-state theorem, with the exact numerical size `3.0×10^{-7}` of the correction. It is **not** a 4D statement (in 2D the disk/box spectrum is explicit and `β_N∝N^2`, not `c_1\log N`).

---

## 5. Bridge to consumer chains / downstream targets

| Statement | Label | Downstream target moved / not moved |
|---|---|---|
| Two-state iff (0.1), `a_*` exact | `PROVED` (abstract 2-state) | Calibrates the R5/report criterion; gives exact constant `a_*`; does not by itself give `(B_tun)` for Wilson |
| Multi-state exact criterion (3.1) and corrected (3.2) | `PROVED` (positive-spectrum finite `M`) | Replaces bare criterion; a proof of `T0Δ_lat−\log M_eff≥a_*` (or `+\log(M−1)`) gives `B°`, hence `(B_tun)` with uniform quantifiers ⇒ Smith `E` via MAC(2)/`B_ALONG_TUNING` §2.4 |
| Tensor-power counterexample (`M=2^r`, maximal strip) and equal-multiplicity family | `COUNTEREXAMPLE` (toy/abstract PF) | Refutes bare `−N\log(λ1/λ0)≥a_*+ε` for multi-state; blocks any proof using single-gap only without multiplicity/trace control |
| AF-rescaled toy strip `=\delta*` | `PROVED` toy identity | Bridges Opening 6 and Opening 9: actual-AF maximal zero-free strip is exactly at the transport threshold, not above |
| 2D SU(2) Wilson `x_B−a_*=3.004×10^{-7}` | `PROVED`/`NUMERICAL` exact testbed | Exact Wilson benchmark for (3.1); demonstrates bare criterion fails at `ε=0` |
| 4D Wilson tuning scaling `T0Δ_lat=τm_phys`; uniform gap + thermal control | `PROVED-CONDITIONAL` / `OPEN` | Identifies exact missing Wilson input; does **not** close mass-gap route (`E`/`B_tun`) or mass-gap routeI (`H2`/`BL`/`X_avg`) |

**What would move a downstream target.** For `(B_tun)` via this bridge one needs, along the actual `β_N≈c_1\log N` tuning, a uniform lower bound on the transfer gap `Δ_lat((2T_0)^3;β_N)` and a uniform bound on `M_eff(N)` (or direct trace `Σ_{k≥1}e^{-T_0g_k}≤δ`) at a moving box `T_0∈[3,Nt_0]`. The scaling analysis shows this is equivalent to a uniform physical mass gap plus thermal/excitation control at fixed physical box, i.e. the open infrared input, and cannot be obtained from zero-free strips, positivity, or the toy mechanisms of report alone. No mass-gap routeI target is affected.

---

## 6. External context and credits

- **report global external survey** (`the working archive`, snapshot 2026-12-23 04:20Z) is the authoritative survey used here: **no external result supplies B°/(B_tun), a 4D SU(2) Wilson transfer gap, or a weak-coupling mass gap**, and none states a zero-free→B° criterion. All external conditional reductions (Smith Zenodo 24094979; One Cube/Hexagon 2610.00341v7; six-author v4 Preprints 202611.1282.v4; da Silva Jr Zenodo 25508176; arhancanli/yang-mills-mass-gap WIP; rStation #2/#4/#10/#11; etc.) remain `CLAIMED`/conditional with open inputs; they are not used as estimates here.
- Classical context only: Osterwalder-Seiler (1978) cluster expansion and Balaban (1984-88) RG; no external shortcut to B° or the transfer gap is known.
- Credit requirements if this report is public: Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman `Yang--Mills-LLM-experiment` (cite only; no licence, do not copy); KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25); report survey for the full external ledger. No external files were copied.
- Internal inputs: report (two-state toy, `a_*` first computation), report (quantifier repairs), report (R5 card), report, `research/ZEROS.md`, `research/B_ALONG_TUNING.md`, `research/2D_ANALOG.md`.

---

## 7. Reproducibility and label ledger

From `the working archive`: `python3 checks.py` (pure Python 3 stdlib, deterministic, no file reads) → `checks.log`, **149 PASS / 0 FAIL**:

- **A (8 checks):** `c=1/8192`, `δ`, `a_*=9.010852311502…` to 70-digit Decimal, `X(a_*)=c`, boundary `±1e-6`, `a=1` fails / `a=9.5` passes.
- **B (50 checks):** report two-state toy zeros on `Im β=±π/2` (`|Z|≤5.3×10^{-15}`), strip interior samples, tuning `β_N=\log N`, `2×2` eigenvalues.
- **C (49 checks):** tensor-square matrix trace `=(1+r^N)^2`, symmetry/positivity, refutation for `ε∈{0.1,0.5,1.0,2.5}` with `r=3,3,4,14`, exact thresholds `a_*(r)`, tensor-power zeros, equal-multiplicity `M=3,5,10` traces/zeros, sharp corrected threshold.
- **D (6 checks):** exact 2D `Z(x)` root `x_B=9.0108526119`, identity `x_B−a_*=\log M_eff(x_B)`, leading `m=2` term, failure at `x=a_*`, pass at `x=a_*+10^{-5}`.
- **E (18 checks):** `πc_1/2=11/(6π)=δ*`, AF-rescaled zeros at `±δ*`, AF tuning `β_N=c_1\log N`, fixed-vs-moving box scaling, `τ_min=a_*/m_phys`, `N_exit=2.653857`, unrescaled toy divergence at AF tuning.
- **F (18 checks):** multiplicity threshold `(M−1)e^{-ε}≤1 ⇔ ε≥\log(M−1)`, exact identity `S=e^{-Ng_1}M_eff`, `N`-dependent root `Ng_1−\log M_eff(N)=a_*`; two-state `ε`-slack window (B° holds, criterion with `+ε` fails); non-equal-gap `M_eff≤e^ε` sufficiency; geometric-gap bound `M_eff≤(1−e^{-Nη})^{-1}`; corrected worst-case threshold (3.2) for `M=2,3,7,20`.

**Bottom line.** Opening 6 delivered: exact 2-state classification; exact positive-spectrum multi-state criterion; explicit refutation (maximal-strip tensor-power family) of the bare multi-state criterion for every `ε>0`; sharp multiplicity-corrected criterion `a_*+\log(M−1)`; exact AF-rescaled toy strip identity with `δ*`; exact 2D SU(2) Wilson threshold shift `3.004×10^{-7}`; and the 4D Wilson scaling interpretation as an open physical mass-gap/box-aspect condition. No actual 4D SU(2) Wilson theorem, top-tier/a breakthrough claim, or mass-gap routeI input; Clay problem remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
