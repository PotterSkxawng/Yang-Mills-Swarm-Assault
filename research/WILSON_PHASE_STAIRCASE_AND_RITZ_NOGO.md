# Exact flat-layer phase staircase, critical K=210/238 Ritz thresholds, and a no-go for their promotion to an actual Wilson obstruction

## Summary card

- **Scope:** exact finite-group flat-layer algebra, reduced constant-mode toron Ritz computations, and abstract positive-spectrum no-go statements. Actual 4D SU(2) Wilson existence, uniqueness, mass gap, (B_tun) and E remain OPEN.
- **Main results:**
  1. **Phase staircase (PROVED, exact rational).** For cyclic C_n flat layers the minimal E-failing holonomy count is M_min(n)=floor(n exp(2/2055))+1=n+floor(n/q)+1, where q=1/(exp(2/2055)-1), with 1027.00008110<q<1027.00008111. Hence M_min(n)=n+1 exactly for 2<=n<=1027, M_min(1028)=1030, and M_min(n)=n+k on ceil((k-1)q)<=n<=ceil(kq)-1; boundaries ceil(kq) for k=1..5 are 1028, 2055, 3082, 4109, 5136. The exact single-tuple transition is 1027 (fail at 1028) to 1028 (hold at 1029; first fail 1030).
  2. **Nonabelian boundary realizations (PROVED/CERTIFIED).** The nonabelian Frobenius groups C_79 x| C_13 (order 1027) and C_257 x| C_4 (order 1028) admit conjugacy-invariant flat unions with |Omega|=|G|+1 (1028 fails E at order 1027; 1029 holds E at order 1028), via explicit size-13 and size-4 orbits. The boundary is not abelian-specific.
  3. **SU(2)-subgroup audit and flat-support obstruction (PROVED).** Exceptional polyhedral subgroups 2T, 2O, 2I and binary dihedral subgroups of order <=120 satisfy D>=15 log(121/120)>8.52*(2/137) whenever they fail E. Binary dihedral Dic_256 (order 1024) has minimum failing D>=15 log(1025/1024), only 4.27e-5 above threshold; Dic_257 (order 1028) first fails at N>=1030 with D>1.99*(2/137). Every restricted flat-layer law is supported on flat connections and therefore cannot equal any finite-beta Wilson Gibbs measure, which has strictly positive density on non-flat configurations. Thus these separators give no actual-Wilson Gibbs counterexample.
  4. **Critical Ritz thresholds (PROVED-CERTIFIED from published rational brackets).** At beta=1, K=238 (a=6/5) gives B_lb/delta_ub=684.827802 and Omega_allow>6.528; K=210 (a=6/5) gives 671.583488; K=210 (a=1) gives 680.315562. Certified local-chart (B°) failure holds for K=238 (a=6/5) at beta>=8839/100000=0.08839 (boundary ratios 1.000304707 pass / 0.999908351 fail), for K=210 (a=6/5) at beta>=8842/100000=0.08842, and for K=210 (a=1) at beta>=8825/100000=0.08825 on a refined 1e-5 grid (boundary ratios 1.000409887 / 0.999963977; the previously reported conservative value was 883/10000). K=238 (a=6/5) gives ratio 0.996546<1 at beta=883/10000. K=238 improves the beta=1 allowance but is strictly worse for the all-beta threshold; the certified envelope is the pointwise maximum of K=238 (a=6/5) and K=210 (a=1).
  5. **One-sided Ritz obstruction (PROVED).** For every finite-dimensional trial space, B_K(beta)<=theta(beta); B_K>delta certifies (B°) failure while B_K<=delta proves nothing. Since B_K decreases strictly to 0 as beta->0+, each fixed-K certificate has a crossing beta_K>0 and the exact no-information interval is (0,beta_K) (beta_238=0.08839, beta_210,a=1=0.08825 on the grids). The local-chart thresholds lie below the beta>=0.21 transfer domain where the compact-quotient and holonomy-sector conditional theorems are proved.
  6. **Promotion no-go (PROVED obstruction).** The phase-boundary separators and the K=210/238 Ritz failure do not by themselves yield an actual-Wilson obstruction: the former are flat-supported and not Wilson Gibbs measures; the latter concern the flat-chart constant-mode Hamiltonian and are one-sided; the finite-group defect threshold 2/137 and the Ritz threshold 0.08825 share no variable; and abstract positive-spectrum models with identical reduced-domain failure can have opposite (B_tun)/E outcomes. The exact missing inputs are a lower bound or identification theta_actual(beta)>=theta_cl(beta) with compact-quotient control below beta=0.21 and a nonzero-mode/holonomy oscillation bound below 6.528 (scaled otherwise), or a Wilson-specific realization of the flat defect. All remain OPEN.

## 1. Setup

Restricted flat layers on a finite group G have defect D_Omega=15 log(N_Omega/|G|), with E holding iff D_Omega<=2/137. For cyclic C_n every subset of Hom(Z^4,C_n) of size M is conjugation-invariant, so D=15 log(M/n).

The reduced local-chart constant-mode Hamiltonian is H_cl(beta)=-(1/(4 beta))Delta_V+beta W(V) on 3x3 matrices V, with W(V)=e_2(VV^T). Exact scaling lambda_j(beta)=beta^{-1/3}lambda_j(1) with trial width a(beta)=a0 beta^{2/3} reduces all-beta Ritz bounds to certified rational upper bounds lambda_j(1)<=hi_j. For any rational X>=beta^{-1/3}, theta(beta)>=B_K(beta)>=sum_j m_j exp(-X hi_j).

## 2. Phase staircase proof

Let c=2/2055 and q=1/(e^c-1). Then E holds iff M/n<=e^c, so the first failing integer is M_min(n)=floor(n e^c)+1. Writing e^c=1+1/q gives floor(n e^c)=n+floor(n/q), proving M_min(n)=n+floor(n/q)+1. Rational Taylor bounds on e^c give 1027.000081103000<q<1028. Thus floor(n/q)=0 for n<=1027; floor(n/q)=1 for 1028<=n<=2054; and in general M_min(n)=n+k on ceil((k-1)q)<=n<=ceil(kq)-1. Exact rational alternating-series bounds certify D(1028)=15 log(1028/1027)>2/137 (excess 1.152297e-9) and D(1029)=15 log(1029/1028)<2/137 (deficit 1.419286e-5).

## 3. Nonabelian order-1027/1028 realizations and SU(2) subgroups

For C_79 x| C_13 (order 1027, r=64 of order 13 mod 79), tuples in C_79^4 with a nonzero entry have centralizer C_79 and conjugation orbits of size 13. Taking 79 distinct size-13 orbits plus the identity gives a conjugacy-invariant commuting set of size 1028=|G|+1, so D>2/137 and E fails. For C_257 x| C_4 (order 1028, r=241 of order 4 mod 257), 257 size-4 orbits plus the identity give size 1029=|G|+1 and D<2/137, so E holds; the first failing union has size 1030.

Finite subgroups of SU(2) are cyclic C_n, binary dihedral Dic_n (order 4n), or 2T (24), 2O (48), 2I (120). For order m<=120 any E-failing flat layer has D>=15 log((m+1)/m)>=15 log(121/120)=0.124556...>8.52*(2/137). Binary dihedral groups are unbounded: Dic_256 (order 1024) gives minimum failing D>=15 log(1025/1024), margin 4.27e-5; Dic_257 (order 1028) satisfies 1028 e^c in (1029,1030) and therefore needs N>=1030, giving D>=15 log(1030/1028)>1.99*(2/137). Cyclic C_1028 supplies the holding M=1029 step. Flat-supported laws cannot equal finite-beta Wilson Gibbs measures: flat configurations have measure 1 under the former and measure <1 (indeed 0 for continuous SU(2)) under the latter, so total variation distance is positive at every beta.

## 4. Critical K=210/238 Ritz thresholds and one-sidedness

Using the certified rational Ritz upper bounds and exact integer fixed-point lower bounds for exp(-y) (odd 101-term alternating Taylor sums, exact range reduction, exact comparison with a rational delta upper bound), the certified values are:

| dataset | B_lb/delta_ub at beta=1 | Omega lower bound | certified failure beta on 1e-5 grid | boundary ratios pass/fail |
|---|---:|---:|---:|---|
| K=238, a=6/5 | 684.827802 | 6.528 | 8839/100000 = 0.08839 | 1.000304707 / 0.999908351 |
| K=210, a=6/5 | 671.583488 | 6.509 | 8842/100000 = 0.08842 | - |
| K=210, a=1 | 680.315562 | 6.52256 | 8825/100000 = 0.08825 | 1.000409887 / 0.999963977 |

At beta=883/10000 the K=238 (a=6/5) ratio is 0.996545712<1, while K=210 (a=1) gives 1.002394136>1. Hence K=238 improves the beta=1 allowance but not the all-beta threshold; the envelope uses K=238 at beta=1 and K=210 (a=1) for the threshold. For any fixed finite-dimensional trial space the Ritz eigenvalues satisfy lambda_j>=E_j, giving 0<=B_K(beta)<=theta(beta). Above the crossing B_K>delta certifies failure; below it B_K<delta is compatible with both theta<=delta and theta>delta, so the interval (0,beta_K) carries no information from that trial space. The certified thresholds lie below beta=0.21, outside the proved transfer domain of the holonomy-sector conditional theorems.

## 5. No-go for actual-Wilson promotion

No valid implication from the phase-boundary separators plus the K=210/238 local-chart failure to an actual 4D SU(2) Wilson obstruction follows: (i) the separators are flat-supported pure-link laws, not Wilson Gibbs measures; (ii) the Ritz failure applies to the flat-chart constant-mode operator and is one-sided, with compact-quotient transfer below beta=0.21 still open; (iii) the finite-group orbit-count threshold and the beta threshold have no common variable; (iv) abstract positive-spectrum models with the same reduced-domain failure can satisfy or fail (B_tun). The exact missing inputs are a comparison/identification theta_actual(beta)>=theta_cl(beta) with compact-quotient control below 0.21 and a nonzero-mode/holonomy oscillation bound below 6.528 (or the scaled allowance), or a Wilson-specific realization of the flat defect. Actual 4D SU(2) Wilson remains OPEN.

## 6. Reproducibility

All checks are pure Python 3 standard library, exact rational/integer arithmetic, deterministic, and log 50 PASS / 0 FAIL.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
