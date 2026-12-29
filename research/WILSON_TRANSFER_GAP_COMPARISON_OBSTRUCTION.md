# Obstructions to comparing the actual SU(2) Wilson transfer operator with its exact-gap link kernel

**Scope:** Actual 4D SU(2) Wilson lattice gauge theory on finite periodic spatial tori `Lambda_L^3=(Z/LZ)^3`, `L>=2`, isotropic row-to-row transfer operator `T=D^{1/2}KD^{1/2}` on the gauge-invariant slice, finite coupling `beta>0`; plus an exact finite-state matrix counterexample labelled as a model-class obstruction. No actual-Wilson mass gap, continuum or Clay claim is made.

## Summary

The unweighted link kernel `K` has an explicit volume-uniform gauge-invariant spectrum with girth gap `1-rho_1^{g_L}` (`g_L=min(L,4)`, `rho_1=I_2(beta)/I_1(beta)`). Two natural routes to a volume-uniform lower bound for the actual transfer operator `T=D^{1/2}KD^{1/2}` are obstructed exactly:

1. **Loewner/congruence comparison is vacuous beyond an explicit volume threshold.** Since `D(U)=exp(beta P(U))` with `P in [-N_p,N_p]` and `N_p=3L^3`, one has `e^{-beta N_p}K <= T <= e^{beta N_p}K`. The resulting lower bound on the additive gap is `gamma_dir(T) >= 1 - e^{2beta N_p} rho_1^{g_L}`, which is nonpositive once `e^{-2beta N_p} < rho_1^{g_L}`, equivalently `6beta L^3 > g_L log(1/rho_1)`. For every fixed `beta>0`, there is a finite threshold `L_*(beta)` beyond which this comparison gives no positive lower bound. Exact rational Bessel-series enclosures and exact alternating-series bounds for `e^{-x}` certify `L_*(beta)=42, 8, 3, 2, 2` at `beta=1/10000, 1/100, 1/10, 1/2, 1`. Moreover `osc(log D)=2beta N_p=6beta L^3` diverges with `L` at every fixed `beta>0`, so any condition-number or Holley-Stroock-type factor `e^{-6beta L^3}` is volume-decaying.

2. **No dimension-free weight comparison exists (finite-state model-class counterexample).** For every `N>=16`, let
   `K_N = (1/2)I_N + (1/(2N))J_N`,
   a strictly positive symmetric stochastic matrix with exact eigenvalues `1` (simple) and `1/2` (multiplicity `N-1`), hence exact gap `1/2` independent of `N`. Let
   `M_N = diag(1, 1, 1/2, ..., 1/2)`
   on `N` states; it satisfies `1/2 <= M_N <= 1`, `||M_N||=1`, condition number `2`, and `osc(log M_N)=log 2`, all independent of `N`. For `A_N = M_N K_N M_N`:
   - `v=(1,-1,0,...,0)` satisfies `A_N v = (1/2)v` exactly;
   - every vector supported on the last `N-2` coordinates with sum zero is an exact eigenvector with eigenvalue `1/8` (multiplicity `N-3`);
   - the remaining two eigenvalues are the roots of the rational quadratic
     `p_N(x)=x^2-(alpha+gamma)x+(alpha gamma-beta^2)`,
     with `alpha=1/2+1/N`, `gamma=(1/4)(1-1/N)`, `beta^2=(N-2)/(8N^2)`.
   Exact rational evaluation gives `p_N(1/2)<0<p_N(1/2+4/N)` for `N=16,32,64,128,256`, so the top eigenvalue satisfies `1/2 < lambda_0 < 1/2+4/N` and the second eigenvalue is exactly `lambda_1=1/2`. Therefore
     `gap(A_N) = 1 - (1/2)/lambda_0 < 8/(N+8) -> 0`.
   Thus no inequality `gap(MKM) >= F(gap(K), condition number(M), ||M||)` with `F>0` independent of the state-space dimension can hold, even for strictly positive symmetric `K` and strictly positive diagonal `M` of fixed condition number `2`.

**Consequence.** A proof of a weak-coupling volume-uniform lower bound for the actual Wilson transfer operator cannot come from a black-box Poincare/log-Sobolev comparison of `T` to `K` using only the exact `K` gap and pointwise/oscillation/condition-number bounds of `D`. It must use the specific single-well flat-stratum structure of the spatial Wilson action `E_3`. For the actual weight, additionally `M=exp(-beta E_3/2)` has minimum `exp(-beta N_p)` and oscillation `6beta L^3`, both volume-unfavourable.

## Status of the fixed-volume weak-coupling route

The remaining fixed-volume route requires a corrected uniform 3D spatial Laplace/toron-tilt package. The local central quartic-cone calculation is exact: for `Q_0^{(3)}(h)=sum_{mu<nu}|h_mu x h_nu|^2` on `(R^3)^3`,
`int_{|h|<=R} exp(-beta*2L^3 Q_0^{(3)}(h)) dh = 2 pi^4 L^{-6} R beta^{-2} + O_{L,R}(beta^{-9/4})`,
with normal dimension `4`, zero-set volume `8pi^2`; the central spatial-stratum exponent `3L^3-1` equals the regular-stratum exponent `(6L^3-2)/2`. What remains unproved is the uniform regular/central matching at the collinear cone and a flat-stratum Harnack/tilt and toron-marginal control for the transfer ground state. No unconditional fixed-volume weak-coupling collapse theorem is claimed here.

## Verification

A deterministic pure-standard-library exact-arithmetic check script (exact `Fraction`/integer arithmetic, no file or network reads, no floating point deciding inequalities) certifies the Loewner thresholds, the model-class characteristic-polynomial brackets, and the oscillation arithmetic: 84 checks pass, 0 fail, and 3 corruption controls are rejected. A companion exact-arithmetic certificate for the link-kernel girth spectrum and the 3D cone constant has 102 checks pass, 0 fail, and 16 corruption controls rejected.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
