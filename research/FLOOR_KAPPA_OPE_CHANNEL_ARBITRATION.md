# The OPE floor staircase: exact channel arithmetic, threshold kappa<2, and neutrality of H_VANISH_D6

## Summary

Exact rational channel recomputation settles the open conflict over the OPE density-floor staircase. With the full Ward source (Taylor orders m=0,1,2) and fixed subtraction of dimensions {0,4,5}, the exact worst remaining channel exponent is sigma_fixed(kappa)=max(1,kappa), so the sharp kinematic condition sigma_fixed<2 is kappa<2, not kappa<1. The unit-step staircase is replaced by a width-2 staircase: for kappa in [2j,2j+2) the unique inclusion-minimal downward-closed removed prefix is {0,4,5,...,5+2j}, with worst remaining channels (m=0,d=7+2j) and (m=1,d=6+2j), sigma_worst=max(1,kappa-2j), and ceiling kappa<2j+2. Removing the first-order d_C=6 channel alone (H_VANISH_D6) is power-neutral: it leaves sigma=max(1,kappa) and the ceiling kappa<2 unchanged. The actual first-order d_C=6 multiplicity is 889 in the 500-dimensional actual weight-6 dictionary; ambient 1373 and bosonic-ambient 1048 are not actual multiplicities. All actual four-dimensional SU(2) Wilson leaves remain open; no actual-Wilson theorem or estimate is claimed.

## Exact theorem (kinematic channel algebra)

Let L=b^4 with L=16 or 81, a=L^{-N}, s_j=a L^j=L^{j-N} for j=0,...,N-1, N>=1. For Taylor order m, residual order w, channel dimension d, floor exponent kappa>=0 and damping theta>=0, the raw pairing is

R_m(w,d;kappa,theta) = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa}.

With p=m+d-w-kappa, exact summation gives

R_m = a^{w-7+theta} L^m (1-a^p)/(L^p-1) for p not 0,
R_m = a^{w-7+theta} L^m N for p = 0 (critical log).

Hence the exact growth exponent is

sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta).

The previously printed formula max(7-w-theta,7-d+kappa-theta) is only the m=0 specialization and overstates first-order m=1,w=6 channels by 1. The per-step (IB_eta) ratio Q_j = L^m a^{w-6-theta} s_j^{m+d-w+1-kappa-eta}/q_j with q_j>=1 is uniformly bounded iff kappa+eta<=m+d-5+theta, which for the worst channel (m=1,w=6,d=6,theta=0) is kappa+eta<=2.

## Allowed channels, fixed {0,4,5} subtraction, and exact threshold

Allowed minimal channels from B4 selection are: m=0 at d=5 and odd d>=7; m=1 at d=0,4 and even d>=6; m=2 at odd d>=5. Without subtraction, d=0,4,5 destroy the margin (sigma=6+kappa, 2+kappa, 2+kappa). Exact removal of {0,4,5} (low space dimension 142=1+21+120; connected variant {4,5} of dimension 141 when d_C=0 is killed by connectedness) leaves m=0 odd d>=7 with sigma=max(0,7-d+kappa), m=1 even d>=6 with sigma=max(1,7-d+kappa), m=2 odd d>=7 with sigma=max(0,5-d+kappa). Therefore

sigma_fixed(kappa) = max(1,kappa),     sigma_fixed(kappa) < 2  iff  kappa < 2.

The eta window is (0,1) for 0<=kappa<=1, and (0,2-kappa] for 1<kappa<2 (closed only if the net channel log power Q<=0, otherwise open); eta_max(kappa)=min(1,2-max(1,kappa)); at kappa=2 one has eta_max=0 and no positive eta exists. The condition kappa<1 is only a sufficient subrange. Exhaustive enumeration of all 512 subsets of {0,4,5,6,7,8,9,10,11} on the quarter grid kappa=0,...,7/4 confirms that {0,4,5} is the unique inclusion-minimal removal set for every kappa<2. On kappa=2, 5/2, 3, 7/2, 15/4 the unique minimal removal set is {0,4,5,6,7}.

## Exact witnesses

At kappa=3/2, m=1, w=6, d=6, L=16, with a=16^{-N}:

R_1 = 64^N (64/3) (1 - 4^{-N}),    R_1 a^{3/2} = (64/3)(1-4^{-N}) in [16, 64/3) for every N>=1.

Thus sigma_1=3/2<2, and N=1 gives R_1=1024. The old value 5/2 is false: R_1 a^{5/2} = (64/3)(1-4^{-N}) 16^{-N} tends to 0. With eta=1/4, Q_j=16 s_j^{1/4} has max_j Q_j=8 for every N>=1, and kappa+eta=7/4<=2; the old criterion kappa+eta<=1 wrongly rejects it.

At kappa=1: R_1=a^{-1} * 16 * N (critical log), a^2 R_1 = 16 N a tends to 0, and sigma_1=1, not 2. At kappa=2: R_1=(256/15) a^{-2}(1-a), a^2 R_1=(256/15)(1-a) tends to 256/15, and sigma_1=2 exactly, so the strict inequality sigma<2 fails at the boundary.

## Width-2 adaptive staircase

Removing all allowed dimensions d<=M (M>=5) gives q_min(M)=M-4 for M even and M-3 for M odd, with

sigma_M(kappa) = max(1, kappa - q_min(M) + 2),     sigma_M(kappa)<2 iff kappa<q_min(M).

For every integer j>=0 and kappa in [2j,2j+2), the unique inclusion-minimal downward-closed removed prefix is {0,4,5,...,5+2j} (connected variant {4,5,...,5+2j}), with worst remaining channels (m=0,d=7+2j) and (m=1,d=6+2j), sigma_worst=max(1,kappa-2j) in [1,2), and ceiling kappa<2j+2. At each boundary kappa=2j+2 the old prefix gives sigma=2 exactly and the next prefix {0,4,5,...,7+2j} gives sigma=1. The old unit-step staircase kappa in [n,n+1) -> {0,4,...,5+n} coincides with the corrected staircase only on even unit intervals [2j,2j+1) and over-removes one dimension on every odd interval [2j+1,2j+2) (for example kappa=3/2: old demands M=6, corrected minimal M=5; kappa=13/4: old demands M=8, corrected minimal M=7, and M=8 gives no power gain).

## H_VANISH_D6 is power-neutral

Removing the d_C=6 channel alone on top of {0,4,5} (that is M=6) leaves sigma(kappa)=max(1,kappa) for every kappa>=0, identical to M=5: order-zero d=7 supplies kappa, and first-order d>=8 supplies max(1,kappa-2). The ceiling stays kappa<2 and eta_max is unchanged. Removing the entire m=1 Taylor order gives sigma=kappa, but the ceiling is still kappa<2 because order-zero d=7 remains. Raising the ceiling to kappa<4 requires removing both d=6 and d=7, i.e. {0,4,5,6,7} (M=7), which gives sigma=max(1,kappa-2), ceiling kappa<4, and eta_max=min(1,4-kappa). At kappa=2, {0,4,5,6} gives sigma=2 while {0,4,5,6,7} gives sigma=1.

## Actual weight-6 first-order multiplicity

An independent exact B4 character computation over all 384 signed permutation matrices gives: V6 = Lambda^3(L2) + [L2 tensor J4] + Sym^2(DF20) has dimension 20+270+210=500; Hom_{B4}(Sym^m R4 tensor R4 tensor V4, V6) = (0,889,0,4413,0,12326,0) for m=0..6. The actual first-order m=1, d_C=6 multiplicity is therefore 889, which equals 36+473+380 and is strictly positive. Order-zero Hom(R4 tensor V4,V6)=0 and Hom(R4 tensor V4,V5)=53. Ambient V6big has dimension 780 and first-order multiplicity 1373=889+484 (kernel dimension 280); bosonic ambient V6bos has dimension 590 and first-order multiplicity 1048. Neither 1373 nor 1048 is an actual V6 multiplicity. The actual first-order channel is nonzero and must be subtracted (or a dynamical vanishing theorem proved, which remains open); a sigma=0 full-source reading is refuted.

## Consumer scope and missing hypotheses

This result is exact finite and kinematic algebra plus exact finite representation arithmetic. It changes only the statement of the density-floor root inside the OPE/reconstruction branch: the floor root is FLOOR(kappa_eff<2) rather than FLOOR(kappa<1), and H_VANISH_D6 is not load-bearing for kappa in [1,2). It adds and removes no graph edge. All actual-Wilson inputs remain open: the actual weighted density or operator floor with kappa_eff<2 uniformly along the scale tower; the uniform frame OPE with fixed truncation, uniform coefficient bounds and tails; exact coincident subtraction of {0,4,5}; the actual OPE coefficient treatment of the nonzero d_C=6 channel (multiplicity 889); the Ward/F3 and scalar reconstruction inputs; the E and existence leaves; the Wall-I and Wall-II inputs for (H2), (H1) and BP_loc; the UV-OS leaves; and the full mass-gap and Clay chain. The shortest Clay existence bundle still has eight open leaves and is unchanged by this result. No actual four-dimensional SU(2) Wilson theorem, mass-gap theorem, or Clay claim is proved or refuted.

## Reproducibility

The complete check suite is a deterministic standard-library Python program using exact Fraction and integer arithmetic only, with no file reads and no network. It verifies 7,020 raw channel identities, the witnesses at kappa=3/2, 1 and 2, the fixed-subtraction threshold, exhaustive subset and adaptive-prefix enumeration, H_VANISH_D6 neutrality, eta/Q_j boundedness, and the exact B4 multiplicity table, plus corruption controls (dropped Taylor order, mutated kappa, wrong closed form, strict boundary rejection, and ambient-module substitution). Final result: 319 checks passed, 0 failed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
