# Nonzero-coupling truncation ceiling for the single-plaquette SU(2) loop-equation / Schwinger-Dyson / IBP moment bootstrap

## Summary

We study finite-degree truncations of the Schwinger-Dyson / integration-by-parts (IBP) moment hierarchy for SU(2) lattice gauge theory on the exactly solvable single-plaquette sector, at **nonzero coupling** `x`. The full infinite hierarchy plus positivity uniquely determines the single-plaquette Gibbs law for every real `x`; at `x=0` every finite-degree truncation leaves the next Wilson loop free with a sharp positivity interval. Here we settle the nonzero-coupling case by exact certified computation.

1. **Explicit nonzero-coupling spurious measures (N=2, x=3).** The degree-`≤2` single-plaquette IBP equations at `x=3` are solved exactly, with all moments affine in `s=m_1`: `m_2=4−s`, `m_3=(16/3)s−4`, `m_4=68/3−(92/9)s`. Two explicit positive rational atomic class probability measures satisfy the entire degree-`≤2` truncation yet differ in `m_4` and in `W_4`:
   - `μ_L=(1/80)δ_{−2}+(27/40)δ_{4/3}+(5/16)δ_2`, moments `(1, 3/2, 5/2, 4, 22/3)`, `W_4=−2/3`;
   - `μ_int=(25/2786)δ_{−2}+(36/199)δ_1+(768/1393)δ_{3/2}+(103/398)δ_2`, moments `(1, 300/199, 496/199, 804/199, 1444/199)`, `W_4=−142/199`.
   Both have zero IBP residual for `k=0,1,2` at `x=3`, so finite-degree loop equations at nonzero coupling still do not determine the next Wilson loop.

2. **Sharp truncation interval at N=2, x=3.** The exact feasible set of `s=m_1` is `[3/2, s_U]`, where `s_U∈(1.526,1.527)` (`s_U≈1.526717151171`) is the unique root in that interval of `5s^3−20s^2−44s+96=0`; the localizing determinant factors as `(4/9)(2s−3)(5s+12)`. The lower endpoint is attained by the explicit rational atomic measure `μ_L`. The sharp range of `m_4` is `[m_4(s_U), 22/3]` with `m_4(s_U)≈7.060224676920`. The true Gibbs moment `m_1(3)` is strictly inside at `≈1.525452151498…`.

3. **Sharp truncation interval at N=4, x=2.** For degree `≤4` at `x=2`, `m_2=4−(3/2)s`, `m_3=−6+7s`, `m_4=31−(39/2)s`, `m_5=−93+(155/2)s`, `m_6=803/2−(1173/4)s`. The exact feasible set is `[s_L,s_U]` with `s_L∈(1.3151273,1.3151274)` the unique root of the localizing determinant `945−(5805/4)s+(675/4)s^2+(4725/16)s^3=0` and `s_U∈(1.3163870,1.3163871)` the unique root of the Hankel determinant `981−(3483/4)s−(513/2)s^2+(405/2)s^3+(1575/32)s^4=0`. The next unconstrained Wilson loop is `W_6(s)=499/2−(759/4)s`, ranging sharply over
\[
W_6\in[W_6(s_U),\,W_6(s_L)]\approx[-0.284438404825,\,-0.045413554878],
\]
a non-singleton interval of width `≈0.2390`. The true Gibbs `m_1(2)≈1.316094534719…` is strictly interior. Exact rational enclosures for both endpoints and for `W_6(s_L),W_6(s_U)` are recorded in the certificate log.

4. **Exact 4D finite-box incidence check.** On the exact finite 4D tori `2×2×2×2` and `3×2×2×2`, every oriented link lies in exactly `2(d−1)=6` geometric plaquettes (all 64 and 96 oriented links enumerated), and `tr(M)tr(N)=tr(MN)+tr(MN^{−1})` holds exactly on rational unit quaternions. This confirms the structural finite-`N` lattice loop-equation factor: varying a link couples to 6 plaquettes and concatenates a length-`L` loop with a 4-edge plaquette, giving length `L+4`.

**Scope.** The quantitative sharp-interval and spurious-measure results are exact theorems about the single-plaquette (zero-dimensional) SU(2) class-measure sector: central probability measures on `t=tr U∈[−2,2]`, with single-plaquette winding Wilson loops. The 4D part is an exact finite-box combinatorial check of the length `L→L+4` structure, not a determination of 4D SU(2) Wilson loop expectations. Actual 4D SU(2) Wilson lattice gauge theory - existence, mass gap, continuum limit, and the Clay problem - remains open and is not addressed by these computations. Finite-group or finite-configuration testbeds have a finite-dimensional observable algebra and can saturate rank at finite loop length; such saturation is not evidence for uniqueness in the continuous Wilson theory.

---

## 1. Setup

For a central probability measure `μ` on SU(2), let `t(U)=χ_{1/2}(U)=tr U∈[−2,2]` and `m_k=∫t^k dμ`. Every probability measure on `[−2,2]` arises as the `t`-pushforward of a central SU(2) class measure. The single-plaquette winding-`n` Wilson loop is `W_n=∫P_n(t)dμ` where `P_n(t)=2T_n(t/2)=χ_{1/2}(U^n)` is monic (`P_0=2`, `P_1=t`, `P_2=t^2−2`, `P_4=t^4−4t^2+2`, `P_6=t^6−6t^4+9t^2−2`).

For the single-plaquette Gibbs measure `dμ_x∝e^{xt}\sqrt{4−t^2}dt` on `[−2,2]` (`x∈R`), integration by parts gives the exact polynomial Schwinger-Dyson/IBP hierarchy
\[
4k\,m_{k-1}-(k+3)m_{k+1}+x(4m_k-m_{k+2})=0,\qquad k\ge0,\quad m_0=1. \tag{1}
\]
The full hierarchy plus positivity has a unique positive probability solution for every real `x`; at `x=0` it forces the Haar semicircle law (`m_{2j}=C_j`, `m_{2j+1}=0`). Every finite-degree truncation `k=0..N` of (1) leaves a free boundary.

## 2. Exact nonzero-coupling truncation geometry

For `x≠0`, the equations `k=0..N` are `N+1` linear equations in moments `m_1..m_{N+2}` with `m_0=1`, so all moments are rational affine functions of the single parameter `s=m_1`. Positivity of a representing measure on `[−2,2]` is characterized by the univariate truncated-moment PSD conditions (Markov-Krein / Curto-Fialkow): for even degree `2k`,
\[
H_k=(m_{i+j})_{0\le i,j\le k}\succeq0,\qquad
L_k=(4m_{i+j}-m_{i+j+2})_{0\le i,j\le k-1}\succeq0. \tag{2}
\]
For `N=2` (`2k=4`, `k=2`) and `N=4` (`2k=6`, `k=3`), (2) consists of exact polynomial inequalities in `s` with rational coefficients. All root isolations use exact Sturm sequences over the rationals.

### 2.1 N=2 at x=3

Substituting `x=3` in (1) yields `m_2=4−s`, `m_3=(16/3)s−4`, `m_4=68/3−(92/9)s`. The determinants are
\[
H_1(s)=4-s-s^2,\quad
H_2(s)=\frac{5s^3-20s^2-44s+96}{9},\quad
L_2(s)=\frac49(2s-3)(5s+12).
\]
On the positive branch, `L_2⪰0` requires `s≥3/2` and `H_2⪰0` requires `s≤s_U`, where `s_U` is the unique root of `5s^3−20s^2−44s+96=0` in `(1.526,1.527)`. All principal minors are certified nonnegative on `[3/2,s_U]` and strictly positive at interior points, so the exact feasible set is `[3/2,s_U]`.

The lower endpoint `s=3/2` is attained by `μ_L=(1/80)δ_{−2}+(27/40)δ_{4/3}+(5/16)δ_2`, with moments `(1,3/2,5/2,4,22/3)` and IBP residuals `0,0,0` for `k=0,1,2`. The interior point `s=300/199` is attained by `μ_int=(25/2786)δ_{−2}+(36/199)δ_1+(768/1393)δ_{3/2}+(103/398)δ_2`, with moments `(1,300/199,496/199,804/199,1444/199)` and residuals `0,0,0`. Hence
\[
m_4(\mu_L)=\frac{22}{3}\neq\frac{1444}{199}=m_4(\mu_{\rm int}),\qquad
W_4(\mu_L)=-\frac23\neq-\frac{142}{199}=W_4(\mu_{\rm int}),
\]
which is an explicit positive rational atomic counterexample to uniqueness of the degree-`≤2` IBP truncation at nonzero coupling `x=3`. The sharp `m_4` range on `[3/2,s_U]` is `[m_4(s_U),22/3]`, `m_4(s_U)≈7.060224676920`. The upper endpoint is attained by a positive atomic representing measure from the truncated-moment theorem at `H_2=0` with `L_2≻0`. The true Gibbs moment `m_1(3)` is enclosed rigorously by a Bessel series at `≈1.525452151498…`, strictly inside `(3/2,s_U)`.

### 2.2 N=4 at x=2

At `x=2`, (1) gives
\[
m_2=4-\frac32s,\quad m_3=-6+7s,\quad m_4=31-\frac{39}{2}s,\quad
m_5=-93+\frac{155}{2}s,\quad m_6=\frac{803}{2}-\frac{1173}{4}s.
\]
The boundary determinants are
\[
L_3(s)=945-\frac{5805}{4}s+\frac{675}{4}s^2+\frac{4725}{16}s^3,\qquad
H_3(s)=981-\frac{3483}{4}s-\frac{513}{2}s^2+\frac{405}{2}s^3+\frac{1575}{32}s^4.
\]
Exact Sturm counts isolate a unique root `s_L∈(1.3151273,1.3151274)` of `L_3` and a unique root `s_U∈(1.3163870,1.3163871)` of `H_3`, with `s_L<s_U`. All principal minors of `H_3,L_3` are strictly positive at `s_0=329/250=1.316` and certified nonnegative throughout `[s_L,s_U]`; exact sign and root checks outside exclude other feasible values. Thus the feasible set is exactly `[s_L,s_U]`. The next Wilson loop is
\[
W_6(s)=m_6-6m_4+9m_2-2=\frac{499}{2}-\frac{759}{4}s,
\]
so the sharp truncated range is `W_6∈[W_6(s_U),W_6(s_L)]≈[−0.284438404825,−0.045413554878]`. The true Gibbs `m_1(2)` is enclosed at `≈1.316094534719…`, strictly inside `(s_L,s_U)`. Thus the Gibbs measure is an interior point of the truncated cone and the full hierarchy plus positivity is still required to select it.

## 3. Exact 4D finite-box incidence check

We enumerate oriented links `(site,μ)` and geometric plaquettes on the exact 4D tori `2×2×2×2` (64 oriented links) and `3×2×2×2` (96 oriented links). On both, every oriented link belongs to exactly `2(d−1)=6` geometric plaquettes. In the finite-`N` lattice loop equation obtained by varying a link, each link therefore couples to 6 plaquette terms and each term concatenates a length-`L` loop with a 4-edge plaquette, producing loops of length `L+4`. The exact SU(2) trace identity `tr(M)tr(N)=tr(MN)+tr(MN^{−1})`, checked on all pairs from six rational unit quaternions, makes the hierarchy linear on based loops. This is a finite combinatorial check of the length-growth structure, not an actual-Wilson expectation theorem.

## 4. Certified computation and scope

The companion pure-standard-library Python certificate (`Fraction` arithmetic, deterministic, no file or network reads) checks every constant, factorisation, principal-minor sign, Sturm root bracket, explicit atomic moment, IBP residual, Bessel enclosure, and finite-box incidence count; it reports **58 PASS / 0 FAIL**.

All quantitative theorems here concern the single-plaquette SU(2) class-measure sector. The 4D lattice discussion is a finite-box structural/combinatorial check. Actual 4D SU(2) Wilson existence, mass gap, continuum limit, loop expectations, and the Clay problem remain open; no finite-dimensional, finite-group, or single-plaquette testbed result is claimed as a proof for the 4D SU(2) Wilson theory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
