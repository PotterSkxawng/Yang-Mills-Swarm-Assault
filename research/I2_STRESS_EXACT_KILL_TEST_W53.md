# Exact kill test for the I2 stress-tensor leaf: weight-6 channel nonvanishing, corrected floor boundary kappa<2, and deletion of the stale d_C=6 kill clause

## Summary

An independent exact rational and representation-theoretic recomputation executes the kill test for the I2 stress-tensor leaf of the four-dimensional SU(2) Wilson proof chain. The result is a decisive non-kill with an erratum. In the actual weight-6 gauge-invariant local-polynomial dictionary V_6 (dimension 500), the first-order channel multiplicity is Hom_{B4}(S_1,V_6)=889=36+473+380, with an explicit nonzero weight-6 tensor witness Phi(T_01 x g)=240; ambient 1373 and bosonic-ambient 1048 are not actual multiplicities. The first-order d_C=6 coefficient therefore does not vanish, and the frozen "vanishing first-order d_C=6 coefficient" kill branch is void. After exact subtraction of dimensions {0,4,5} over the full parity-truncated Ward source, the exact worst remaining exponent is sigma_fixed(kappa,theta)=max(1,kappa)-theta, so at theta=0 the threshold is kappa<2, not kappa<1; removing d_C=6 alone is power-neutral. The stale requirement sigma=1,kappa<1 is deleted as an erratum. The actual-Wilson increment-birth bound (IB), equivalently the residual R_nu-frame OPE with exact dimension-<=5 subtraction and sigma<2 (ROPE-SUB), is not proved and remains open; no actual-Wilson theorem or counterexample is claimed.

## 1. Exact weight-6 channel multiplicity

The hyperoctahedral group B_4 acts by all 384 signed permutation matrices on R^4. Exact integer character arithmetic on the defining tensor spaces gives:

- dim L^2 = 6, dim DF = 20, dim J_4 = 45, dim V_4 = 21, dim V_5 = 120.
- Actual dictionary: V_6 = Lambda^3(L^2) (+) (L^2 (x) J_4) (+) Sym^2(DF), with dim V_6 = 20+270+210 = 500 and character histogram {500:2, 20:42, 12:32, 8:24, 2:64, 0:208, -20:12}.
- Ambient V_6big = Lambda^3(L^2) (+) (L^2 (x) Sym^2 R^4 (x) L^2) (+) (DF (x) DF), dim 780; bosonic-ambient V_6bos replaces DF (x) DF by Sym^2(DF), dim 590.
- With S_m = Sym^m R^4 (x) R^4 (x) V_4, the exact B_4 multiplicities for m=0..6 are:
  - actual Hom_{B4}(S_m,V_6) = (0, 889, 0, 4413, 0, 12326, 0);
  - ambient Hom_{B4}(S_m,V_6big) = (0, 1373, 0, 6841, 0, 19142, 0);
  - bosonic-ambient Hom_{B4}(S_m,V_6bos) = (0, 1048, 0, 5202, 0, 14534, 0).
- First-order splits: 889 = 36+473+380 (actual); 1373 = 36+632+705 (ambient); 1048 = 36+632+380 (bosonic-ambient). The ambient-to-actual kernel carries 1373-889 = 484 = 159+325, and the dimension gap is 780-500 = 280 = 90+190.
- Order-zero and lower channels: Hom(S_0,V_6)=0, Hom(S_0,V_5)=53, Hom(S_1,V_5)=0, Hom(S_1,V_4)=40, Hom(S_1,1)=3, Hom(S_1,L^2)=11.
- Stress-ansatz core: dim V_4=21, dim End_{B4}(V_4)=7, Fix(V_4)=1, Hom_{B4}(Sym^2 R^4,V_4)=3.

Thus the first-order m=1, w=6, d_C=6 channel is genuinely present in the actual dictionary and cannot be removed by B_4 symmetry, Bianchi/Ricci/antisymmetry or invariant-polynomial identities. In particular, the vanishing and mis-multiplication kill branches do not fire.

## 2. Explicit nonzero first-order weight-6 stress tensor

For a smooth su(2) connection A_mu, put O_{mu nu} = sum_{rho,sigma} <F_{mu rho}, D_nu D_sigma F_{rho sigma}> and A_{mu nu} = O_{mu nu} - O_{nu mu}. Then A_{mu nu} lies in V_6, is antisymmetric and defines a B_4-equivariant map Lambda^2 R^4 -> V_6. Exact integer polynomial jet calculus on the integer witness connection A_mu(x) = sum_i M_{mu i} x_i gives:

- (A_01, A_02, A_03, A_12, A_13, A_23) = (40, -399, -251, -61, 106, 124), with A_{nu mu} = -A_{mu nu} and diagonal zero.
- For Phi(T (x) phi) = ell(phi) sum_{alpha<nu} (T_{alpha nu}-T_{nu alpha}) A_{alpha nu} with ell(phi)=sum_A phi_{AA} and g=sum_A e_A (x) e_A (ell(g)=6): Phi(T_01 (x) g) = 6*40 = 240, nonzero.
- B_4 covariance A^R_{mu nu}(0) = R_{mu alpha} R_{nu beta} A_{alpha beta}(0) holds for all 384 signed permutation matrices R.
- On the constant-curvature triple F_01=(1,0,0), F_12=(0,1,0), F_02=(0,0,-1): A_4=3, C_6=6, both invariant under all 384 B_4 actions. Hence C_6^a A_4^b gives nonzero B_4-invariant words at every even weight d=6a+4b>=6, so first-order even channels survive at every even d>=6.

## 3. Ward/increment-birth identities versus the open analytic bound

Three statements must be distinguished:

1. The normalized increment-birth identity Cov(F,D_j) = E[Q_j(B_j H_j) - (Q_j B_j)(Q_j H_j)] = E[Cov_{Q_j}(B_j,H_j)] is exact algebra for any finite probability law and filtration; it was verified exactly on a rational 8-atom two-step filtration and telescopes correctly. It is an identity, not a size bound.
2. The parity/weight-6 Ward-source identity forces weighted order >=7 at order zero and >=6 at first order; it identifies the weight-6 channel but does not make it vanish or small.
3. The actual-Wilson increment-birth bound |Cov(F_pi,D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf for fixed eta in (0,1), uniform in j, N and volume, is the open analytic input (I2). It is equivalent to the residual R_nu-frame OPE with exact dimension-<=5 subtraction and sigma<2.

A finite gauge-invariant filtered model (model-class only, not actual Wilson) satisfies the normalized identity and exact Cauchy-Schwarz saturation with Cov=a^{-1}, yet a uniform bound would need C_{pi,eta} >= a^{-(1+eta)} = 16^{(1+eta)N} -> infinity for every fixed eta in (0,1). Thus the law-level identity does not imply the actual-Wilson bound, and proving it is not a kill or a closure.

## 4. Exact floor boundary and stale kappa<1 refutation

With a=L^{-N}, s_j=a L^j, floor w_j >= c s_j^kappa, damping a^theta, Taylor order m, weighted order w and channel dimension d, exact summation gives the growth exponent sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta), with a critical logarithm iff m+d=w+kappa. After exact subtraction of {0,4,5} the retained channels are (m=0,w=7, odd d>=7), (m=1,w=6, even d>=6) and (m=2,w=7, odd d>=7). Their worst exponents give

    sigma_fixed(kappa,theta) = max(1,kappa) - theta.

At theta=0: sigma_fixed<2 iff kappa<2; the eta window is (0,1) for 0<=kappa<=1 and (0,2-kappa] (closed iff net log power Q<=0) for 1<kappa<2; eta_max = min(1, 2-max(1,kappa)). The minimum retained per-step tolerance is 2+theta. The pure m=0 formula max(7-w,7-d+kappa) gives the stale sigma=1+kappa and threshold kappa<1, which is only a sufficient subrange.

- Removing d_C=6 alone is power-neutral: (m=1,w=6,d>=8) keeps 1-theta and (m=0,w=7,d=7) keeps kappa-theta, so sigma_fixed is unchanged for every kappa>=0, theta>=0.
- Removing the entire m=1 order lowers raw sigma to kappa-theta but keeps threshold kappa<2+theta and the same eta_max via (m=0,w=7,d=7).
- Raising the ceiling to kappa<4 requires removing both d=6 and d=7 ({0,4,5,6,7}); then sigma=max(1,kappa-2).
- {0,4,5} is the unique inclusion-minimal subtraction for kappa<2 (connected variant {4,5}; low-space dimensions 142 and 141).
- Exact stale-boundary witness: at kappa=3/2, theta=0, (m=1,w=6,d=6), L=16: sigma=3/2<2, and Raw = a^{-3/2}(64/3)(1-a^{1/2}), so Raw a^{3/2} tends to 64/3 (equals 21 at N=3), while Raw a^{5/2} = (64/3) a(1-a^{1/2}) tends to 0. With eta=1/4 one has A=1/4>0, sup e_j=3/4, sup Q_j=16^{3/4}=8 for every N. The stale formula gives 5/2 and falsely rejects kappa=3/2.
- Sharp kappa=2 wall: for fixed eta>0, e_0=1+N eta diverges; for eta_N=1/N, sup e_j=2 on (1,6,6) and 1 on (0,7,7); for kappa=2+delta every nonnegative sequence eta_N fails.
- Adaptive staircase: removing all allowed d<=M gives q_min(M)=M-4 for M even and M-3 for M odd, sigma_M=max(1,kappa-q_min(M)+2), ceiling kappa<q_min(M), minimal M=5+2j on kappa in [2j,2j+2).

## 5. Kill-test verdict and remaining open lemma

- Kill branch "vanishing first-order d_C=6 coefficient or mis-multiplied Hom": false (889>0, witness 240; ambient 1373 and bosonic 1048 are larger, not zero; d_C=6 removal alone power-neutral).
- Kill branch "proof of the Ward/increment-birth identity": no kill; the law-level and parity identities are unconditional and insufficient, while the actual-Wilson analytic bound (IB) remains open, stated explicitly as not proved in the source.
- The full kill test's boundary clause is triggered against every line retaining sigma=1,kappa<1 or sigma=1+kappa as the exact boundary. The remedy is to delete the spurious requirement and the d_C=6-vanishing kill clause as errata, without claiming closure.
- The I2 stress-tensor atom remains open with exact minimal missing lemma ROPE-SUB: the residual R_nu-frame operator product expansion with uniform remainder, exact coincident subtraction of all dimension-<=5 channels {0,4,5} (dimension 142; connected variant 141), and post-subtraction connected-pairing bound C_pi a^{-sigma}(1+log(1/a))^Q with sigma<2. An accepted sufficient cut set is {I1_EXT, OPE_EXT, SUB, FLOOR} with weighted floor kappa_eff<2 and net-log endpoint rule. No actual 4D SU(2) Wilson theorem, counterexample or Clay-level claim is made.

## 6. Reproducibility and scope

A pure Python 3 standard-library check script (deterministic, exact integers and Fractions, no network) reproduces every number and witness above in 59 checks with 0 failures: B_4 character sums (500, 889, 1373, 1048, kernel splits, histogram), integer jet computation of A_{mu nu} and Phi=240 plus 384-element B_4 covariance, A_4=3 and C_6=6, the rational increment-birth identity testbed and finite-model arithmetic, 5,616 exact channel-sum cases, raw identity, sigma_fixed and eta_max grids, minimal-subtraction enumeration, d_C=6 power-neutrality, whole-m=1 removal, kappa=2 wall, stale-kappa<1 witness, adaptive staircase, ROPE boundary, source anchors and corruption controls. All results are exact finite representation theory, exact integer tensor calculus and exact rational channel algebra; the finite model is model-class only. The actual four-dimensional SU(2) Wilson stress-tensor input and every downstream existence, mass-gap, OPE and Clay target remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
