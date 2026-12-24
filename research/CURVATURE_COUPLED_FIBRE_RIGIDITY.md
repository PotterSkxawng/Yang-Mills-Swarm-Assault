# Curvature-coupled fibre rigidity: no flat hidden modes in SU(2) Wilson and the exact forgetful-layer obstruction

## Integrator card

- **Exact claims / labels.**
  1. **Flat-fibre rigidity (`PROVED`, exact, any group including SU(2); even 4D torus, straight-path block size 2).** If two flat lattice gauge connections on the torus have identical coarse block-link fields, they are gauge-equivalent. Hence every gauge-invariant function of a flat connection is a function of the coarse field: there is no nonconstant gauge-invariant topological fibre mode carried by zero-curvature configurations.
  2. **Finite-coupling zero-mode exclusion (`PROVED`, actual 4D SU(2) Wilson, any finite β_W>0 and legal finite torus).** The block Dirichlet operator has kernel exactly the constants; consequently `D_block = P T P|_{H_v}` is strictly positive definite on `H_v = ker E[·|c]`, so no exact hidden or topological fibre mode exists at any finite coupling.
  3. **Curvature-localization lemma (`PROVED`, finite-state/finite-group positive measures; algebraic conditional-expectation inequality).** If `p0 = inf_c μ(global flatness | c) > 0` on flat-liftable coarse fields, every gauge-invariant `f in H_v` has at least fraction `p0/(1+p0)` of its squared norm on configurations with nonzero curvature. For continuous SU(2), where the exact flat set has measure zero, the corresponding statement requires a tubular modulus (listed as missing, not claimed).
  4. **Forgetful-layer sharp obstruction (`PROVED` model-class; `COUNTEREXAMPLE` in the product-Wilson class).** Standard Wilson plaquette curvature coupling on a hidden `Z2` layer does **not** prevent `lambda_min(D_block) -> 0` when the block map forgets the hidden layer: `lambda_min(D_block) <= 48 r n'^4 (1-tanh beta_2) <= 96 r n'^4 exp(-2 beta_2)`. The exact tower schedule with `beta_{2,j}` growing logarithmically in `n'_j` gives `lambda_min <= 2^{-j}`. Together with claim 1 this isolates the dichotomy: non-forgetful flat holonomy (which actual SU(2) Wilson has) is necessary; curvature coupling alone is not sufficient.
  5. **Uniform actual-Wilson lower bound (`OPEN`).** The uniform curvature-pinned estimate `(CP)`: `lambda_min(D_block,j) >= lambda_0 > 0` along the dyadic tower for actual 4D SU(2) Wilson and its intermediate laws is not proved and not refuted here. Claims 1-3 reduce any proof to a precise uniform curvature-pinning and near-flat rigidity problem.
- **Scope.** Claim 1 is an exact finite-lattice theorem for flat connections, valid for any compact or finite gauge group (in particular SU(2)) on an even torus with the standard straight-path block map. Claim 2 is an actual finite-\(\beta\) 4D SU(2) Wilson finite-torus theorem (not a tower-uniform bound; no weak-coupling estimate). Claim 3 is a finite-state theorem or an algebraic inequality; its continuous-SU(2) tubular version is not claimed. Claim 4 is a counterexample in a local finite-range positive reflection-positive product-Wilson gauge-Gibbs class with a forgetful block map, not actual SU(2) Wilson. Uniform tower fibre margin, mass gap and the Clay problem remain `OPEN`.
- **Constants.** `M=2L`, straight-path `b=2` block map; cube incidence `M^4` anchors, `4 n'^4` links per cube, each link in `n'^4` cubes; hidden-layer loop geometry `M n'^3 = r n'^4` with `r=M/n'`; plaquette-touch bound `24 n'^4`; hidden-mode energy `48 r n'^4(1-m) <= 96 r n'^4 exp(-2 beta_2)` (`m=tanh beta_2`); curvature-localization fraction `p0/(1+p0)`; tower values `beta_j=6.0945, 7.8274, 9.5602, 11.2931` for `n'_j=4,8,16,32`, `r=4`, `epsilon_j=2^{-j}`.
- **Files.** `REPORT.md`; `checks.py`; `checks.log` (67 PASS / 0 FAIL, pure Python 3 stdlib, exact integer/Fraction/F2 checks plus labelled numerical sanity table); `CLAIM.md`.
- **One-line public summary.** Flat SU(2) torus connections have no coarse-invisible topological fibre mode, finite-coupling Wilson has no exact hidden fibre zero mode, and a forgetful product-layer model shows why curvature coupling alone cannot prove a uniform D-block lower bound.
- **Opening exploited -> result -> ledger change.** Exploited the prior fibre-margin seed's exact block dictionary, hidden-layer product `SU(2) x Z2` counterexample, and coherence audit; delivered flat-fibre rigidity, finite-\(\beta\) zero-mode exclusion, a curvature-localization inequality, and the non-forgetful/forgetful sharp obstruction; moved ledger item **C06-L2** from unqualified `OPEN` to **`PROVED` flat-sector rigidity and finite-volume zero-mode exclusion; `OPEN` uniform curvature-pinned lower bound `(CP)`; sharp forgetful-layer obstruction identified**.

---

## 1. Definitions and the exact gap addressed

Let \(\Lambda_M=(\mathbb Z/M\mathbb Z)^4\) with \(M=2L\) even, and let \(c\) be the straight-path block map of size \(b=2\) to \(\Lambda_L\):
\[
c(U)_{y,\mu}=U_{2y,\mu}\,U_{2y+e_\mu,\mu},\qquad y\in\Lambda_L,\ \mu=0,1,2,3.
\]
A link is a *path link* if its base point has all coordinates transverse to its direction even; \(c\) uses disjoint length-2 path segments covering each straight path once. Let \(\mu\) be a gauge-invariant fine measure (for actual Wilson, \(d\mu\propto \prod_p e^{\beta_W s(U_p)}dU\)), \(Q=E_\mu[\cdot\mid c]\), \(P=I-Q\), \(H_c=\operatorname{Ran}Q\subset L^2(\mu)\), \(H_v=\ker Q\), and
\[
T=\frac{1}{n'^4}\sum_{x\in\Lambda_M}(I-P'_x),\qquad P'_x f=E_\mu[f\mid \sigma(\text{links outside }V_x)],
\]
where \(V_x\) is the set of links based in \(x+[0,n')^4\). On \(H_c\oplus H_v\), \(T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\) with \(D=D_{\rm block}=PTP|_{H_v}\), and
\[
\lambda_{\min}(D_{\rm block})=\inf_{0\ne f\in H_v}\frac{E'_{n'}(f)}{\|f\|^2},\qquad E'_{n'}(f)=\frac{1}{n'^4}\sum_x E_\mu\big[(f-P'_x f)^2\big].
\]
The prior campaign proved the exact fibre-factor sandwich and produced a local product-\(SU(2)\times Z_2\) counterexample in which a forgotten hidden layer forces \(\lambda_{\min}(D_{\rm block})\to0\). It left open the curvature-coupled mechanism that rules out hidden/topological fibre modes in actual SU(2) Wilson. The results below answer that structural part and isolate the exact remaining uniform estimate.

---

## 2. Flat-fibre rigidity: no flat topological fibre modes (`PROVED`)

**Theorem 1 (flat-sector injectivity).** Let \(G\) be any group (in particular \(G=SU(2)\)), \(M=2L\) even, and \(c\) the straight-path \(b=2\) block map. Let \(U,V\) be flat \(G\)-connections on \(\Lambda_M\), i.e. every plaquette holonomy equals the identity. If \(c(U)=c(V)\) pointwise, then there exists a gauge transformation \(g:\Lambda_M\to G\) with
\[
V_{x,\mu}=g_x\,U_{x,\mu}\,g_{x+e_\mu}^{-1}\quad\text{for every link }(x,\mu).
\]

*Proof.*
1. **Flat connections are classified by torus holonomies.** On the torus graph, a flat \(G\)-connection is gauge-equivalent to a tree-gauge-normalized cocycle determined by the homomorphism \(\rho_U:\pi_1(T^4)=\mathbb Z^4\to G\) given by the four noncontractible loop holonomies based at a fixed vertex \(0\). Two flat connections are gauge-equivalent iff their holonomy homomorphisms are equal (or conjugate if basepoints differ); this is the standard spanning-tree gauge argument and needs no connectedness or Lie structure of \(G\).
2. **The coarse field of a flat connection is flat.** A coarse plaquette in the \(\mu\nu\)-plane lifts, via the four length-2 block paths, to a closed fine loop surrounding a \(2\times2\) square. Its product is the product of the four fine plaquette holonomies inside that square, hence the identity. Thus \(c(U)\) is flat on \(\Lambda_L\).
3. **Block coarsening preserves every generator holonomy.** A coarse noncontractible loop in direction \(\mu\) traverses \(L\) coarse links. Replacing each coarse link by its two-link fine block path concatenates to the fine noncontractible loop of length \(2L=M\) in direction \(\mu\), traversed once. Therefore
   \[
   \operatorname{Hol}_{c(U)}(\gamma_\mu)=\operatorname{Hol}_{U}(\gamma_\mu)
   \qquad(\mu=0,1,2,3).
   \]
   The same identity holds for \(V\). Since \(c(U)=c(V)\), the two fine holonomy homomorphisms agree, and step 1 gives a gauge transformation \(g\) with \(V=gUg^{-1}\). ∎

**Corollary 1.1 (no nonconstant gauge-invariant flat fibre function).** Let \(\mathcal F\) be the set of flat configurations. The pullback \(c^*\) maps functions on coarse flat fields onto gauge-invariant functions on \(\mathcal F\). In particular, if a gauge-invariant function \(h\) is defined on flat configurations only, then \(h=\varphi\circ c|_{\mathcal F}\). Consequently the space of gauge-invariant flat-sector observables has trivial intersection with the fibre direction: there is no analogous flat "hidden holonomy" in the standard SU(2) block map. This is in sharp contrast with the product \(SU(2)\times Z_2\) hidden-layer model, where the block map ignores the entire \(Z_2\) factor and its flat noncontractible loop holonomy is invisible.

**Remark 1.2 (what Theorem 1 does not say).** It is a statement about the zero-curvature locus, which has measure zero for continuous Haar SU(2). It does not by itself give a lower bound on \(\lambda_{\min}(D_{\rm block})\) at finite \(\beta\), and it does not prohibit hidden modes supported on curved configurations. Those require the separate finite-state/localization and uniform estimates below.

---

## 3. Finite-coupling zero-mode exclusion for actual Wilson (`PROVED`)

**Theorem 2 (zero-mode classification).** Let \(\mu\) be the actual 4D SU(2) Wilson measure on any finite legal torus \(\Lambda_M\) at any finite \(\beta_W\in\mathbb R\), and let \(T=n'^{-4}\sum_x(I-P'_x)\) be the cube Dirichlet operator (any cube side \(n'\ge1\)). Then
\[
\ker T=\{\text{constants}\}.
\]
Consequently \(D_{\rm block}=PTP|_{H_v}\) satisfies
\[
\langle f,D_{\rm block}f\rangle>0\qquad\text{for every nonzero }f\in H_v,
\]
and there is no exact hidden or topological fibre mode.

*Proof.* If \(Tf=0\), then \(0=\langle f,Tf\rangle=n'^{-4}\sum_x\|(I-P'_x)f\|_{L^2(\mu)}^2\), so \(P'_x f=f\) a.e. for every cube anchor \(x\). Thus \(f\) is measurable with respect to the \(\sigma\)-algebra generated by links outside \(V_x\), for every \(x\). Fix any fine link \(e\). Since \(n'\ge1\) and the torus is connected, some cube \(V_x\) contains \(e\). Hence \(f\) is measurable with respect to links excluding \(e\), so changing \(U_e\) while fixing all other links leaves \(f\) unchanged. Because the Wilson density is strictly positive and continuous on the compact link group (finite \(\beta\)), this invariance holds for every configuration, not merely almost everywhere. Repeating for each of the finitely many links shows that \(f\) is invariant under changing all link variables, hence is constant. Conversely constants lie in \(\ker T\). If \(f\in H_v=\ker Q\), its conditional expectation is zero; a constant in \(H_v\) must be zero, so \(\langle f,Tf\rangle=0\) forces \(f=0\). ∎

**Corollary 2.1 (finite-volume fibre margin).** At every finite torus and finite \(\beta_W>0\), \(\lambda_{\min}(D_{\rm block})>0\) and \(\alpha_D=1/\lambda_{\min}(D_{\rm block})<\infty\). This is an exact finite-volume statement; no uniform bound along the tower is asserted.

The mechanism contrasting with the product counterexample is now visible: for \(SU(2)\times Z_2\) with a block map that forgets the \(Z_2\) layer, the hidden loop observable \(f_\gamma\) satisfies \(P'_x f_\gamma=f_\gamma\) asymptotically whenever no hidden curvature defect intersects a cube, so its Dirichlet energy can be made arbitrarily small. For actual SU(2) Wilson no nonzero function can be invisible to every cube because the standard block map is non-forgetful on flat holonomy (Theorem 1) and full support forces cube conditioning to be nondegenerate (Theorem 2).

---

## 4. Curvature-localization inequality (`PROVED`, finite-state version)

Let \(G\) be finite (or work in a finite-state regularization), \(F=\{U:\text{every plaquette holonomy is }I\}\), and assume \(\mu\) has full support on all link configurations. For a flat-liftable coarse field \(c\), put
\[
p(c)=\mu(F\mid c)>0,\qquad p_0=\inf\{p(c):c\text{ has a flat lift}\}>0.
\]
For any gauge-invariant \(f\in H_v=L^2_0(\mu\mid c)\), write \(\varphi(c)\) for its common value on flat lifts (well-defined by Theorem 1, since all flat lifts with the same coarse field are gauge-equivalent and \(f\) is gauge invariant). On \(F\), \(f=\varphi(c)\); off \(F\), write \(f=f\,1_{F^c}\). Since \(E[f\mid c]=0\),
\[
0=\varphi(c)p(c)+E[f\,1_{F^c}\mid c],
\]
so by conditional Cauchy-Schwarz,
\[
\varphi(c)^2p(c)^2\le E[f^2\,1_{F^c}\mid c]\,(1-p(c)).
\]
Integrating over coarse fields gives
\[
E[\varphi(c)^2p(c)^2]\le E[f^2\,1_{F^c}].
\]
Using \(p(c)\ge p_0\) and \(p(c)\le1\), we have \(p(c)\le p(c)^2/p_0\), hence
\[
E[f^2\,1_F]=E[\varphi(c)^2p(c)]\le \frac{1}{p_0}E[\varphi(c)^2p(c)^2]\le \frac{1}{p_0}E[f^2\,1_{F^c}].
\]
Therefore
\[
\boxed{\ E[f^2\,1_{F^c}]\ \ge\ \frac{p_0}{1+p_0}\,\|f\|^2\ }
\tag{4.1}
\]
for every gauge-invariant \(f\in H_v\).

Thus a hidden fibre mode cannot live purely on the zero-curvature/topological sector: at least a fixed fraction of its mass must sit on configurations with nonzero Wilson curvature. The inequality is sharp in the algebraic conditional-expectation model (two flat values and one curved value); exact rational checks are in `checks.py` section D.

**Continuous SU(2) scope.** For continuous Haar SU(2) the exact flat set has measure zero, so \(p_0=0\) and (4.1) is vacuous as stated. The continuous analogue requires replacing \(F\) by an \(\varepsilon\)-neighborhood of flatness together with a quantitative rigidity modulus; this is the missing estimate `(FR-mod)` in section 6, not claimed here.

---

## 5. Sharp obstruction: curvature coupling alone does not rule out hidden layers

Consider again the local product-Wilson model on \(\Lambda_M\) with gauge group \(G=SU(2)\times Z_2\) and standard Wilson plaquette weight
\[
d\mu(U,\sigma)\propto \prod_p e^{\beta_1 s(U_p)+\beta_2\sigma_p}\,dU,\qquad \sigma_p=\prod_{e\in p}\sigma_e,
\]
with the straight-path \(b=2\) block map applied only to the \(SU(2)\) factor and forgetting the \(Z_2\) factor. This measure is local, finite-range, positive, reflection-positive, gauge-invariant and has a standard Wilson curvature term on **both** factors. Let \(\gamma\) be a fixed noncontractible loop of direction 0 and \(f_\gamma(U,\sigma)=\prod_{e\in\gamma}\sigma_e\). The slice twist \(\sigma_{x,0}\mapsto-\sigma_{x,0}\) at one time slice leaves every plaquette product unchanged and flips \(f_\gamma\), so \(E[f_\gamma\mid c]=0\), \(f_\gamma\in H_v\), \(|f_\gamma|=1\). The seed cube-defect argument gives, with \(m=\tanh\beta_2\) and \(r=M/n'\),
\[
E'_{n'}(f_\gamma)\le 48\,r\,n'^4(1-m)\le 96\,r\,n'^4e^{-2\beta_2}.
\tag{5.1}
\]
Hence \(\lambda_{\min}(D_{\rm block})\le E'_{n'}(f_\gamma)\).

**Why this is a sharp obstruction for the curvature-coupled route.** The hidden \(Z_2\) factor itself has a full Wilson plaquette curvature action \(\beta_2\sum_p\sigma_p\); nevertheless the flat topological line holonomy \(f_\gamma\) is forgotten by the block map and has arbitrarily small cube Dirichlet energy. Along the tower \(n'_j=4\cdot2^{j-1}\), \(r=4\), choose
\[
\beta_{2,j}=\frac12\log\frac{96\cdot4\cdot(n'_j)^4}{\epsilon_j},\qquad \epsilon_j=2^{-j};
\]
then (5.1) gives \(\lambda_{\min}(D_{\rm block,j})\le\epsilon_j\to0\). The numerical schedule is \(\beta_{2,j}=6.0945,7.8274,9.5602,11.2931\) for \(n'_j=4,8,16,32\), reproduced in `checks.log` section A/E.

**Sharp dichotomy.** If instead the block map is the standard straight-path map on the full product group \(SU(2)\times Z_2\) (so it does not forget the \(Z_2\) holonomy), Theorem 1 applies to \(G=SU(2)\times Z_2\) and all flat topological fibre modes are excluded. Thus:
- curvature coupling on every plaquette (including the hidden factor) is **not sufficient** to rule out hidden topological fibre modes;
- what rules them out is the combination of (i) non-forgetful flat holonomy (flat-fibre rigidity) and (ii) curvature pinning of non-flat configurations.

This is exactly the structural distinction relevant to actual 4D SU(2) Wilson: its standard block map is non-forgetful on the connected gauge group, so flat hidden modes are excluded; only curved-configuration modes remain. Notice also that at fixed \(\beta_2\) the right side of (5.1) grows like \(n'^4\) (`checks.py` E3), so the tower counterexample genuinely uses \(\beta_{2,j}\sim 2\log n'_j\); a fixed-coupling uniform bound is not contradicted by (5.1) alone.

---

## 6. Exact missing estimate list for actual 4D SU(2) Wilson

The results above move the ledger item to an exact reduced target. To close uniform fibre margin for actual 4D SU(2) Wilson along a dyadic tower, one needs **one uniform curvature-pinned estimate** and its supporting analytic lemmas:

- **`(CP)` Uniform curvature-pinned block gap.** There exist \(\lambda_0>0\) (in a specified coupling regime and for the specified class of non-Wilson intermediate laws) such that for every rung \(j\) and every \(f\in H_{v,j}\),
  \[
  E'_{n'_j}(f)=\frac1{(n'_j)^4}\sum_x E_{\mu_j}\big[(f-P'_x f)^2\big]\ \ge\ \lambda_0\,\|f\|^2,
  \]
  equivalently \(\lambda_{\min}(D_{{\rm block},j})\ge\lambda_0\). This is the uniform version of Theorem 2; it is `OPEN`.
- **`(FR-mod)` Near-flat rigidity modulus (continuous SU(2)).** For every \(\delta>0\) there exists \(\omega(\delta)\to0\) such that if flatness defects on all plaquettes are at most \(\delta\) and \(c(U)=c(V)\), then after a gauge transformation the linkwise distance is at most \(\omega(\delta)\) up to constants; in particular gauge-invariant observables agree within \(\omega(\delta)\). Theorem 1 is the \(\delta=0\) endpoint; the quantitative modulus needed for a continuous version of (4.1) is `OPEN`.
- **`(CP-D)` Uniform curvature-defect control.** A bound showing that near-flat conditional cube fluctuations cannot produce a sequence \(f_j\in H_{v,j}\) with \(\|f_j\|=1\) and \(E'_{n'_j}(f_j)\to0\). Equivalently, exclude asymptotic curvature-supported hidden modes; Theorem 2 excludes only exact finite-torus zero modes and Theorem 1 excludes exact flat modes.
- **Non-forgetful block map.** The standard straight-path block map on full SU(2) must be used; any argument that replaces it by a map forgetting a local topological factor fails by the sharp obstruction of section 5.

No assumption about the specific form of the intermediate non-Wilson laws beyond (CP)/(CP-D) is proved here. Therefore C06-L2 is **not** a uniform actual-Wilson theorem; it is an exact structural reduction plus a sharp no-go for the forgetful/curvature-only alternative.

---

## 7. Certified checks (`checks.py` -> `checks.log`: 67 PASS / 0 FAIL)

Run `python3 checks.py`. Pure Python 3 stdlib, deterministic, no file reads; exit 0. Sections:
- **A (exact integer/Fraction):** legal torus geometry; `M^4` cube anchors; `4 n'^4` links per cube; each link in `n'^4` cubes; double-count identity; hidden loop hit count `M n'^3 = r n'^4`; plaquette-touch bound `24 n'^4`; hidden energy `48 r n'^4` algebra; `1-tanh beta` identity; product-Haar gauge-invariant plaquette count `(1+1/n')^2`; numerical tables matching the seed bounds `1.106e-2`, `2.026e-4` and the tower schedule values.
- **B (exact F2 linear algebra):** flat-cocycle rigidity on tori `(d,M)=(2,4),(2,6),(3,4),(4,4)`: every flat cocycle with trivial coarse block products is a coboundary (`ker(c|_flat) subset B`), `dim H^1=d`, `dim B=V-1`, and `flattened rank = E-(V-1+d)`; explicit nontrivial flat `Z_2` twist is visible to the full block map (coarse holonomy retains the twist).
- **C (exact nonabelian S3 and rational SU(2)):** all 18 commuting holonomy pairs on a 2D even torus yield flat slice-supported `S_3` connections; the nonabelian block holonomy equals the fine holonomy on every pair; exact rational quaternion sample verifies `(h^2)^L = h^M`.
- **D (exact rational conditional-expectation toy):** verifies the localization algebra `mass_F = mass_C (1-p0)/p0`, the bound `mass_F <= mass_C/p0`, and the fraction threshold `p0/(1+p0)`.
- **E (labelled numerical sharpness table):** reproduces the hidden-layer bounds at `beta_2=8,10`, shows the fixed-beta bound grows as `n'^4`, and verifies the logarithmic tower schedule achieves `bound = epsilon_j` at all four rungs.

The F2 check is an exact abelian shadow; the S3 and quaternion checks are exact nonabelian sanity certificates; Theorem 1 itself is proved for any group including continuous SU(2).

---

## 8. Status, credits, and red-team notes

- **Labels.** Theorem 1 and Corollary 1.1 (`PROVED`, exact flat-sector lattice theorem). Theorem 2 and Corollary 2.1 (`PROVED`, actual finite-\(\beta\) SU(2) Wilson finite torus). Curvature-localization inequality (4.1) (`PROVED`, finite-state/algebraic; continuous SU(2) requires `(FR-mod)`). Sharp hidden-layer bound and tower schedule (`PROVED` propagation / `COUNTEREXAMPLE` in the product-Wilson forgetful class; not actual SU(2) Wilson). Uniform tower fibre margin, `(CP)`, `(FR-mod)`, `(CP-D)`: `OPEN`.
- **Red-team boundaries.** (i) Theorem 1 does not by itself imply `lambda_min(D_block)>=lambda_0`; it excludes only zero-curvature topological modes. (ii) Theorem 2 is not uniform in `(L,n',beta_W)` and uses finite-torus full support. (iii) Inequality (4.1) is vacuous for continuous SU(2) unless flatness is thickened with a modulus. (iv) The product `SU(2) x Z_2` model is not a counterexample to actual SU(2) Wilson; it is the sharp obstruction showing why curvature coupling alone is insufficient. (v) No toy/finite-group computation is presented as an actual-Wilson uniform proof.
- **Opening exploited.** Prior fibre-margin campaign seed: exact block sandwich and fibre dictionary, local product `SU(2) x Z_2` hidden-layer decay, product-Haar/Gaussian spectra, coherence/fibre audit, and common-mode/BP_loc separation.
- **Public summary.** Flat SU(2) torus connections have no coarse-invisible topological fibre mode, finite-coupling Wilson has no exact hidden fibre zero mode, and a forgetful product-layer model shows why curvature coupling alone cannot prove a uniform D-block lower bound.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
