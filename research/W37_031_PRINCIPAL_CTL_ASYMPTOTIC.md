# Principal-box asymptotic and CTL_s: 2D exact O(N^-4) expansion, dense-time criterion, and cofinal/action-limit corrections

**Slot:** report (B1 Breach-Direct) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`CLAIMED` only for attributed prior/external statements. Nothing here proves or disproves actual 4D SU(2) Wilson `(CTL)_s`; no a breakthrough or Clay claim is made.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, fixed-coarse `(RG-LIM)`, `(B_tun)` and Smith `E` remain `OPEN` along the principal tuning.** No verified external result from the report survey supplies the missing weak-coupling 4D estimate. No principal-tuned 4D counterexample is known. This report is an exact-analysis/adversarial-breach contribution: it sharpens what a proof or disproof must supply and corrects two logical overstatements in prior reduction claims.
2. **New exact principal-box asymptotic (`PROVED`, 2D SU(2) Wilson benchmark):** for 2D SU(2) Wilson tuned by `N²[−log(I_2(β_N)/I_1(β_N))]=σ`, every fixed level obeys
   \[
   E_j^{(N,s)}=\frac{8\sigma s}{3}j(j+1)-\frac{8s\sigma^3}{81N^4}\,x_j(4x_j-3)+O_j(N^{-6}),\qquad x_j:=j(j+1),
   \]
   and **the `O(N^{-2})` term vanishes identically for every `j`** (the `1/β²` coefficient of `log I_n(β)` is universally half its `1/β` coefficient). Consequently every excited sector trace converges at rate `O(N^{-4})`, with explicit coefficient
   \[
   L_{e,N}^{(s)}(t)=L_{e,\infty}^{(s)}(t)+\frac{8ts\sigma^3}{81N^4}\sum_{j\in e,\;j\ge j_e} x_j(4x_j-3)e^{-t(8\sigma s/3)x_j}+O_e(N^{-6}),
   \]
   and at `s=t=σ=1` the full trace approaches `X_∞=0.131211355967372…` from above with
   `X_N-X_∞=0.004360188981882…/N^4+O(N^{-6})`. Exact arithmetic and Bessel evaluation verify all coefficients and the `N=4,8,16,32` errors (`checks.py` §2-3). This is a non-vacuous exact 2D Wilson asymptotic, **not** a 4D result.
3. **New dense-time criterion for `(CTL)_s` (`PROVED`, abstract):** for any family of nonnegative spectra with finite Laplace transforms `L_N(t)`, if `L_N(t)` converges as `N→∞` on **any dense subset** `D⊂(0,∞)` (for instance rational `t>0`), then it converges on all of `(0,∞)`, with the same limit. Hence `(CTL)_s` (and fixed-coarse `(RG-LIM)_{s,L,N_0}`) can be tested at rational times only. This is sharper than the Vitali-tail statement and requires no separate uniform tail bound.
4. **Quantifier erratum to report Corollary 1.2 (`COUNTEREXAMPLE`, `PROVED` logical):** convergence of traces along **every** geometric cofinal subsequence `N_K=L^K N_0` (all integers `L≥2`, all bases `N_0`) does **not** imply full-sequence convergence as `N→∞`. Explicit counterexample: `a_N=0` if `N` is a power of 2, `a_N=1` otherwise; `a_{L^K N_0}` is eventually constant for every `L≥2,N_0`, yet `a_N` does not converge (`a_1=0,a_3=1`; checked `L≤12,N_0≤24,1≤K≤7`). The exact equivalence is `(RG-LIM)_{s,L,N_0}` ⇔ `(CTL)_s` **restricted to** `{L^K N_0}`; full `(CTL)_s` needs a separate uniformity/non-subsequence argument. The even-`L` sectorwise equivariance itself is valid for all `L≥2` (independently corrected in report §2; see §6).
5. **Repaired action-limit criterion `(ALIM-mod-C)` (`PROVED` under explicit uniform Schatten bounds):** report Proposition 2.1 is formulated with uniform convergence of coarse action densities, but an additive divergent constant `c_K→∞` multiplies every transfer matrix by `e^{-c_K}` and cancels in the normalized operator; thus unmodified `(ALIM)` is sufficient but **not necessary** (`COUNTEREXAMPLE`: `A_K=A+c_K` has identical normalized spectra for all `K`). With differences taken modulo constants plus uniform Schatten-`p` bounds for all `p>0`, Hilbert-Schmidt kernel convergence plus Weyl eigenvalue convergence gives sector-trace convergence for every `t>0`; if the limiting normalized transfer operator is injective on each sector, `(P)`/no-escape holds. This closes the "trace-norm/all-`t` details" gap in the stated verification route.
6. **External audit integrated (from report verified evidence, no new fetches):** Cohen’s “One phase or many?” (`CLAIMED`, Lean inside OpenAI’s own hierarchy, not replayed) gives equivalences only for infinite-volume phase uniqueness `(U1)`; it has no spectral/Laplace/Gibbs trace statement and does **not** imply `(CTL)_s`, `(P)` or `(FV-LIM)`. `arhancanli/yang-mills-mass-gap` (created 2026-12-22, pushed 2026-12-23, **no licence → cite only**, WIP, internal AI referees only, README “mass gap is NOT proved”) uses a different functional `D(n)` relative to OpenAI’s informal 15 Nov construction; thresholds `0.058` (open), `1/46` (Lean one-box test), seed `b≤0.91` do not translate to `X_N(s)` or `1/8192`. OpenAI October `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, 9,477 Lean files) is existence-only, no unique infinite-volume limit and no gap; no `(CTL)_s`/`(P)` input. Credits/licences appear in §7.

---

## 1. Definitions and state map (quoted/proved; reference only)

Use the standard campaign principal setup (`QUOTE` report, report, report, report): `a_N=1/N`, `T_N=⌊Ns⌋`, `s_N=T_N/N→s`, normalized positive trace-class Wilson transfer operator `R_{N,s}=T_{(2T_N)^3}(β_N)/‖T_{(2T_N)^3}(β_N)‖` on gauge-invariant spatial wavefunctions, `H_{N,s}=-N log R_{N,s}`, centre decomposition `e∈Z_2^3`, ordered eigenvalues `E_{e,j}^{(N,s)}` (`j_e=1` neutral, `0` flux),
`L_{e,N}^{(s)}(t)=Σ_{j≥j_e}e^{-tE_{e,j}^{(N,s)}}`, and the exact identity
`X_N(s):=log Tr R_{N,s}^{T_N}=log(1+Σ_e L_{e,N}^{(s)}(s_N))`.
Tuning: `β_N→∞` with `ℓ(β_N)=β_N/c_1−(51/121)log(1+β_N/4)=log N+C(h)+o(1)`, `c_1=11/(3π²)`.

- `(CTL)_s`: `∀e∈Z_2^3, ∀t>0`, `L_{e,N}^{(s)}(t)→L_{e,∞}^{(s)}(t)<∞`. Status actual 4D: **OPEN**.
- `(P)_s` (report): ordered finite spectral convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(∞,s)}<∞` for every `e,j` (no escape). Status actual 4D: **OPEN**.
- Under `(CTL)_s`, Laplace-spectral reconstruction (`PROVED`, report Thm 2.1-2.2) gives unique ordered extended-real limits `E_{e,j}^{(N,s)}→E_{e,j}^{(∞,s)}∈[0,∞]`, integer-multiplicity atomic limit measures, and `(P)_s ⇔ no escape ⇔ infinitely many atoms in every sector`; equivalently `(FV-LIM)_s ⇔ (CTL)_s ∧ (P)_s` (report §1; exact at fixed spatial torus `(2s)^3`). `(FV-LIM)` across all shapes is `(CTL)` for all shapes plus `(P)` sectorwise; status **OPEN**.
- `(B_tun) ⇔ ∃s>0 ∀N≫1: X_N(s)≤c=1/8192`; it is a single-time trace statement and strictly weaker than `(CTL)`/`(P)` (escape examples give `(CTL)` with zero limit and `(B_tun)-type` bound while `(P)` fails). Thresholds: `c=1/8192=2^{-13}=1.220703125×10^{-4}`, `δ=e^c−1=1.220777633836878×10^{-4}`, `log(1/δ)=9.010852311503`, free-gluon `X_free=2.9541078015`, weak-branch rotor crossing `β_eff=0.024729` (outside EFT). All checked.
- `(RG-LIM)_{s,L,N_0}`: along `N_K=L^K N_0`, fixed coarse spacing `1/N_0`, `A_K^{(N_0)}=B_L^K A_{W,β_{N_K}}`, sector traces `L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` converge. Exact equivariance gives equality to `L_{e,N_K}^{(s)}(t;A_W)` along the subsequence (`PROVED` total spectrum for all `L≥2`; sectorwise all `L≥2`, see §6). Status actual 4D: **OPEN**.

**Tightness/escape architecture (synthesis with report §3).** For each sector let `μ_N=Σ_j δ_{E_{N,j}}`. Define `(U)` `∀t>0 sup_N L_N(t)<∞` and `(V)` vague convergence `μ_N→μ` on `[0,∞)`. Then `(CTL) ⇔ (U)+(V→μ)` with `L(t)=∫e^{-tE}dμ` (`PROVED`; report Thm 3.1). Under `(CTL)`, the number of surviving atoms is `m_e:=lim_{t↓0}L_{e,∞}(t)∈Z_{≥0}∪{∞}`; `(P)_s ⇔ m_e=∞ ∀e`, and finite `m_e` means all higher ordered levels escape to `+∞` (`PROVED`). Four limit regimes (vacuum-only escape, finite-atom partial/zero-energy escape, infinite-atom no-escape, oscillatory failure) are realized by abstract positive trace-class/RP families, by exact 2D `Z_2`/SU(2) Wilson and 2+1D `Z_2` matrices, and - away from principal tuning - by actual 4D SU(2) at `β=0` (rank one) and fixed `0≤β<β_c=0.00183686636…` (`PROVED-CONDITIONAL` on KP/FVC bounds). None of these is a principal-tuned 4D counterexample.

---

## 2. New exact principal-box asymptotic: 2D SU(2) Wilson benchmark (`PROVED` + `NUMERICAL`)

### 2.1 Exact 2D transfer data (`QUOTE`/`PROVED` report §3)

On a 2D spacetime torus with spatial cycle `L=2Ns` and time extent `T=Ns`, the gauge-invariant spatial Hilbert space is class functions on `SU(2)` with one state per `j∈½Z_{≥0}`, centre charge `(-1)^{2j}`, and transfer eigenvalues
`r_j^{(N,s)}=(e_j(β_N)/e_0(β_N))^{L}=(I_{2j+1}(β_N)/I_1(β_N))^{2Ns}`,
`E_j^{(N,s)}=-N log r_j=-2N²s log(I_{2j+1}(β_N)/I_1(β_N))` (for `Ns∈N`; floors replace `s` by `s_N`). Tune `β_N` by
`N²[−log(I_2(β_N)/I_1(β_N))]=σ>0`. Then `E_{1/2}^{(N,s)}=2σs` identically, `E_j→(8σs/3)j(j+1)`, all-`t` sector traces converge (`(CTL)_s` and `(P)_s` hold in this 2D model), and
`X_∞(s)=log Σ_{j∈½Z_{≥0}}e^{-(8σs²/3)j(j+1)}=log Σ_{m≥0}e^{-(2σs²/3)m(m+2)}`,
with threshold `s*=2.122598950805…/√σ` at `σ=1` (`checks.py` §1). report proved `(CTL)_s` but did not evaluate the convergence rate; report observed `O(N^{-4})` numerically. Here we prove the exact asymptotic and the cancellation mechanism.

### 2.2 Theorem A (principal-box asymptotic; `PROVED`)

Let `x_j:=j(j+1)` and `n=2j+1`. For every fixed `j∈½Z_{≥0}`,
\[
\boxed{\ E_j^{(N,s)}=\frac{8\sigma s}{3}\,x_j-\frac{8s\sigma^3}{81N^4}\,x_j(4x_j-3)+O_j(N^{-6})\ }
\tag{A1}
\]
as `N→∞` along `Ns∈N`. Moreover, for every sector `e` and every `t>0`,
\[
\boxed{\ L_{e,N}^{(s)}(t)=L_{e,\infty}^{(s)}(t)
+\frac{8ts\sigma^3}{81N^4}\sum_{j\in e,\;j\ge j_e}x_j(4x_j-3)e^{-t(8\sigma s/3)x_j}
+O_e(N^{-6})\ }
\tag{A2}
\]
and, with `θ_∞(s)=L_{0,∞}^{(s)}(s)+L_{1,∞}^{(s)}(s)`,
\[
X_N(s)=X_\infty(s)+\frac{8s^2\sigma^3}{81N^4(1+\theta_\infty(s))}
\sum_{j\in\frac12\mathbb Z_{\ge0}}x_j(4x_j-3)e^{-(8\sigma s^2/3)x_j}
+O(N^{-6}).
\tag{A3}
\]

**Proof.** Standard large-`β` Bessel expansion (with `M=4n²`, `A=M−1`):
`I_n(β)∼e^β/√(2πβ) Σ_{k≥0}(−1)^k ∏_{m=1}^k(4n²−(2m−1)²)/(k!(8β)^k)`;
taking the logarithm gives
`log I_n(β)=β−½log(2πβ)−A/(8β)−A/(16β²)+A(A−24)/(384β³)+O_n(β^{-4})`.
The key identity is that the `β^{-2}` coefficient is exactly half the `β^{-1}` coefficient for every `n`. (Equivalently, `c_1=−A/8`, `c_2=A(A−8)/128`, `c_1²/2=A²/128`, so `c_2−c_1²/2=−A/16=c_1/2`.) Subtracting `n=1` (`A_1=3`) gives, with `x=x_j`,
\[
\log\frac{I_{2j+1}}{I_1}=-(2x)\beta^{-1}-x\beta^{-2}
+\frac{(16x+3)(16x-21)-3(-21)}{384}\beta^{-3}+O_j(\beta^{-4})
=-2x\beta^{-1}-x\beta^{-2}+\frac{x(8x-9)}{12}\beta^{-3}+O_j(\beta^{-4}).
\]
Put `y=N²/β_N` and `ε=N^{-2}`. The tuning equation for `j=½` (`x=3/4`, `a=3/2`) is
`σ=a y+(a/2)y²ε−r_h y³ε²+O(ε³)`, with `a=3/2`, `r_h=−3/16` (since `log ratio =−aβ^{-1}−(a/2)β^{-2}+r_hβ^{-3}+…`). Write `y=y_0+y_1ε+y_2ε²+…`; then `y_0=σ/a=2σ/3`, `y_1=−y_0²/2`, and
`y_2=−y_0 y_1+(r_h/a)y_0³ = y_0³/2−(1/8)y_0³=(3/8)y_0³`.
For general `j`, `E_j=2s[a_j y+(a_j/2)y²ε+b_{3,j}y³ε²+O(ε³)]`, where `a_j=2x`, `b_{3,j}=−r_{3,j}=x(9−8x)/12`. The `ε^1` coefficient is `2s[a_j y_1+(a_j/2)y_0²]=0` for every `j` because `y_1=−y_0²/2` is independent of `j`. The `ε²` coefficient is
`2s y_0³[a_j(y_2/y_0³−1/2)+b_{3,j}]=2s y_0³[-a_j/8+b_{3,j}]`.
Since `b_{3,j}−a_j/8=x(9−8x)/12−x/4=x/2−(2/3)x²=−(2/3)x(x−3/4)=−(1/6)x(4x−3)` and `2s y_0³(−1/6)=−(s/3)(8σ³/27)=−8sσ³/81`, this equals `−(8sσ³/81)x(4x−3)`, proving (A1) as a finite-order Poincaré expansion (the remainder `O_j(β^{-4})` multiplies `N²` to give `O_j(N^{-6})`). Summing `e^{-tE_j}` termwise gives (A2) for finite sums; the tail is uniformly Gaussian by the Bessel ratio bounds of report (3.9), so the limit and correction sums are absolutely dominated for `N≥N_0` and the substitution `x_j(4x_j−3)e^{-cx_j}` is summable; a standard truncate-then-limit argument gives (A2) for the infinite sum. Expanding `log(1+θ_N)` at `θ_∞<∞` gives (A3). ∎

### 2.3 Exact checks and numbers (`NUMERICAL`; `checks.py` §2-3)

- Formal `Fraction` series through `β^{-4}` for `n=2..30`: `r_2=r_1/2` for every `n`; `E_j` leading `(8/3)j(j+1)`; `ε^1` coefficient `0` for `j=½,…,5`; `ε^2` coefficient equals `−(8/81)x(4x−3)` for all tested `j`; `c_2` scales as `σ^3`; `E_{1/2}=2σs` has all higher coefficients zero.
- Exact double-precision log-Bessel summation (positive series, log-sum-exp) solving the tuning equation for `σ=s=t=1`:
  | `N` | `β_N` | `E_2` (`X_N−X_∞`) | `N^4(X_N−X_∞)` |
  |---:|---:|---:|---:|
  | 4 | 24.494209803 | `1.813880×10^{-5}` | `0.004643534` |
  | 8 | 96.498663436 | `1.081302×10^{-6}` | `0.004429013` |
  | 16 | 384.499672349 | `6.679159×10^{-8}` | `0.004377253` |
  | 32 | 1536.499918421 | `4.160222×10^{-9}` | `0.004362309` |
  `X_∞=0.131211355967372…`, predicted coefficient `C_X=(8/81)e^{-X_∞}Σ_j x_j(4x_j−3)e^{-(8/3)x_j}=0.004360188981882…`; the `N=32` value matches to relative `4.86×10^{-4}`, errors decrease by factors `16.8,16.2,16.05` (`O(N^{-4})`). Fixed-`j` residuals after subtracting (A1) scale as `N^{-6}`: at `N=8` vs `16`, `N^6·residual = −0.9894 vs −0.9875` (`j=1`) and `−4.3847 vs −4.4293` (`j=3/2`).
- The result is consistent with the earlier qualitative `N^{-4}` table of report and with report's convergence values; it **does not** transfer to 4D, where no analogous Bessel diagonalization exists.

---

## 3. New dense-time theorem for `(CTL)_s` and `(RG-LIM)` (`PROVED`)

> **Theorem B (dense-test criterion).** Let `0≤E_{N,1}≤E_{N,2}≤…→∞` and `L_N(t)=Σ_j e^{-tE_{N,j}}<∞` for all `t>0`. Let `D⊂(0,∞)` be dense. If `L_N(t)→L(t)∈[0,∞)` for every `t∈D`, then `L_N(t)` converges for every `t>0` to a finite limit, indeed uniformly on every compact subset of `(0,∞)`.

**Proof.** For `E≥0` and `t>0`, `E e^{-tE}≤(et)^{-1}`, so `|L_N'(t)|=Σ_j E_{N,j}e^{-tE_{N,j}}≤L_N(t)/(et)`. Fix `δ>0` and `T>δ`. Choose `t'∈D∩(0,δ)`; convergence at `t'` gives `M:=sup_N L_N(t')<∞`. For `t≥δ`, monotonicity gives `L_N(t)≤L_N(t')≤M`, hence `|L_N'(t)|≤M/(eδ)`: the family `{L_N}` is uniformly Lipschitz (equicontinuous) on `[δ,T]`. Let `G:=D∩[δ,T]` be a countable dense subset of `[δ,T]`. Given `ε>0`, choose a finite `η`-net `{s_1,…,s_m}⊂G` with `η=ε/(3(1+M/(eδ)))`. Since each `L_N(s_r)` converges, choose `N_0` so that `|L_m(s_r)−L_n(s_r)|<ε/3` for all `m,n≥N_0` and all `r`. For any `t∈[δ,T]`, pick `s_r` with `|t−s_r|<η`; then `|L_m(t)−L_n(t)|≤|L_m(t)−L_m(s_r)|+|L_m(s_r)−L_n(s_r)|+|L_n(s_r)−L_n(t)|<ε`. Thus `{L_N}` is uniformly Cauchy on `[δ,T]`, so converges uniformly there for every `δ,T`. In particular `L_N(t)→L^*` for every `t>0`; since `D` is dense and the limit is continuous on `(0,∞)`, `L^*` extends `L` and `L_N(t)→L(t)` for all `t`. ∎

**Consequences (`PROVED`).** `(CTL)_s ⇔` convergence at all `t∈Q_{>0}` (or any dense subset). The same holds sectorwise for each `e∈Z_2^3` and for the fixed-coarse traces `L_{e,N_0}^{(s)}(t;A_K)` in `(RG-LIM)_{s,L,N_0}`. The proof uses only convergence on the dense set (no prior `(U)` assumption), because convergence at points of `D` approaching `0` supplies a local uniform bound and hence equicontinuity on `[δ,∞)`. It complements the Vitali propagation corollary of report §3 (which propagates an interval above a uniform bound); neither replaces the need for uniform UV-tail control `(U)` in an actual 4D proof, since the dense set still contains arbitrarily small `t`.

---

## 4. Quantifier erratum: cofinal geometric convergence is not full `(CTL)_s` (`PROVED` logical; `COUNTEREXAMPLE`)

report Corollary 1.2 states an exact equivalence between `(CTL)_s` along `{N_K=L^K N_0}` and `(RG-LIM)_{s,L,N_0}`, and then claims that applying it to every cofinal sequence (or for all bases/factors) gives the full-sequence statement. The first equivalence is correct; the parenthetical upgrade is false for arbitrary sequences in `[0,∞)`.

**Counterexample.** Define `a_N=0` if `N=2^r` is a power of 2, and `a_N=1` otherwise. For any integer `L≥2` and `N_0≥1`, `a_{L^K N_0}` is eventually constant as `K→∞`:
- if `L` is a power of 2 and `N_0` is a power of 2, then `L^K N_0` is a power of 2 for all `K`, value `0`;
- otherwise, for all `K≥1`, `L^K N_0` is not a power of 2 (an odd prime dividing `L` or `N_0` persists, or the 2-adic exponent plus `K v_2(L)` with `N_0` non-power still has an odd factor), value `1`.
Yet `a_N` does not converge: `a_1=0`, `a_3=1` (finite check in `checks.py` §4 for `L≤12,N_0≤24,1≤K≤7`).

**Corrected statements.**
1. `(RG-LIM)_{s,L,N_0}` is exactly equivalent to `(CTL)_s` **restricted to the subsequence** `N_K=L^K N_0`.
2. Convergence along every geometric subsequence `{L^K N_0}` (all `L≥2,N_0≥1`) is necessary but **not sufficient** for `(CTL)_s` full-sequence convergence; full `(CTL)_s` needs, in addition, control of the remaining `N` values-e.g. an `N`-uniform compactness/analytic-class argument such as `(UB)_s`/`(ALIM-mod-C)` of §5, or direct full-sequence bounds.
3. If one works only with `(RG-LIM)_{s,L,N_0}` along the binary sequence `L=2` (the simplest factor after the even-`L` correction of report §2), one proves `(CTL)_s` along `{2^K N_0}` only; this is enough for a **subsequential** continuum limit along that sequence, not for full `(CTL)_s`. Claims of full principal convergence must keep this quantifier explicit. (report §1 itself states the equivalence along the cofinal sequence, which is correct; this note isolates the stronger full-sequence wording in report.)

---

## 5. Repaired action-limit criterion `(ALIM-mod-C)` and exact obstruction (`PROVED-CONDITIONAL`; `COUNTEREXAMPLE`)

### 5.1 Why unmodified `(ALIM)` is not necessary

report Proposition 2.1 assumes uniform convergence of the coarse local action densities `A_K^{(N_0)}→A_∞`. For any positive action `A` on a fixed torus and any sequence `c_K→+∞`, set `A_K=A+c_K`. Every transfer kernel and every partition function acquires the same factor `e^{-c_K}`; the normalized transfer operator `R_K=T_{A_K}/λ_1(A_K)` and all normalized sector traces `L_{e,N_0}^{(s)}(t;A_K)` are **identical** to those of `A`. Thus normalized spectral traces can converge perfectly while the uniform action limit `(ALIM)` fails; `(ALIM)` as displayed is sufficient but not necessary. (`checks.py` §5 records a finite 2×2 positive-matrix version where `e^{-c_K}A` has identical normalized spectrum for `c_K=0,5,20`.) A secondary warning: compactness `(UB)` alone gives only subsequences, not a limit (`COUNTEREXAMPLE`: alternating two fixed actions `A_0,A_1` with distinct spectra is compact but nonconvergent; mention only, not an actual Wilson trajectory).

### 5.2 Corrected sufficient criterion

Let `A_K` be the exact coarse actions on the fixed coarse torus (`N_0` fixed, torus side `S=2sN_0`, lattice spacing `1/N_0`). Define:
- `(ALIM-mod-C)_{s,L,N_0}`: there exist a continuous finite-range gauge-invariant positive action `A_∞` on the fixed coarse lattice, constants `c_K∈R`, and `ε_K↓0`, such that `A_K−A_∞−c_K→0` uniformly on every compact local link cylinder (including twisted spatial boundary conditions) with range bounded uniformly in `K`; equivalently all local plaquette/loop action differences vanish in `L^∞` on the fixed coarse torus and all finite-time cylinders.
- `(SCH_p)`: the normalized transfer operators `R_{K,e}=Π_e T_{A_K}Π_e/λ_1(A_K)` and their limit satisfy uniform Schatten bounds `sup_K ‖R_{K,e}‖_p<∞` for every `p>0` (equivalently uniform eigenvalue decay `Σ_j r_{K,e,j}^p≤C_p`); by standard analytic-kernel regularity, uniform complex-neighborhood analyticity and bounds on `A_K−A_∞−c_K` and `A_∞` imply `(SCH_p)` for all `p>0`.

> **Theorem C (`PROVED` under `(ALIM-mod-C)` + `(SCH_p)`; `PROVED-CONDITIONAL` on analytic-kernel lemma).** Assume `(ALIM-mod-C)_{s,L,N_0}` and `(SCH_p)`. Then for every sector `e` and every `t>0`,
> `L_{e,N_0}^{(s)}(t;A_K)→L_{e,∞}^{(s)}(t):=Tr_{e,\mathrm{exc}}e^{-tH_∞}<∞`, `H_∞=−N_0 log(T_{A_∞}/λ_1(A_∞))`; hence `(CTL)_s` holds along `{N_K}` and equals `(RG-LIM)_{s,L,N_0}`. If the limiting normalized operator is injective on each sector (in particular if its kernel is strictly positive), every sector has infinitely many atoms and `(P)`/no-escape holds along the subsequence.

**Proof (closing the report trace-norm/all-`t` gap under `(SCH_p)`).** (i) For each fixed integer time `M≥1` and centre twist `k∈Z_2^3`, the twisted finite-torus partition function is an integral over finitely many compact link variables of a continuous positive density whose action difference is bounded by `vol·ε_K` modulo the global constant `c_K`; dominated convergence gives `Z_K(M;k)e^{?}` → `Z_∞(M;k)` after the constant cancels in the normalized ratio `Tr(C_k R_K^M)`. Fourier over `k` gives twisted-sector integer-time trace convergence. (ii) For the untwisted transfer operator, `(ALIM-mod-C)` gives uniform convergence of the temporal/spatial transfer kernel on the compact spatial configuration space; after multiplying by `λ_1(A_K)^{-1}→λ_1(A_∞)^{-1}` (top eigenvalue simple and continuous-Perron-Frobenius for positive kernel), the normalized kernels converge uniformly, hence in `L²`, so `R_{K,e}→R_{∞,e}` in Hilbert-Schmidt norm on every sector (the sector projectors are finite linear combinations of centre-twist unitaries). (iii) For self-adjoint Hilbert-Schmidt operators, Hoffman-Wielandt/Weyl gives `Σ_j(r_{K,e,j}−r_{∞,e,j})²≤‖R_{K,e}−R_{∞,e}‖_2²→0`, in particular `r_{K,e,j}→r_{∞,e,j}` for each `j`. (iv) For each `t>0`, pick `p∈(0,t)`. By `(SCH_p)`, `Σ_j r_{K,e,j}^p≤C_p` uniformly, so `Σ_{j>J}r_{K,e,j}^t≤Σ_{j>J}r_{K,e,j}^p→0` uniformly in `K` as `J→∞` (using `0≤r≤1`); on each finite `j≤J`, `r_{K,e,j}^t→r_{∞,e,j}^t`. Hence `Σ_jr_{K,e,j}^t→Σ_jr_{∞,e,j}^t<∞` for every `t>0`; subtracting the vacuum (`e=0,j=0`) gives sector traces `L_{e,N_0}^{(s)}(t;A_K)→L_{e,∞}^{(s)}(t)`. (v) If `R_{∞,e}` is injective, `r_{∞,e,j}>0` for all `j`, so the limit spectrum has infinitely many finite atoms; with step (iv) and report Theorem 2.2, no level escapes and `(P)` holds. ∎

**Scope.** This is a repair/closure of report Prop. 2.1 under explicit uniform analytic/Schatten hypotheses, not a proof of those hypotheses for actual Wilson `A_K^{(N_0)}`. Proving `(ALIM-mod-C)`+`(SCH_p)` for `A_K=B_L^K A_{W,β_{L^K N_0}}` remains **OPEN** and is a clean finite-torus target (attack A1 of report §5). Note that `(ALIM-mod-C)` is only a sufficient condition, not necessary for `(CTL)_s`; trace convergence can hold without coarse action convergence.

---

## 6. Cross-checks and independent relation to report / prior notes

- **Even-`L` sectorwise equivariance.** Independently of this slot’s work, report §2 proved that the odd-`L` restriction in earlier working reports is unnecessary for straight-path blocking: aligning the coarse twist plane with fine plane `Lc` gives `Q_b(C_k^f(Lc)U)=C_k^c Q_b(U)` for every `L≥2`, hence sectorwise power-trace identity and `(CTL)_s` (along subsequences) ⇔ `(RG-LIM)` for all `L≥2`, including `L=2`. We accept and credit that correction; §4 above supplies the separate full-sequence quantifier warning that even this all-`L` ray convergence does not establish full `(CTL)_s`.
- **Tightness classification.** report §3's `(CTL)⇔(U)+(V)` and four-regime dictionary are consistent with §1 above; our Theorem B adds the unrelated dense-test reduction, and §5 replaces the unmodified action-limit condition with a mod-C version.
- **2D asymptotic new vs prior.** report §3 gives exact `(CTL)_s` and threshold; report §0 item 4 reports numerical errors consistent with `O(N^{-4})`. Neither derived the universal `r_2=r_1/2` cancellation or the explicit coefficient `−(8/81)x(4x−3)`/`C_X=0.00436018898…`; our `checks.py` re-derives `s*`, `X_∞`, all coefficients and exact Bessel errors.
- **No contradiction with prior constants.** `c=1/8192`, `δ`, `log(1/δ)`, `X_free`, `β_eff` rotor crossing match earlier working reports; no constant is changed.

---

## 7. External integration and statement/licence audit (from report verified primary evidence; no new fetches)

All external items are `CLAIMED`/`QUOTE`, not independently re-proved by us; we read report's local raw copies/README where named. No unlicensed file was copied.

1. **Cohen, “One phase or many? What OpenAI’s formal Yang-Mills construction proves about its vacuum, and where it stops”** (2026-11-27; local `[internal archive]`; author Alexander Ross Cohen, Other Mindset Lab; no explicit licence verified → cite only). Claims a Lean 4.32 build (~130 lemmas, 8 files, standard axioms `[propext, Classical.choice, Quot.sound]`, no sorry; not replayed by us) against OpenAI’s formal hierarchy (`OpenAI-YM-20261028` commit `3456e5e7` per Cohen text) proving for every `Final` and `Reads` hierarchy: `SinglePhase ⇔ Clusters(lattice limit) ⇔ UniqueHeat(room) ⇔ |character space|≤1`; dimension-four phase dependence is only via condensates (stress-trace at dimension four); does not settle `(U1)` or `(U2)` and is not a gap theorem. **Mismatch with Opening 4:** it concerns infinite-volume phase uniqueness within OpenAI’s lattice-limit object; it has no statement about principal-tuned finite-box transfer eigenvalues `E_{e,j}^{(N,s)}`, Laplace trace convergence `L_{e,N}(t)`, or no-escape/infinite atoms. It does not imply `(CTL)_s`, `(P)`, `(FV-LIM)` (nor conversely); even if full clustering were known, the UV/density tightness `(U)_s` and fixed-torus coarse compactness remain separate. Use only as statement-fidelity comparator for existence/uniqueness, never as an Opening 4 input.
2. **OpenAI October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25; Apache-2.0; 9,477 Lean files / 9,508 blobs in `submissions/openai-20261028/submission`, per report tree fetch; README/committee: Wightman QFT from 4D Wilson lattice for every simple compact `G`, **not** unique infinite-volume limit, **no mass gap**; KITP 3rd/4th statements; Shoal issues #8/#11). No principal-box spectral convergence or `(FV-LIM)` result; existence/subsequence statement cannot replace `(CTL)_s`/`(P)`. Cite OpenAI + commit + Apache-2.0; do not conflate Oct `YM` pin with `OpenAI-YM-20261028` commit `3456e5e7` used by Cohen (per report handoff).
3. **OpenAI informal 15 Nov** `OpenAI-YM-.../OpenAI-informal-20261115` `continuum-yang-mills-theory.pdf` (9,137,044 bytes; per report; not re-read/replayed here) is the base assumed by arhancanli; `CLAIMED` comparator only.
4. **arhancanli/yang-mills-mass-gap** (created 2026-12-22T14:12:53Z, pushed 2026-12-23T02:16:50Z, commit `8e419872`; **licence None → cite only, do not copy**; README read at `[internal archive]`: WIP, internal AI referees only, “mass gap is NOT proved”. Credits OpenAI Haldane, Grover `arXiv:2611.07400`, Bhattacharjee-Bhattacharya-Lockwood-Romanov-Sessford-Singha Roy v4, Rémondière, Maloney, rStation #4, SYLforge, da Silva Jr, Misumi). Claimed status: one-box test threshold `1/46` proved in Lean for compact groups (test itself only at `β≤1/8832` in Lean); open continuum seed `0.058` (SYLforge; open inequality in README); small box `2×4^3` SU(2) `0<b≤0.91` (threshold `0.0445`); gap conclusion `≥0.035/R_0`; lattice length bound `exp(σb)` with `σ<4.03` open; transport `d>0` open (`d>0.1717` claimed, one-loop `0.2575`); claimed obstructions (coupling non-uniformity `D(n)≥0.35n²`, homogeneous Higgs `D≥2.30`, `θ=π` `D≥4log(4/3)`, `θ=0,D≤2^{-13}` odd topological charge probability `≥0.34`). **Mismatch/audit:** its `D(n)` is a raw double-box partition-function defect at fixed physical `R_0` with bare couplings `β_N(R_0;b)`; our `X_N(s)` is a normalized aspect-2 single-box transfer trace at fixed bare `β_N`; thresholds `0.058`, `1/46`, `0.0445` do not translate to `c=1/8192` or `2/137` (the `2^{-13}` numerical equality is a coincidence). Its claimed obstructions are unverified (`CLAIMED`) and concern its `D(n)` test class, not our `L_{e,N}(t)`; in particular inhomogeneous period-2 couplings (a) and `θ` (c,d) do not apply to translation-invariant `θ=0` exact Wilson pushforwards, while Higgs-phase (b) is a warning about homogeneous positive actions generally. No implication to `(CTL)_s`/`(P)` is proved.
5. **Shoal** `shoal/yang-mills-mass-gap` (snapshot in report; issues #8 V-2, #11 V-5; map construction 17/21 etc.); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` commit `3932084a` (no licence → cite only; SU(2), subsequential, one observable, no gap); `hairer/humanise-yang-mills` PR #339 free-field control (CC-BY-4.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); bharathsrivats/fisher-lorentz-formalization (Apache-2.0; strong coupling area law); ColinBundschu/mass-gap (Apache-2.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0). None supplies Opening 4 spectral convergence; use as consumer/statement/Lean-architecture comparators only.
6. **Purity/one-box and adjacent results** (all `CLAIMED`, no 4D weak-coupling principal-box result): OpenAI Haldane gap (Sept 24); Grover `arXiv:2611.07400`; rStation #2/#4/#10/#11/#20 (AI-generated, no explicit licence, cite only); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D); da Silva Jr Zenodo 25508176 (MIT; open seed `D_ret(L)≤0.058` even `L≥256`); SYLforge; Rémondière Zenodo 24287758 v1.3.2 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, no sorry; Hexagon `2611.00321v2`/`2611.00369v2` CC-BY-4.0; 3D, not 4D); Misumi `arXiv:2612.00849` (R²×T²); Piazza-Shen `arXiv:2610.35286` (2D LSI all couplings); Shen `arXiv:2611.39042`; Nissim `arXiv:2510.22788`; Aronow-Lopatto Hexagon `2610.00512v1`; Yi Yu Zenodo 25530047 (no licence; certified SU(3) plaquette bounds β=6, fixed spacing). **No verified external estimate closes a 4D Wilson step in Opening 4.**

---

## 8. Ledger

| Item | Label | Where |
|---|---|---|
| Finite-`N` principal transfer/traces, definitions `(P)_s`, `(CTL)_s`, `(FV-LIM)_s`, `(RG-LIM)` | `QUOTE`/`PROVED` | report, report, report, report; §1 |
| Even-`L≥2` sectorwise block-spin equivariance (independent correction) | `PROVED` | report §2; accepted §6 |
| 2D SU(2) tuned exact benchmark, `E_{1/2}=2σs`, threshold `s*` | `PROVED`/`QUOTE` + check | report §3; §2.1; `checks.py` §1 |
| **New** universal `r_2=r_1/2` cancellation; 2D principal-box asymptotic (A1)-(A3) and `C_X=0.00436018898…` | `PROVED` + `NUMERICAL` | §2; `checks.py` §2-3 |
| **New** dense-time theorem (`D` dense ⇒ all `t>0`) for `(CTL)_s` and `(RG-LIM)` | `PROVED` | §3 |
| **New** quantifier erratum: geometric-ray convergence (even all `L,N_0`) ⇏ full `(CTL)_s`; counterexample `a_N` | `PROVED` logical / `COUNTEREXAMPLE` | §4; `checks.py` §4 |
| **New** `(ALIM-mod-C)` criterion, unmodified `(ALIM)` non-necessity counterexample, Schatten-`p` proof of all-`t` trace convergence | `PROVED` under `(SCH_p)`; `PROVED-CONDITIONAL` on analytic-kernel lemma; `COUNTEREXAMPLE` | §5; `checks.py` §5 |
| Tightness-escape `(CTL)⇔(U)+(V)`, four-regime dictionary, 2D/2+1D/escape examples | `PROVED`/`COUNTEREXAMPLE` (abstract/2D/fixed coupling) | report §3, report, report, report; §1 |
| External audit Cohen, OpenAI Oct/Nov, arhancanli, Shoal, comparators | `CLAIMED`/`QUOTE`, credited, licences noted | §7; report REPORT §0-§8, HANDOFF |
| Actual 4D SU(2) principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, `E` | **OPEN** | throughout |

**OPEN / blockers.**
- **O1:** Prove or disprove actual 4D SU(2) principal-tuned `(CTL)_s` (any dense set of times suffices by Theorem B); equivalently prove/refute convergence along a full sequence, not only geometric rays (§4). No counterexample principal-tuned known.
- **O2:** Prove `(ALIM-mod-C)` + `(SCH_p)` for the exact coarse actions `A_K^{(N_0)}` on a fixed coarse torus, or a weaker tightness/convergence input `(U)+(V)` at one `s>0`.
- **O3:** Prove `(P)_s`/no-escape/infinite-atom lower bounds at one `s`; evaluate/estimate `X_cont(s)` or `D_cont` for actual Wilson. `(B_tun)` needs only a single-time trace and does not require `(P)`.
- **O4:** No verified external theorem (Cohen, OpenAI Oct/Nov, arhancanli, one-box/purity lineage, 3D/2D results) supplies any of O1-O3. No breakthrough breakthrough; Clay problem remains **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
