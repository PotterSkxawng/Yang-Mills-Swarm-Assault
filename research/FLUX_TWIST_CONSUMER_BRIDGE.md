# Consumer bridge from flux-twist sector algebra to the mass-gap walls and the constructive-existence route

**Summary card.** This report maps exact finite-volume flux/twist sector results for rectangular SU(2) Wilson boxes (Walsh inversion, all-subset/shape-saturated LP constants, orbit trace-gap bounds, FVC torus allocation, partial-twist blindness) to the two mass-gap walls and the constructive-existence DAG, with exact constants and every missing actual-Wilson hypothesis named. The finite-volume algebra is proved; the continuum Wall-I arrow is conditional on named dynamics; Wall-II and existence receive no arrow from this data.

**Scope.** Finite-volume exact algebra and positive centre-graded transfer classes, plus exact consumer theorems. No actual 4D SU(2) Wilson values of \(z_N\), \(r_{k,N}\), \(E_{e,0}\), no principal-box limit, no FVC input, no Wall-II input, and no existence or mass-gap theorem is proved.

---

## 1. Consumer DAG

```
finite-volume flux/twist algebra                     consumer nodes
-------------------------------------------------------------------------
Walsh inversion: p_e, p_flux, z, q, r_k, d_k   ---> data layer (actual Wilson values open)
subset/shape LP: K_S, dual covers, thresholds ---> FVC twist route -> E (Wall-I) [conditional]
orbit trace/gap: Z_e <= (delta-z)/g,
  s E_{e,0} >= L + log(g m_e)                 ---> C01/C02 sector budgets, (B_tun) [conditional]
partial-twist blindness / dominant ambiguity  ---> minimum data: spanning set or symmetry class
anisotropic reduced model / 2+1D Z2 toy       ---> shape-specific budgets only; no Wilson claim
FVC four-torus allocation and weighted slack  ---> FVC exact inequality
twist-RG moment transport                     ---> transport edge (needs C-RG, D-RG, eta)
-------------------------------------------------------------------------
No edge to Wall-II (H2)_diag / BP_loc: geometry/operator mismatch + separations.
No edge to existence (UV stability / L10 / Def.-44): existence engine independent.
```

## 2. Parametric bridge theorem

For a finite-\(N,\beta>0\) rectangular SU(2) box with normalized positive transfer matrix \(R\), time power \(R^T\), flux-sector traces \(Z_e=\operatorname{Tr}(\Pi_eR^T)\), \(Z=\sum_eZ_e\), \(p_e=Z_e/Z\), \(z=Z_0-1\), \(\varphi=Z-Z_0\), \(q=\varphi/(1+z)\), twisted ratios \(r_k=\operatorname{Tr}(C_kR^T)/Z\), and defects \(d_k=1-r_k\), one has exactly
\[
p_{\rm flux}=\frac18\sum_{k\ne0}d_k=\frac{q}{1+q},\qquad
X:=\log Z=\log(1+z)+\log(1+q).
\]
Let \(x>0\), \(\delta(x)=e^x-1\). Let \(S\subseteq\mathbb Z_2^3\setminus\{0\}\) and let nonnegative weights \(w_k\) (\(k\in S\)) satisfy the dual-cover inequalities
\[
2\sum_{k\in S:\,k\cdot e=1}w_k\ge1\qquad\forall e\ne0.
\]
Then for every \(A\in[0,\delta(x)]\),
\[
z\le A,\quad d_k\le\varepsilon_k\ (k\in S),\quad
\sum_{k\in S}w_k\varepsilon_k\le\frac{\delta(x)-A}{1+\delta(x)}
\quad\Longrightarrow\quad X=\log Z\le x .
\]
The proof is one line of weak duality: \(p_{\rm flux}\le\sum_k w_kd_k\le\Phi\), hence \(q\le\Phi/(1-\Phi)\), and \((1+z)(1+q)\le(1+A)/(1-\Phi)\le e^x\). For uniform defects \(\varepsilon_k=\varepsilon\), minimizing \(\sum_k w_k\) gives the exact LP constants \(K_S=\infty\) when \(\operatorname{rank}_{\mathbb F_2}S<3\), and for spanning subsets \(K_S=3/2\) (triples), \(5/4\) (4-sets containing a line), \(1\) (caps and 5-/6-sets), \(7/8\) (all seven). Equivalently
\[
r_k\ge r_S(A;x):=1-\frac{e^x-1-A}{K_Se^x}\qquad(k\in S).
\]
At \(x=c:=1/8192\) this is the principal-box criterion \(X\le c\). At the threshold \((1+A)(1+q)=e^x\). The constants \(K_S\) and all exact rational primal/dual certificates are independent of \(x\).

## 3. Calibration at the Wall-I consumer thresholds

| regime | \(x\) | \(\delta(x)\) | cubic-class thresholds at \(A=0\) | relation to \(c\) |
|---|---:|---:|---|---|
| principal \(c\) | \(1/8192\) | \(1.2207776338\times10^{-4}\) | \(r_{1c}=0.999918624759\), \(r_{23}=0.999902349710\), \(r_{13}=0.999877937138\), \(r_{\rm all}=0.999860499586\), \(r_{\min}=0.999755874276\) | baseline; stronger than \(E\) needs |
| FVC uniform optimum | \(1/2055\) | \(\eta_*=4.8673642261\times10^{-4}\) | \(r_{1c}=0.999675666916\), \(r_{23}=0.999610800300\), \(r_{13}=0.999513500374\), \(r_{\rm all}=0.999444000428\) | \(\sum_iw_i2x_i=2/137\) exactly |
| sharp single-cubic Wall-I | \(x_*=2.7115718183\times10^{-3}\) | \(\delta_*=2.7152514543\times10^{-3}\) | \(r_{1c}=0.998194734115\), \(r_{23}=0.997833680938\), \(r_{13}=0.997292101172\), \(r_{\rm all}=0.996905258482\), \(r_{\min}=0.994584202344\) | \(x_*/c\approx22.2\); \(\Phi_*(x_*)=2/137\) |

Here \(r_{1c}\), \(r_{23}\), \(r_{13}\), \(r_{\rm all}\) are the thresholds for \(K=3/2,5/4,1,7/8\). The sharp single-cubic equivalence \(E\iff(B_*(x))\) holds for \(x\in[9.8926626483\times10^{-4},\,x_*]\) on a single cubic torus at admissible dyadic sides; thus cubic LP thresholds at \(x_*\) are a much less restrictive sufficient Wall-I condition than \(c\).

### Four-torus FVC allocation (weights and corrections)

With the FVC/ZERO_FLUX_TRACE convention, \(T_i\) has \(i\) doubled spatial sides and weight \(w_i=2^{3-i}\): \(T_0=(\ell_0,\ell_0,\ell_0)\) cubic \(w_0=8\), \(T_1=(2\ell_0,\ell_0,\ell_0)\) \(S_2\) \(w_1=4\), \(T_2=(2\ell_0,2\ell_0,\ell_0)\) \(S_2\) \(w_2=2\), \(T_3=(2\ell_0,2\ell_0,2\ell_0)\) cubic \(w_3=1\). (The flux/twist seed listed the four shapes in reverse order; its shape-class allocation is correct, but its indices must not be paired with the FVC weights.) For each torus let \(z_i^*=\Theta_ie^{-m_i(\ell_0-t_{0,i})}\) be the neutral excited trace after propagation from the shorter-time trace, let \(A_i=z_i^*\), and suppose the bridge holds at \(x_i\) with twist defects on \(S_i\). Then
\[
X_i\le e^{x_i}-1,\qquad
\sum_{i=0}^3w_i\,2x_i\le\frac{2}{137}\qquad\Longrightarrow\qquad E\ \text{on}\ \ell_0,
\]
equivalently \(\sum_iw_i2\log((1+z_i^*)(1+q_i^*))\le2/137\). Consequences:
- **Include \(z_i^*\).** The \(q\)-only slack \(\sum_iw_i2\log(1+q_i^*)\le2/137\) is the \(z_i^*=0\) slice; positive neutral trace consumes budget.
- **Do not set per-torus defects to \((2/137)/w_i\).** Defects enter nonlinearly; allocate \(x_i\) or \(\log(1+q_i^*)\) with weighted sum at most \(2/137\).
- Uniform \(x_i=c=1/8192\) on all four tori gives \(\sum_iw_i2x_i=30c=15/4096=0.003662109375<2/137\), ratio \(30c/(2/137)=4110/16384=0.25085449\), so the uniform \(c\) criterion has factor-4 slack. Uniform \(x_i=1/2055\) saturates the budget exactly.
- Linear allocation \(x_i=\frac12\cdot\frac{2/137}{4w_i}\) gives \(X_i=e^{(2/137)/(8w_i)}-1=(2.28128,4.56308,9.12825,18.2648)\times10^{-4}\), ratios to \(c\) \((1.8688,3.7381,7.4779,14.9626)\); even the heaviest-torus allocation exceeds \(c\).
- Per-torus necessary thresholds under \(E\): \(t_i=f^{-1}((2/137)/w_i)\) with \(f(t)=2\log(1+t)-\log(1+t^2)\), giving \((9.132425171,18.28157642,36.63036489,73.53207196)\times10^{-4}\), and \(r_i(k)\ge(1-t_i)/(1+t_i)=(0.9981751815,0.9963503568,0.9927006648,0.9854009356)\). At \(x_*\), \(r_{1c}=0.9981947341\) sits just above the torus-0 necessary \(0.9981751815\).
- All-seven cross-check: \(q^*=7\delta_{\rm twist}/(8-7\delta_{\rm twist})\); at \(x=1/2055,z=0\), \(\delta_{\rm twist}=8\eta_*/[7(1+\eta_*)]\) gives \(q^*=\eta_*\) and \(r_{\rm all}=(7-\eta_*)/(7(1+\eta_*))=0.999444000428\).

## 4. Edge-by-edge consumer map and missing inputs

1. **FVC twist route to Smith \(E\) (Wall-I, conditional).** Exact constants \(w=(8,4,2,1)\), \(D_*=2/137\), \(x_i\), \(A_i=z_i^*\). Missing: actual-Wilson FVC_Wilson on one admissible \(\ell_0\) and all large \(N\) - a uniform zero-flux gap \(m_i>0\), neutral shorter-time trace \(\Theta_i\), and twist ratios at \(\ell_0\) (or flux gap plus multiplicity) with the weighted inequality above. Equivalently the two-time purity identity \(\sum_iw_i[2\log(1+\theta_i(\ell_0))-\log(1+\theta_i(2\ell_0))]\le2/137\). Open.
2. **Principal-box stronger route.** If actual Wilson satisfies \(X_i\le c\) on all four tori, or \(z\le A\le\delta\) and shape-resolved twist defects on all four tori, then \(E\) follows with the exact slack above. Missing: actual Wilson trace/twist/neutral data, sector-resolved convergence \((P)/(P_{\rm sec})\), and \((B_{\rm tun})\) along tuning. Open.
3. **Orbit trace/gap bounds to C01/C02 sector budgets and \((B_{\rm tun})\).** Under \(X\le c\) and shape symmetry with sector orbit size \(g\) and bottom multiplicity \(m_e\): \(Z_e\le(\delta-z)/g\), \(sE_{e,0}\ge L+\log(g m_e)\), \(L=\log(1/\delta)=9.0108523115\), \(L+\log2=9.7039994921\), \(L+\log3=10.1094646002\), orbit sizes \(g\in\{3,2,1\}\); never a universal factor 7. Missing: actual Wilson \(X\le c\)/tail or zero-free input, \(z_N\), multiplicities, sector convergence.
4. **Twist-RG transport.** With exact centre-equivariance and twist-RG inequalities, \(|r^f-r^c|\le9\eta\), \(|p_{\rm flux}^f-p_{\rm flux}^c|\le2\eta\). Exact Smith-\(E\) budgets: \(\eta_{\rm rank1}=4.8651654078\times10^{-4}\) (rank-one, coarse zero flux), \(\eta_{\rm pbound}=2.4325827039\times10^{-4}\) (conservative), \(\eta_{\rm trace}=4.8649962553\times10^{-4}\) (trace route), torus-0 \(\eta_{*,0}=9.120521121\times10^{-4}\); at \(\eta=0\) effective multiplicity must obey \(M\le e^{2/2055}=1.000973710\). Missing: actual Wilson centre-1-form equivariance `C-RG`, `D-RG` inequalities, coarse zero flux, fine effective multiplicity bounds or direct two-time traces. No existing strong-coupling/EF/Balaban estimate supplies a positive weak-coupling \(\eta\).
5. **Minimum twist-data requirement.** Any non-spanning twist subset is blind to a nonzero flux sector; any proper spanning subset leaves the dominant flux sector ambiguous. Cubic boxes use one axial twist class (\(K=3/2\)); \(S_2\) boxes have four minimal size-3 sets (\(K=3/2\)); generic boxes need three independent twists; all seven give \(K=7/8\). The counterexamples are positive centre-graded kernels, not actual Wilson matrices.
6. **Twist-only is insufficient.** With all twists \(1\) and zero flux defect, a neutral block with vacuum \(1\) plus \(M=10\) states at \(\rho=e^{-7}\) has \(b_0=0.0181466733>1/548\), hence \(D\ge8b_0=0.145173386>2/137\). Neutral trace/second-time or multiplicity data cannot be omitted.
7. **Wall-II (One Cube / cube resampling): no arrow.** Wall-II needs \((H1)\) plus \((H2)_{\rm diag}\) along the dyadic tower including intermediate non-Wilson laws, with uniform \(C_A<\infty\) and product \(C_B\le\Gamma\), plus a separate Def.-44 diagonal limit with existence and nontriviality \(H\ne\mathbb C\Omega\), plus AC regularity. Single-box traces and twist sectors do not bound cube Dirichlet forms; the cube chain does not commute with the time transfer matrix. Separations: the pure-link flat-refinement model satisfies \((H2)\) with \(C_A=C_B=\Gamma=1\) and \(BP_{\rm loc}(n_k,1)\) yet has \(X=3\log2=2.07944154\) (above \(x_*\) and \(c\)) and \(D=45\log2\); the i.i.d. time-slice massless scalar has \(X_T=0\) yet fails \(BP_{\rm loc}(n,\varpi)\) for every fixed \(n\ge2,\varpi>0\). Open for actual Wilson.
8. **Constructive existence: no arrow.** Existence requires Balaban (B1)-(B3), joining-scale OPE \((I1)\), increment-birth/stress \((I2)\), bridge/\((SP)\), and literal L10 / uniform local-\(L^\infty\) remainder (or the conditional containment obligation), plus reconstruction inputs. Finite-volume flux/twist algebra provides none of these; even a complete Wall-I input gives a mass gap only conditional on existence.

### Missing dynamical input list
- **M1:** actual principal-box \(z_N(s)\), \(r_{k,N}(s)\), sector gaps \(E_{e,0}\), flux-vacuum ordering at \(\beta\sim1\).
- **M2:** principal/sector convergence \((P),(P_{\rm sec}),(CTL)_s,(FV\text{-}LIM),(RG\text{-}LIM)\), tightness/no-escape, and trajectory match.
- **M3:** FVC_Wilson on one box: zero-flux gaps, neutral short-time traces, twist ratios or flux gap + multiplicity satisfying the exact weighted inequality.
- **M4:** effective multiplicities \(M_{i,0},M_{i,f}\) (or direct two-time traces); twist-only data are provably insufficient.
- **M5:** Wilson RG transport `C-RG` + `D-RG` with normalized budget \(\eta\le4.87\times10^{-4}\) (or smaller with defect/multiplicity).
- **M6:** nonvanishing neutral \(z_i^*\) and shape-consistent per-torus twist bounds on the two cubic tori (weights \(8,1\)) and two \(S_2\) tori (weights \(4,2\)).
- **M7:** Wall-II \((H2)_{\rm diag}\), Def.-44 existence/nontriviality, AC regularity.
- **M8:** existence engine inputs (Balaban (B1)-(B3), \((I1),(I2)\), bridge/\((SP)\), L10 remainder, reconstruction).

## 5. Corrections and scope

1. **Flux-gap factor-7 withdrawal.** The generic sharp bound is \(\ell_0\Delta_{\rm flux}\ge\log(m_f/q_i)\) with \(m_f\) the lowest-level degeneracy: \(m_f=1\) gives \(6.998509\), a 3-orbit gives \(8.097121\), and \(\log(7/t_i)=8.944419\) only for an exactly 7-degenerate lowest level. Shape orbit sizes \(g\in\{1,2,3\}\) enter the trace/gap floor \(L+\log(g m_e)\), not 7.
2. **Weighted slack includes \(z_i^*\)**; do not allocate raw defects by \(D_*/w_i\).
3. **Cubic axial twist is class-level** (three axial twists equal by \(S_3\) isospectrality); a single axial twist on \(S_2\)/generic is blind.
4. **Scope.** 2+1D Z2 tables are toy finite matrices; free-rotor anisotropic switching (e.g. mixed-aspect tori \(T_1,T_2\) roots \(\beta_*\approx0.829867,2.000444\)) is a reduced-model counterexample to shape-uniform zero-flux-cheapest ordering only. Actual Wilson zero-flux dominance \(p_0>p_e\) persists and actual anisotropic switching remains open.

## 6. Reproducibility

A pure-Python standard-library check script (exact `Fraction` arithmetic; 70-digit `Decimal`; deterministic; no input files) verifies all 127 twist subsets by transporting exact primal/dual rational certificates through the 168 maps of \(GL(3,2)\), the \(S_3\) and \(S_2\) saturated distributions, the threshold tables and algebra, FVC allocations, per-torus necessary constants, twist-RG budgets, the bad-endpoint and neutral-multiplicity witnesses, the Wall-II \(X=3\log2\) arithmetic, and \(\Phi_*(x_*)=2/137\). Result: 68 checks passed, 0 failed.

**Credits.** Flux/twist finite-volume seed results: shape-resolved Walsh simplex and subset LP, anisotropic LP replication (all-127-subset table, 55-check replication), anisotropic free-rotor sector calculus and 2+1D Z2 tables. Consumer theorems: exact FVC criterion and sharp envelopes, all-twist trace identities, twist-RG/FVC moment bridge, principal-box vs cube-resampling dictionary and separations, principal/sector limits and DAG. All cited results remain in their original finite-volume, conditional, reduced-model, or toy scope.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
