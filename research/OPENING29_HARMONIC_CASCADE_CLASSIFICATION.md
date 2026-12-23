# Opening 29 harmonic-transform calculus and tail-cascade classification: corrections and exact checks

**Slot:** report (Reserve 8, Opening 29: `c2 infinity = B_L, history, tail attractor`) · **Wave:** report · **Date:** 2026-12-23
**Status of actual 4D SU(2) Wilson problem:** `OPEN`. Nothing below proves `c_2^∞=B_L`, history independence, actual tail contraction, `B_eff≤B_L`, Smith `E`, or a mass gap for actual 4D SU(2) Wilson lattice gauge theory. All mathematical results are exact statements about the abstract exact-shooting weighted-harmonic transform, deterministic cascade models, or explicitly stated analytic/finite local classes. See `the working archive` for the full derivation, errata table and credits.

This note records four exact corrections/refinements to the Opening-29 weighted-calculus corpus (report, report, report), together with a complete spectral/orbit classification of finite-dimensional affine tail cascades and reproducible pure-stdlib checks (`checks.py`: **45 PASS / 0 FAIL**).

---

## 1. Corrected weighted-harmonic Toeplitz lemma

Under the exact-shooting split (`u_{j+1}=u_j−A_L−c_2(j)/u_j−r_j`, `u_N=h`, `e_N=u_0−h−A_LN=O_h(1)+Σ_{j<N}c_2(j)/u_j`), the log coefficient is governed by
\[
W_N(f)=\sum_{j=0}^{N-1}\frac{f(j)}{h+A(N-j)}=\sum_{m=1}^{N}\frac{f(N-m)}{h+Am},\qquad S_N=W_N(1)=\frac1A\log N+O_h(1),
\]
with `B_eff(f)=lim_N A W_N(f)/log N`.

### 1.1 Counterexample to the bulk-convergence criterion (`COUNTEREXAMPLE`)

report Lemma 1 claimed that convergence of `Δ_j^{(N)}` to `δ` on every bulk interval `[εN,(1−ε)N]` implies `W_N(Δ)=δS_N+O_h(1)`. This is false because the harmonic kernel is singular at `j=N` (top boundary `m=N−j=O(1)` carries a full `log N`).

Take `L_N=⌊√N⌋` and `Δ_j^{(N)}=1` for `N−L_N≤j<N`, `0` otherwise. For every fixed `ε>0`, `[εN,(1−ε)N]` is disjoint from the spike for large `N`, so the bulk condition holds with `δ=0`; yet
\[
W_N(Δ^{(N)})=\sum_{m=1}^{L_N}\frac1{h+Am}=\frac1A\log\frac{h+A(L_N+1)}{h+A}+O\!\Big(\frac1{h+AL_N}\Big)\longrightarrow+\infty,
\]
like `(1/(2A))\log N`. For `h=100,A=2/5`: `W_{100}=0.097859727`, `W_{400}=0.192032708`, `W_{1600}=0.370361214`, `W_{10^4}=0.839753653`, `W_{10^6}=4.019597981`, with bulk maximum identically `0` in every case.

### 1.2 Replacement-error correction (`COUNTEREXAMPLE` + repaired `PROVED` bound)

The statement that `u_j=h+A(N−j)+O_h(\log N)` (or the linear band `h+(A/2)(N−j)≤u_j≤h+(3A/2)(N−j)`) allows replacing `u_j` by `h+A(N−j)` with `O_h(1)` error is false as stated: the error is `O_h(\log N)` under the uniform band and `Θ(\log N)` under the linear band (take `Δ_j≡1`). The actual exact-shooting comparison (`C2_ATTRACTOR.md` line 226) is `u_{N-m}=h+Am+O_h(\log(1+m))` uniformly in `N`, which does give
\[
\Big|\sum_{j<N}\Delta_j\Big(\frac1{u_j}-\frac1{h+A(N-j)}\Big)\Big|=O_h(1)
\]
for bounded `Δ_j`, because `Σ_{m≥1}\log(1+m)/[(h+Am)(h+\tfrac A2m)]<∞`.

### 1.3 Repaired positive theorem (`PROVED`)

**Abel bounded-partial-sum theorem.** Let `e_j` have partial sums `E_n=Σ_{j<n}e_j` with `M=sup_n|E_n|<∞`. Then for every `N≥1`,
\[
\Big|\sum_{j<N}\frac{e_j}{h+A(N-j)}\Big|\le\frac{2M}{h+A}.
\]
Proof: write `w_m=1/(h+Am)` (decreasing) and sum by parts; the telescoping weight difference is at most `w_1`. Hence if `c_2(j)=b+e_j` with bounded partial sums of `e`, then `W_N(c_2)=bS_N+O_h(M)`, so `B_eff=b` and the weighted remainder is bounded. This covers periodic/quasiperiodic mean-zero oscillations, alternating errors, convergent perturbations, and finite linear combinations of semisimple unit-circle modes (`λ≠1`). It correctly proves the period-2 neutral-cycle witness (no pointwise convergence, slope = period mean) without the false bulk hypothesis. Exact rational checks (`h=100,A=2/5`): alternating max `0.00996016≤2/(h+A)=0.01992032`; period-3 `(1,−1,0)` same bound; geometric `2^{−j}` max `0.01937741≤4/(h+A)`.

---

## 2. θ=π correction to the planar-rotation orbit average (`COUNTEREXAMPLE` + corrected `PROVED` formula)

report eq. (3.5) gives, for a planar rotation `M_rot` with eigenvalues `e^{±iθ}`, `θ∉2πZ`, the orbit average `Q_rot(A)=((q11+q22)/2)(x²+y²)`. At `θ=π` (`M_rot=−I`, orthogonal, `θ∉2πZ`) this fails.

Exact rational counterexample: `Q=[[1,1/2],[1/2,−1/2]]`, `A=(2,1)`. The orbit is `±A`, so the mean is `Q(A)=11/2`; the trace formula gives `(1/2)/2·5=5/4`. Difference `17/4`, giving `B_eff` log-slope error `17/(4A)` (`85/8` at `A=2/5`). Hence `W_N` for the constant sequence `c_2=Q(A)` has slope `11/2` versus predicted `5/4`. Direction dependence at `θ=π`: `Q(1,0)=1` but `Q(0,1)=−1/2` at the same `|A|²=1`.

**Corrected formula (`PROVED`):** in an orthonormal frame where `M_rot` is an orthogonal rotation by `θ∉πZ`, the mean is `½Tr(Q|_plane)|A|²`; at `θ=π` it is `Q(A_{−1})` on the `(−1)`-eigenspace; for a general diagonalizable elliptic `M`, it is the unique `M`-invariant quadratic form on the rotation plane (coordinate-invariant; equal to the trace formula only in an orthonormal rotation frame). Checks: `θ=π/2` (`J_90`) gives `5/4`; rational orthogonal rotation `(3/5,4/5)` gives finite mean `1.252` at 2000 steps approaching `5/4`; two forms `Q=[[1,1/2],[1/2,−1/2]]` and `Q_2=[[1,0],[0,−1/2]]` with equal trace have the same `θ=π/2` mean but differ at `θ=π` (`11/2` vs `7/2`), because the off-diagonal term is not killed when `λ²=1`.

---

## 3. Sharp Jordan-block classification for affine tail cascades (`PROVED` finite-dimensional class)

Let `R_{j+1}=MR_j+G` and `c_2(j)=c_0+ℓ(R_j)+Q(R_j,R_j)` with arbitrary finite-dimensional `M` and symmetric quadratic `Q`.

**Monomial/Jordan asymptotics (`h>0,A>0`):**
- `λ=1`, degree `p≥1`: `W_N(j^p)=(N^p/A)\log N+O(N^p)`; `p=0`: `W_N(1)=(1/A)\log N+O_h(1)`. Thus an `ℓ`-visible Jordan block of size `r≥2` at `λ=1` (homogeneous) has `W_N~aN^{r−1}\log N/A`; a forced nonsolvable block raises the degree by one.
- `λ≠1` on the unit circle, `p≥0`: `W_N(j^pλ^j)=λ^N N^p S_λ(h,A)+O(N^{p−1})`, where `S_λ(h,A)=Σ_{m≥1}λ^{−m}/(h+Am)` (`S_λ(0,A)=−(1/A)\log(1−λ^{−1})≠0`). Hence a Jordan block of size `r≥2` at `λ≠1` gives `|W_N|=Θ(N^{r−1})`; **only semisimple** (`r=1`) unit-circle modes have bounded remainder.
- `|λ|>1`: `W_N` is dominated by `m=O(1)` and grows exponentially like `|\lambda|^{2N}N^q/(h+A)` unless the leading observable projection vanishes.
- `|λ|<1`: `O(j^pρ^j)` transients contribute `O_h(1/N)` to `W_N`.

**Quadratic resonance:** in `Q(M^jA,M^jA)` products `λ_i^jλ_k^j` occur. If `λ_iλ_k=1` (i.e. `λ_i=λ_k=1`, `λ_i=λ_k=−1`, or a conjugate pair `e^{±iθ}`) the oscillatory factor is `1`: semisimple pairs give a constant contribution to `B_eff`, while nonsemisimple pairs give polynomial `N^p\log N/A` divergence; if `λ_iλ_k≠1` on the unit circle, growth is `N^p`; if `|λ_iλ_k|>1`, exponential.

**Bounded-orbit classification (`PROVED`):** assume no visible unstable/Jordan/`λ=1` growth, `M` diagonalizable on the unit circle, and no forced secular `λ=1` growth. Then `R_j=V_*+M_rot^jA+O(j^{p_<}ρ^j)` and
\[
W_N(c_2)=\frac{\bar c}{A}\log N+O_h(1)+O(1/N),\qquad B_{\rm eff}=\bar c,
\]
\[
\bar c=c_0+\ell(V_*)+Q(V_*,V_*)+\lim_{J\to\infty}\frac1J\sum_{j=0}^{J-1}Q(M_{rot}^jA,M_{rot}^jA).
\]
Decomposing the unit-circle center: `λ=−1` contributes `Q(A_{−1})`; each orthogonal plane `θ∈(0,π)` contributes `½Tr(Q|_plane)|A_θ|²`; general non-normal `M` uses the invariant quadratic form. History independence in a ball holds iff, on the free center directions,
\[
\ell|_{V_1}+2Q(V_*,\cdot)|_{V_1}=0,\quad Q|_{V_1\times V_1}=0,\quad
\Tr(P_\theta QP_\theta)=0\ \ (\theta\in(0,\pi)),\quad
Q|_{E_{−1}\times E_{−1}}=0.
\]
This refines report (3.8): for generic rotation planes only the trace condition is needed (`q12` invisible), while `λ=−1` requires the full quadratic form `Q|_{E_{−1}\times E_{−1}}=0`. Stable tails never affect `B_eff`; `V_1` history enters linearly and quadratically.

**Corrections to report (`COUNTEREXAMPLE` to bottom line and S4.7-S4.8):**
- `J_2(−1)`: `M^j=(−1)^j[[1,−j],[0,1]]`, `ℓ(M^jδ)=j(−1)^{j+1}`. Exact small-`N` sums grow (`W_{10}=0.049804`, `W_{20}=0.099615`, `W_{40}=0.199255` at `h=A=1`); float `W_{1600}=490.77`, `W_N/N→0.306853=|Σ(−1)^m/(1+m)|`. It is **not** `O(1)`.
- `J_3(−1)`: `c_2(j)=(−1)^j j(j−1)/2`; `W_{200}/W_{100}=4.046`, `W_{400}/W_{200}=4.023`, `W_N/N²→−0.153`. Growth is `N²=N^{r−1}`, not `N^{r−2}=N¹`; the S4.8 assertion `W_{200}/W_{100}∈(1.7,2.3)` is false.
- `λ=1` polynomial `j²`: `W_{800}/W_{400}=4.663`, `W_{1600}/W_{800}=4.574` (`N²\log N`); `J_2(1)` forced `r_j=j` satisfies the exact identity `W_N(j)=(N+h/A)S_N−N/A`.

---

## 4. Finite-jet obstruction and local testbed rechecks (`PROVED`/`COUNTEREXAMPLE` in stated classes)

- **Positive-`θ` analytic `M`-jet straddle (`M=0..12`):** `f_0(v)=v/2+8/5`, `f_θ(v)=v/2+8/5+θ_M v^{M+1}` with `θ_M=(1/2000)(1000/3201)^{M+1}>0` have identical `M`-jets at `v=0`, are contractions on `[3,3201/1000]`, and have fixed points `16/5` and `3201/1000` giving `B_eff(0)=0.149 < B_L(13) < 0.150=B_eff(θ_M)`. Exact rational check; general construction for every `M` (e.g. `M=100`).
- **`C^∞` all-order flat straddle:** `f_0(v)=v/2+299/4000` versus `f_θ(v)=f_0(v)+θ exp(−1/v²)` with `θ=−1/[4000 exp(−1/0.149²)]` share the same Taylor series at `0` to all orders; fixed points `0.1495` and `0.149` straddle exact `B_L(13)∈[0.1492131059978967,0.1492131059978968]`; contraction `f_θ'∈[0.3388,0.5]` on `[0.1489,0.1491]` is exact rational-certified. Hence finite jets (and in `C^∞`, even the full formal series) cannot decide tuning; analyticity plus global/path control is needed.
- **Quoted local Wilson-tail testbed (finite four-link model, `m²=1`, not 4D data):** `c_2^{S_W}(τ)=1507/6144−(167/384)τ+(1/8)τ²`; affine local tail `τ'=τ/2+μ` gives `B_eff=c_2^{S_W}(1/2)=121/2048<B_L(3)` and `c_2^{S_W}(2/5)=14027/153600` between `B_L(3)` and `B_L(13)`. Cross-`Q` rank-one identity `(19/128)²=(1/8)(361/2048)` rechecked exactly. These are finite local arithmetic only.

---

## 5. What remains OPEN for actual 4D SU(2) Wilson

Actual 4D SU(2) Wilson targets remain `OPEN`: the numerical value/sign of `B_eff=c_2(R_*^G)`; `B_eff≤B_L` and `B_eff=B_L`; `(SI)`/`(F1-lin)` and the missing `BP_RG2` support; actual tail contraction/total-contraction and invariant ball; exclusion/centering of actual neutral/Jordan modes; literal pointwise `(E1)` transient criterion; Smith `E`, `(O4c)/(LOC2)`, `(H1)`, `(H2)`, and any mass-gap or a breakthrough claim. The corrections above restrict what any future actual-Wilson proof may invoke from the weighted-calculus layer: either the Abel bounded-partial-sum criterion, a quantitative top-boundary-controlled slow-decay envelope, or the `O_h(\log(1+m))` exact-shooting comparison; and any neutral-mode analysis must distinguish semisimple rotation planes, `λ=−1` (full `Q`), and nonsemisimple Jordan blocks.

---

## 6. Reproducibility, scope, credits

Run `python3 checks.py` from `the working archive`: pure Python 3 stdlib, exact `Fraction` interval enclosures and algebra, labelled float tables; output `checks.log` (`PASS=45 FAIL=0`) and CSV tables. No external input is used as a 4D Wilson theorem. Scope-limited external credits following the report survey (`the working archive`, snapshot 2026-12-23 04:20Z) include: Clay Mathematics Institute Yang-Mills page (unsolved); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, no uniqueness/gap); Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence file, do not copy files); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0), S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0); Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Yi Yu Zenodo 25530047 (cite only); rStation AI-generated preprints (cite URLs only); Smith Zenodo 24094979 (CC-BY-4.0); One Cube Hexagon `2610.00341v7` (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Cohen "One phase or many?"; Grover arXiv:2611.07400; an external public claim Haldane gap preprint; arhancanli/yang-mills-mass-gap (cite only, no licence). Internal inputs: report, report, report, report, report; earlier working reports/earlier working reports/earlier working reports and report/225/226/236/239/291/294/320. Public submission via `the release process/submit_public.py` only; no direct `the public repository` edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
