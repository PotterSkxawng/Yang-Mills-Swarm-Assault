# Schwinger-Dyson/IBP moment-bootstrap ceiling for SU(2) Wilson loops on a single plaquette

## Summary

We study the loop-equation / Schwinger-Dyson / integration-by-parts moment bootstrap for SU(2) lattice gauge theory on the exactly solvable single-plaquette sector. Three exact results are proved and certified in pure standard-library arithmetic:

1. **All-order loop-moment ambiguity.** For every K≥1 there are explicit positive rational atomic class probability measures on SU(2) whose single-plaquette Wilson-loop expectations W_1,…,W_K coincide and whose W_{K+1} differ by the exact nonzero rational (−1)^{K+1}(K+1)!·2^{(2−(K+1)−(K+1)²)/2}.
2. **Full hierarchy determinacy.** The complete polynomial Schwinger-Dyson/IBP hierarchy of the single plaquette is the moment recurrence 4k m_{k−1}−(k+3)m_{k+1}+x(4m_k−m_{k+2})=0. Together with positivity it has a unique probability solution for every real coupling x; at x=0 it forces the Haar law (Catalan moments). The previously exhibited five-moment counterexample (matching Haar W_1..W_5 and giving W_6=+1/2) satisfies only the degree-≤4 truncation and has exact residual −4 at degree 5.
3. **Sharp truncated ceiling.** A degree-≤N truncation fixes W_1..W_{N+1} at Haar values but leaves W_{N+2} free with a sharp rational interval. For N=4 this is **W_6 ∈ [−1, 5/3]** (moment m_6∈[4,20/3]), with both endpoints attained by explicit positive atomic measures. For general N the intervals are explicit: W_{2k}∈[−1, 1+2/k] for N=2k−2 (k≥2), |W_{2j+3}|≤(j+3)/(j+2) for N=2j+1, and W_2∈[−2,2] for N=0.

A structural observation on a 4D lattice closes the discussion: each link lies in six plaquettes, so the exact finite-N lattice loop equation couples a loop of length L to concatenated loops of length L+4; for SU(2) the trace identity tr(M)tr(N)=tr(MN)+tr(MN^{−1}) makes the loop-equation hierarchy linear on based Wilson loops, but it is unbounded in loop length, so every finite-length truncation has a free boundary.

**Scope.** All quantitative theorems concern the single-plaquette SU(2) class-measure sector (one-plaquette winding Wilson loops). The 4D discussion is a structural obstruction, not a determination of 4D SU(2) Wilson loop expectations. Actual 4D SU(2) Wilson existence, mass gap, continuum limit, and the Clay problem remain open.

---

## 1. Setup

For a central probability measure μ on SU(2), put t(U)=χ_{1/2}(U)=tr U∈[−2,2] and m_k=∫t^k dμ. Every probability measure on [−2,2] is the t-distribution of a central probability measure on SU(2). For a plaquette holonomy U, the Wilson loop winding n times is
\[
W_n=\int \chi_{1/2}(U^n)\,d\mu=\int_{-2}^{2}P_n(t)\,d\mu(t),\qquad P_n(t)=2T_n(t/2)=\chi_{1/2}(U^n),
\]
with P_0=2, P_1=t, P_{n+1}=tP_n−P_{n−1}. For n≥1, P_n is monic of degree n with integer coefficients: P_2=t²−2, P_3=t³−3t, P_4=t⁴−4t²+2, P_5=t⁵−5t³+5t, P_6=t⁶−6t⁴+9t²−2.

For Haar measure, m_{2j}=C_j=(1/(j+1))·binom(2j,j) (Catalan: 1,1,2,5,14,42,…), odd moments vanish, W_1=0, W_2=−1, and W_n=0 for n≥3.

The single-plaquette Gibbs measure at coupling x∈R has t-density e^{xt}√(4−t²)/(2πc_0(x)), c_0(x)=I_1(2x)/x.

## 2. Theorem 1: all-order Prouhet loop-moment counterexamples

**Theorem 1.** For every K≥1, with m=K+1, there exist two positive rational atomic class probability measures μ_A, μ_B on SU(2) with
\[
W_n(\mu_A)=W_n(\mu_B)\quad(1\le n\le K),\qquad
W_m(\mu_A)-W_m(\mu_B)=(-1)^m m!\,2^{(2-m-m^2)/2}\ne0.
\]

**Proof.** Let A_m={a∈{0,…,2^m−1}: binary digit sum even}, B_m={b: digit sum odd}. Both have size 2^{m−1}, and the Thue-Morse/Prouhet identity
\[
\sum_{a\in A_m}e^{at}-\sum_{b\in B_m}e^{bt}=\prod_{j=0}^{m-1}(1-e^{2^j t})=(-1)^m2^{m(m-1)/2}t^m+O(t^{m+1})
\]
gives equal power sums up to degree m−1 and difference (−1)^m m!2^{m(m−1)/2} at degree m. Map a∈{0,…,2^m−1} to φ(a)=(2a−(2^m−1))/2^m ∈(−1,1)⊂[−2,2]; let μ_A, μ_B be uniform on φ(A_m), φ(B_m). The affine map scales the degree-m power-sum difference by 2^{(1−m)m}/2^{m−1}=2^{1−m²}. Since P_n is monic of degree n, W_n agrees for n<m and the degree-m difference is
\[
2^{1-m^2}\cdot\frac{(-1)^m m!\,2^{m(m-1)/2}}{1}=(-1)^m m!\,2^{(2-m-m^2)/2}.
\]
All atoms and weights are rational. ∎

Explicit first cases:
- m=2: μ_A on {−3/4,3/4}, μ_B on {−1/4,1/4}; W_1 equal, W_2 difference +1/2.
- m=3: μ_A on {−7/8,−1/8,3/8,5/8}, μ_B on {−5/8,−3/8,1/8,7/8}; W_1,W_2 equal, W_3 difference −3/16.

## 3. Theorem 2: full Schwinger-Dyson/IBP hierarchy

For dν_x(t)=e^{xt}√(4−t²)dt and every polynomial f, integration by parts gives
\[
0=\int_{-2}^{2}\frac{d}{dt}\Big[(4-t^2)f(t)e^{xt}\sqrt{4-t^2}\Big]dt
=\int\Big[(4-t^2)f'(t)+(x(4-t^2)-3t)f(t)\Big]d\mu_x(t).
\]
With f=t^k and m_j=∫t^j dμ_x, m_0=1:
\[
\boxed{\,4k\,m_{k-1}-(k+3)m_{k+1}+x(4m_k-m_{k+2})=0\,}\qquad(k\ge0).
\]

**Theorem 2.** Fix real x. A positive probability measure μ on [−2,2] satisfies these polynomial identities for all k≥0 if and only if μ is the single-plaquette Gibbs measure μ_x.

**Proof.** Necessity follows from sufficiency by the Cauchy transform F(z)=∫dμ(t)/(z−t), z∈C\[−2,2]. Applying the identity to f(t)=1/(z−t) gives the first-order ODE
\[
(4-z^2)F'(z)=\big(x(4-z^2)-z\big)F(z)+2+xz+x m_1.
\]
Its homogeneous solution is C e^{xz}√(4−z²); this grows (or, at x=0, grows like |z|) along a real direction to ∞, while F(z)=1/z+O(z^{−2})→0, so C=0. Hence F, and therefore μ, is unique; the Gibbs measure is a solution. ∎

At x=0 the recurrence gives m_1=0 from k=0 and m_{k+1}=4k/(k+3)m_{k−1} for k≥1, hence m_{2j}=C_j and odd moments 0: Haar is the unique solution. A previously studied positive atomic measure ν matching Haar W_1..W_5 (hence m_0..m_5) satisfies the identities for k=0..4 and has left side 20m_4−8m_6=40−44=−4 at k=5. So finite moment matching is not a full Schwinger-Dyson solution, whereas the full hierarchy is complete.

## 4. Theorem 3: sharp finite-truncation intervals

Let T_N be the positive measures on [−2,2] with m_0=1 satisfying the x=0 identities for k=0,…,N. They fix m_1,…,m_{N+1} at Haar values (so W_1..W_{N+1} are fixed) and leave m_{N+2} free.

**Theorem 3 (N=4).** For every μ∈T_4, m_6∈[4, 20/3], equivalently W_6=m_6−5∈[−1, 5/3]. Both endpoints are attained:
\[
\mu_L=\tfrac12\delta_0+\tfrac14(\delta_{\sqrt2}+\delta_{-\sqrt2})\quad(m_6=4,\ W_6=-1),
\]
\[
\mu_U=\tfrac1{20}(\delta_2+\delta_{-2})+\tfrac9{20}(\delta_{\sqrt{2/3}}+\delta_{-\sqrt{2/3}})\quad(m_6=\tfrac{20}3,\ W_6=\tfrac53).
\]
**Proof.** For any positive measure on [−2,2], the moment matrix H_3=(m_{i+j})_{0≤i,j≤3} and localizing matrix L_2=(4m_{i+j}−m_{i+j+2})_{0≤i,j≤2} are positive semidefinite. With m_0..m_5=(1,0,1,0,2,0):
H_3 PSD gives the odd-index 2×2 minor [[1,2],[2,M]] with M=m_6, so M≥4;
L_2 PSD gives the (0,2)-indexed 2×2 minor [[3,2],[2,8−M]], so 3(8−M)−4≥0, i.e. M≤20/3. Direct evaluation of the two atomic measures gives m_0..m_5=(1,0,1,0,2,0) and m_6=4 or 20/3. Since P_6=t⁶−6t⁴+9t²−2, W_6=M−5. ∎

The previously studied ν has m_6=11/2 and W_6=+1/2, strictly inside [4,20/3] and [−1,5/3]; Haar W_6=0 is also inside.

**General N.** Exact computation plus orthogonal-polynomial certificates give:
- N=2k−2 (k≥2): m_{2k}∈[C_k−1, C_k+1+2/k], i.e. W_{2k}∈[−1, 1+2/k]; N=0 gives W_2∈[−2,2].
- N=2j+1: |m_{2j+3}|≤(j+3)/(j+2), and W_{2j+3}=m_{2j+3}.

Proof ingredients: the monic semicircle orthogonal polynomials U_k(t/2) have Haar norm 1, giving m_{2k}≥C_k−1 (attained by Gauss quadrature); monic orthogonal polynomials for (4−t²)·Haar have squared norm (n+3)/(n+1), giving the upper bound via (4−t²)B²≥0; odd N uses the Jacobi (3/2,1/2) weight obtained from (2∓t) under t=2cosθ. A table for N=0..10:
N=0: m_2∈[0,4]; N=1: m_3∈[−3/2,3/2]; N=2: m_4∈[1,4]; N=3: m_5∈[−4/3,4/3]; N=4: m_6∈[4,20/3]; N=5: m_7∈[−5/4,5/4]; N=6: m_8∈[13,31/2]; N=7: m_9∈[−6/5,6/5]; N=8: m_10∈[41,217/5]; N=9: m_11∈[−7/6,7/6]; N=10: m_12∈[131,400/3].

So each truncation degree shifts the free boundary by one moment and never determines the next loop; only the infinite hierarchy with positivity is complete.

## 5. 4D lattice loop-equation structure

On a finite 4D torus with Wilson action S=β∑_P(1−½tr U_P), fix a link U on a closed based loop C with W(C)=tr(UA). Varying U↦e^X U, X∈su(2), and integrating by parts gives, for a basis T^a of su(2),
\[
\mathbb{E}\big[\operatorname{tr}(T^aUA)\big]+\frac{\beta}{2}\sum_{P\ni U}\mathbb{E}\big[W(C)\operatorname{tr}(T^aUB_P)\big]=0\qquad(a=1,2,3),
\]
where tr U_P=tr(U B_P). Each link lies in 6 plaquettes in four dimensions, so a loop of length L couples to concatenated loops C·P^{±1} of length L+4. For SU(2), tr(M)tr(N)=tr(MN)+tr(MN^{−1}) reduces products of traces to single traces, so the hierarchy is linear on based Wilson loops, but it is unbounded in loop length: every finite-length truncation has an open boundary. This is a structural obstruction only; no 4D SU(2) Wilson loop value, mass gap, or continuum theorem is proved here.

## 6. Reproducibility and scope

The attached pure-Python standard-library script `loop_moment_ceiling_checks.py` verifies all exact rational identities, intervals, endpoint measures, and the SU(2) trace identity deterministically with exact fractions (no floating point in assertions, no file or network access; 108 checks, 0 failures; log attached). Run `python3 loop_moment_ceiling_checks.py`.

**Scope guard.** Theorems 1-3 concern the single-plaquette SU(2) theory. The 4D paragraph is a structural derivation. Actual 4D SU(2) Wilson existence, mass gap, continuum limit, and the Clay problem remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
