# Finite-N flux-vacuum bottom-energy ordering, cubic weight-order counterexamples, and the beta_eff=1 holonomy min-max obstruction

## Integrator card

- **Exact claims and labels:**
  1. **Finite-N strict spectral flux-vacuum ordering (PROVED, actual finite-N SU(2) Wilson, every beta>0, every finite rectangular spatial torus):** the normalized Wilson transfer operator has a simple top eigenvalue, attained in the zero-flux sector; every nonzero center-flux sector bottom obeys E_{e,0} = log(lambda_0/lambda_e) > 0. Proof route: positivity-improving Wilson kernel + Perron-Frobenius/Krein-Rutman + center-twist cocycle symmetry (independent of the inherited twist-positivity probability proof).
  2. **Beta_eff=1 holonomy min-max route obstruction (PROVED in the bounded pi-periodic holonomy-rotor model; PROVED-CONDITIONAL for Wilson under the standard holonomy reduction):** to certify vacuum-first and strict weight hierarchy E_{w=1,0}<E_{w=2,0}<E_{w=3,0} from the two-sided min-max bound |E_{e,0}-h(e)x| <= Omega requires x/2 > Omega; at beta_eff=1 (x=1/4) this needs Omega<0.125, while X<=c forces Omega >= L+log3-x = 9.8594646002. The min-max route can certify the hierarchy only for x > (2/3)(L+log3), i.e. beta_eff < beta_* = 3/[8(L+log3)] = 0.037093952532, far below beta_eff=1.
  3. **Cubic positive convolution-kernel weight-order counterexamples (COUNTEREXAMPLE in the strictly positive center-graded convolution class, not actual Wilson):** with cubic S3 symmetry, all seven twists positive, zero-flux strict dominance, and X<c, all six strict orderings of the three orbit bottom gaps are realizable; an explicit rational witness has E_{111,0}<E_{w=2,0}<E_{w=1,0}. At X=c the pure singlet kernel has E_{111,0}=L and E_{w=1,0}=E_{w=2,0}=+infinity. Without X<=c, the cubic family lambda_w=1-1/n has all gaps ->0, all twists positive, and X=log(8-7/n)>c. Hence no weight hierarchy or quantitative gap floor follows from positivity, cubic symmetry, and twist positivity alone.
  4. **Finite-volume truncated 1^3 Wilson slice at beta=1 (NUMERICAL/TOY source verdict):** quoted stored data (nmax=4, N5 quadrature) give gaps E_{w=1,0}=1.07861, E_{w=2,0}=2.20335, E_{w=3,0}=3.38060, neutral gap Delta_0=2.89350 (strictly between w=2 and w=3), and single-time trace q=phi/(1+z)=1.64265, p_0=0.37841, p_flux=0.62159, X=1.13405 >> c. Thus at beta=1 in this truncated fixed-volume slice, spectral vacuum ordering holds while the single-time trace is flux-dominated. This is not a principal-box or continuum theorem.
- **Scope:** actual finite-N Wilson result is item 1 only. Item 2 is exact in the reduced holonomy-rotor model and conditional for Wilson on the open holonomy reduction. Item 3 is sharp in the positive center-graded convolution class and is not claimed realizable by Wilson transfer matrices. Item 4 is finite-volume truncated numerical data. No continuum, principal-box beta_eff=1 quantitative gap value, Clay mass-gap, or consumer existence claim is made.
- **Constants:** c=1/8192; delta=e^c-1=1.2207776338377107628e-4; L=log(1/delta)=9.010852311502157306; L+log3=10.109464600170266; at beta_eff=1, x=1/4, x/2=0.125, Omega_forced=L+log3-x=9.859464600170266; x_*=(2/3)(L+log3)=6.739643066780177; beta_* = 1/(4x_*) = 0.037093952532; truncated beta=1 source values q=1.64264579292, z=0.176171790309, X=1.134046, p_0=0.378409.
- **Files:** REPORT.md (this file), checks.py (pure Python 3 stdlib, deterministic, no file reads), checks.log (30 PASS / 0 FAIL), CLAIM.md.
- **One-line public summary:** Finite Wilson boxes have a proved strict vacuum ground state in the zero-flux sector, but cubic weight-gap ordering is not implied by positivity and the beta_eff=1 holonomy min-max route is obstructed by exact constants.
- **Opening exploited:** shape-orbit trace/gap budget theorem under X<=c; Walsh inversion and strict zero-flux probability dominance; anisotropic free-rotor sector calculus and two-sided flux-gap min-max bounds; exact finite-volume small-torus SU(2) transfer spectra and tail certificates.
- **Ledger item moved:** C04-L2 actual-Wilson sector gaps E_{e,0} and flux-vacuum ordering at beta~1: finite-N spectral flux-vacuum ordering PROVED; quantitative beta_eff=1 gap floors/weight hierarchy remain OPEN with an exact holonomy min-max obstruction, positive-class weight-order counterexamples, and a beta=1 finite-volume truncated data verdict separating spectral ordering from single-time trace ordering.

---

## 1. Setup and conventions

Let Lambda be a finite spatial lattice on a rectangular 3-torus (sides L_1,L_2,L_3), G=SU(2), beta>0, and let U denote the spatial link configuration. Let T be the standard normalized Wilson transfer operator on gauge-invariant wavefunctions. Its center sectors are indexed by e in K = Z_2^3. For e in K write lambda_{e,0} >= lambda_{e,1} >= ... for the spectrum of T restricted to sector e, and relative to the global top eigenvalue lambda_0 = max_e lambda_{e,0} define

  E_{e,0} := log(lambda_0 / lambda_{e,0}) >= 0 (with E_{0,0}=0).

The orbit bottom gap for cubic symmetry is E_{h,0} with h = Hamming weight of e. The finite-time normalized transfer traces are Z_e(T_time) = Tr(Pi_e R^{T_time}), Z = sum_e Z_e, p_e = Z_e/Z, z = Z_0 - 1, q = phi/(1+z), phi = sum_{e!=0} Z_e, so Z = (1+z)(1+q), X = log Z = log(1+z)+log(1+q). Under X<=c one has Z<=1+delta, z+phi<=delta, and p_flux<= (delta-z)/(1+delta).

The inherited sharp orbit budget (shape-resolved seed report, Theorem 2.1) says: under X<=c at time extent T_time, for every cubic flux orbit of size g in {3,3,1} (or S_2 / generic orbit factors) and per-sector bottom multiplicity m_e>=1,

  Z_e <= (delta - z)/g,   T_time * E_{e,0} >= L + log(g m_e).

This is conditional on X<=c and is sharp in the positive center-graded class; it supplies no value when X>c. The present note proves the unconditional finite-N strict order sign (Section 2), shows the quantitative beta_eff=1 route obstruction (Section 3), constructs sharp positive-class weight-order counterexamples (Section 4), and records the beta=1 truncated finite-volume data verdict (Section 5).

---

## 2. Theorem 1: strict finite-N spectral flux-vacuum ordering (PROVED)

**Theorem 1.** Let G=SU(2), let Lambda be any finite rectangular spatial 3-torus, beta>0, and T the Wilson transfer operator on gauge-invariant wavefunctions. Then:

1. T is positivity-improving with a strictly positive continuous kernel on spatial link configurations; its spectral radius lambda_0 is a simple eigenvalue with an everywhere strictly positive eigenfunction phi_0.
2. For every nontrivial closed Z_2 center 1-cocycle k in H^1(T^3,Z_2), the associated center-twist unitary C_k commutes with T and satisfies C_k phi_0 = phi_0.
3. Therefore phi_0 lies in the zero-flux sector e=0, lambda_{0,0}=lambda_0 is simple, and for every e != 0,

  lambda_{e,0} < lambda_0,  equivalently E_{e,0} = log(lambda_0/lambda_{e,0}) > 0.

This holds unconditionally for every finite N, every beta>0, every finite rectangular shape, and every finite time extent; no X<=c or perturbation hypothesis is used.

**Proof.**

*Step 1 (positive kernel).* In the temporal-gauge link-coordinate representation on the time slice, write T = D^{1/2} K D^{1/2}, where D is multiplication by the positive spatial-plaquette Boltzmann weight and K is the integral over temporal links of the positive Wilson factor, followed by the gauge projection (average over gauge transformations at the intermediate slice). For fixed spatial link configurations U,V the temporal-link integrand exp(beta sum_p Re tr U_p) is continuous and strictly positive on the compact integration domain, so K(U,V)>0 for all U,V; D^{1/2}>0. Hence for any nonnegative nonzero f in the gauge-invariant Hilbert space, (Tf)(U)>0 for every U. Thus T is positivity-improving.

*Step 2 (Perron-Frobenius/Krein-Rutman).* T is compact and self-adjoint on the finite-lattice Hilbert space L^2(G^L)^G (finite compact group, finite lattice). A compact self-adjoint positivity-improving operator has a simple top eigenvalue lambda_0>0 and an everywhere strictly positive eigenfunction phi_0: positivity-improvement gives irreducibility and strict positivity of any top eigenfunction; simplicity follows because two orthogonal eigenvectors cannot both be strictly positive. This is the standard Krein-Rutman/Perron-Frobenius theorem applied to the compact positive operator T.

*Step 3 (center-twist symmetry).* For k in H^1(T^3,Z_2) = Z_2^3 choose a closed {+1,-1}-valued 1-cocycle z^{(k)}_{x,j} on the spatial links with nontrivial holonomy (-1)^{k_j} around cycle j. Define (C_k psi)(U) = psi(U^{(k)}) with U^{(k)}_{x,j} = z^{(k)}_{x,j} U_{x,j}. Because z^{(k)} is closed, every spatial plaquette is unchanged; because z^{(k)}_{x,j} appears twice (inverted at one time end) in each temporal plaquette, every temporal plaquette is unchanged; the Haar measure is invariant. Hence C_k commutes with T on gauge-invariant wavefunctions and is a unitary involution.

*Step 4 (sector selection).* Since phi_0(U)>0 for all U, C_k phi_0(U) = phi_0(U^{(k)}) > 0 for all U. Also T(C_k phi_0) = C_k(T phi_0) = lambda_0 (C_k phi_0). By simplicity of lambda_0 (Step 2), C_k phi_0 = phi_0. The electric center-flux sector e is the joint eigenspace C_k psi = (-1)^{e.k} psi; hence phi_0 is in e=0. The restriction T_e = Pi_e T Pi_e is compact self-adjoint, so lambda_{e,0} <= lambda_0; equality would force an eigenfunction of T in sector e with eigenvalue lambda_0, contradicting simplicity. Therefore lambda_{e,0} < lambda_0. QED.

**Remarks and scope.** (i) The argument is independent of the reflection-positivity route proving p_0 > p_e from r_k > 0; it gives the spectral bottom-energy sign directly. (ii) It gives strict positivity of E_{e,0} but no numerical lower bound uniform in beta, volume, or the principal scaling. Quantitatively, E_{e,0} may be arbitrarily small in a fixed positive class without a trace budget: the cubic family of Section 4 has E_{e,0} -> 0 as n -> infinity. (iii) The theorem does not assert the Hamming-weight ordering E_{w=1,0}<E_{w=2,0}<E_{w=3,0}; Section 4 shows that ordering is not implied by the algebraic/positivity data.

---

## 3. The beta_eff=1 holonomy min-max route and its exact obstruction

### 3.1 Reduced holonomy-rotor model and inherited two-sided bound

On the Weyl-orbit holonomy torus M = T^3/Z_2 with kinetic parameter x = 1/(4 beta_eff), consider H = -x Delta + U with bounded pi-periodic Weyl-even potential U and oscillation Omega = osc U. Let E_{e,0} be the bottom of H in flux sector e (relative to E_0) and h(e) in {1,2,3} the Hamming weight. The inherited min-max two-sided bound (anisotropic sector-calculus seed report) is

  h(e) x - Omega <= E_{e,0} - E_0 <= h(e) x + Omega.   (3.1)

For x=1/4 (beta_eff=1) the free bottoms are 0.25, 0.50, 0.75.

### 3.2 What min-max needs to certify ordering

To certify strict flux-vacuum positivity E_{w=1,0}>0 from the lower bound in (3.1), it is sufficient that Omega < x = 0.25. To certify the strict weight hierarchy E_{w=1,0}<E_{w=2,0}<E_{w=3,0}, it is sufficient that the intervals [h x - Omega, h x + Omega] are pairwise separated:

  x + Omega < 2x - Omega  and  2x + Omega < 3x - Omega  <=>  Omega < x/2.   (3.2)

At beta_eff=1, x/2=0.125. Note (3.2) is the exact separation condition for the three closed min-max intervals; for Omega<x/2 one gets E_1<=x+Omega<2x-Omega<=E_2 and E_2<=2x+Omega<3x-Omega<=E_3.

### 3.3 The obstruction from X<=c

The inherited flux-gap ceiling (flux-gap ceiling report) applies the same min-max upper bound to the weight-one orbit: E_{w=1,0} <= x + Omega. If X<=c holds at the principal box, the orbit gap budget forces E_{w=1,0} >= L + log3. Combining,

  Omega >= L + log3 - x.   (3.3)

At beta_eff=1 this gives Omega >= 9.859464600170266, while the ordering certificate (3.2) requires Omega < 0.125 and the positivity certificate requires Omega < 0.25. Both are impossible by a margin exceeding 9.7. Combining (3.2) and (3.3) generally, both can hold only if

  x/2 > L + log3 - x  <=>  x > (2/3)(L + log3) = 6.739643066780177,

equivalently

  beta_eff = 1/(4x) < beta_* := 3/[8(L + log3)] = 0.037093952532.   (3.4)

Thus the holonomy min-max route to C04-L2 is provably closed at beta_eff=1 (and on the whole interval beta_eff in [beta_*, infinity)) in the (B-degree)/X<=c regime: the trace budget forces a potential oscillation so large that the min-max intervals overlap and extend to negative energies (2x-Omega=-9.3595, 3x-Omega=-9.1095 at beta_eff=1).

**Status.** PROVED in the bounded pi-periodic holonomy-rotor model. For actual Wilson it is PROVED-CONDITIONAL on the standard holonomy reduction (existence of a bounded pi-periodic effective potential U with finite oscillation Omega on the Weyl holonomy torus), which is OPEN. The exact failing lemma is named: at beta_eff=1 no Wilson-specific bound Omega<x/2 is available, and it is incompatible with the X<=c flux-gap ceiling.

---

## 4. Cubic positive convolution-kernel counterexamples (sharp obstruction in the positive center-graded class)

Let K=Z_2^3 and, for rational coefficients a_1,b_1,c_1 with a_1,b_1,c_1 >= 0, define the probability distribution on K

  kappa(x) = (1/8) [ 1 + delta f_{|x|} ],   x in K,

with

  f_0 = 3a_1+3b_1+c_1,   f_1 = a_1-b_1-c_1,   f_2 = -a_1-b_1+c_1,   f_3 = -3a_1+3b_1-c_1,

where |x| is the Hamming weight. Let K_{x,y} = kappa(x+y) (XOR convolution) be the 8x8 real symmetric row-stochastic matrix. It is S3-cubic-symmetric because kappa depends only on Hamming weight. Its Walsh eigenvalues are

  lambda_0 = 1,  lambda_e = delta a_1 (|e|=1),  delta b_1 (|e|=2),  delta c_1 (|e|=3),

by Fourier inversion. Every sector block is one-dimensional; its bottom energy gap is E_{e,0} = -log(lambda_e) = L + log(1/a_1), L+log(1/b_1), L+log(1/c_1) for weights 1,2,3. The trace at time 1 is Z = 1 + delta(3a_1+3b_1+c_1), so X=log Z <= c iff 3a_1+3b_1+c_1 <= 1; the twist ratios are r_k = (1/Z)(1+delta g_{|k|}) with g_1=a_1-b_1-c_1, g_2=-a_1-b_1+c_1, g_3=-3a_1+3b_1-c_1.

Entry positivity: if |f_r| < 1 for r=0,1,2,3 and 0<delta<1, then kappa(x) = (1+delta f_{|x|})/8 >= (1-delta)/8 > 0. Since delta < 1/8000, all rational witnesses below are checked exactly by this bound.

### 4.1 Reversed weight ordering at X<c (explicit witness)

Take (a_1,b_1,c_1) = (1/1000, 1/100, 1/2). Then (f_0,f_1,f_2,f_3) = (533, -509, 489, -473)/1000, all |f_r|<1, so kappa>0; 3a_1+3b_1+c_1 = 533/1000 < 1, so X = log(1+0.533 delta) < c; the twist numerators are 1+delta g_{|k|} with g = (-509/1000, 489/1000, -473/1000), all positive. The gaps are

  E_{w=3,0} = L + log 2 = 9.703999...,   E_{w=2,0} = L + log 100 = 13.616022...,   E_{w=1,0} = L + log 1000 = 15.918608...,

so E_{w=3,0} < E_{w=2,0} < E_{w=1,0}, strictly reversed. All three gaps still obey the inherited conditional floors (L for w=3, L+log3 for w=1,2); the floors constrain magnitudes, not ordering.

### 4.2 Pure singlet boundary at X=c

(a_1,b_1,c_1) = (0,0,1) gives lambda_{111}=delta and all other nonzero-sector lambdas zero, kappa=(1+delta chi_{111})/8 with entries (1 +/- delta)/8 > 0, X=log(1+delta)=c, E_{111,0}=L, and E_{w=1,0}=E_{w=2,0}=+infinity. This is the sharp pure-singlet boundary already implicit in the seed sharpness class; it already reverses the weight hierarchy.

### 4.3 All six strict orbit orderings at X<c

Take permutations of (a_1,b_1,c_1) = (1/5, 3/50, 1/50). For every permutation 3(a_1+b_1)+c_1 = 4/5 < 1, so X<c; max_r |f_r| <= 4/5 < 1, so kappa>0; a_1,b_1,c_1 are distinct and positive, so the three gaps are finite and strictly ordered. The six permutations realize all 6 strict orderings of (E_{w=1,0}, E_{w=2,0}, E_{w=3,0}). Hence cubic symmetry + positivity + strict vacuum dominance + X<c imply no weight ordering whatsoever.

### 4.4 Unbounded small-gap family without X<=c

For integer n>=10 put lambda_e = 1-1/n for all e != 0 and lambda_0=1. The convolution distribution is kappa(0)=(8-7/n)/8 and kappa(x)=1/(8n) for x != 0; all entries are strictly positive, all twist ratios equal (1/n)/Z > 0, p_0=1/Z > p_e=(1-1/n)/Z for every e!=0, and all sector gaps are equal to E_{e,0} = -log(1-1/n) > 0. As n->infinity, E_{e,0}->0 while X=log(8-7/n)->log 8 >> c. Thus positivity, cubic symmetry, strict vacuum probability dominance, and strict twist positivity give no uniform positive gap floor; X<=c (or an equivalent total-trace input) is indispensable.

**Scope.** These are COUNTEREXAMPLES in the strictly positive center-graded convolution-kernel class (the same class used for sharpness of the inherited LP and orbit bounds); they are not actual SU(2) Wilson transfer matrices and no Wilson counterexample is claimed. What they establish is an exact no-go for any proof of C04-L2 weight ordering or quantitative gap floors that uses only the positive-sector algebraic axioms.

---

## 5. Beta=1 finite-volume truncated 1^3 Wilson slice: source verdict

The prior small-torus SU(2) transfer calculation provides processed spectra of the gauge-invariant trion tensor-operator truncation on the spatial torus 1^3 with representation cutoff nmax=4, times/quadrature grid N5, at bare beta=1. The stored table values (quoted, NUMERICAL/TOY) are:

  E_{w=1,0} = 1.078609952 (minimal per-sector gap; sector 100 gives 1.078568580),
  E_{w=2,0} = 2.203353539,
  E_{w=3,0} = 3.380597396,
  neutral first gap Delta_0 = 2.893500529,
  certified tail brackets: Delta_flux in [1.028294158, 1.086470319], Delta_0 in [2.86013722, 2.901402267],
  single-time trace data: z = 0.176171790309, q = 1.64264579292 (Q=1+q=2.64264579292),
  hence p_0 = 1/(1+q) = 0.378409..., p_flux = q/(1+q) = 0.621591..., X = log(1+z)+log(1+q) = 1.134046... >> c.

Reading:

1. **Spectral ordering holds strictly** at beta=1 in this slice: 0 < E_{w=1,0} < E_{w=2,0} < E_{w=3,0}, and the neutral excited gap Delta_0 lies strictly between the w=2 and w=3 flux bottoms. The certified tail brackets separate Delta_flux from Delta_0 (1.086470319 < 2.86013722).
2. **Single-time trace ordering is reversed** relative to the spectral vacuum: p_flux=0.62159 > p_0=0.37841 and X=1.134 >> c, while every individual sector still has p_0 > p_e and every spectral bottom gap is positive. Thus "flux-vacuum ordering" has two inequivalent meanings at beta~1: the spectral ground-state ordering (vacuum lowest) and the finite-time trace dominance (flux-dominated here).
3. **Conditional floors are not violated or confirmed by this datum:** L+log3=10.1095 is about 9.4 times larger than E_{w=1,0}=1.0786; the inherited floor is conditional on X<=c, which fails here by a factor of about 9290 (X/c=9290). The datum illustrates the necessity of the X<=c input rather than a counterexample to the conditional theorem.

**Scope warning.** This is a fixed spatial volume 1^3, finite representation cutoff nmax=4, floating quadrature with an exact operator-norm truncation bracket on the top gaps only, at bare beta=1. It is not the principal-box continuum trajectory, not a fixed finite-N theorem, and not a Clay/mass-gap statement.

---

## 6. Result-to-ledger status and exact missing input

- **C04-L2, actual finite-N spectral part:** moved from OPEN (no unconditional ordering theorem) to PROVED: E_{e,0}>0 for every e!=0, every finite N, beta>0, finite rectangular torus (Theorem 1).
- **C04-L2, quantitative beta_eff=1 gap values and weight hierarchy:** remains OPEN for actual Wilson. The route via the bounded holonomy-rotor min-max bound is exactly obstructed at beta_eff=1 (Section 3): with X<=c, Omega >= 9.8594646 while interval separation requires Omega<0.125; the route closes only for beta_eff < 0.03709395.
- **C04-L2, algebraic-order part:** sharpened to a no-go: cubic symmetry, positivity, strict vacuum dominance, X<c (or X=c) and positivity of all twists do not imply the weight hierarchy or a positive gap floor; all six strict orbit orderings are realized by strictly positive convolution kernels, and gaps can tend to 0 without X<=c (Section 4).
- **C04-L2, beta~1 finite-volume actual-Wilson data point:** NUMERICAL/TOY verdict recorded: spectral weight hierarchy holds, neutral gap sits between w=2 and w=3, and single-time trace is flux-dominated at beta=1 (Section 5).
- **Exact missing dynamical input:** for quantitative actual-Wilson E_{e,0} bounds at beta_eff=1 one needs either (a) the tuned-box bound X_N(s)<=c (or the trace/asymptotic input (B-degree)/(P_sec) that implies it), which immediately yields E_{e,0} >= (L+log(g m_e))/s through the inherited orbit budget, or (b) a Wilson-specific spectral input that does not go through the holonomy min-max oscillation bound and is compatible with the Omega>=9.859 lower ceiling. No such input is proved here.

---

## 7. Reproducibility

From this package directory:

  python3 checks.py > checks.log

Pure Python 3 stdlib, deterministic, reads no files. Result: 30 PASS / 0 FAIL. Sections:

- S0: constants c, delta, L, L+log3, rational bracket delta<1/8000.
- S1: explicit reversed-order cubic convolution witness: exact Walsh eigenvalues, positivity of all 8 kernel entries (via |f_r|<1 and delta<1), X<c, positive twists, reversed gap ordering E_w3<E_w2<E_w1, and respect of conditional floors.
- S2: pure-singlet boundary at X=c, entries (1 +/- delta)/8, infinite w=1,2 gaps.
- S3: all six strict orbit gap orderings at X<c from six permutations.
- S4: unbounded-gap family lambda_w=1-1/n without X<=c: exact positivity, p_0>p_e, twists eps/Z>0, X>c, gaps decreasing to 0.
- S5: holonomy min-max obstruction arithmetic: Omega_forced=9.8594646002 vs x/2=0.125, x=0.25; x_*=6.7396430668; beta_*=0.0370939525; interval separation under Omega<x/2; vacuity at forced Omega.
- S6: beta=1 truncated 1^3 source values: gap ordering, neutral gap between w=2 and w=3, certified bracket separation, q/p_0/p_flux/X values, failure of conditional floor at this point.

---

## 8. Labels (stated once)

PROVED: finite-N strict spectral flux-vacuum ordering and simplicity in the zero-flux sector (Theorem 1); exact cubic convolution-kernel Fourier/gap identities; exact min-max interval-separation condition; arithmetic constants.
PROVED-CONDITIONAL: Wilson transfer of the holonomy-rotor min-max obstruction under the standard holonomy reduction.
COUNTEREXAMPLE: positive center-graded cubic convolution-kernel weight-order reversal, pure-singlet boundary, all-six-orderings family, and unbounded-gap family; none is an actual Wilson counterexample.
NUMERICAL/TOY: beta=1 1^3 truncated spectra and trace data quoted from the prior small-torus calculation; fixed-volume, truncated, not continuum.
OPEN: actual-Wilson quantitative E_{e,0} at beta_eff=1, principal-box continuum, (P_sec), (B_tun), mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
