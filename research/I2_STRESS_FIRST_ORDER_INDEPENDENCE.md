# The First-Order Weight-6 Channel Does Not Control the kappa<2 Boundary: Continuous SO(4) Multiplicity, Explicit Stress Coefficient, and an Order-Zero Weight-7 Witness

**Scope.** Four-dimensional SU(2) Wilson lattice gauge theory and the exact finite channel algebra around the stress-tensor Ward/increment-birth input. This note proves finite representation-theoretic, exact-tensor and exact-rational statements: a character-free continuous SO(4) computation of the first-order weight-6 channel multiplicity, an exact polynomial-jet recomputation of its explicit stress-channel coefficient, an explicit witness for the order-zero weight-7 channel, and a closed-form theorem showing that the exact boundary kappa<2 is invariant under removal of any subset of first-order channels. It proves or refutes no actual-Wilson analytic estimate, OPE coefficient, coincident subtraction, Ward identity, reconstruction, mass gap, or Clay problem; the actual Wilson increment-birth input remains open.

## 1. Summary of results

1. **Continuous SO(4) route to the weight-6 multiplicity (exact finite theorem).** With SO(4) = SU(2)_L x SU(2)_R and Clebsch-Gordan tensor-product/symmetric-square rules only (no character averaging over the 384-element lattice hyperoctahedral group B4), the actual weight-6 dictionary decomposes as V_6 = Lambda^3(L^2) (+) (L^2 (x) J_4) (+) Sym^2(DF), dimensions 20+270+210 = 500, and
   Hom_{SO(4)}(Sym^m R^4 (x) R^4 (x) V_4, V_6) = (0, 234, 0, 569, 0, 677) for m = 0..5.
   In particular the first-order (m=1) multiplicity is 234 > 0. An independent B4 character control reproduces the actual multiplicity 889 = 36+473+380, the bosonic over-count 1048 = 36+632+380 (dictionary dimension 590), and the ambient over-count 1373 = 36+632+705 (dictionary dimension 780). Only 889 is the actual B4 multiplicity; only 234 is the actual SO(4) multiplicity computed here. (The O(4) value 120 is quoted from earlier work and not recomputed here.)

2. **Exact first-order stress coefficient (exact integer jet computation).** From the defining su(2) invariant tensors (the metric delta and the structure constants f = epsilon) an exact sparse-polynomial jet engine computes the gauge-invariant weight-6 two-tensor
   A_{mu nu} = O_{mu nu} - O_{nu mu},   O_{mu nu} = sum_{rho,sigma} <F_{mu rho}, D_nu D_sigma F_{rho sigma}>,
   on an explicit integer linear connection witness. The result is the anti-vector (40, -399, -251, -61, 106, 124), so **A_01 = 40**. The exactly B4-equivariant channel map Phi(T (x) Phi) = tr(Phi) * sum_{a<b} (T_ab - T_ba) A_ab satisfies **Phi(T_01 = 1, g) = 6 * 40 = 240 != 0** for the invariant frame metric g = I_6 (tr g = 6). Both A and the generic map Phi are B4-equivariant over all 384 signed permutations. On the constant-curvature witness the scalar words give C_6(F_0) = 6, A_4(F_0) = 3, B(F_0) = 6.

3. **Explicit order-zero weight-7 channel witness (explicit exact witness).** On a sparse integer jet with F_01 = e_0, F_12 = e_1, F_02 = e_2 and D_0 F_01 = 2 e_0 (all other derivative components zero), the gauge-invariant weight-7 vector word
   Q_mu = sum_{nu,rho,sigma} < D_mu F_{nu rho}, [F_{nu sigma}, F_{rho sigma}] >
   evaluates to **Q = (-4, 0, 0, 0) != 0** and is B4-equivariant as a vector over all 384 signed permutations. A second independent contraction W3_mu = sum <D_nu F_{mu rho}, [F_{nu sigma}, F_{rho sigma}]> gives (-2, 0, 0, 0). The channel map Psi(T (x) Phi) = (sum_mu T_mu Q_mu) tr(Phi) from R^4 (x) V_4 to V_7 satisfies Psi(e_0, I_6) = 6 * (-4) = -24 != 0, so Hom_{B4}(R^4 (x) V_4, V_7) >= 1: the parity-allowed order-zero (m=0, w=7, d=7) channel genuinely exists in the actual dictionary.

4. **Boundary theorem (exact algebraic identity).** With s_j = a L^j, a = L^{-N}, weight floor s_j^{-kappa} and damping a^theta, the order-aware exact geometric sum gives
   sigma_m(w,d; kappa, theta) = max(7 - w - theta, 7 - m - d + kappa - theta),
   with a critical logarithm iff m+d = w+kappa and per-step tolerance kappa + eta <= m+d-5+theta. After exact subtraction of the channels {0,4,5}, the retained parity-truncated channels are m=0 odd d>=7, m=1 even d>=6, m=2 odd d>=7, and
   sigma_fixed(kappa, theta) = max(1, kappa) - theta,   eta_max = min(1, 2 - max(1, kappa)),
   so at theta = 0 the exact fixed-eta threshold is **kappa < 2** (not kappa < 1; kappa < 1 is only a sufficient subrange of the stale formula that dropped the Taylor order m). The stale formula is refuted at kappa = 3/2: for (m=1, w=6, d=6), raw = 64^N (64/3)(1 - 4^{-N}) and sigma = 3/2 < 2 (stale value 5/2); at kappa = 1 the same channel is the critical log raw = 16 N a^{-1}, and a^2 raw = 16N/16^N = (1, 1/8, 3/256) for N = 1,2,3 tends to 0.

5. **First-order-independence theorem for the boundary (exact algebraic identity).** After exact {0,4,5} subtraction, remove **any subset R of first-order (m=1) channels**: then
   sigma_fixed^R(kappa, 0) = max(1, kappa) if at least one m=1 channel remains, and sigma_fixed^R(kappa, 0) = kappa if all m=1 channels are removed.
   In both cases sigma_fixed^R < 2 if and only if kappa < 2, and the per-step tolerance minimum T_min = min(m+d-5) = 2 is still attained by the order-zero (m=0, w=7, d=7) channel, so the eta window (0, min(1, 2-kappa)] is unchanged. Removing d_C = 6 alone is the special case R = {6} (power-neutral). No cancellation or subtraction of first-order channels can move the exact boundary kappa < 2: it is controlled by the order-zero d = 7 channel. Only removing both (m=0, d=7) and (m=1, d=6) raises the tolerance to T_min = 4, i.e. the ceiling to kappa < 4. After removing all channels d <= M the sharp tolerance is q_min(M) = M - 4 (M even), M - 3 (M odd) for M >= 5; staircase window widths are 2, not 1.

6. **Verdict on the first-order d_C = 6 requirement.** The actual first-order d_C = 6 channel is nonzero (multiplicity 889 under B4, 234 under SO(4), explicit channel value 240), and the ambient 1373 / bosonic 1048 are not actual multiplicities. Moreover, by result 5, even a hypothetical dynamical vanishing of the first-order d_C = 6 coefficient would be power-neutral and could not remove the boundary requirement. The actual four-dimensional SU(2) Wilson increment-birth bound (IB), equivalently the residual R_nu-frame OPE with exact coincident subtraction of all d_C <= 5 channels and post-subtraction exponent sigma < 2 (floor kappa < 2), remains open; the minimal missing analytic lemma is that residual-frame OPE-and-subtraction bound, with sufficient input set {extended joining-scale OPE, coincident subtraction, floor kappa < 2}. No actual-Wilson counterexample is known or claimed.

## 2. The SO(4) Clebsch-Gordan route

Notation: (a,b) denotes the SU(2)_L x SU(2)_R irrep of spins (a/2, b/2), dimension (a+1)(b+1); R^4 = (1,1). Tensor products use (a,b) (x) (c,d) = sum_{e=|a-c|, step 2}^{a+c} sum_{f=|b-d|, step 2}^{b+d} (e,f). For a single SU(2) spin a, Sym^2(a) consists of a' in {0,2,...,2a} with a' congruent to 2a modulo 4, and Alt^2(a) consists of the remaining a'; for an external product, Sym^2(A (x) B) = Sym^2 A (x) Sym^2 B + Alt^2 A (x) Alt^2 B and Alt^2(A (x) B) = Sym^2 A (x) Alt^2 B + Alt^2 A (x) Sym^2 B. Sym^m R^4 = sum_{k=0}^{floor(m/2)} (m-2k, m-2k).

| Object | Definition from the defining tensors | SO(4) decomposition | dim |
|---|---|---|---:|
| L^2 = Lambda^2 R^4 | antisymmetric curvature two-forms | (2,0)+(0,2) | 6 |
| V_4 = Sym^2(L^2) | gauge-invariant weight-4 scalars | 2(0,0)+(2,2)+(4,0)+(0,4) | 21 |
| DF = (R^4 (x) L^2)/Lambda^3 R^4 | covariant derivative letters D F modulo Bianchi | (3,1)+(1,3)+(1,1) | 20 |
| J_4 = S_(3,1)R^4 | Sym^3 R^4 (x) R^4 minus Sym^4 R^4; equals Lambda^2 Sym^2 R^4; the differentiated-Bianchi relation space has rank 15 in the 60-dimensional space Sym^2 R^4 (x) L^2 | (2,0)+(0,2)+(2,2)+(2,4)+(4,2) | 45 |
| Lambda^3(L^2) | three-curvature single-trace sector | 2(0,0)+2(2,2) | 20 |
| Sym^2(DF) | two weight-3 letters | computed in the certificate | 210 |
| **V_6** | Lambda^3(L^2) (+) (L^2 (x) J_4) (+) Sym^2(DF) | 7(0,0)+3(0,2)+4(0,4)+3(2,0)+14(2,2)+5(2,4)+2(2,6)+4(4,0)+5(4,2)+3(4,4)+2(6,2) | **500** |
| V6big | Lambda^3(L^2) (+) (L^2 (x) (Sym^2 R^4 (x) L^2)) (+) (DF (x) DF) | ambient over-space | 780 |
| V6bos | Lambda^3(L^2) (+) (L^2 (x) (Sym^2 R^4 (x) L^2)) (+) Sym^2(DF) | bosonic over-space | 590 |

Multiplicities are exact integer sums Hom(A,B) = sum_lambda m_A(lambda) m_B(lambda):

| m | Hom_{SO(4)}(Sym^m R^4 (x) R^4 (x) V_4, V_6) | remark |
|---:|---:|---|
| 0 | 0 | order-zero d=6 vanishes under SO(4) as well |
| 1 | **234** | 22 (Lambda^3 L^2) + 114 (L^2 (x) J_4) + 98 (Sym^2 DF) |
| 2 | 0 | central parity |
| 3 | 569 | consistency with earlier exact table |
| 4 | 0 | central parity |
| 5 | 677 | consistency with earlier exact table |

Controls: Hom_{SO(4)}(R^4 (x) V_4, V_6) = 0; Hom_{SO(4)}(R^4 (x) V_4, V_5) = 28 (the B4 count is 53); Hom_{SO(4)}(S_1, 1) = 3; Hom_{SO(4)}(S_1, V6big) = 403. The independent B4 character control gives Hom_{B4}(S_m, V_6) = (0, 889, 0, 4413) for m = 0..3, Hom_{B4}(S_m, V6big) = (0, 1373, 0, 6841), Hom_{B4}(S_m, V6bos) = (0, 1048, 0, 5202), m=1 sectors 36 + 473 + 380 = 889 and ambient sectors 36 + 632 + 705 = 1373, plus Hom_{B4}(S_1,V_4) = 40, Hom_{B4}(S_1,1) = 3, Hom_{B4}(S_1,L^2) = 11, Hom_{B4}(S_1,V_5) = 0, Hom_{B4}(S_0,V_6) = 0, Hom_{B4}(S_0,V_5) = 53.

## 3. Exact first-order stress-channel witness

The connection is the exact sparse polynomial A_mu(x) = sum_i x_i M[mu][i] with the integer matrix

    M[0] = [(-1, 3, 0), (-2,-3,-2), (-3, 0,-2), (-3,-2, 1)]
    M[1] = [(-3,-2, 2), ( 1,-2,-3), ( 2, 2,-3), ( 1, 1, 1)]
    M[2] = [(-2, 0,-1), ( 3,-2, 1), (-1,-1, 1), (-2,-3,-2)]
    M[3] = [( 2, 1,-1), (-3,-2,-1), (-3, 3, 3), ( 0, 1, 0)]

with F_{mu nu} = d_mu A_nu - d_nu A_mu + [A_mu, A_nu] and D_mu X = d_mu X + [A_mu, X], using exact multi-variable polynomials in four variables with Z^3 coefficients. Y_rho = sum_sigma D_sigma F_{rho sigma}, O_{mu nu} = sum_rho <F_{mu rho}(0), (D_nu Y_rho)(0)>. The exact output is

    O = [[-153, 103, 113, 30], [63, -366, -218, 10], [512, -157, -307, -55], [281, -96, -179, 20]],

and A_{mu nu} = O_{mu nu} - O_{nu mu} has anti-vector

    (A_01, A_02, A_03, A_12, A_13, A_23) = (40, -399, -251, -61, 106, 124),   A_01 = 40.

A closed-form evaluation derived independently from F(x) = F_0 + sum_{i,j} x_i x_j [M_{rho i}, M_{sigma j}] reproduces the same anti-vector, and A is B4-equivariant over all 384 signed permutation matrices. For T in Sym^1 R^4 (x) R^4 and Phi in V_4 = Sym^2(L^2) (a symmetric 6x6 matrix in the Lambda^2 R^4 basis), with O_6(R)_{ab,ij} = R_{ai} R_{bj} - R_{bi} R_{aj}, the map

    Phi(T (x) Phi) = tr(Phi) * sum_{a<b} (T_ab - T_ba) A_ab

is B4-equivariant (checked on a generic integer pair (T, Phi) over all 384 elements, value 321360) and satisfies Phi(T_01 = 1, g) = 6 * 40 = 240 != 0 for g = I_6. Hence the first-order d_C = 6 channel is not removed by B4/parity/letter identities, and the explicit channel coefficient is 240 (equivalently A_01 = 40). On the constant-curvature witness F_01 = (1,0,0), F_12 = (0,1,0), F_02 = (0,0,-1) the scalar words C_6 = sum <F_{mn}, [F_{nr}, F_{rm}]>, A_4 = (1/2) sum <F_{mn}, F_{mn}>, B = sum <F_{mn}, [F_{nk}, F_{km}]> take the exact values 6, 3, 6.

## 4. Explicit order-zero weight-7 channel witness

Take the sparse integer connection A_mu(x) = sum_i x_i P[mu][i] + delta_{mu,1} x_0^2 e_0 with P[1][0] = e_0, P[2][1] = e_1, P[2][0] = e_2 and all other P[mu][i] = 0. The exact jet has F_01 = e_0, F_12 = e_1, F_02 = e_2 (all other components skew-symmetric or zero) and D_0 F_01 = 2 e_0, D_0 F_10 = -2 e_0, with every other D_lambda F_{mu nu} = 0.

For the gauge-invariant weight-7 local polynomial valued in R^4,

    Q_mu = sum_{nu,rho,sigma} < D_mu F_{nu rho}, [F_{nu sigma}, F_{rho sigma}] >,

only (mu,nu,rho) = (0,0,1), (0,1,0) contribute, and [F_{0 sigma}, F_{1 sigma}] at sigma = 2 equals [e_2, e_1] = -e_0. Therefore

    Q_0 = (2 e_0).(-e_0) + (-2 e_0).(e_0) = -4,   Q_1 = Q_2 = Q_3 = 0,   Q = (-4,0,0,0) != 0.

The second independent contraction W3_mu = sum_{nu,rho,sigma} <D_nu F_{mu rho}, [F_{nu sigma}, F_{rho sigma}]> evaluates to (-2,0,0,0). Both words are B4-equivariant as vectors over all 384 signed permutations. The channel map Psi(T (x) Phi) = (sum_mu T_mu Q_mu) tr(Phi) : R^4 (x) V_4 -> V_7 is B4-equivariant and nonzero, with Psi(e_0, I_6) = 6 * (-4) = -24. Hence the order-zero (m=0, w=7, d=7) channel exists in the actual dictionary.

## 5. Channel envelope, boundary and first-order independence

With a = L^{-N}, s_j = a L^j (j = 0,...,N-1), weight floor s_j^{-kappa} and damping a^theta, the exact geometric evaluation of the order-m Taylor term gives

    Raw_m = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa},
    sum_j s_j^p = N (p=0),   (1 - a^p)/(L^p - 1) (p != 0),
    sigma_m(w,d; kappa, theta) = max(7 - w - theta, 7 - m - d + kappa - theta),

critical logarithm iff m+d = w+kappa, and per-step tolerance kappa + eta <= m+d-5+theta. After exact subtraction of {0,4,5} the retained parity-truncated channels are (m=0, w=7, odd d>=7), (m=1, w=6, even d>=6), (m=2, w=7, odd d>=7). At theta = 0:

- (0,7,7): sigma = max(0,kappa) = kappa, tolerance T = 2;
- (1,6,6): sigma = max(1,kappa), tolerance T = 2;
- (1,6,d>=8): sigma = max(1, kappa+6-d) <= max(1, kappa-2), T = d-4 >= 4;
- (0,7,d>=9): sigma = max(0, kappa+7-d) <= max(0, kappa-2), T = d-5 >= 4;
- (2,7,d>=7): sigma = max(0, kappa+5-d) <= max(0, kappa-2), T = d-3 >= 4.

Thus sigma_fixed(kappa,0) = max(1,kappa), so sigma_fixed < 2 iff kappa < 2; at general theta, sigma_fixed(kappa,theta) = max(1,kappa) - theta and the ceiling is kappa < 2+theta; eta_max = min(1, 2-max(1,kappa)) is positive iff kappa < 2.

**First-order-independence theorem.** Let R be any subset of the first-order (m=1) channels removed after the {0,4,5} subtraction. If at least one m=1 channel remains (at dimension d* >= 6), it contributes sigma_1 = max(1, kappa+6-d*) >= 1 while the order-zero (0,7,7) channel contributes kappa; every other retained channel has sigma <= max(1,kappa). Hence sigma_fixed^R = max(1,kappa). If all m=1 channels are removed, sigma_fixed^R = max(kappa, max(0,kappa-2)) = kappa. In both cases sigma_fixed^R < 2 iff kappa < 2, and the tolerance minimum T_min = 2 is attained by (0,7,7), so eta_max is unchanged.

Consequences: (i) removing the first-order d_C = 6 channel alone is power-neutral; (ii) removing all first-order channels lowers the raw exponent to kappa but keeps the exact threshold kappa < 2 via the order-zero d = 7 channel; (iii) no first-order channel can move the boundary; (iv) only removing (0,7,7) changes the tolerance, and if (1,6,6) is retained the tolerance remains 2, so raising the ceiling to kappa < 4 requires removing both d = 7 and d = 6. After removing all channels d <= M the exact tolerance is q_min(M) = M - 4 for even M and M - 3 for odd M (M >= 5), giving window widths of 2.

**Stale-boundary adjudication.** The formula sigma = 1+kappa with threshold kappa < 1 arises by dropping the Taylor order m and evaluating at an order-zero d = 6 channel that is absent (Hom_{B4}(R^4 (x) V_4, V_6) = 0). For the actual first-order channel (m=1, w=6, d=6): at kappa = 3/2, p = -1/2 and raw = 64^N (64/3)(1-4^{-N}), so a^{3/2} raw = (64/3)(1-4^{-N}) is bounded and sigma = 3/2 < 2 (the stale formula gives 5/2); at kappa = 1, p = 0 and raw = 16 N a^{-1}, so a^2 raw = 16N/16^N equals (1, 1/8, 3/256) at N = 1,2,3 and tends to 0. The exact boundary is sigma_fixed(kappa,theta) = max(1,kappa) - theta with threshold kappa < 2+theta (kappa < 2 at theta = 0); kappa < 1 is only sufficient.

## 6. Verification

All statements are verified by a deterministic pure-Python standard-library certificate using exact integers and rational arithmetic only (no floats, no file reads). The certificate covers: the defining su(2) tensor identities; the SO(4) Clebsch-Gordan dictionary and multiplicities; the independent B4 character control; the polynomial-jet stress witness; the sparse-jet order-zero weight-7 witness with B4 equivariance over all 384 signed permutations; 972 exact geometric-sum cases with 16^p evaluated exactly as 2^{4p}; the boundary grid kappa in {0,1/4,...,4}; all eight removal subsets of first-order channels {6,8,10}; the minimal subtraction set {0,4,5}; the adaptive frontier M = 5..12; the stale-boundary witnesses; and corruption/endpoint controls. Every check passes (49 of 49), with zero failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
