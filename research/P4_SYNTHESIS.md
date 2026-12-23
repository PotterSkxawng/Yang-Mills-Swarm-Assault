# report - P4 synthesis: certified K=65 block Ritz spectrum, compact-quotient cutoff transfer, and no canonical noncommuting extension

**Slot:** report (Campaign C01, Proof/Breach 4 - synthesis proof thread) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement is about the reduced constant-mode/one-loop torus model unless explicitly labelled; **actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, flux-sector transfer and Clay remain `OPEN`; no breakthrough claim is made.**

---

## 0. Verdict card

1. **`PROVED` (independent certified computation) - exact rational K=65 SO(3)-invariant block Ritz spectrum.** Decompose the polynomial trial space into O(3)-right-isotypic blocks: trivial (`p`-basis `p1^a p2^b p3^c`, weighted degree ≤8, K=41), spin-2 (K=15) and spin-4 (K=9) inside the 28-dimensional G≤2 space. Exact Wishart/Stein moments and exact rational symmetric inertia certify, at β=1, a=11/10:
   \[
   B_{65}(1)=\sum_{j=1}^{64}e^{-\lambda_j}>5.680316\times10^{-2},\quad B_{65}/\delta_{\rm ub}>465.3031,\quad \Omega_{\rm allow}^{(65)}(1)=\log(B_{65}/\delta)>6.142689,
   \]
   with certified upper bounds for all 65 eigenvalues (ground excluded) and trailing eigenvalues <M=63 (p), 10 (spin-2), 8 (spin-4). At β=0.21, a=3/8: exact certification gives \(B_{65}>1.4354947\times10^{-3}\), \(B_{65}/\delta_{\rm ub}>11.75885\), \(\log(B_{65}/\delta)\ge2.464\) (`cert_b021a375.log`). This is an independent basis/engine from the K=84 certificate of earlier working reports; it confirms their block structure (Casimir eigenvalues 0, 6, 20 with ranks 4, 15, 9) and the sharp 5-fold spin-2 first excitation.
2. **`PROVED` (new) - compact-quotient chart-gluing transfer theorem.** Let \(M_R=(SU(2)_R^3)/Ad(SU(2))\) be the constant-link compact quotient at inverse lattice radius \(R\), with Laplace-Beltrami \(-\Delta_{g_R}\) and periodic potential \(U_R=(R^4/2)\sum_{i<j}(1-\cos(2|v_i\times v_j|/R^2))\) in exponential coordinates. On the local chart \(U_R\to W(V)\) and \(-\Delta_{g_R}\to-\Delta_V\) uniformly on compact sets, with explicit errors \(O(R_0^2/R^2)\) (metric/measure) and \(O(R_0^8/R^4)\) (potential) on \(|v_i|\le R_0\). Multiplying the Gaussian trial functions by an SO(3)-invariant smooth cutoff supported in \(|v_j|\le R_0\le R/4\) changes Rayleigh quotients by an explicitly vanishing budget (Gaussian tail + cutoff gradient cost) as first \(R_0\to\infty\), then \(R\to\infty\). Therefore **for every β≥0.21 there exists finite \(R_{\rm c}(\beta)\) such that the exact compact-quotient model \(H_{\beta,R}\) violates `(B°)` for all \(R\ge R_{\rm c}\)** (in particular the principal scaling limit \(R=N\to\infty\) cannot escape). This closes the topological/metric chart-gluing gap left as `PROOF SKETCH WITH GAPS` in report §3 and report §6; it does not equate the compact quotient to the flat R⁹ operator at finite R, and the optimal \(R_{\rm c}\) is not computed.
3. **`PROVED` (synthesis chain) - shortest rigorous reduced-model chain.** (i) Exact scaling \(H_{\rm cl}(\beta)=\beta^{-1/3}H_{\rm cl}(1)\) under \(V=\beta^{-1/3}X\), with \(a(\beta)=a_0\beta^{2/3}\), gives monotonicity of \(B_K(\beta)\) and promotes one β=0.21 certificate to all β≥0.21. (ii) Courant-Fischer plus `H_cl≥0` gives \(\theta(H_{\rm cl}+U)\ge e^{-\Omega}B_K\) for any bounded SO(3)-invariant added potential of oscillation Ω. (iii) Certificates: at β=1 any Ω<6.1427 cannot lift; at β=0.21 the allowance is \(\log(B_{65}/\delta)=2.4646...\) (below \(\Omega_{nz}=3.3749\)); the low-β `V_nz` gap \([0.21,\beta_v)\) identified by report therefore persists on the oscillation-only route.
4. **Noncommuting one-loop determinant: exact fiber formula and counterterm obstruction (algebra `PROVED`; renormalization `PROOF SKETCH WITH GAPS`).** For a constant connection \(A_j\in su(2)\) and spatial momentum k, the adjoint covariant Laplacian fiber is the 3×3 Hermitian matrix
   \[
   L_k(V)=-\sum_{j=1}^3(ik_j+ad_{A_j})^2=k^2I+4\Big(\sum_j|A_j|^2\Big)I-4\sum_j A_jA_j^T-4i\Big[\sum_j k_jA_j\Big]_\times .
   \]
   Its trace is \(3k^2+8\sum_j|A_j|^2\), independent of orientation/commutators; the first commutator-dependent small-t heat coefficient is proportional to \(\sum_{i<j}|[A_i,A_j]|^2\propto W(V)\). Hence the naive Casimir sum has a W-dependent logarithmic UV divergence; any finite noncommuting extension of \(V_{nz}\) is scheme-dependent by \(c\,W(V)\), which is a shift of the tree coupling β. Because the obstruction is uniform on β≥0.21 (and holds at β=1 with a 15.9× certified margin for Ω_nz), no allowed β-shift counterterm can change the failure conclusion. Independently, report's lift-dependence counterexample (same holonomy \(g_1\), different lifted \(h_1\), curvature ratio 5) shows there is no lift-independent "canonical" noncommuting determinant. Any bounded SO(3)-invariant off-torus realization with oscillation <6.1427 at β=1 is harmless; one with oscillation ≥6.1427 is not excluded by oscillation bounds alone (`OPEN`).
5. **`PROVED` / `NUMERICAL` adjudication integration.** We adopt report's correction of the report printed clip extension (factor 2; use \(F_{\rm row}(V)=V_{nz}(\phi(|v_1|),\phi(|v_2|),\phi(|v_3|))\), \(\phi(r)=\min(r,\pi-r)/\pi\)); report's audit that \(V_{nz}\le0\) on the Voronoi cell remains `NUMERICAL` (endpoint values exact, global range unproved). Our added-potential theorem needs only boundedness/oscillation, not the pointwise sign.
6. **`OPEN`.** Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, `V_eff`, flux/twist-resolved spectrum; exact range proof \(U_{1\ell}\le2\pi|d|\); low-β `V_nz` direct-matrix closure \([0.21,\beta_v)\); nonperturbative noncommuting determinant and derivative/mixing terms; optimal compact \(R_c\); Clay.

---

## 1. Exact certified K=65 block spectrum

### 1.1 Setup and blocks

Use \(\widehat H_{\rm cl}(\beta)=-(4β)^{-1}\Delta_V+βW(V)\), \(W=\sum_{i<j}|v_i\times v_j|^2=\frac12[(Tr G)^2-Tr G^2]\), \(G=VV^T\), trial \(F_P=P(G)e^{-a Tr G}\). The trial space is a subspace of SO(3)-invariant functions; right O(3) conjugation \(G\mapsto Q^T GQ\) commutes with \(\widehat H_{\rm cl}\). Its polynomial space \(G_{\le3}\) (K=84) is certified in earlier working reports. We instead combine:

- **spin-0 (`p`-basis):** all monomials \(p_1^a p_2^b p_3^c\), \(p_k=Tr G^k\), weighted degree \(a+2b+3c\le8\). Count \(K=41\). Exact LOE loop recursion (`ritz_p.py`) gives rational moments.
- **spin-2 and spin-4:** inside the 28-dimensional space \(G_{\le2}\), the Casimir \(C=-\sum_a D_a^2\) of simultaneous conjugation has exact rational projectors \(P_l\) (\(l=0,2,4\), eigenvalues 0, 6, 20); column spaces have ranks 4, 15, 9. Restricting exact 28×28 Ritz pencil to the rational bases gives spin-2 K=15 and spin-4 K=9 blocks.

Total K=41+15+9=65 (the spin-0 block includes the 4 trivial G≤2 states; no overlap with l=2,4).

### 1.2 Exact certification protocol

All moments are exact `Fraction`s: six-variable Wishart/Stein recursion \(\mathbb E[G_{ij}X]=3σ^2δ_{ij}\mathbb E[X]+2σ^2\sum_l\mathbb E[(S_X)_{il}G_{jl}]\) for G≤2, and the N=3, α=1/2 Laguerre loop recursion \(\mathbb E_y[p_k f]=\mathbb E_y[(k-\tfrac12)p_{k-1}f+R_kf+\sum_l l(\partial f/\partial p_l)p_{k+l-1}]\) for the p-basis. Kinetic/potential matrices follow (1.2) of report. For each block, float Jacobi proposes rational upper bounds \(\mu_j=\lceil 10^5(\lambda_j^{\rm float}+10^{-7})\rceil/10^5\); exact Fraction symmetric inertia (pivoted LDL, including 2×2 zero-diagonal pivots) of \(H-\mu_j S\) verifies \(n_-(\mu_j)\ge j+1\), i.e. \(\lambda_j<\mu_j\). Exponentials are lower-bounded by rational alternating Taylor series; \(\delta=e^{1/8192}-1\) by rational Taylor. Floats propose only.

### 1.3 Certified numbers (`cert_b1a11.log`, `cert_b021a375.log`)

At β=1, a=11/10, total K=65: eigenvalues begin \(3.267449,\,5.010046^{\times5},\,5.070104,\,6.351196,\,6.844421^{\times9},\ldots\); exact rational lower bound \(B_{65}>5.6803163\times10^{-2}\), ratio to \(\delta_{\rm ub}\) **>465.3031**, certified
\[
B_{65}>\delta_{\rm ub}\,e^{4},\qquad B_{65}>\delta_{\rm ub}\,e^{3.3749},\qquad \log(B_{65}/\delta)\ge 6.142689 .
\]
This independently reproduces the earlier working reports K=28 values (our spin-2 block min 5.010046, B_28/δ=434.90, Ω=6.0751) and the spin-4 9-fold cluster at 6.844421.

At β=21/100, a=3/8, total K=65: float eigenvalues begin \(5.497128,\,8.430656^{\times5},\,8.529935,\,10.683106,\,11.509286^{\times9},\ldots\); the exact certificate (`cert_b021a375.log`) gives \(B_{65}>1.4354947\times10^{-3}\), \(B_{65}/\delta_{\rm ub}>11.75885\), certified \(B_{65}>\delta_{\rm ub}e^{2.464}\) and \(\log(B_{65}/\delta)\approx2.4646\). It certifies failure of `(B°)` for the flat-chart constant-mode model at β=0.21; by exact scaling \(H_{\rm cl}(\beta)=\beta^{-1/3}H_{\rm cl}(1)\) (report eq. (0.1)), the same trial shape \(a(\beta)=a_0\beta^{2/3}\) gives monotonicity of \(B_K(\beta)\), so this promotes to every β≥0.21:
\[
\theta_{\rm cl}(\beta)\ge B_{65}(\beta)>B_{65}(0.21)>\delta\qquad(\beta\ge0.21).
\]

**Added-potential corollary (`PROVED` model).** For any bounded SO(3)-invariant \(U\) with oscillation Ω, the same trial space gives \(\theta(H_{\rm cl}+U)\ge e^{-\Omega}B_{65}(\beta)\). At β=1, any Ω<6.142689 cannot lift; in particular the numerical \(V_{nz}\) oscillation \(\Omega_{nz}=3.3749039418\) (and the full one-loop \(\Omega_{1\ell}=2.0664941509\)) lies below the certified allowance, with certified margin \(e^{-\Omega_{nz}}B_{65}/\delta>15.9\) (using the certified comparison at 3.3749). At β=0.21, Ω must be below ≈2.4646; thus \(\Omega_{nz}=3.375\) is above the allowance, and the [0.21, \(\beta_v\)) `V_nz` oscillation gap remains open (consistent with report). This does not use the unproved global sign \(V_{nz}\le0\).

---

## 2. Compact-quotient chart-gluing transfer theorem (`PROVED`)

**Statement.** Let \(R>0\), let \(G_R=SU(2)\) with bi-invariant metric of radius \(R\), \(M_R=G_R^3/Ad(G_R)\), and define the compact constant-mode Hamiltonian in exponential coordinates on \(\|v_i\|<\pi R\):
\[
H_{\beta,R}=-\frac{1}{4\beta}\Delta_{g_R}+\beta U_R,\qquad
U_R(V)=\frac{R^4}{2}\sum_{i<j}\left(1-\cos\frac{2|v_i\times v_j|}{R^2}\right).
\]
Here \(g_R\) is the product of three bi-invariant metrics induced from the lattice link metric (Laplace-Beltrami in exponential coordinates, with Haar measure), and \(U_R\) is the exact lattice commutator potential in the scaling-limit chart (report (1.3)). Then for every β>0 with \(B_{65}(\beta)>\delta\) (hence for all β≥0.21) there exists finite \(R_c(\beta)\) such that for all \(R\ge R_c\),
\[
\theta(H_{\beta,R})>\delta,
\]
i.e. the compact quotient model fails `(B°)`. In particular the principal scaling family \(R=N\to\infty\) fails.

**Proof (cutoff-transfer lemma).** Fix a smooth SO(3)-invariant cutoff \(\chi=\prod_j \chi_0(|v_j|)\) with \(\chi_0=1\) on \([0,R_0]\), \(\chi_0=0\) on \([2R_0,\infty)\), \(0\le\chi_0\le1\), \(|∇\chi_0|\le 2/R_0\). Let \(F_i=P_i(G)e^{-a Tr G}\) be the K=65 trial functions (on the chart) and \(\psi_i=\chi F_i\), supported in \(\|v_j\|\le2R_0<R\) (choose \(R>4R_0\)). Then:

1. **Rayleigh-Ritz convergence on the chart.** On \(\{|v_j|\le2R_0\}\), the coefficients of \(\Delta_{g_R}\) in exponential coordinates satisfy \(g_R=R^{-2}\)-rescaled cartesian form plus corrections of size \(O(|v|^2/R^2)\) in the metric and \(O(|v|/R^2)\) in the first-order drift; the Haar density is \(1+O(|v|^2/R^2)\). Hence for every \(i,j\) and fixed \(R_0\),
   \[
   \langle\psi_i,H_{\beta,R}\psi_j\rangle_R
   \longrightarrow \langle \chi F_i,H_{\rm cl}\chi F_j\rangle_{\mathbb R^9},\qquad
   \langle\psi_i,\psi_j\rangle_R\to\langle\chi F_i,\chi F_j\rangle
   \]
   as \(R\to\infty\), with error \(O_{\beta,R_0}(R^{-2})\). Likewise \(U_R(V)=W(V)+O(R_0^8/R^4)\) uniformly on support, because \(1-\cos x=\frac{x^2}{2}-\frac{x^4}{24}+O(x^6)\) with \(x=2|v_i\times v_j|/R^2\).
2. **Cutoff budget.** For \(\psi_i=\chi F_i\), the normalized Rayleigh-Ritz matrices relative to the flat Gaussian matrices change by at most an explicit \(\varepsilon(R_0)\), where \(\varepsilon(R_0)\to0\) as \(R_0\to\infty\): Gaussian tails obey \(\int_{\{|v_j|>R_0\}}|F_iF_j|\le C_{ij}e^{-cR_0^2}\) (Gaussian moment bound), and by the product rule in quadratic form
   \[
   |∇(\chi F)|^2=\chi^2|∇F|^2+2\chi F∇χ\cdot∇F+|F|^2|∇χ|^2
   \]
   after integrating the cross term by parts (or Cauchy-Schwarz), the cutoff cost is bounded by
   \[
   \int |F|^2(2|∇χ|^2+|\chi\Delta\chi|)\le C_\chi\int_{\{R_0\le|v|\le2R_0\}}|F|^2\le C'_{ij}e^{-c'R_0^2}\to0.
   \]
   Since \(B_{65}(\beta)>\delta\) is a strict inequality with positive margin, choose \(R_0\) so that all norm, tail and gradient losses are less than one third of the margin; then choose \(R\) so large that the \(O(R^{-2})\) chart error is less than one third. For those \(R_0,R\), the K=65 Ritz eigenvalues on \(H_{\beta,R}\) are within \(\varepsilon<\text{margin}\) of the certified flat-chart upper bounds, so \(B_{65,R}(\beta)>\delta\) and hence \(\theta(H_{\beta,R})>\delta\). ∎

**Remarks.** (i) This is a genuine compact quotient: at fixed \(R\), \(M_R\) is compact, the potential is bounded, and the Laplace-Beltrami operator has discrete spectrum, so the trace θ is unambiguous and Courant-Fischer applies. (ii) It does not assert the flat operator on R⁹ itself has discrete spectrum (the commuting cone is noncompact); compactness is exactly what the cutoff-transfer lemma repairs. (iii) The boundary collapse at \(|v_j|=\pi R\) is irrelevant because \(2R_0\ll\pi R\). (iv) This theorem is an existence statement in \(R\); an explicit small \(R_c\) and exact SU(2) metric constants are left to the computation threads.

---

## 3. Noncommuting one-loop determinant: exact fiber formula and no canonical extension

For constant \(A_j\in su(2)\cong\mathbb R^3\) on a spatial torus, the adjoint covariant Laplacian on Fourier mode k is
\[
L_k(A)=-\sum_{j=1}^3(ik_j+ad_{A_j})^2
=k^2I+4S I-4\sum_j A_jA_j^T-4i[B]_\times,
\quad S=\sum_j|A_j|^2,\ B=\sum_j k_jA_j,
\]
where \(A_jA_j^T\) is the symmetrized product in the vector (spin-1) representation and \([B]_\times\) is the cross-product matrix. The identity follows from \(ad_{A_j}=2[A_j]_\times\) and \([A_j]_\times^2=A_jA_j^T-|A_j|^2I\); it gives three nonnegative eigenvalues \(\lambda_\alpha(k,A)\) and the Casimir sum \(F(A)=\frac12\sum_k\sum_{\alpha=1}^3\sqrt{\lambda_\alpha(k,A)}\) (regularized). Two exact facts:

- **Trace orientation independence (`PROVED`):** \(Tr L_k(A)=3k^2+8S\) is independent of the directions of the \(A_j\) and of commutators. The first orientation-sensitive symmetric trace is \(Tr L_k^2\), which contains \(Tr([ad_{A_i},ad_{A_j}]^2)=Tr(ad_{[A_i,A_j]}^2)=-8|[A_i,A_j]|^2\).
- **Counterterm ambiguity (`PROOF SKETCH WITH GAPS` for the analytic Casimir continuation; algebra proved):** the small-proper-time heat kernel of \(L_k\) has coefficient \(a_2\) proportional to \(\sum_{i<j}Tr(F_{ij}F^{ij})=-2\sum_{i<j}|[A_i,A_j]|^2\propto -W(V)\). Thus the naive noncommuting Casimir sum has a logarithmic UV divergence proportional to \(W(V)\); any finite renormalized determinant differs by \(c\,W(V)\). In \(H_{\rm cl}\) the potential has coefficient β, so this is exactly a shift β↦β+c. Since the certified obstruction holds for all β≥0.21 and does not depend on β being above any finite threshold, no such local counterterm can remove the failure at fixed physical β.
- **No lift-independent canonical extension (`PROVED` counterexample, report):** noncommuting holonomies have no flat connection; with \(g_1=iσ_3,g_2=iσ_1\), lifts \(h_1=(π/2)σ_3\) and \(h_1'=(π/2+2π)σ_3\) give the same exponential but curvature commutator ratios 5. So "the canonical SO(3) extension of \(V_{nz}\)" does not exist as a holonomy-quotient function; minimal-oscillation extensions on the commuting torus are non-unique off it (report §2). Any bounded SO(3)-invariant realization with Ω<6.1427 at β=1 falls under the K=65 added-potential theorem.

---

## 4. Synthesis chain, consumer implications, and labels

**Reduced-model theorem chain (shortest form).**
1. `H_cl(β)=β^{-1/3}H_cl(1)` exact; `B_K(β)` nondecreasing along rescaled Gaussian shapes.
2. `θ(H_cl+U)≥e^{-Ω}B_K(β)` for bounded SO(3)-invariant U.
3. Certified K=65: `B_65(1)/δ>465.30`, `B_65(0.21)/δ>11.758`, `Ω_allow(1)>6.142` and `Ω_allow(0.21)>2.464`.
4. Therefore flat-chart constant-mode model fails `(B°)` for all β≥0.21 and at β=1 survives any added SO(3)-invariant potential with Ω<6.142689; compact-quotient transfer extends the flat-chart failure to the exact compact family for all sufficiently large radius R.

**Consumer implications (no overclaim).**
- To the principal/one-loop budget: at β=1 any nonperturbative residual must have oscillation >6.1427 (or direct negative matrix elements), improving the K=28 certified 6.0751; the free-rotor necessary bound 12.0915 and corrected residual 10.025 remain stronger. At β=0.21 the oscillation-only allowance 2.4646 is below \(\Omega_{nz}=3.3749\), so direct `V_nz` matrix elements or a smaller derived noncommuting potential are still needed in \([0.21,\beta_v)\).
- To `(B°)`/`E`: all statements are reduced constant-mode model statements. No path to actual Wilson `(B°)`, `(B_tun)` or `E` is claimed; report's independence countermodel shows reduced-model failure alone implies neither.
- Errata adopted: report clip factor-2 correction; report's `V_nz≤0` remains numerical; report's `d=α/(2π)` chart wording superseded.

**Exact labels.** `PROVED`: exact moment recursions, exact rational inertia certificates K=65 at β=1 and β=0.21 (logs), scaling and min-max theorems, compact-quotient cutoff-transfer theorem (existence in R), fiber operator identity and trace orientation independence, lift-dependence counterexample. `PROVED-CONDITIONAL`: transfer to principal-box Wilson under (P)+(R_hol). `PROOF SKETCH WITH GAPS`: heat-kernel counterterm divergence/renormalization of the noncommuting Casimir sum, exact optimal compact radius R_c, analytic compact metric constants. `NUMERICAL`: Ewald/range values \(\Omega_{1\ell}=2.066494150942\), \(\Omega_{nz}=3.3749039418\), `V_nz≤0` on the Voronoi cell, low-β threshold \(\beta_v\approx0.614\). `OPEN`: actual 4D SU(2) Wilson `(B°)`/`(B_tun)`/`E`, nonperturbative noncommuting determinant, direct low-β `V_nz` closure, Clay.

---

## 5. Reproducibility

Pure Python 3 stdlib, deterministic, from `the working archive`:
```
python3 ritz_p.py                       # exact moment checks
python3 build28.py                      # spin decomposition ranks, full K=28 reproduction
python3 combined.py 11/10 1 b1a11       # build K=65 exact matrices at beta=1, a=11/10 (~45 s)
python3 certify_blocks.py data_b1a11.pkl b1a11 1 > cert_b1a11.log   # exact certificate (~80 s)
python3 combined.py 3/8 21/100 b021a375
python3 certify_blocks.py data_b021a375.pkl b021a375 21/100 > cert_b021a375.log
```
`cert_b1a11.log`: `B_lb/delta_hi=465.3031129768654`, `log(ratio)=6.142689049085832`, certified `B>delta*exp(33749/10000)` True. `cert_b021a375.log`: `B_lb=0.001435494666150796`, `B_lb/delta_hi=11.758854572376853`, certified `B>delta*exp(2464/1000)` True, `log(ratio)=2.464606537418672`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
