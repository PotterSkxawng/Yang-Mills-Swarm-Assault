# report - Opening 7: Zero-free strip, Herglotz source bounds, transport effectivity

**Slot:** report (E1 Exploit-Recent, Opening 7) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All new positive results here are finite-dimensional/analytic lemmas, exact arithmetic, or explicit toy transfer families; **no actual 4D SU(2) Wilson zero-free strip, `B°`, `E`, `(BL)`, or gap proof is claimed**.

---

## 0. Verdict at a glance

1. **R5 P1 resolved: sharp edge-exponent criterion for `B°` (`PROVED`).** For a finite-dimensional family with Perron eigenvalue normalized to `λ₀=1`, excited eigenvalues `λ₁,…,λ_{d−1}`, and edge exponent `τ_N := −N log ρ_N`, `ρ_N := max_{j≥1}|λ_j|`, one has the universal bound
   \[
   |e^{X_N}-1|=\Bigl|\sum_{j=1}^{d-1}\lambda_j^N\Bigr|\le (d-1)e^{-\tau_N},\qquad X_N=\log\operatorname{Tr}T^N .
   \]
   Hence `X_N ≤ 1/8192` holds whenever `τ_N ≥ a_* + log(d−1)`, where `a_* = log(1/(e^{1/8192}−1)) = 9.010852311503…`; the `+log(d−1)` is **sharp**, attained by `diag(1,r,…,r)` at `τ_N=a_*+log(d−1)` (boundary `X_N=1/8192`), and failure occurs for every `τ_N` slightly below. For rank `d=2` with `0≤λ₁<1` (positive real second eigenvalue, e.g. symmetric positive-entry 2×2 PF), the criterion is **exact iff**: `X_N≤1/8192 ⇔ τ_N≥a_*`. The candidate `τ_N≥a_*` is therefore **proved exact in rank two**, **sharp sufficient with multiplicity correction in general**, and **not necessary without a positivity/phase hypothesis**: complex/negative eigenvalue counterexamples with `τ_N<a_*` and `X_N<1/8192` are explicit (§2, `checks.py` B5-B6).
2. **R5 P2 resolved: transport effectivity is insensitive to all constant/ρ/s optimizations (`PROVED` algebra + `NUMERICAL` roots).** The lemma-3.1 bound with exact `ρ`-optimisation and `s`-variation has closure index
   \[
   N_{\rm closure}(\delta)=\frac{\pi h}{2\delta\log L\,(1-\delta^*/\delta)}+O(\log h+1),\qquad
   \delta^*=\frac{11}{6\pi}=0.583568124670\ldots,
   \]
   so the `h=e^{20},L=13` values are `1.808188×10^{10}` (`δ=0.6`), `2.551872×10^{9}` (`δ=0.7`), `1.372807×10^{9}` (`δ=0.8`), `7.134882×10^{8}` (`δ=1.0`), `3.242131×10^{8}` (`δ=1.5`). Optimizing `ρ` (`ρ=(m−1)/m` branch) and varying `s/δ∈[0.5,4]` and `m∈{n,4n}` shifts `N_closure` by only `14-363` lattice levels-never the leading `h`-term. Thus improved transport constants cannot rescue finite-`N` effectivity at `h=e^{20}`; even a strip `δ=1` needs `N≳7×10^8` (`checks.py` D0-D7).
3. **Real-MGF Carathéodory constant: new convexity bound, sharp small-`M` theorem (`PROVED`).** For **any** real probability law with finite MGF and `M(r):=sup_{|h|≤r}\operatorname{Re}\log\mathbb E[e^{hX}]`,
   \[
   \operatorname{Var}(X)\,r^2\ \le\ \operatorname{arccosh}(e^{M(r)})^2,
   \qquad\text{hence}\qquad
   \frac{\operatorname{Var}(X)\,r^2}{M(r)}\le \min\!\Bigl\{4,\ \frac{\operatorname{arccosh}(e^{M(r)})^2}{M(r)}\Bigr\}.
   \]
   The function `G(M)=arccosh(e^M)^2/M` is strictly increasing; for `M≤M₀:=log cosh(π/2)=0.919955400…` this proves the real-MGF constant is **exactly** `G(M₀)=π²/(4 log cosh(π/2))=2.682087739965…`, attained by the symmetric two-point law `X=±a` at `r=π/(2a)` (`M=M₀`). This strictly improves the abstract Carathéodory constant `4` on `M≤M₀` and resolves report/079's `[2.682088,4]` interval on that range. For `M>M₀`, `G(M)` rises and crosses `4` at `M₄=2.420291572…`; the global sharp constant over all real MGFs remains `OPEN` in `[2.682088,4]` (probe `C9`: symmetric `{0,±1}` at `p=0.6` gives `M=1.23>M₀`, ratio `2.567754<2.682`; 120 random multi-atom probes found no ratio above `2.682`).
4. **Sharp Herglotz constants consolidated (`PROVED`).** On the polydisc `|h_j|<r_j`, `F(0)∈ℝ`, `Re(F−F(0))≤M` implies `|∂^αF(0)|≤2M α!/r^α` for every multi-index `α≠0`; mixed `|∂_j∂_kF(0)|≤2M/(r_jr_k)` (`j≠k`) is sharp via `H=(1+z^α)/(1−z^α)`, diagonal `4M/r_j²` sharp via `(1+z)/(1−z)`; all Fourier-extremal checks pass (`checks.py` C1-C2).
5. **Variance-strip erratum/sharpen (`PROVED` exact Haar + correction to report §2.3).** For SU(2) fundamental at `β=0`, `E[X_p]=0`, `E[X_p²]=1/4` exactly (`∫_0^π cos²θ sin²θ dθ = π/8`), so `E[E²]=P/4` (not `P/3`). The correct rotated characteristic bound is `|Z(iy)|=|\mathbb E_0[e^{iyE}]|` with `Re \mathbb E_0[e^{iyE}]≥1−y²P/8`, giving zero-free variance strip `sqrt(8/P)`: `(2/√3)n^{-2}` for `Z_S` (`P_S=6n⁴`) and `1/(2√3)n^{-2}=0.288675/n²` for `Z_{2S}` (`P_{2S}=96n⁴`). For the product `Z_SZ_{2S}` (hence for `D`) the `β=0` variance strip is **always below** `δ*` for every `n≥1`; report's `1/n²` and its `n=1` boundary statement for `Z_S` used `E[E²]=P/3` and did not account for the smaller `Z_{2S}` strip. Qualitative conclusions (variance strips never reach `δ*` along the tower) are unchanged and strengthened; the universal strip `π/(192n⁴)` is unaffected.
6. **No actual-Wilson breakthrough.** rStation #2/#11 Bakry-Émery/LSI windows (`β_W<1/8`, `<9/56`) and #4/#10 purity/Dobrushin estimates are external **CLAIMED** fixed-spacing strong-coupling comparators from report §5.1; they supply no 4D weak-coupling zero-free channel or `B°` input. Actual 4D SU(2) `S-Z*`, `B°`, `(BL)`, `(H2)`, `E`, and mass gap remain `OPEN`.

---

## 1. Scope, inputs, and what is new versus report

report/075/076/077/078/079/080/082 established: positivity strip `π/(2P)` sharp in measure class; sharp Herglotz multi-index bound; zero-free transfer toys failing `B°`; exact `ρ`-optimisation and `δ*=11/(6π)`; `N_closure≈7.1×10^8-2.6×10^9`; real-MGF ratio `≤2.682` tested with `[2.682088,4]` left `OPEN`; and R5 recommendation (report §3 R5/P1-P2) to prove/refute the edge-exponent criterion and determine whether improved transport constants reduce `N_closure`.

This slot contributes: (i) a complete sharp edge-exponent theorem for `B°` answering R5 P1; (ii) an asymptotic effectivity theorem showing R5 P2's optimisations shift `N_closure` by `O(log h)` only, with reproducible roots; (iii) the convexity lemma proving the real-MGF constant is exactly `2.6820877…` for `M≤M₀`; (iv) an exact correction to the `β=0` SU(2) variance strip; (v) consolidated exact checks (`checks.py`, 61 PASS).

---

## 2. Edge-exponent criterion for `B°` (R5 P1)

**Setting (`PROVED`).** Let `T` be a finite-dimensional real matrix, `d=dim T`, with eigenvalues listed with algebraic multiplicity, `λ₀=1` (Perron normalized), and `X_N:=log Tr T^N = log(1+Σ_{j=1}^{d-1}λ_j^N)`. Define `ρ_N:=max_{1≤j≤d−1}|λ_j|` (with `ρ_N=0` if `d=1`) and `τ_N:=−N log ρ_N∈(0,∞]`. Let `δ_B:=e^{1/8192}−1=1.22077763383771×10^{-4}` and `a_*:=log(1/δ_B)=9.010852311503…`.

**Theorem 2.1 (sharp bound and criterion; `PROVED`).**
1. *(Universal bound)* `|e^{X_N}−1| ≤ (d−1)e^{−τ_N}`.
2. *(Sufficient criterion)* If `τ_N ≥ a_* + log(d−1)`, then `X_N ≤ log(1+(d−1)e^{−τ_N}) ≤ log(1+δ_B)=1/8192`, i.e. `B°` holds at time `N`.
3. *(Sharpness of multiplicity)* For `T=diag(1,r,…,r)` (`d−1` copies, `r>0`), `X_N=log(1+(d−1)r^N)` and `τ_N=−N log r`; hence `X_N≤1/8192 ⇔ τ_N≥a_*+log(d−1)`. At equality `X_N=1/8192`; for every `ε>0`, `τ_N=a_*+log(d−1)−ε` gives `X_N>1/8192`.
4. *(Exact rank-two positive criterion)* For `d=2` and `0≤λ₁<1`, `X_N≤1/8192 ⇔ −N log λ₁≥a_*`; for `λ₁=0`, `X_N=0`.
5. *(Sharp exact criterion for nonnegative spectra)* If all `λ_j≥0` (`j=1,…,d−1`), then `X_N=log(1+Σλ_j^N)` is monotone increasing in each `λ_j`; the exact condition `Σ_{j≥1}λ_j^N≤δ_B` is sharp and implies/compares with the edge bound: `X_N≤log(1+(d−1)e^{−τ_N})` with equality iff all excited moduli equal `ρ_N`.

**Proof.** (1) `e^{X_N}−1=Tr T^N−1=Σ_{j=1}^{d−1}λ_j^N`; triangle inequality. (2) `log(1+x)` increasing. (3) Direct algebra; `log(1+δ_B)=1/8192` by definition. (4) `λ₁^N>0` for `λ₁>0`; `log(1+λ₁^N)≤1/8192 ⇔ λ₁^N≤δ_B ⇔ −Nlogλ₁≥log(1/δ_B)`. (5) positivity and monotonicity. ∎

**Proposition 2.2 (counterexamples to necessity without positivity/phase control; `COUNTEREXAMPLE`).**
- *(Complex phase)* `T=diag(1,r e^{iπ/N})`, `r=e^{−τ/N}`: `λ₁^N=−e^{−τ}`, `X_N=log(1−e^{−τ})<0<1/8192` for every `τ>0` regardless of how small `τ` is (e.g. `τ=0.5,N=10`: `X=-0.932752<1/8192`). Thus `τ_N≥a_*` is not necessary for general complex eigenvalues.
- *(Negative real eigenvalue)* `T=diag(1,−r)` with `r=0.9,N=5` odd: `τ_N=0.527<a_*` yet `X_N=log(1−0.9^5)=−0.892794<1/8192`; for even `N` the rank-two positive criterion applies to `|λ₁|=0.9`.
- *(Phase-locked dominant cluster, cf. `ZERO_FREE_GAP_LEMMA` C1/C4)* `diag(1,ω)` (`ω=e^{2πi/3}`) gives `X_N∈{log2,0}` with `min|e^{X_N}|=1`; `diag(1,ω,ω)` gives `X_N∈{log3,log√3}`; zero-free/`B°` at all `N` with no modulus decay.

**Interpretation for R5 P1.** The natural candidate `τ_N≥a_*` is **proved exact** for rank-two positive spectra and **proved sufficient with sharp `+log(d−1)`** generally, using only edge-modulus data. For actual Wilson transfer matrices with reflection positivity/full PF, `Tr T^N=Σλ_j^N` is real; without a lower bound on phases/negativity of non-leading eigenvalues, edge data alone cannot be necessary. A Wilson proof of `B°` must control either (i) the full excited sum `Σ_{j≥1}λ_j^N`, or (ii) positivity of the relevant spectrum plus the edge exponent (or multiplicity). This identifies the exact missing datum and closes the `τ_N≥a_*` question as an abstract edge-modulus theorem.

---

## 3. Transport effectivity and insensitivity to constant optimisations (R5 P2)

**Setup (`PROVED` algebra; reproducing `E_ANALYTIC` Lemma 3.1 and report/079).** For `D=16 log Z_S−log Z_{2S}`, `m≥n=L^N`, `P_{2S}=96n⁴`, half-strip `H_{s,δ}`, `β_N=h+c_GN log L`, `c_G=11/(3π²)`, `δ*=π c_G/2=11/(6π)`:
\[
|D(\beta_N)|\le B_\rho(N):=8sP_{2S}\,\frac{\rho}{1-\rho}\Bigl(\frac{\omega}{\rho}\Bigr)^m,\qquad
\min_{\rho\in[\omega,1)}\frac{\rho}{1-\rho}\Bigl(\frac{\omega}{\rho}\Bigr)^m=
\begin{cases}
\dfrac{m^m}{(m-1)^{m-1}}\omega^m,&\omega\le 1-\frac1m,\\[4pt]
\dfrac{\omega}{1-\omega},&\omega\ge 1-\frac1m.
\end{cases}
\]
Here `1−ω = u = sinh b/[sinh(a/2+b)cosh(a/2)]`, `a=πβ_N/(2δ)`, `b=πs/(2δ)`, so for large `a`
\[
\log u=\log 2+\log(1-e^{-\pi s/\delta})-\frac{\pi\beta_N}{2\delta}+o(1).
\]
Let `α(δ,L):=\log L\,(1-\delta^*/\delta)>0`. Put `μ:=m(1−ω)`; then
`\log μ = α N − πh/(2δ)+c(s)+o(1)`.
At the closure root `log B_opt(N)=0`, the dominant terms are `log(8sP_{2S})≈4N\log L+O(1)`, `log(m^m/(m-1)^{m-1})≈\log m+1=N\log L+O(1)`, and `−μ`; hence `μ≈5N\log L`, so `\log μ=\log(5N\log L)+O(1)`. Solving gives:

**Theorem 3.1 (effectivity asymptotic; `PROVED` algebra + `NUMERICAL` roots).**
\[
N_{\rm closure}(\delta)=\frac{\pi h}{2\delta\,\alpha(\delta,L)}+O\bigl(\log h+\log\log N+\tfrac{1}{\alpha}\bigr)
=\frac{\pi h}{2\delta\log L(1-\delta^*/\delta)}+O(\log h).
\]
In particular the dependence on `h` is fixed by the conformal modulus of the constant-width strip and the `+4N\log L` volume factor; changing the Carathéodory prefactor (`8sP`), optimizing `ρ`, varying `s`, or replacing `m=n` by `m=4n` alters only the `O(\log h+1/\alpha)` term, not the leading `h`-term.

**Numerical root table (`NUMERICAL`; `checks.py` D0-D7; `β_N=h+A_LN`, `L=13`, `h=e^{20}=4.8516519541×10^8`, `A_L=c_G log L=0.9529069`, `m=n` unless noted):**

| `δ` | leading `πh/[2δ logL(1−δ*/δ)]` | `ρ=(1+ω)/2`, `s=δ` | `ρ` optimal, `s=δ` | best `ρ` optimal, `s/δ∈{0.5,…,4}` | shift vs leading |
|---:|---:|---:|---:|---:|---:|
| 0.60 | `1.80818803×10^{10}` | `1.80818806×10^{10}` | `1.80818806×10^{10}` | `1.80818806×10^{10}` (`s/δ=4`) | `+362.7` |
| 0.70 | `2.55187165×10^{9}` | `2.55187171×10^{9}` | `2.55187171×10^{9}` | `2.55187171×10^{9}` (`s/δ=4`) | `+55.1` |
| 0.80 | `1.37280704×10^{9}` | `1.37280707×10^{9}` | `1.37280707×10^{9}` | `1.37280707×10^{9}` (`s/δ=4`) | `+33.0` |
| 1.00 | `7.13488135×10^{8}` | `7.13488157×10^{8}` | `7.13488156×10^{8}` | `7.13488156×10^{8}` (`s/δ=4`) | `+20.8` |
| 1.50 | `3.24213081×10^{8}` | `3.24213096×10^{8}` | `3.24213095×10^{8}` | `3.24213095×10^{8}` (`s/δ=4`) | `+13.7` |

- Reproduces report's published `N_closure(0.7)=2.5519×10^9` and `N_closure(1.0)=7.1349×10^8` (rounded) within `10^5`; `δ≤δ*` has no closure (`D6`).
- `m=4n` versus `m=n` at `δ=0.8` shifts closure by `1.998` steps (`D7`), not a multiplicative factor.
- The best `s` lies at the upper tested grid boundary `s/δ=4`; the `s`-improvement saturates to `O(1)` shifts, consistent with `s` entering only `c(s)` and `log s`. report's finite-`N` `δ_c(N)` scaling `η_N≈h/(c_GN log L)` is recovered by solving `B_opt=2/137` in `δ` for fixed `N`.
- **Conclusion for R5 P2:** optimising transport constants does **not** reduce `N_closure` meaningfully at `h=e^{20}`: the leading `h`-term is conformal-modulus/volume locked. A genuine improvement in effectivity requires either a wider zero-free channel (`δ>δ*`, `OPEN` in 4D), a non-constant conformal channel with larger modulus, or a direct nonperturbative estimate of `D(N)`-not a sharper Lemma-3.1 prefactor.

---

## 4. Real-MGF Carathéodory extremal: convexity bound and sharp small-`M` theorem

**Theorem 4.1 (real-law convexity bound; `PROVED`).** Let `X` be a real random variable with finite MGF in a disc `|h|≤r`, `F(h)=log E[e^{hX}]`, `M(r)=sup_{|h|≤r} Re F(h)`. Then
\[
\operatorname{Var}(X)\,r^2\le \operatorname{arccosh}(e^{M(r)})^2,
\qquad
\frac{\operatorname{Var}(X)\,r^2}{M(r)}\le \min\Bigl\{4,\frac{\operatorname{arccosh}(e^{M(r)})^2}{M(r)}\Bigr\}.
\]
**Proof.** Since `±r` lie in the disc, `F(r)≤M` and `F(−r)≤M` (real values), so `E[e^{rX}]≤e^M` and `E[e^{−rX}]≤e^M`, hence `E[\cosh(rX)]≤e^M`. Put `g(u)=\cosh(r\sqrt u)` for `u≥0`. Then `g''(u)=\frac{r}{4u^{3/2}}(s\cosh s−\sinh s)>0` for `s=r\sqrt u>0` (as `(s\cosh s−\sinh s)'=s\sinh s>0`), so `g` is convex. Since `X²≥0`, Jensen gives
`E[\cosh(rX)]=E[g(X²)]≥g(E[X²])=cosh(r\sqrt{E[X²]})≥cosh(r\sqrt{\operatorname{Var}(X)})`.
Thus `cosh(r\sqrt{\operatorname{Var}} )≤e^M`; taking `arccosh` (increasing on `[1,∞)`) gives `r²\operatorname{Var}≤\operatorname{arccosh}(e^M)^2`. The bound `4` is Carathéodory (`|F''(0)|≤4M/r²` with `F''(0)=Var`). ∎

**Proposition 4.2 (monotonicity and sharp small-`M` constant; `PROVED`).** Let `G(M)=\operatorname{arccosh}(e^M)^2/M` for `M>0`. Then `G` is strictly increasing; `G(0^+)=2`, `G(M₀)=π²/(4\log\cosh(\pi/2))=2.682087739965…` at `M₀=\log\cosh(\pi/2)=0.9199554001…`, and `G(M₄)=4` at `M₄=2.420291572…`. Consequently, whenever `M(r)≤M₀`, the sharp real-MGF constant is exactly `2.6820877…`; it is attained by the symmetric two-point law `P(X=±a)=1/2` at `r=π/(2a)` (`Var=a²`, `M(r)=\log\cosh(r a)=M₀`; on `|h|=r`, `|\cosh(ah)|²=(cosh(π\cosθ)+\cos(π\sinθ))/2≤(\coshπ+1)/2=\cosh²(\pi/2)`).

**Proof of monotonicity.** Set `t=\operatorname{arccosh}(e^M)≥0`; then `M=\log\cosh t` and `G=t²/\log\cosh t`. The sign of `dG/dt` equals the sign of `2\log\cosh t−t\tanh t=:H(t)`. `H(0)=0`, and `H'(t)=\tanh t−t\operatorname{sech}²t=(\sinh t\cosh t−t)/\cosh²t>0` because `\sinh t\cosh t=\tfrac12\sinh(2t)>t` for `t>0`. Hence `H>0`, `G` strictly increasing. ∎

**Remaining open range (`OPEN`; numerical probe `C9`).** For `M>M₀` the bound `G(M)` exceeds `2.682…` (and matches Carathéodory `4` only above `M₄`), so the global supremum over all real MGFs remains in `[2.682088,4]`. The numerical probes (`mgf_probe.py`, `mgf_probe2.py`; `checks.py` C9) over symmetric two-point-plus-zero, asymmetric two-point, symmetric three-point, and 120 random multi-atom laws found maximum `2.6820877…` attained only by symmetric two-point; no counterexample above was found. We do **not** claim the global sharp constant is `2.682`; we prove it on `M≤M₀` and record the remaining gap explicitly. For Wilson source covariance the required uniform polydisc with `M(r)≤M₀` and `r` scaling with the block size is still entirely `OPEN`; this extremal improvement does not change the Gaussian `(BL)` obstructions (`M` grows with volume there).

**Herglotz multi-index constants (`PROVED`, verified `C1-C2`).** With `H=M−(F−F(0))` positive-real on the polydisc, the Fourier coefficient bound `|H_α|≤2H(0)=2M` for all `α∈\mathbb N^d\setminus\{0\}` yields `|∂^αF(0)|≤2Mα!/r^α`. Extremals `H(z)=(1+z^α)/(1−z^α)` give coefficient `2` for every `α`; for `α=(1,1)` this gives mixed `2M/(r_zr_w)` (halving the old `4M`), while `α=(2,0)` gives diagonal `4M/r_z²`. `checks.py` C1 samples interior positive real part for five multi-indices; C2 verifies `|F_{zw}|=2M` for `F=−2Mzw/(1−zw)`.

---

## 5. Zero-free strips and SU(2) `β=0` variance strip correction

- **Universal positivity strip (`PROVED`, report; unchanged).** For `Z_Λ(β)=e^{−βP}\int e^{βE}dU`, `E∈[−P,P]`, multiplying by the nonzero phase `e^{iyP}` gives `Re[e^{iyP}Z(x+iy)]=e^{−xP}\int e^{xE}\cos(yE)dU>0` for `|y|<π/(2P)`; hence zero-free strip `|Imβ|<π/(2P)`, sharp in positive-measure class via endpoints `cosh(Pβ)`, disc radius `π/(2P)` (improves `log2/(2P)` by `π/log2=4.532360`). For `Z_{2S}`, `P_{2S}=96n⁴`, half-width `π/(192n⁴)`; ratio to `δ*` is `570.641` at `n=2` and `3.7408×10¹³` at `n=1012`.
- **Exact `β=0` variance strip (`PROVED` exact Haar; correction to report).** Write `E=\sum_p X_p`, `X_p=\tfrac12\operatorname{ReTr}U_p=\cos\theta_p`. Under SU(2) Haar, `∫_0^π\sin²θ\,dθ=π/2`, `∫_0^π\cos²θ\sin²θ\,dθ=π/8`, so `E[X_p]=0`, `E[X_p²]=1/4`; distinct plaquettes factor through a link absent from the other, so `E[X_pX_q]=0` (`p≠q`). Hence `E_0[E²]=P/4` (not `P/3`). At `β=iy`, `|Z(iy)|=|\mathbb E_0[e^{iyE}]|` and `\operatorname{Re}\mathbb E_0[e^{iyE}]=\mathbb E_0[\cos(yE)]≥1−y²P/8`; zero-free for `|y|<\sqrt{8/P}`. Thus:
  - `Z_S` (`P_S=6n⁴`): variance half-width `(2/\sqrt3)n^{-2}=1.154701\,n^{-2}` (reaches `δ*` only at `n=1`: `1.1547>0.5836`; fails for `n≥2`);
  - `Z_{2S}` (`P_{2S}=96n⁴`): variance half-width `1/(2\sqrt3)n^{-2}=0.288675\,n^{-2}` (never reaches `δ*` for any `n≥1`).
  For `D=16\log Z_S−\log Z_{2S}` both factors must be zero-free, so the `β=0` variance strip is `1/(2\sqrt3)n^{-2}<δ*` for every `n≥1`. This corrects report §2.3 (`1/n²`, derived from `E[E²]=P/3` and stated for `P=6n⁴=Z_S` only) and strengthens the conclusion: no `n` can reach `δ*` from the product variance strip, not merely `n≥2`. `checks.py` A2-A6 verify the exact Fraction `1/4`, quadrature, and all strips.
- **2D exact pinch (`PROVED`, quoted from `ZEROS` Thm 2.1 / report context).** No volume-uniform positivity strip exists in 2D SU(2): zeros pinch at `β_t=2.446918…` with `Im∼11.467/n²`; consistent with the 4D obstruction but not a 4D theorem.

---

## 6. External comparators and scope discipline

- **report survey (2026-12-23)**: no external source supplies 4D weak-coupling zero-free strip, `B°`, `(H2)`, `E`, or mass gap; all conditional reductions (`Smith`, One Cube/v4, `da Silva`, `arhancanli`, `Agience`, etc.) retain open inputs; AI-generated Hexagon/rStation claims are unverified `CLAIMED`. No external result is used as a proof input here.
- **rStation comparator (`CLAIMED`, unrefereed, no explicit licence; cite URLs only)**: #2 corner inequality `β_W<1/8`, #11 gauge-orbit Hessian `β_W<9/56≈0.161`, #4 purity `1−Q≤1/69`, #10 Dobrushin `β<1/9`. These are fixed-spacing strong-coupling LSI/purity windows far below the crossover and below our internal strong-coupling frontier; they yield no complex-`β` strip and no effect on `δ*=0.583568` or `N_closure`. Treated as calibration/comparison only.
- **Credit lines**: Shoal, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 and #11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, no files copied); rStation (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, cite only); report survey and report Opening-9 reports as internal inputs. No unlicensed files copied.
- **No top-tier/a candidate result or Clay claim.** All statements are finite-dimensional / analytic / toy-model lemmas and exact arithmetic. Actual Wilson inputs (`S-Z*`, wide zero-free strip, `B°`, `(BL)`, `(H2)`, `E`, mass gap) remain `OPEN`.

---

## 7. Reproducibility and status ledger

**Reproduce:** `python3 checks.py` (from this directory; pure stdlib, writes stdout / `checks.log`; 61 PASS / 0 FAIL).
**Key outputs:** `checks.log`; `transport_probe.py` exploratory N_closure roots; `mgf_probe.py`, `mgf_probe2.py` exploratory MGF searches.

| Item | Label | Where |
|---|---|---|
| Universal positivity strip `π/(2P)` sharp in measure class; disc factor `π/log2=4.532360` | `PROVED` (reproduced) | §5; A1,A7 |
| SU(2) Haar `E[E²]=P/4`; variance strip `sqrt(8/P)`; product strip `1/(2√3)n^{-2}<δ*` for all `n`; correction to report `1/n²` | `PROVED` exact Haar / correction | §5; A2-A6 |
| Herglotz polydisc `|∂^αF(0)|≤2Mα!/r^α`; mixed `2M/(r_jr_k)` sharp; diagonal `4M/r_j²` | `PROVED` | §4; C1-C2 |
| Real-MGF convexity bound `Var r²≤arccosh(e^M)²`; `G` increasing; sharp constant `2.6820877` for `M≤M₀`; remaining global interval `[2.682088,4]` | `PROVED` / `OPEN` remainder | §4; C3-C9 |
| Edge-exponent theorem: `|e^{X_N}−1|≤(d−1)e^{−τ_N}`; sufficient `τ_N≥a_*+log(d−1)` sharp; rank-2 positive exact iff `τ_N≥a_*`; phase/negative counterexamples | `PROVED` / `COUNTEREXAMPLE` | §2; B0-B7 |
| Transport `N_closure` asymptotic `πh/[2δα]+O(log h)`; `ρ`-opt, `s`-variation, `m=4n` shift only `14-363`; table matches report | `PROVED` algebra + `NUMERICAL` roots | §3; D0-D7 |
| rStation LSI/purity windows as comparators | `CLAIMED` external, no proof input | §6 |
| Actual 4D SU(2) Wilson `S-Z*`, wide strip, `B°`, `(BL)`, `(H2)`, `E`, mass gap | `OPEN` | §0, §6 |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
