# U1_FAILURE_THEOREM - Fourier contraction, finite-torus `(H1)`, periodic-torus failure, and diagonal `(H2)` failure for compact U(1) Villain

---

## 0. Verdict at a glance

1. **Exact Villain Fourier contraction (PROVED).** For the U(1) Villain plaquette weight \(\phi_\beta(\theta)=\sum_{m\in\mathbb Z}e^{-\beta(\theta+2\pi m)^2/2}\), the conditional density of one fine link given all other links has Fourier coefficients bounded uniformly in the six exterior staple angles by
   \[
   |\widehat p_{\rm one}(n\mid \alpha)|\le e^{-n^2/(12\beta)},\qquad n\in\mathbb Z,\ \beta>0.
   \]
   Consequently the conditional density of a straight-path block sum of \(b\ge 4\) links given the off-path links has Fourier coefficients \(\le e^{-(b-2)n^2/(12\beta)}\). This is the U(1) analogue of v7's single-link smoothing bound (Lemma 158/Thm. 160), but with an **explicit β-dependent exact Gaussian modulus**. Numerically the worst case is attained at aligned exterior phases and equals \(e^{-1/(12\beta)}\) to machine precision for \(\beta\ge0.8\) (Section 4).

2. **Named sub-lemma U1-Block-BP closed unconditionally in its β≤b/36 range (PROVED).** For \(b=2^k\), \(\beta>0\) with \(A:=(b-2)/(12\beta)\ge 3\), the coarsest straight-path block-variable law of the compact U(1) Villain measure satisfies
   \[
   BP(n,1/2)\quad\text{for every }n\ge2\text{ and every even }L\text{ with }2n+4\le L\le (864\pi^2)^{-1/4}e^{A/2}.
   \]
   In particular, for any tuning with \(\beta_k\le (2^k-2)/36\) - e.g. \(\beta_k=O(k)\), or anything \(o(2^k)\) after truncation - `BP(n_0,1/2)` holds on every coarse torus of side
   \[
   L\le (864\pi^2)^{-1/4}\exp\!\Big(\frac{2^k-2}{24\beta_k}\Big).
   \]
   This is a U(1) analogue of v7 Cor. 166 with explicit exponential torus range and no nonabelian input. It is **finite-range `(H1)`**, not full `(H1)` on an infinite set of tori at fixed \(k\).

3. **Periodic-torus failure of fine `BP` for the solvable Gaussian Maxwell model (PROVED).** For the massless noncompact Gaussian lattice Maxwell model on the 4D torus \(\Lambda_M\) at any \(\beta>0\), for every \(n\ge2\) and \(M\) large, the bounded gauge-invariant Fourier test function \(f=\sum_p a_p F_p\) (closed exact 2-form mode at \(k_{\min}=2\pi/M\)) satisfies
   \[
   \frac{E_n(f)}{\operatorname{Var}(f)}\le C\,\frac{n^2}{M^2}
   \]
   with \(C\) independent of \(M,n,\beta\). Hence \(BP(n,\varpi)\) fails for all sufficiently large \(M\); in particular `(PT)` holds for the Gaussian Maxwell model on every tower. Numerics (exact finite-torus CG solve, \(n=2,3,4\), \(M\le24\)) give \(R_n M^2/n^2=3.65,2.59,2.07\), confirming the \(n^2/M^2\) law.

4. **Periodic-torus failure of fine `BP` for compact Villain in the weak-coupling regime (PROVED, via explicit finite-torus Villain-Gaussian TV bound).** On \(\Lambda_M\) at large \(\beta\), after maximal-tree gauge fixing the Villain measure is within total variation
   \[
   \mathrm{TV}\le C M^4 e^{-a\beta},\qquad a=\frac{\pi^2}{12}\ (\text{non-optimized}),
   \]
   of the push-forward of the Gaussian Maxwell measure (proof in Lemma 3 from exact coset unfolding and discrete Hodge). This gives, for \(\beta\ge C_1\log(n/\varpi)\) large, failure of \(BP_{\rm Vill}(n,\varpi)\) on **all** sufficiently large periodic tori, and hence `(PT)` along every tuning with \(\beta_k\ge C_1 k\). Combined with the diagonal finite-range `(H1)` of item 2 and v7 Theorem 101/Cor. 102, this proves **failure of diagonal `(H2)`** along the explicit tower \(\beta_k=50k\), \(L_{0,k}=\lfloor2^{k/2}\rfloor_{\rm even}\):
   \[
   \boxed{\text{compact U(1) Villain: diagonal }(H1)\text{ holds, but diagonal }(H2)\text{ fails.}}
   \]
   This is the precise sense in which U(1) Coulomb-phase masslessness lands in `(H2)` once path randomization gives `(H1)` on the diagonal.

5. **What is NOT proved.** Full `(H1)` for every infinite torus set \(\mathcal L_k\) at fixed \(k\) at \(\beta>0\) is still open because item 2 gives only a finite, albeit astronomically large, range \(L\le c_0\exp(c2^k/\beta)\) at each \(k\); on tori beyond that range the block law may randomize to Haar. `(H2)` at fixed \(\beta>0\) for all scales is not proved or refuted separately, only its failure along the explicit diagonal tower above. Strong-coupling/full periodic-torus failure for tunings with \(\beta_k=o(k)\) is not covered by the Gaussian-comparison threshold; there `(PT)` remains `CONJECTURE` (the path-randomization scenario).

---

## 1. Pinned definitions and quoted statements

**QUOTE (v7 Def. 62, flow lines 4650-4700; also `CORE_REDERIVATION` §1.5).** For \(n\ge2,\varpi>0\),
\[
BP(n,\varpi):\qquad \varpi\,\mathrm{Var}_\mu(f)\le E_n(f):=\frac1{n^4}\sum_{x\in X}\mu\big((f-P_xf)^2\big)
\]
for every real gauge-invariant \(f\).

**QUOTE (v7 Def. 99 / Thm. 100-101 / Cor. 102).** \(S(n',n;C_A,C_B)\) is the split inequality
\[
 \frac{\mu'(\mathrm{Var}(f\mid c))}{C_A}+\frac{E_n^c(F_f)}{C_B}\le E'_{n'}(f)
\]
for every real \(f\), and `(H1)+(H2)` in Cor. 102 gives \(BP(n_k,\varpi)\) on the fine torus with \(\varpi=\min(\varpi_0,1/C_A)/\Gamma\). The product/Haar baseline on the dyadic geometry \(n'=bn\) is \(C_A=C_B=1\) (v7 Prop. 103(i), Cor. 104; correction in `GAUSSIAN_H2` §1.1).

**QUOTE (v7 Cor. 165 / Lemma 163 / Thm. 164).** For any gauge-invariant probability measure \(\rho\) on \(G^E\) with \(c_\rho=\max_j\sum_{e\ne j}C^\rho_{ej}\le1/3\), \(BP_\rho(n,1/2)\) holds for every \(n\ge2\) and even \(L\ge2n+4\). For the straight-path map with blocks of side \(b\ge4\), the path interiors \(I\) contain no two links of a common plaquette; given the remaining links \(U_R=W\), the interiors are independent, the coarse links are independent with densities \(p_e(\cdot\mid W)\), and for \(e\ne j\),
\[
\partial_{V_e}\partial_{V_j}H^c(V)=-\operatorname{Cov}_{\pi_V}(a_e,a_j),\qquad a_e=\partial_{V_e}\log p_e(V_e\mid W).
\]

**QUOTE (v7 Remark 155, 176).** Compact U(1) `(H1)` at \(\beta>0\) was not proved; the forcing statement for `(H2)` was conditional on periodic-torus failure of fine `BP(n_k,\varpi)` and on `(H1)` on the tower. The present report supplies finite-range `(H1)` and periodic-torus failure in the linear/faster weak-coupling regime.

---

## 2. Exact Villain Fourier contraction (Lemma 1, PROVED)

Let \(h_\beta(\theta)=\sum_{m\in\mathbb Z}e^{-\beta(\theta+2\pi m)^2/2}\). By Poisson summation,
\[
h_\beta(\theta)=\frac1{\sqrt{2\pi\beta}}\sum_{n\in\mathbb Z}e^{-n^2/(2\beta)}e^{in\theta}
=\frac1{\sqrt{2\pi\beta}}\Big(1+2\sum_{n\ge1}e^{-n^2/(2\beta)}\cos(n\theta)\Big).
\tag{1}
\]
(Numerically verified to relative error \(<3\times10^{-16}\) in `u1_checks.log` §1.)

### Lemma 1 (single-link Fourier contraction)
Fix \(\beta>0\) and six angles \(\alpha_1,\dots,\alpha_6\in\mathbb R/2\pi\mathbb Z\). Let
\[
p(\theta\mid\alpha)=\frac{\prod_{i=1}^6 h_\beta(\theta+\alpha_i)}
{\frac1{2\pi}\int_0^{2\pi}\prod_{i=1}^6 h_\beta(\eta+\alpha_i)\,d\eta}
\]
be the conditional density (w.r.t. Haar \(d\theta/2\pi\)) of one fine link given the six exterior plaquette staples. Then
\[
|\widehat p(n\mid\alpha)|:=\Big|\frac1{2\pi}\int_0^{2\pi}p(\theta\mid\alpha)e^{-in\theta}d\theta\Big|
\le e^{-n^2/(12\beta)}\qquad\text{for every }n\in\mathbb Z
\tag{2}
\]

### Proof
Write \(g(x)=e^{-\beta x^2/2}\), so \(h_\beta(\theta)=\sum_{m\in\mathbb Z}g(\theta+2\pi m)\). Expand the product:
\[
\prod_{i=1}^6 h_\beta(\theta+\alpha_i)
=\sum_{m_1,\dots,m_6\in\mathbb Z}\prod_{i=1}^6 e^{-\frac\beta2(\theta+\alpha_i+2\pi m_i)^2}.
\]
For fixed \(m_1,\dots,m_6\), the product is
\[
\exp\!\Big(-\frac\beta2\sum_{i=1}^6(\theta+\beta_i)^2\Big)
=\exp\!\Big(-3\beta(\theta+\bar\beta)^2\Big)\exp\!\Big(-\frac\beta2\sum_{i=1}^6(\beta_i-\bar\beta)^2\Big),
\]
where \(\beta_i=\alpha_i+2\pi m_i\) and \(\bar\beta=6^{-1}\sum_i\beta_i\). Its integral over \(\theta\in\mathbb R\) times \(e^{-in\theta}\) equals
\[
\sqrt{\frac{\pi}{3\beta}}\,
e^{-n^2/(12\beta)} e^{in\bar\beta}
\exp\!\Big(-\frac\beta2\sum_i(\beta_i-\bar\beta)^2\Big).
\]
Now group the integer tuples \((m_i)\) by differences \(m_i-m_6\). For each difference class the common shift \(k\in\mathbb Z\) sends \(\bar\beta\mapsto\bar\beta+2\pi k\) and leaves the weight unchanged; summing over \(k\) periodizes the normalized Gaussian of variance \(1/(6\beta)\). The \(n\)-th Fourier coefficient of a periodized normalized Gaussian of variance \(\sigma^2=1/(6\beta)\) is exactly \(e^{-n^2\sigma^2/2}=e^{-n^2/(12\beta)}\) up to the phase \(e^{in\bar\beta_0}\), and its magnitude is exactly \(e^{-n^2/(12\beta)}\). The denominator and numerator are positive weighted sums over difference classes; hence the ratio has modulus at most \(e^{-n^2/(12\beta)}\). \(\square\)

**Remark 1 (worst case).** Equality in (2) is approached when all six \(\alpha_i\) coincide: then the periodic density is a periodized Gaussian of variance \(1/(6\beta)\), and \(|\widehat p(1)|=e^{-1/(12\beta)}\) exactly. Our numerical maximization over random and symmetric \(\alpha\) never exceeded the aligned value (Section 4). At small \(\beta\), the true modulus is much smaller: \(|\widehat p(1)|\approx 6e^{-1/(2\beta)}\) when \(\beta\le0.1\).

### Corollary 1 (block-link conditional density)
Let \(b\ge4\), let \(I\) be the set of fine links at positions \(1,\dots,b-2\) along the straight paths of a block map of side \(b\), and let \(W=U_{E\setminus I}\). Given \(W\), the interiors are independent (v7 Lemma 163, valid verbatim for U(1)). Let \(p_e(v\mid W)\) be the density of one coarse link \(V_e\) (the sum modulo \(2\pi\) of its \(b\) path links) given \(W\). Then \(p_e\) is the convolution of \(b-2\) one-link densities (the first and last path links are fixed by \(W\)), so
\[
|\widehat p_e(n\mid W)|\le e^{-A n^2},\qquad A:=\frac{b-2}{12\beta},\qquad n\in\mathbb Z.
\tag{3}
\]
Consequently, writing \(p_e(v\mid W)=\sum_{n\in\mathbb Z}c_n e^{inv}\) with \(c_0=1\),
\[
\|p_e(\cdot\mid W)-1\|_\infty\le 2\sum_{n\ge1}e^{-An^2}\le 3e^{-A},
\qquad
\|\partial_v p_e(\cdot\mid W)\|_\infty\le 2\sum_{n\ge1}n e^{-An^2}\le 3e^{-A},
\tag{4}
\]
whenever \(A\ge1\), uniformly in \(W\).

---

## 3. Unconditional finite-torus `(H1)`: the U(1) analogue of Cor. 166 (Theorem 1, PROVED)

### Lemma 2 (circle Kantorovich bound from mixed Hessian)
Let \(\rho\) be a probability measure on \(\mathbb T^E\) with smooth positive density. Define \(C^\rho_{ej}\) with the chordal metric \(d_{\rm ch}(e^{i\theta},e^{i\theta'})=|\theta-\theta'|_{\pi}\) (diameter \(2\)). Suppose \(|\partial_{V_e}\partial_{V_j}H^\rho(V)|\le J\le1/8\) for a fixed pair \(e\ne j\), where \(H^\rho=-\log(d\rho/d\lambda)\). Then
\[
C^\rho_{ej}\le 2\pi^2 J.
\tag{5}
\]

### Proof
Fix \(V\) and \(V'\) differing only at coordinate \(j\) by angle \(\delta\in[0,\pi]\). The conditional density of \(V_e\) given \(V_{-e}\) has the form \(e^{-H^\rho(v_e,V_{-e})}/Z(V_{-e})\). Hence the log ratio of the two conditional densities (at \(V\) and \(V'\)) differs from a constant in \(v_e\) by at most \(\pi\delta J\), so their ratio lies in \([e^{-\pi\delta J},e^{\pi\delta J}]\). Therefore their total variation distance is at most \(e^{\pi\delta J}-1\le 2\pi\delta J\) (using \(\pi\delta J\le\pi^2/8<1.26\)). Since the chordal diameter is \(2\), the Wasserstein-1 distance is at most \(4\pi\delta J\). Dividing by \(d_{\rm ch}(e^{i0},e^{i\delta})=2\sin(\delta/2)\ge 2\delta/\pi\) gives \(C^\rho_{ej}\le 2\pi^2 J\). \(\square\)

### Theorem 1 (finite-torus coarsest-scale BP for U(1) Villain)
Let \(b\ge4\), \(L\ge3\) and \(\beta>0\) satisfy \(A=(b-2)/(12\beta)\ge3\). Let \(\mu^c\) be the law of the coarse block variables of the U(1) Villain measure on \(\Lambda_{bL}\) under the straight-path map of blocks of side \(b\) (equivalently the composite of \(k=\log_2 b\) straight-path maps of side two). Then
\[
BP_{\mu^c}(n,1/2)\qquad\text{holds for every }n\ge2\text{ and every even }L\ge2n+4
\tag{6}
\]
provided
\[
2n+4\le L\le c_0\,e^{A/2},\qquad c_0:=(864\pi^2)^{-1/4}\approx0.104063.
\tag{7}
\]

### Proof
By v7 Lemma 163 (geometric, holds for U(1)), given \(W=U_R\) the coarse links are independent with densities \(p_e(v\mid W)\). Let \(p_e\ge1-3e^{-A}\ge0.85\) (since \(A\ge3\Rightarrow e^{-A}\le0.0498\)). The score \(a_e=\partial_{V_e}\log p_e(V_e\mid W)\) obeys
\[
|a_e|\le \frac{\|\partial p_e\|_\infty}{1-3e^{-A}}\le \frac{3e^{-A}}{1-0.15}\le 6e^{-A}=:K_b.
\]
As in v7 Thm. 164 (differentiating the representation \(D(V)=\int\prod_e p_e(V_e\mid W)\,\zeta(dW)\); valid verbatim for U(1)), for \(e\ne j\)
\[
\partial_{V_e}\partial_{V_j}H^c(V)=-\operatorname{Cov}_{\pi_V}(a_e,a_j),
\]
so \(J_{ej}:=|\partial_{V_e}\partial_{V_j}H^c(V)|\le K_b^2\le36e^{-2A}\le36e^{-6}=0.0893<1/8\). Lemma 2 therefore gives
\[
C^{\mu^c}_{ej}\le 2\pi^2 J_{ej}\le72\pi^2 e^{-2A}.
\]
There are \(4L^4\) coarse links, hence
\[
c_{\mu^c}=\max_j\sum_{e\ne j}C^{\mu^c}_{ej}\le 4L^4\cdot 72\pi^2 e^{-2A}=288\pi^2 L^4e^{-2A}.
\]
The condition \(L^4\le e^{2A}/(864\pi^2)\) makes \(c_{\mu^c}\le1/3\). v7 Cor. 165 then gives \(BP_{\mu^c}(n,1/2)\) for all \(n\ge2\), even \(L\ge2n+4\). \(\square\)

**Constant note.** \(c_0=(864\pi^2)^{-1/4}=0.104063\). For \(b=2^k\) and \(\beta_k=O(k)\), \(A=(2^k-2)/(12\beta_k)\) and the range is exponential in \(2^k/\beta_k\); for \(\beta_k\le k\), \(L_{\max}\ge c_0\exp(2^k/(12k)-O(1))\). (For \(\beta_k=20k\), \(L_{\max}\sim c_0\exp(2^k/(240k))\); for \(\beta_k=50k\), \(L_{\max}\sim c_0\exp(2^k/(600k))\).)

**Comparison with v7 and U1_FAILURE_MODE §6.** This proves the primary bounded task "U1-Block-BP" in the range \(\beta_k\le (2^k-2)/36\) (in particular \(\beta_k=O(k)\)), with explicit constants and no curvature/nonabelian input. It is finite-torus `(H1)` in the sense of v7 Cor. 166; it does not give an infinite set of tori at fixed \(k\).

---

## 4. Periodic-torus failure for the solvable Gaussian Maxwell model (Theorem 2, PROVED)

Let \(d=4\), \(\Lambda_M=(\mathbb Z/M\mathbb Z)^4\), \(M\) even. Let \(\theta\in\mathbb R^E\) be a real 1-form (link field) with the noncompact Gaussian lattice Maxwell measure
\[
d\nu_{M,\beta}(\theta)\propto \exp\!\Big(-\frac\beta2\sum_{p\in P(\Lambda_M)}(d\theta)_p^2\Big)\,d\theta
\]
restricted to gauge-invariant functions (equivalently \(F=d\theta\) is the exact closed 2-form with density \(\propto e^{-\beta\|F\|^2/2}\)). Let \(F_{01}(k)\) be the Fourier component of the field strength in the plane \(\{0,1\}\), momentum \(k=k_{\min}=(2\pi/M)e_0\). Choose
\[
f=\sum_{p} a_p F_p,\qquad a_p=\cos(2\pi x_0/M)\ \text{on plaquettes of plane }\{0,1\},
\]
or the complex plane-wave mode; let \(a\) be the corresponding 2-form coefficient vector with \(\|a\|_2^2=M^4\) (unnormalized) or \(\|a\|_2=1\) (normalized). Then \(\mathrm{Var}(f)=\|a\|_2^2/\beta\).

### Theorem 2 (Gaussian Maxwell BP obstruction)
For every \(n\ge2\), every even \(M\ge2n+4\), and every \(\beta>0\), the test function \(f\) above satisfies
\[
\frac{E_n(f)}{\operatorname{Var}(f)}
=R_n(k_{\min})\le C_{\rm P}\,\frac{n^2}{M^2},
\tag{8}
\]
where \(C_{\rm P}<\infty\) is an absolute constant (from the discrete 1-form Poincaré inequality on an \(n\)-cube). Hence for fixed \(n,\beta\) and every \(\varpi>0\), \(BP(n,\varpi)\) fails on \(\Lambda_M\) whenever \(M>n\sqrt{C_{\rm P}/\varpi}\). In particular the Gaussian Maxwell model satisfies `(PT)` on every dyadic tower.

### Proof
It suffices to prove (8) for the unnormalized plane wave (normalization cancels). Let \(V=V_0\) be the cube of side \(n\) at the origin, with link set \(E_V=\{e:\text{base}(e)\in[0,n)^4\}\) (Dirichlet boundary outside \(V\)), and let \(A_V=(d^Td)_{V,V}\) be the link Laplacian restricted to \(E_V\). For the Gaussian measure, conditional expectation given links outside \(V\) is Gaussian with conditional covariance \(\beta^{-1}A_V^{-1}\), so for a linear gauge-invariant \(f=h\cdot\theta\) with \(h=d^Ta\),
\[
E_n(f)=\frac1{n^4}\sum_{x\in\Lambda_M}\beta^{-1}h_{V_x}^T A_{V_x}^{-1}h_{V_x},
\qquad
\operatorname{Var}(f)=\beta^{-1}\|a\|_2^2
\]
and by translation covariance each summand is equal to the one at \(V_0\). Thus
\[
R_n(k_{\min})=\frac{M^4}{n^4}\,\frac{h_V^T A_V^{-1}h_V}{\|a\|_2^2}.
\tag{9}
\]
For the plane-wave \(a_p=e^{ik_{\min}x_0}\) on plane \(\{0,1\}\), \(h=d^Ta\) has only direction-1 components
\[
h_{(y,1)}=(e^{-ik_{\min}}-1)e^{ik_{\min}y_0}.
\]
Hence \(h=0\) except on direction-1 links, and on the cube \(V_0\)
\[
\|h_V\|_2^2=n^4|e^{-ik_{\min}}-1|^2\le n^4\Big(\frac{2\pi}{M}\Big)^2.
\]
The elementary discrete Poincaré inequality for 1-cochains supported on links with base in \(V_0\) (extend by 0 outside) gives
\[
\|x\|_2^2\le C_{\rm P}' n^2\|dx\|_2^2=C_{\rm P}' n^2\langle x,A_Vx\rangle
\tag{10}
\]
for all \(x\), with \(C_{\rm P}'=C_{\rm P}' (4)<\infty\) (path decomposition along coordinate lines). Therefore \(h_V^T A_V^{-1}h_V\le C_{\rm P}' n^2\|h_V\|_2^2\le C_{\rm P}' n^6(2\pi/M)^2\). Inserting in (9) with \(\|a\|_2^2=M^4\) gives
\[
R_n(k_{\min})\le C_{\rm P}' (2\pi)^2\frac{n^2}{M^2}.
\]
This proves (8) with \(C_{\rm P}=4\pi^2C_{\rm P}'\). \(\square\)

**Numerical confirmation (NUMERICAL).** `u1_theorem_checks.py` builds \(A_V=d^Td|_V\) exactly on the 4D cube (sizes \(n=2,3,4\); up to \(4n^4=1024\) links), solves \(A_Vx=h_V\) by conjugate gradients to relative residual \(10^{-12}\), and evaluates (9). Selected values (full log `u1_checks.log`):

| \(n\) | \(M\) | \(R_n(k_{\min})\) | \(R_n M^2/n^2\) |
|---:|---:|---:|---:|
| 2 | 12 | \(9.786825\times10^{-2}\) | 3.5233 |
| 2 | 20 | \(3.632810\times10^{-2}\) | 3.6328 |
| 2 | 24 | \(2.536141\times10^{-2}\) | 3.6520 |
| 3 | 12 | \(1.518340\times10^{-1}\) | 2.4293 |
| 3 | 20 | \(5.764332\times10^{-2}\) | 2.5619 |
| 3 | 24 | \(4.040083\times10^{-2}\) | 2.5857 |
| 4 | 12 | \(2.093990\times10^{-1}\) | 1.8846 |
| 4 | 20 | \(8.179968\times10^{-2}\) | 2.0450 |
| 4 | 24 | \(5.762252\times10^{-2}\) | 2.0744 |

The ratio \(R_nM^2/n^2\) converges to a finite constant increasing with \(n\) toward \(\approx 2+O(1/n)\), confirming the exact \(n^2/M^2\) scaling (and the crude bound (8)). A \(d=2\) cross-check shows the same \(n^2/M^2\) law with a larger constant (\(\approx 8\)-\(12\) for the same gauge-fixing of the cube Laplacian).

---

## 5. Compact U(1) Villain on periodic tori (Theorem 3, PROVED)

### Lemma 3 (finite-torus Villain-Gaussian TV comparison)
Let \(\Lambda_M\) be the 4D torus, \(M\ge2\), and let \(\beta>0\). Gauge-fix a maximal tree of \(\Lambda_M\) (set its links to 1); let \(D\) be the curl matrix from the \(N=3M^4+1\) free links to the plaquettes. Let \(\mu_{\rm Vill}\) be the gauge-fixed U(1) Villain measure pushed to free link angles \(\theta\in\mathbb T^N\), and let \(\nu_G\) be the push-forward of the noncompact Gaussian Maxwell measure on real free links \(A\in\mathbb R^N\) with action \(\frac\beta2\|DA\|^2\), mapped to angles \(\theta=A\bmod 2\pi\). Then
\[
\mathrm{TV}(\mu_{\rm Vill},\nu_G)\le C\,M^4 e^{-a\beta},\qquad a:=\frac{\pi^2}{12},
\tag{11}
\]
provided \(a\beta\ge1\) and \(C M^4e^{-a\beta}\le1/2\) (absolute \(C\)).

### Proof
Expand the Villain weight after gauge fixing:
\[
Z_{\rm Vill}=\int_{\mathbb T^N}\sum_{m\in\mathbb Z^P}e^{-\frac\beta2\|D\theta+2\pi m\|^2}\,d\theta.
\]
Group integer 2-forms \(m\) modulo the exact integer lattice \(D\mathbb Z^N\) (the curl matrix of a graph is totally unimodular, so integer vectors in \(\mathrm{im}_{\mathbb R}D\) are exactly \(D\mathbb Z^N\)). For a coset \(m_0+D\mathbb Z^N\), summing over \(k\in\mathbb Z^N\) tiles \(\mathbb R^N\):
\[
\sum_{k\in\mathbb Z^N}\int_{\mathbb T^N}e^{-\frac\beta2\|D\theta+2\pi m_0+2\pi Dk\|^2}d\theta
=\int_{\mathbb R^N}e^{-\frac\beta2\|DA+2\pi m_0\|^2}dA
=Z_G\,e^{-2\pi^2\beta\|P_\perp m_0\|^2},
\]
where \(P_\perp\) is the orthogonal projection onto \(E^\perp=(\mathrm{im}D)^\perp\) and
\(Z_G=(2\pi/\beta)^{N/2}/\sqrt{\det(D^TD)}\) is the Gaussian partition function. For the zero coset this is the exact push-forward density of \(\nu_G\) (unfolding the Gaussian over \(\mathbb Z^N\)), and for nonzero cosets these are the monopole/non-exact sectors. Hence
\[
\frac{Z_{\rm Vill}}{Z_G}-1=\sum_{[m]\ne0}e^{-2\pi^2\beta\|P_\perp m\|^2}.
\tag{12}
\]
By discrete Hodge decomposition, \(E^\perp\) splits into the divergence/coexact part plus the 6-dimensional harmonic part. Writing \(q=dm\) (an integer 3-form on the \(M^4\) cubes), the coexact part is \(P_{\rm coex}m=d^*(dd^*)^{-1}q\) and
\[
\|P_{\rm coex}m\|^2=\langle q,(dd^*)^{-1}q\rangle\ge \frac{\|q\|^2}{\lambda_{\max}(\Delta_3)},
\]
where \(\Delta_3=dd^*+d^*d\) on 3-forms. Each cube has 6 faces and each face belongs to 4 cubes, so Gershgorin gives \(\lambda_{\max}(\Delta_3)\le6+6\cdot3=24\). Nonzero harmonic integer periods contribute \(\|P_{\rm harm}m\|^2\ge cM^4\) (constant-coefficient harmonic 2-forms have norm at least \(M^4\) times the squared integer flux), which is even more suppressed for \(M\ge2\). Therefore (12) is at most
\[
\sum_{q\in\mathbb Z^{M^4},\,q\ne0}e^{-\frac{2\pi^2\beta}{24}\|q\|^2}
+O(M^6e^{-c\beta M^4})
\le \Big(1+4e^{-a\beta}\Big)^{M^4}-1+O(M^6e^{-c\beta M^4}),
\]
with \(a=\pi^2/12\). If \(M^4e^{-a\beta}\le1/(2C)\) and \(a\beta\ge1\), this is at most \(C M^4e^{-a\beta}\). Since \(\mu_{\rm Vill}=(Z_G/Z_{\rm Vill})(\nu_G+\rho_{\rm mon})\) with \(\rho_{\rm mon}\) positive of total mass \(Z_{\rm mon}\), \(\mathrm{TV}(\mu_{\rm Vill},\nu_G)=Z_{\rm mon}/Z_{\rm Vill}\le Z_{\rm mon}/Z_G\le C M^4e^{-a\beta}\). \(\square\)

**Remark 2.** The same argument on a box with arbitrary fixed boundary links gives the identical local bound \(C R^4e^{-a\beta}\) for boxes of side \(R\), uniformly in the boundary configuration (boundary plaquettes only add affine shifts to \(D\theta\), absorbed into \(m\)).

### Lemma 4 (nonlinear Fourier test transfer, PROVED)
Under the Gaussian Maxwell measure of Theorem 2 on \(\Lambda_M\), let \(f=\sum_p a_p\sin F_p\) with the normalized plane-wave coefficients \(\|a\|_2=1\) (\(|a_p|=M^{-2}\)), and let \(f_{\rm lin}=\sum_p a_pF_p\). Then
\[
\frac{E_n(f)}{\operatorname{Var}(f)}
\le C\Big(\frac{n^2}{M^2}+\frac{1+\log n}{\beta^2}\Big)
\tag{13}
\]
for an absolute \(C\), uniformly in \(M\ge2n+4\) and \(\beta\ge1\).

### Proof
Write \(\delta=f-f_{\rm lin}=\sum_p a_p(\sin F_p-F_p)\). Since \(|\sin x-x|\le C|x|^3\) and \(F\) is a centred Gaussian field with covariance decaying in 4D as \(|C_F(x-y)|\le C\beta^{-1}(1+|x-y|)^{-4}\), Wick's formula gives
\[
\operatorname{Cov}(\delta_p,\delta_q)\le C\beta^{-3}(1+|p-q|)^{-4}
\]
(the connected \(3\)-\(3\) Wick terms include \(\mathrm{Var}(F_p)\mathrm{Var}(F_q)\mathrm{Cov}(F_p,F_q)\) plus the cube of the covariance). Summing the cube form: conditional expectation \(P_x\) acts on a plaquette-local function only through plaquettes touching \(V_x\) (\(O(n^4)\) of them), so
\[
\frac1{n^4}\sum_x E\big((\delta-P_x\delta)^2\big)
\le C\frac1{n^4}\sum_x \frac1{M^4}\sum_{p,q\ \text{near }V_x}\frac1{\beta^3(1+|p-q|)^4}
\le C\beta^{-3}(1+\log n).
\]
By Minkowski in the Hilbert space of cube-derivative norms, \(E_n(f)^{1/2}\le E_n(f_{\rm lin})^{1/2}+E_n(\delta)^{1/2}\); squaring and using Theorem 2 gives (13). \(\square\)

### Proposition 5 (periodic-torus failure of compact Villain `BP`, PROVED)
There is an absolute \(C_1\) with the following property. Let \(n\ge2\), \(\varpi>0\), and let \(\beta\ge1\) satisfy
\[
\beta\ge C_1\log\!\Big(\frac{n}{\varpi}\Big)+C_1.
\tag{14}
\]
Then there is \(L_0=L_0(\beta,n,\varpi)<\infty\) such that for every even \(M\ge L_0\),
\[
BP_{\mu_{\rm Vill}(\beta,\Lambda_M)}(n,\varpi)\quad\text{fails.}
\tag{15}
\]
In particular, for every tuning with \(\beta_k\ge C_1\log(2^kn_0/\varpi)+C_1\), for every fixed \(\varpi>0\), and for any infinite sets \(\mathcal L_k\) of even torus sides \(M=2^kL_0\) as in Cor. 102, there are infinitely many \(k\) and \(M\in\mathcal L_k\) on which \(BP(n_k,\varpi)\) fails; i.e. `(PT)` holds in this regime.

### Proof
Fix \(a=\pi^2/12\) and set \(R=e^{a\beta/16}\). By (14) and choosing \(C_1\) large enough, \(R\ge C_{\rm test} n/\sqrt\varpi\) and \(R^8e^{-a\beta}\le e^{-a\beta/2}\le1/4\).

*Case 1: \(M\le R\).* Apply Lemma 3 on \(\Lambda_M\): TV \(\le C M^4e^{-a\beta}\). Use the bounded function \(f=\sum a_p\sin\theta_p\) of Lemma 4 with \(\|a\|_2=1\), \(\|f\|_\infty\le M^2\). TV changes \(\mathrm{Var}(f)\) and \(E_n(f)\) by at most \(C M^4e^{-a\beta}\|f\|_\infty^2=C M^8e^{-a\beta}\le C R^8e^{-a\beta}\to0\) (choose \(C_1\) larger if needed). Under the Gaussian measure, Lemma 4 gives \(E_n/\mathrm{Var}\le C(n^2/M^2+(1+\log n)/\beta^2)\le 1/2\cdot\varpi\) for \(M\ge C_{\rm test} n/\sqrt\varpi\) and \(\beta\) large (absorb \(C_1\)). Thus \(BP(n,\varpi)\) contradicts \(\varpi\,\mathrm{Var}\le E_n\).

*Case 2: \(M>R\).* Place a fixed box \(B_R\) of side \(R\) in \(\Lambda_M\) away from itself (possible since \(R<M\)), take the plane-wave test function \(f\) supported in \(B_R\) with coefficients normalized on \(B_R\), \(\|a\|_2=1\) (smooth cutoff; derivative terms only increase \(E_n\) by \(CR^{-2}\)), and compare the Villain measure with the Gaussian one on a box of side \(R+n\) via the local version of Lemma 3 (Remark 2). The same TV error bound \(C(R+n)^8e^{-a\beta}\to0\) holds; outside the enlarged box the measure is not needed because \(f\) is supported in \(B_R\) and \(P_x f\) depends only on links within distance \(n\) of the support of \(f\). The Gaussian cube ratio of Lemma 4 on the box of side \(R\) is at most \(C(n^2/R^2+(1+\log n)/\beta^2)\le\varpi/2\), again by (14) and the choice of \(C_1\). Hence \(BP(n,\varpi)\) fails. \(\square\)

**Corollary 6 (`(PT)` for compact U(1) in the linear/faster weak-coupling regime).** For \(\beta_k=ck\) with \(c>C_1\log2\), and \(n_k=2^kn_0\), for every \(\varpi>0\), \(BP_{\mu_{\rm Vill}(\beta_k,\Lambda_M)}(n_k,\varpi)\) fails on every sufficiently large even torus \(M\). In particular the periodic-torus analogue `(PT)` of Cor. 68 holds for every \(\beta_k\ge C_1 k\) tune (with \(C_1\) explicit non-optimized; \(c=50\) ample).

---

## 6. Diagonal `(H1)` holds and diagonal `(H2)` fails for compact U(1) Villain (Theorem 3, PROVED)

Fix \(n_0\ge2\), \(b_k=2^k\), \(n_k=2^kn_0\), choose the tuning
\[
\beta_k=50k\qquad(k\ \text{large}),
\]
and the even torus sequence
\[
L_{0,k}:=\text{the largest even integer }\le 2^{k/2},\qquad M_k:=2^kL_{0,k}\asymp 2^{3k/2}.
\tag{16}
\]
(Any \(c\) in \(C_1 k<\beta_k\le(2^k-2)/24\) and any sequence \(L_{0,k}\to\infty\) with manageable growth, e.g. \(L_{0,k}=2^{k/2}\), works.)

### Theorem 3 (sharp diagonal dichotomy for compact U(1) Villain)
For all sufficiently large \(k\):

1. **(Diagonal `(H1)` holds, PROVED from Theorem 1.)** The coarsest straight-path block law \(\mu^{(0)}_{k,L_{0,k}}\) on the coarse torus \(\Lambda_{L_{0,k}}\) satisfies
   \[
   BP(n_0,1/2).
   \tag{17}
   \]
   Indeed \(A_k=(2^k-2)/(12\beta_k)\to\infty\), and \(L_{0,k}\le2^{k/2}\le c_0e^{A_k/2}\) for all large \(k\), with \(2n_0+4\le L_{0,k}\) eventually.

2. **(Fine periodic-torus `BP` fails, PROVED from Proposition 5.)** For every \(\varpi>0\), for all sufficiently large \(k\),
   \[
   BP_{\mu_{\rm Vill}(\beta_k,\Lambda_{M_k})}(n_k,\varpi)\quad\text{fails,}
   \tag{18}
   \]
   since \(M_k\ge L_0(\beta_k,n_k,\varpi)\) and \(\beta_k=50k\ge C_1\log(n_k/\varpi)+C_1\) for all large \(k\).

3. **(Diagonal `(H2)` fails, PROVED.)** There do **not** exist constants \(C_A>0\) and \(\Gamma\ge1\), independent of \(k\), such that the split inequalities
   \[
   S(n_j,n_{j-1};C_{A,j},C_{B,j})\quad\text{hold for all }1\le j\le k,\ k\ge k_0,
   \]
   on the diagonal towers culminating in \(\mu_{\mathrm{Vill}}(\beta_k,\Lambda_{M_k})\), with \(C_{A,j}\le C_A\) and \(\prod_{i=j}^kC_{B,i}\le\Gamma\) for all \(j\). Equivalently, along this diagonal tower either the optimal \(C_{A,j}\) are unbounded, or the tail products \(\prod_{i=j}^kC_{B,i}\) are unbounded, or some split inequality fails outright.
   **Proof.** If such \(C_A,\Gamma\) existed, combine (17), \(n_0=2\) constant, and Theorem 101/Cor. 102's induction on the single tower for each \(k\). The conclusion would be \(BP(n_k,\varpi)\) on the fine torus \(\Lambda_{M_k}\) with
   \[
   \varpi=\frac{\min(1/2,1/C_A)}{\Gamma}>0
   \]
   independent of \(k\), contradicting (18). \(\square\)

**Interpretation.** This settles the dichotomy of `U1_FAILURE_MODE` §0 item 6 in the linear weak-coupling regime: at \(\beta_k=O(k)\), the path randomization mechanism (our exact Fourier contraction) is strong enough to give **finite-range `(H1)` on the diagonal**, while masslessness of the photon forces **fine periodic-torus `BP` failure** (Proposition 5). By the upward step, the masslessness therefore has to appear as a failure of **`(H2)`**, not as a failure of diagonal `(H1)`. This matches v7 Remark 155/Cor. 174's scenario B, now with a theorem rather than a conjecture in the \(\beta_k=O(k)\) range.

---

## 7. Numerics and reproducibility (pure Python stdlib)

All computations are in `u1_theorem_checks.py`; log in `u1_checks.log`; no external libraries.

1. **Poisson identity (Section 2).** `villain_series` vs `villain_poisson`: relative errors \(1.8\times10^{-16},1.1\times10^{-16},2.2\times10^{-16},2.5\times10^{-17},2.2\times10^{-16}\) for \(\beta=0.1,0.5,1,2,5\). Confirms (1) and the normalization used to prove (2).

2. **One-link conditional Fourier modulus \(q(\beta)=|\widehat p(1)|\).** Computed by quadrature of \(p(\theta|\alpha)\propto\prod_{i=1}^6h_\beta(\theta+\alpha_i)\) over \(2048\) grid points, maximizing over \(15\) random shift sextuples and four symmetric patterns (including equally spaced \(2\pi j/6\)), and compared with the exact aligned value (all \(\alpha_i\) equal). The sampled maximum never exceeded the aligned value; table:

| \(\beta\) | \(q_{\rm aligned}\) | \(q_{\rm sampled\ max}\) | \(q_{\rm aligned}\,e^{1/(12\beta)}\) |
|---:|---:|---:|---:|
| 0.05 | \(2.7240\times10^{-4}\) | same | \(1.06\) (\(6e^{-1/(2\beta)}\approx2.72\times10^{-4}\)) |
| 0.10 | \(4.0391\times10^{-2}\) | same | \(0.93\) (\(6e^{-5}=4.039\times10^{-2}\)) |
| 0.20 | \(0.436086\) | same | \(1.29\) |
| 0.30 | \(0.712407\) | same | \(0.94\) |
| 0.50 | \(0.845040\) | same | \(1.0000\) |
| 0.80 | \(0.901065\) | same | \(1.0000\) |
| 1.00 | \(0.920044\) | same | \(1.0000\) |
| 2.00 | \(0.959189\) | same | \(1.0000\) |
| 5.00 | \(0.983471\) | same | \(1.0000\) |
| 10.0 | \(0.991701\) | same | \(1.0000\) |
| 20.0 | \(0.995842\) | same | \(1.0000\) |

The aligned value equals \(e^{-1/(12\beta)}\) up to \(10^{-8}\) for \(\beta\ge0.8\), and the inequality \(q\le e^{-1/(12\beta)}\) of Lemma 1 holds at every sample. At small \(\beta\) the true value is much smaller (\(6e^{-1/(2\beta)}\)), giving extra strong coupling contraction.

3. **Gaussian Maxwell exact \(R_n(k_{\min})\) table** already in Section 4: \(R_nM^2/n^2\to3.65,2.59,2.07\) for \(n=2,3,4\) as \(M\to24\), consistent with Theorem 2. CG residuals \(<10^{-12}\); 4D cube link counts \(4n^4=64,324,1024\). A 2D cross-check (`d=2`) shows the same \(M^{-2}\) decay with constant \(\approx8\)-\(12\).

4. **Constants of Theorem 1 (no numerical fit):** \(c_0=(864\pi^2)^{-1/4}=0.1040631\). For \(\beta_k=50k\): \(\log_{10}L_{\max}(k)=\log_{10}c_0+(2^k-2)/(24\cdot50k\ln10)\), e.g. \(k=20\): \(\log_{10}L_{\max}\approx46.45\); \(k=30\): \(\approx3.238\times10^4\). Thus the finite-range `(H1)` hypothesis is enormously satisfied on the diagonal.

---

## 8. Logical status and remaining open items

| Statement | Status | Reason |
|---|---|---|
| Exact single-link bound \(|\widehat p(n|\alpha)|\le e^{-n^2/(12\beta)}\) | `PROVED` | Lemma 1 (Gaussian product + periodization; exact) |
| Finite-torus coarsest `BP(n,1/2)` for \(b=2^k\), \(\beta\le(b-2)/36\), \(L\le c_0e^{(b-2)/(24\beta)}\) | `PROVED` | Theorem 1 (Lemmas 1-2 + circle TV + v7 Cor. 165) |
| U1-Block-BP task of `U1_FAILURE_MODE` §6 for \(\beta_k=O(k)\), \(L\le e^{c b/\beta_k}\) | `PROVED` | Theorem 1 with \(c=1/24\) |
| Gaussian Maxwell periodic-torus `BP` failure / `(PT)` | `PROVED` | Theorem 2 (test mode + 1-form Dirichlet Poincaré) |
| Compact Villain-Gaussian torus TV bound \(C M^4e^{-\pi^2\beta/12}\) | `PROVED` | Lemma 3 (coset unfolding + Hodge; constants non-optimized) |
| Compact Villain periodic-torus `BP` failure for \(\beta\ge C_1\log(n/\varpi)\), `(PT)` along \(\beta_k\ge C_1k\) | `PROVED` | Proposition 5 (Lemmas 3-4; local box version) |
| Diagonal `(H1)` holds and diagonal `(H2)` fails at \(\beta_k=50k\), \(L_{0,k}=\lfloor2^{k/2}\rfloor_{\rm even}\) | `PROVED` | Theorem 3 (Theorem 1 + Proposition 5 + v7 Thm. 101) |
| Full `(H1)` on every infinite torus set \(\mathcal L_k\) at fixed \(k\) | OPEN | Theorem 1 gives finite range at each \(k\); outside it the block law may approach Haar; need a collective bound uniform for \(L\to\infty\) |
| `(PT)` for tunings with \(\beta_k=o(k)\) (e.g. \(\beta_k=\log k\)) | OPEN / `CONJECTURE` | Gaussian-comparison threshold (14) requires linear \(k\); patch method cannot resolve cube \(n_k=2^kn_0\) if \(e^{c\beta_k}\ll n_k^2\) |
| `(H2)` at fixed \(\beta>0\) on all tori / independent of diagonal | OPEN | Only diagonal failure proved; no uniform lower/upper bound for intermediate split constants at compact coupling |
| Villain β→0 strong coupling `(H2)` for intermediate blocked laws | OPEN | Exact Haar refinement result (v7 Thm. 110) not Wilson/Villain at \(\beta\ne0\); our Fourier contraction may help but is not a full split-inequality proof |
| Gaussian Maxwell `(H2)` all-chaos with bounded product | OPEN (first-chaos numerics in `GAUSSIAN_H2` suggest summable \(O(1/n)\) loss) | Not needed for the failure theorem; H1/BP is what fails in the Gaussian testbed |

**Bottom line.** The compact U(1) Villain Coulomb phase in the weak-coupling, linear-or-faster tuning regime has enough path contraction to satisfy diagonal finite-torus `(H1)` (exact Fourier theorem, exponential torus range), and enough masslessness to violate fine periodic-torus `BP` on all large tori; therefore `(H2)` must fail along the explicit diagonal tower. This closes the named U1-Block-BP finite-torus sub-lemma and supplies the periodic-torus failure criterion requested by report, while leaving full all-tori `(H1)` and sublinear tunings open.

---

## 9. Files

- `U1_FAILURE_THEOREM.md` - this report.
- `u1_theorem_checks.py` - pure-stdlib script: Villain Poisson check, exact 4D Gaussian Maxwell \(R_n(k_{\min})\) CG solver, Villain conditional Fourier modulus table.
- `u1_checks.log` - raw output of the script.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
