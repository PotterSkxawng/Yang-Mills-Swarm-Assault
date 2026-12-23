# Tower, beta, L, and shape scaling of the toron holonomy obstruction

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `CONJECTURE`, `OPEN`. Every constant-mode statement below is a statement about the reduced non-adiabatic zero-mode model \(H_{\rm cl}\) of `TORON_QUANTUM` (0.2); transfer to actual 4D SU(2) Wilson is `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS` on the same principal holonomy reduction and remains **OPEN**. No a breakthrough claim is made.

---

## 0. Verdict at a glance

1. **The full physical trial tower at \(\beta=1\) is much stronger than the conjugation-invariant tower of `TORON_QUANTUM` (`PROVED` theorem + exact moment matrices; Ritz eigenvalues `NUMERICAL`).** `TORON_QUANTUM` used K=4/7 bases built from \(e_1=\operatorname{Tr}G,e_2=\operatorname{Tr}G^2,e_3=\operatorname{Tr}G^3\), i.e. the invariant (\(\ell=0\)) sector under the auxiliary link-rotation symmetry \(G\mapsto RGR^T\). The physical Hilbert space \(L^2(\mathrm{Sym}_3)\) contains all \(\ell\) sectors. Using all monomials of total degree \(\le d\) in the six entries of \(G=VV^T\) gives a tower \(K=\binom{6+d}{d}=7,28,84,210\). At \(\beta=1\), with exact Wishart moments and exact generalized Ritz matrices:
   \[
   \begin{array}{c|c|c|c|c|c}
   d&K&a&B_K(1)&B_K(1)/\delta&\Omega_{\rm allow}(K,1):=\log(B_K/\delta)\\ \hline
   1&7 &1.05&3.310321\times10^{-2}&271.2&5.6027\\
   2&28&1.10&5.309180\times10^{-2}&434.9&6.0751\\
   3&84&1.05&7.055193\times10^{-2}&577.9&6.3594\\
   4&210&1.20&8.198560\times10^{-2}&671.6&\mathbf{6.5096}
   \end{array}
   \tag{0.1}
   \]
   (`TORON_QUANTUM` K=7 invariant gives \(B_7=6.4567\times10^{-3}\), \(\Omega=3.9682\); its eigenvalues are reproduced exactly by `checks.py` as a subspace check.) By min-max, for **any** bounded \(SO(3)\)-invariant added potential \(U\) on the constant-mode space, \(\theta(\beta,U)=\sum_{j\ge1}e^{-E_j}\ge e^{-\Omega}B_K(\beta)\) with \(\Omega=\operatorname{osc}U\); hence at \(\beta=1\) every \(U\) with \(\Omega<6.5096\) still fails \((B^\circ)\). This exceeds report's **entire** generous envelope \(\Omega_{\rm env}=6.3116\) (which includes the one-loop \(2.0665\) and generous instanton/vortex/glueball terms), and is 3.15× the one-loop value. Within the reduced constant-mode model the estimated Wilson holonomy potential cannot lift at the principal point.

2. **Tower convergence (`NUMERICAL`).** \(B_K(1)\) is monotone increasing with increments \(0.0200,0.0175,0.0114\); \(\lambda_0\) stabilises at \(3.268\) and the dominant extra contributions are non-singlet multiplets (\(\ell=2\) quintets at \(4.805,6.317,\ldots\) and higher). A conservative extrapolation gives \(B_\infty(1)\approx0.10\text{-}0.11\), i.e. \(\Omega_*(1)\approx6.7\text{-}6.8\). It stays well below \(\Omega_{\rm crit}(1)=12.0915\) and \(\Omega_{\rm crit}^0(1)=9.8372\); the gap is why the crude free-rotor theorem is stronger for arbitrary \(U\), while the non-adiabatic tower is stronger against the actual envelope.

3. **\(\beta\)-thresholds pushed down (`PROVED` local-chart matrices; `NUMERICAL` roots).** For the zero-potential constant-mode model, \((B^\circ)\) fails whenever \(B_K(\beta)>\delta\), giving
   \[
   \beta_c(7)=0.112796,\qquad \beta_c(28)=0.101479,\qquad \beta_c(84)=0.091085
   \tag{0.2}
   \]
   (fixed Gaussian widths \(a=1.15\beta_c^{2/3}\); compare `TORON_QUANTUM` K=2: \(0.263904\), K=4 invariant: \(\approx0.203\)). Thus the true lifting threshold of the full constant-mode model satisfies \(0<\beta_{\rm lift}^{\rm true}\le0.0911\), a factor \(>2.2\) below the previous upper bound \(0.21\). The grid \(\beta=0.1\text{-}100\) gives \(\Omega_{\rm allow}(84,\beta)=0.34,1.70,2.57,3.68,4.91,6.35,7.57,9.74,11.62\) at \(\beta=0.1,0.15,0.2,0.3,0.5,1,2,10,100\).

4. **Exact large-\(\beta\) scaling (`PROVED` on the local chart).** With \(V=\beta^{-1/3}u\),
   \[
   H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V)=\beta^{-1/3}\Bigl[-\frac14\Delta_u+W(u)\Bigr]=:\beta^{-1/3}K_\infty
   \tag{0.3}
   \]
   unitarily on \(R^9\), so \(\lambda_j(\beta)=\beta^{-1/3}\kappa_j\) exactly; the Ritz eigenvalues satisfy \(\kappa_j^{(d)}=\lambda_j(\beta)\beta^{1/3}\) constant across \(\beta\) (verified to 5 digits: \(\kappa_0=3.2743,\kappa_1=4.8332\) for d=3; \(3.2783,5.0087\) for d=2). Equivalently \(B_K(\beta)=\sum_{j=1}^{K-1}e^{-\beta^{-1/3}\kappa_j}\), so at fixed \(K\), \(\Omega_{\rm allow}(K,\beta)\to\log((K-1)/\delta)\) as \(\beta\to\infty\): \(12.3067\) (K=28), \(13.4297\) (K=84); numerically \(11.62\) at \(\beta=100\) for K=84. A Weyl heuristic for the full trace in 9D (degree-4 potential) gives \(\theta_{\rm cl}(\beta)\sim C\beta^{9/4}\), faster than \(\theta_{\rm free}\sim22.27\beta^{3/2}\); the asymptotic crossover \(\Omega_{\rm cl}>\Omega_{\rm crit}\) is `CONJECTURE` and astronomically far (no claim of a practical lift).

5. **Box-size (\(L\)) window along the principal trajectory (`PROVED-CONDITIONAL` on \(\beta_{\rm eff}(s)=c_1(C(h)-\log s)\)).** The failure certificate \(B_K(\beta_{\rm eff}(s))>\delta\) holds for all
   \[
   s\le s_*(K;h)=\exp\bigl(C(h)-\beta_c(K)/c_1\bigr),\qquad
   \frac{s_*(K;h)}{s_{\rm free}(h)}=10^{(\beta_{\rm all}^*-\beta_c(K))/(c_1\ln10)},
   \tag{0.4}
   \]
   with \(\beta_{\rm all}^*=0.02472895\). Numbers: \(s_*/s_{\rm free}=0.7890,0.8134,0.8364\) for K=7,28,84 (vs \(0.619\) from the invariant K=4 threshold \(\approx0.203\)). The full physical tower thus widens the certified box-size window by ~35%.

6. **Exact shape scaling law (`PROVED` local-chart operator identity; finite-difference check rel. error \(2.6\times10^{-9}\)).** For spatial sides \(L_1,L_2,L_3\), Euclidean time \(T\), volume \(V=L_1L_2L_3\), the anisotropic constant-mode scaling limit is
   \[
   H_{\rm aniso}=-\sum_j c_j\Delta_{v_j}+\sum_{i<j}q_{ij}|v_i\times v_j|^2,\quad
   c_j=\frac{T L_j^2}{2\beta V},\quad q_{ij}=\frac{2\beta T V}{L_i^2L_j^2}.
   \tag{0.5}
   \]
   Setting \(v_j=\lambda_j w_j\) with \(A=(T^3/(2\beta V))^{1/3}\) and \(\lambda_j=\sqrt{c_j/A}\) gives
   \[
   H_{\rm aniso}(L,T;\beta)=\kappa\,H_{\rm iso}(\beta)\ \text{ on }R^9,\qquad
   \kappa=\frac{2T}{V^{1/3}},
   \tag{0.6}
   \]
   so the dimensionless trace is shape-independent and \(\Omega_{\rm allow}(K,\text{shape};\beta)=\kappa\,\Omega_{\rm allow}(K,\beta)\). Combining with the free-rotor threshold \(\Omega_{\rm crit}(\text{shape};\beta)=\log(\theta_{\rm free}(\tau_1,\tau_2,\tau_3)/\delta)\), \(\tau_j=T L_j^2/(2\beta V)\), the failure criterion for added bounded \(U\) is \(\Omega<\max(\Omega_{\rm crit}^{\rm shape},\kappa\,\Omega_{\rm allow}(K,\beta))\). On the four FVC tori \(T_i(\ell)\) at \(T=\ell/2,\beta=1,K=84\), \(\kappa=(1,0.7937,0.6300,0.5000)\) and \(\kappa\Omega_{\rm allow}=6.36,5.05,4.01,3.18\) vs \(\Omega_{\rm crit}=12.09,12.44,12.80,13.15\) (ratios 0.53-0.24, free-rotor bound dominates). At the S1\(_5\) time \(T=\ell/32\) ratios are only 0.011-0.024. At \(T=2\ell\) all ratios are \(>1\) (1.16-2.59, non-adiabatic bound dominates). For the cubic torus the two thresholds cross at \(T/\ell=0.881364\).

7. **Anisotropic one-loop non-uniformity: the one-loop obstruction fails for thin tori (`PROVED` continuum one-loop formula; Ewald `NUMERICAL`).** For arbitrary shape,
   \[
   U_{1\ell}(d)-\text{const}=\frac{2TV}{\pi^2}\sum_{m\ne0}
   \frac{1-\cos(2\pi m\cdot d)}{\bigl(\sum_j m_j^2L_j^2\bigr)^2},
   \tag{0.7}
   \]
   which reduces to report's cubic result (checked: \(U_{1\ell}(\tfrac12,\tfrac12,\tfrac12;T=\tfrac12,L=1)=2.0664941509\)). For \(L=(1,1,r),T=1/2,\beta=1\) the one-loop oscillation reaches the shape-dependent all-sector threshold \(\Omega_{\rm crit}(\text{shape})\) at
   \[
   r_*=0.3439955\quad(\text{aspect }1:r_*\approx1:2.91),
   \tag{0.8}
   \]
   with \(\Omega_{1\ell}=\Omega_{\rm crit}=11.54166\); e.g. \(r=0.40:7.87<11.62\), \(r=0.33:12.88>11.52\), \(r=0.25:27.76>11.38\). Thus the statement "one-loop alone cannot lift for \(\beta_{\rm eff}\ge0.0311\)" is **cubic-box-specific**: on sufficiently anisotropic tori (\(\min L_j<0.344\max L_j\) at \(\beta_{\rm eff}=1\)) the one-loop potential already beats \(\Omega_{\rm crit}\), so the crude bound fails there (inconclusive for a lift, not a proof of one). The four FVC tori have minimum aspect \(1/2>r_*\) and are unaffected, but any "all-shape" no-go claim must exclude thin tori or handle the aspect-dependent RG matching.

8. **\(n_s\) (lattice-size) and momentum-tower uniformity (`NUMERICAL`/`PROVED` checks).** Finite-\(n_s\) commutator defect \(n_s^4(1-\tfrac12\Re\operatorname{Tr}[g_1,g_2]^\dagger)=2|v_1\times v_2|^2+O(n_s^{-2})\): relative errors \(9.43\times10^{-3},3.79\times10^{-4},2.37\times10^{-5},9.47\times10^{-7}\) at \(n_s=10,50,200,1000\). There is no \(n_s\) threshold in the scaling regime; the one-loop potential sums the full momentum tower \(m\in\mathbb Z^3\setminus0\) exactly via Ewald. The only "tower" thresholds found are the Ritz-level \(\beta_c(K)\) and the shape/aspect thresholds above.

9. **Scope (`OPEN`).** Actual 4D SU(2) Wilson \((B^\circ)/(B_{\rm tun})\) and the nonperturbative \(V_{\rm eff}^{(s)}\) remain OPEN. Our K=210 statement is `PROVED` on the local \(R^9\) chart of the scaling model; transfer to the compact constant-link quotient at K=84/210 is `PROOF SKETCH WITH GAPS` (dominant Ritz states have \(\mathbb E[\operatorname{Tr}G]\approx2.4\text{-}3.6\), RMS \(|v_i|\approx0.9\text{-}1.1\ll\pi\), but a smooth cutoff estimate for all K states is not carried out here). No claim that actual Wilson lifts or fails is made.

---

## 1. Model, theorem and scaling axes

Recall `TORON_QUANTUM` (0.2), (0.13), (3.1). In the principal box (spatial side \(2s\), time \(s\)) the constant-mode scaling limit is
\[
\widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\quad
V=(v_1,v_2,v_3)\in R^{3\times3},\quad
W(V)=\sum_{i<j}|v_i\times v_j|^2=\tfrac12\bigl[(\operatorname{Tr}G)^2-\operatorname{Tr}G^2\bigr],\quad G=VV^T,
\tag{1.1}
\]
with \(\beta=\beta_{\rm eff}(s)\) after the principal reduction (`PROOF SKETCH WITH GAPS`). Physical wavefunctions are functions of \(G=VV^T\) (gauge group acts by \(V\mapsto VO^T\), leaving \(G\) fixed; the residual symmetry \(G\mapsto RGR^T\) is not a gauge redundancy). For any K-dimensional trial subspace \(\mathcal S\subset L^2(\mathrm{Sym}_3)\), let \(\lambda_0\le\dots\le\lambda_{K-1}\) be the generalized Rayleigh-Ritz eigenvalues of (1.1). Then (`PROVED` min-max, `TORON_QUANTUM` §3)
\[
E_j\le\lambda_j,\qquad
\theta_{\rm cl}(\beta;U):=\sum_{j\ge1}e^{-E_j(\widehat H_{\rm cl}+U)}
\ge e^{-\Omega}B_K(\beta),\qquad B_K(\beta):=\sum_{j=1}^{K-1}e^{-\lambda_j(\beta)},
\tag{1.2}
\]
for any bounded \(SO(3)\)-invariant \(U\) with dimensionless oscillation \(\Omega=\operatorname{osc}U\). Hence \((B^\circ)\) fails if \(\Omega<\Omega_{\rm allow}(K,\beta):=\log(B_K(\beta)/\delta)\). The axes of "scale" used below are: Ritz tower degree \(d\) (and level \(j\)), coupling \(\beta\), box size/time \(s,T,L\), spatial shape/aspect, lattice size \(n_s\), and momentum shells.

**Exact moment method.** Under \(|F|^2\propto e^{-2a\operatorname{Tr}G}\), \(V\) is a 3×3 Wishart matrix with 3 degrees of freedom and scale \(\sigma^2=1/(4a)\). The moment of \(\prod G_{v}\) is computed exactly (integer arithmetic at \(\sigma^2=1\)) by assigning each factor to one of the three Gaussian columns and summing the within-column row-pairing counts \((n-1)!!\); `checks.py` cross-checks this against an independent brute-force Wick pairing of the 18 Gaussian V entries (0 mismatches), reproduces the `TORON_QUANTUM` K=7 invariant eigenvalues \((3.2741,5.2525,7.0544,8.1589,9.7668,11.3831,12.5116)\) and \(B=6.4567\times10^{-3}\), and the K=2 radial values (\(3.3693,5.7799\) at \(a=1.1\)). All matrices are assembled exactly and eigenvalues are double-precision (`PROVED` matrices, `NUMERICAL` eigenvalues).

---

## 2. Tower-level scaling at \(\beta=1\)

### 2.1 Full physical basis versus the invariant subspace

`TORON_QUANTUM` §3.2 took \(F_i(V)=P_i(G)e^{-a\operatorname{Tr}G}\) with \(P_i\) polynomials in \(G\), but its K=2/4/7 bases \(\{1,e_1\}\), \(\{1,e_1,e_2,e_1^2\}\), \(\{1,e_1,e_2,e_3,e_1^2,e_1e_2,e_1^3\}\) are invariant under \(G\mapsto RGR^T\). Since \(H_{\rm cl}\) commutes with this \(SO(3)_{\rm link}\) action, its spectrum decomposes into \(\ell=0,1,2,\ldots\); the \(\ell=0\) sector contains the ground state, but the excited trace receives all sectors. For example the K=7 invariant basis misses the \(\ell=2\) quintet at \(\lambda\approx4.83\) (d=3), which alone contributes \(5e^{-4.83}=0.0399\) to \(B_K(1)\), more than half of the full K=84 value \(0.0706\). The ground energy is only mildly improved by adding non-singlets (\(\lambda_0=3.2745\) at d=3 vs 3.2741 invariant), confirming that the singlet basis was adequate for the ground state but not for the trace.

### 2.2 The K=210 certificate

`checks.py` §2 builds all \(K=210\) degree-\(\le4\) monomials in the six entries of \(G\), at \(a=1.2,\beta=1\), obtaining
\[
(\lambda_0,\ldots,\lambda_{19})=(3.2683,\underbrace{4.8052\times5}_{5},\ 5.1365,\ \underbrace{6.317\times9}_{9},\ \underbrace{6.5729\times4}_{4},\ldots)
\tag{2.1}
\]
and \(B_{210}=8.198560\times10^{-2}\), \(B_{210}/\delta=671.6\), \(\Omega_{\rm allow}(210,1)=6.5096\). (The multiplicities \(5,9,\ldots\) are consistent with \(\ell=2\) quintets and \(\ell=4\) nonets.) The full run takes about 95-110 s on this machine; `--fast` skips only this step.

**Consequence for the opening target.** At \(\beta=1\), the report generous total envelope is \(\Omega_{\rm env}=6.3116\) (one-loop \(2.0665\) + perturbative band + instanton \(5.25\times10^{-5}\) + max(glueball \(3.587\), flux \(0.016\))). Since
\[
6.3116 < 6.5096 = \Omega_{\rm allow}(210,1),
\tag{2.2}
\]
if the constant-mode reduction of `TORON_QUANTUM` with an additional bounded \(U\) holds and the extra potential's oscillation is at most the entire report envelope, then \((B^\circ)\) still fails. Equivalently, an actual lift would need the nonperturbative nonconstant-mode potential alone to exceed the non-adiabatic zero-mode threshold \(6.51\) in dimensionless units at \(\beta=1\), which no controlled Wilson calculation supplies. **Caveats:** (i) the comparison uses the report envelope, not a theorem about actual Wilson; (ii) K=210 is a local-chart certificate; compact-domain cutoff control is the same gap as `TORON_QUANTUM` §3.4 (dominant states have \(\mathbb E[\operatorname{Tr}G]\approx2.4\text{-}3.6\), see §0 item 9).

---

## 3. \(\beta\)-scaling and uniformity thresholds

Using \(a=1.15\beta^{2/3}\) (the large-\(\beta\) scaling variable), `checks.py` §3 gives:

\[
\begin{array}{c|ccc|c}
\beta & \Omega_{\rm allow}(7,\beta)&\Omega_{\rm allow}(28,\beta)&\Omega_{\rm allow}(84,\beta)&\Omega_{\rm crit}(\beta)\\ \hline
0.10&-0.437&-0.054&0.337&7.770\\
0.15&0.976&1.345&1.696&8.806\\
0.20&1.870&2.238&2.565&9.414\\
0.30&2.993&3.375&3.676&10.161\\
0.50&4.211&4.630&4.912&11.009\\
1.00&5.565&6.068&6.352&12.092\\
2.00&6.642&7.254&7.573&13.146\\
10.0&8.366&9.251&9.742&15.567\\
100&9.670&10.853&11.618&19.022
\end{array}
\tag{3.1}
\]

(For K=84 at \(\beta=1\), the optimized value is \(6.3594\), table 0.1.) Observations:

- **Zero-potential thresholds:** \(B_K(\beta)=\delta\) at \(\beta_c(7)=0.11280,\ \beta_c(28)=0.10148,\ \beta_c(84)=0.09109\) (`NUMERICAL` roots; \(\delta=1.22078\times10^{-4}\)). For every \(\beta\ge\beta_c(K)\) the full constant-mode model itself violates \((B^\circ)\) in the local chart; true \(\beta_{\rm lift}^{\rm true}\in(0,0.0911]\).
- **Added-potential thresholds versus report envelope:** at the tabulated \(\beta\)'s the envelope is \(5.857,4.522,4.369,6.312,8.174,8.269,8.132\) at \(\beta=0.3,0.4,0.5,1,2,3,10\). Comparing with \(\Omega_{\rm allow}(84,\beta)\): beaten at \(\beta=0.5\) (4.37<4.91), \(\beta=1\) (6.31<6.36, K=210 gives 6.51), \(\beta=10\) (8.13<9.74); **not** beaten by K=84 alone at \(\beta=0.3\) (5.86>3.68), \(\beta=2\) (8.17>7.57), and presumably \(\beta\in(1.3,4)\) (at \(\beta=3\) K=84 \(\Omega\approx8.2\) is borderline). Everywhere the crude free-rotor bound \(\Omega_{\rm crit}(\beta)\) still beats the envelope. Thus the constant-mode tower removes the need for the nonperturbative residual to exceed \(10\) at \(\beta=1\), but the crudest bound remains quantitatively stronger at some intermediate \(\beta\).
- **Large \(\beta\):** \(\lambda_j(\beta)\beta^{1/3}=\kappa_j\) constant (table in `checks.log`): e.g. d=3 \(\kappa_0=3.2743,\kappa_1=4.8332\); \(\Omega_{\rm allow}(84,\beta)\) rises from \(9.74\) (\(\beta=10\)) to \(11.62\) (\(\beta=100\)) to \(12.57\) (\(\beta=1000\)) toward \(\log(83/\delta)=13.4297\). Fixed-K saturation is slow (\(\beta^{-1/3}\)).
- **Small \(\beta\):** \(B_K\to0\) as \(\beta\downarrow0\); the first nonzero eigenpowers diverge as \(1/\beta\), so the certificate expires below \(\beta_c(K)\). Proving lifting at strong coupling needs a different (non-perturbative) input.

---

## 4. \(L\)-mapping, shape law, and the four FVC tori

### 4.1 Principal trajectory window
Along \(\beta_{\rm eff}(s)=c_1(C(h)-\log s)\), \(\beta_{\rm eff}(s)\ge\beta_c(K)\) is equivalent to \(s\le s_*(K;h)=\exp(C(h)-\beta_c(K)/c_1)\). With \(\beta_{\rm all}^*=0.02472895\) (where the free rotor trace equals \(1/8192\)):
\[
\frac{s_*(7)}{s_{\rm free}}=0.7890,\quad \frac{s_*(28)}{s_{\rm free}}=0.8134,\quad \frac{s_*(84)}{s_{\rm free}}=0.8364,\quad
\log_{10}s_*(84)=\frac{C(h)}{\ln10}-0.1065.
\tag{4.1}
\]
The invariant K=4 threshold (\(\approx0.203\)) gives \(0.619\); hence the physical non-singlet tower extends the zero-potential failure window in box size by ~35%. Beyond \(s_*\) the zero-mode certificate stops; actual Wilson dynamics (nonconstant modes, confinement scale) decides.

### 4.2 Anisotropic constant-mode scaling law
For general \((L_1,L_2,L_3,T)\) and coupling \(\beta\), the constant-link scaling limit replaces (1.1) by (0.5). The linear change \(v_j=\lambda_jw_j\) with \(\lambda_j=L_j/(2\beta V)^{1/3}\) (equivalently \(\sqrt{c_j/A}\)) maps it to \(A[-\Delta_w+W(w)]\), and \(A/A_{\rm iso}=\kappa=2T/V^{1/3}\); this proves (0.6). `checks.py` §5 verifies it by finite differences on a random \(w\): \(H_{\rm aniso}F(\Lambda w)=0.51608845\) vs \(\kappa H_{\rm iso}F_{\rm iso}(\mu w)=0.51608844\) (relative difference \(2.6\times10^{-9}\)). Consequences:
- The dimensionless zero-mode trace \(\theta_{\rm cl}\) is shape-independent; the \(\Omega_{\rm allow}\) threshold scales linearly with \(\kappa=2T/V^{1/3}\).
- The free-rotor threshold uses \(\tau_j=T L_j^2/(2\beta V)\), \(\theta_{\rm free}=\tfrac12(\prod_j\theta_3(\tau_j)-1)\); combining both gives the shape-dependent sufficient failure threshold \(\max(\Omega_{\rm crit}^{\rm shape},\kappa\Omega_{\rm allow})\).

### 4.3 Four FVC tori
At \(\beta=1,K=84\), \(\Omega_{\rm iso}=6.3594\):

\[
\begin{array}{c|c|c|c|c|c}
T & i & \text{sides} & \kappa & \Omega_{\rm crit}^{\rm shape} & \kappa\Omega_{\rm allow}/\Omega_{\rm crit}\\ \hline
\ell/2&0&(1,1,1)&1&12.0915&0.526\\
\ell/2&1&(2,1,1)&0.7937&12.4448&0.406\\
\ell/2&2&(2,2,1)&0.6300&12.7961&0.313\\
\ell/2&3&(2,2,2)&0.5000&13.1460&0.242\\
\ell/32&0&(1,1,1)&0.0625&16.2728&0.024\\
\ell/32&3&(2,2,2)&0.0312&17.3127&0.011\\
2\ell&0&(1,1,1)&4.000&9.8372&2.586\\
2\ell&3&(2,2,2)&2.000&11.0089&1.155
\end{array}
\tag{4.2}
\]

At the principal-time choice \(T=\ell/2\) the crude free-rotor bound dominates on all four tori; at the S1\(_5\) time \(T=\ell/32\) the non-adiabatic bound is ~50× weaker in ratio; at longer time \(T=2\ell\) the non-adiabatic bound dominates on every torus. For the cubic torus the ratio crosses 1 at \(T/\ell=0.881364\) (bisection; `NUMERICAL`). This identifies the uniformity direction: the non-adiabatic constant-mode obstruction is strongest for long Euclidean time relative to spatial size; the free-rotor oscillation theorem is strongest for the principal aspect \(T=\ell/2\) and short times.

---

## 5. One-loop anisotropy: a genuine scale threshold where the bound fails

The continuum one-loop holonomy potential on \(T^3\) with sides \(L_j\) and Euclidean time \(T\) is (0.7); it follows from \(U_{1\ell}(d)=2\pi T\sum_{n\in\mathbb Z^3}(\sum_j(n_j+d_j)^2/L_j^2)^{1/2}\) by Poisson summation, and its Ewald form is implemented in `checks.py` §6. At the cube and \(T=1/2,L=1\) it reproduces report's \(\Omega_{1\ell}=2.0664941509\). Holding \(L_1=L_2=1,\ T=1/2,\ \beta=1\) and shrinking \(L_3=r\), \(\kappa\) and the free-rotor spectrum change; the one-loop oscillation grows as \(\sim\pi^2/(24r^3)\) and crosses \(\Omega_{\rm crit}(\text{shape})\) at \(r_*=0.3439955\) (aspect 2.91:1), table:

\[
\begin{array}{c|cccccccc}
r&1&0.5&0.4&0.36&0.344&0.33&0.30&0.25\\ \hline
\Omega_{1\ell}&2.066&4.744&7.868&10.254&11.541&12.882&16.669&27.757\\
\Omega_{\rm crit}^{\rm shape}&12.092&11.735&11.620&11.565&11.542&11.520&11.470&11.375
\end{array}
\tag{5.1}
\]
A coarse grid maximization of \(U_{1\ell}(d)\) at \(r=0.33\) and \(r=0.40\) places the maximum at \(d=(1/2,1/2,1/2)\) (verified in `checks.log`). For \(r<r_*\) one-loop alone exceeds \(\Omega_{\rm crit}\), so on such thin tori the "one-loop cannot lift" conclusion of report fails. This is a `COUNTEREXAMPLE` only to an all-shape extrapolation of the bound, not a proof of lift: it says the crude report oscillation sufficient condition is violated; whether the full \(V_{\rm eff}\) lifts is `OPEN`, and the aspect-dependent running of \(\beta_{\rm eff}\) (the one-loop coupling at scale \(1/L_3\) is weaker than at \(1/L_1\)) needs a separate RG analysis. The four FVC tori have minimum aspect \(1/2>r_*\), so all cubic/FVC conclusions in report survive.

---

## 6. What changed relative to prior reports; uniformity thresholds summary

- **`TORON_QUANTUM` (report) variational obstacle:** its K=7 invariant basis was valid but non-saturating. Full physical tower gives K=210 \(\Omega_{\rm allow}(1)=6.5096\) vs 3.9682, and \(\beta_c\) drops from \(0.21\text{-}0.264\) to \(0.0911\). We also confirm its \(H_{\rm cl}\), moment conventions and K=2/4/7 eigenvalues exactly.
- **`TORON_POTENTIAL`/report envelope:** at \(\beta=1\) the full envelope \(6.3116<6.510\), so the full physical constant-mode trial tower alone rules it out (local-chart model). At intermediate \(\beta\in[0.3,0.4]\) and \([1.3,4]\) K=84 does not yet beat the generous envelope; higher K or the free-rotor bound does.
- **`TORON_PRINCIPAL`/report free-rotor threshold:** remains the strongest bound for arbitrary total potentials at the principal aspect; the non-adiabatic tower becomes stronger for \(T/\ell>0.881\) (at \(\beta=1,K=84\)).
- **`TORON_DYNAMICS`/`FVC`: shape and \(L\):** exact scaling law (4.2) and L-window (4.1); the four FVC tori at \(T=\ell/2\) have the free-rotor bound dominant (ratio 0.24-0.53), at \(T=\ell/32\) non-adiabatic bound negligible.
- **an earlier working report one-loop no-go:** cubic-shape-specific; fails at aspect <0.344.

**Uniformity thresholds (`NUMERICAL`/`PROVED` reduced model):**
\[
\beta_{\rm lift}^{\rm true}\le0.0911\ (K=84),\quad
s_{\rm cert}=0.836\,s_{\rm free}\ (K=84),\quad
T/\ell=0.8814\ (\text{nonadiabatic vs free-rotor},\ \beta=1,K=84),\quad
r_*=0.3440\ (\text{one-loop vs }\Omega_{\rm crit}).
\tag{6.1}
\]

**Open items.** (i) Compact-torus cutoff control for K=84/210 (local-chart statements here); (ii) \(K\to\infty\) limit of \(B_K(1)\) (numerically \(\approx0.10\text{-}0.11\)); (iii) a lower bound on \(\beta_{\rm lift}^{\rm true}\) or proof of lifting at \(\beta<0.091\); (iv) shape-dependent principal RG matching \(\beta_{\rm eff}(L_1,L_2,L_3)\) and whether thin-torus one-loop domination can produce an actual lift; (v) actual 4D SU(2) Wilson \(V_{\rm eff}^{(s)}\), \((B^\circ)\), \((B_{\rm tun})\) - `OPEN`.

---

## 7. Reproducibility

```
cd the working archive
python3 checks.py > checks.log          # ~95-110 s full (K=210 included)
python3 -u checks.py --fast             # ~45 s, skips only the K=210 block
```
`checks.py` is pure stdlib, deterministic, reads no files; `checks.log` is the captured full output (all sections 0-6, including K=210 eigenvalues, \(\beta_c\) roots, finite-difference shape check, FVC table, Ewald anisotropy threshold and grid-max check).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
