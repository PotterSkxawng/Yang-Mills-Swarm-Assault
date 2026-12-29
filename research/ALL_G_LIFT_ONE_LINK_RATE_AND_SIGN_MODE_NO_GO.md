# All-groups lift frontier: two all-group one-link theorems and exact SU(3)/SO(3) obstruction witnesses

## Summary

For the all-compact-simple-groups lift problem (not on the SU(2) Clay cut), we prove two all-group theorems about the one-link family `p_S(U) ∝ exp(Re Tr(S rho(U)))` and record exact witnesses showing that the SU(2)-fundamental proof chain cannot be transferred verbatim or with uniform constants to other compact simple groups. The pointwise all-group actual-Wilson statement remains OPEN; no actual-Wilson row is promoted and no Clay-level breakthrough is claimed.

## 1. Local one-link smoothing never implies cube BP for any compact simple group (Theorem A)

Let `G` be a compact simple Lie group with a faithful unitary representation `rho` of dimension `D`, and set `phi(U)=Re Tr rho(U)/D` (`|phi|<=1`, mean zero, `sigma^2=∫phi^2>0`). On a 4-torus of side `L`, choose a greedy family `I` of pairwise link-disjoint plaquettes (`|I| >= (2/7)L^4`). For sufficiently small `lambda>0`, define
`d mu_±(U) = Z_±^{-1} exp(± lambda sum_{p in I} phi(U_p)) dHaar(U)`, `rho_L = (mu_+ + mu_-)/2`.
Because no link lies in two selected plaquettes, every single-link conditional density lies in `[e^{-2 lambda}, e^{2 lambda}]` of Haar uniformly in the exterior configuration, and local scores/curvatures are bounded by `lambda Lip(phi)`, `lambda Hess(phi)` independent of `L`. Thus all local one-link/GS1/Peter-Weyl smoothing estimates hold with explicit L-independent constants.

Yet for every fixed `n>=2` and every fixed `varpi>0`, `BP(n,varpi)` fails for all large `L`: for `Z=sum_{p in I} phi(U_p)` and `f=sign(Z)`,
`|rho_L(f)| <= 2 e^{-a^2|I|/8}`, `Var_{rho_L}(f) >= 1 - 4 e^{-a^2|I|/4} >= 1/2`, and `E_n(f) <= 8 n^{-4} L^4 e^{-a^2|I|/16} -> 0` super-exponentially, where `a>0` is the local exponential-tilt mean parameter (`a >= lambda sigma^2/2` for `lambda <= sigma^2/(2e)`). Proof: the selected plaquette variables are i.i.d.; Hoeffding on the two tilted phases gives the exponential tail; resampling a cube of `n^4` links touches at most `6n^4` selected plaquettes, so `sign(Z)` is fixed by the complement except on an exponentially rare event.

This is an explicit gauge-invariant model-class analogue, for every compact simple group, of the SU(N) obstruction Proposition 133(ii) of the Hexagon all-groups preprint, recorded as unproved for general G. It shows local one-link smoothing alone cannot imply the posterior score-covariance bound or coarsest-scale cube BP for any compact simple group. Scope: gauge-invariant model-class measure, not the Wilson measure; does not refute actual-Wilson bounds.

## 2. Exact central one-link Fourier rate for every compact simple group (Theorem B)

Let `G` be compact connected simple of dimension `d_G`, `rho` a faithful irreducible unitary representation of dimension `D`, and use the inner product `-Tr rho(X)rho(Y)`. For `S=rI_D` (`||S||_op=r`) the one-link density `p_{rI}(U) ∝ exp(r Re Tr rho(U))` is central. On every nontrivial irrep `tau` its scalar Fourier multiplier satisfies
`a_tau(r) = 1 - C_2^rho(tau)/(2r) + O_tau(r^{-2})`,
where `-sum_j d tau(X_j)^2 = C_2^rho(tau) I` in an orthonormal basis and `C_2^rho(rho)=d_G/D`. Hence
`q_G(r) >= 1 - lambda_1(G,rho)/(2r) + O(r^{-2})`, `lambda_1(G,rho)=min_{tau != 1} C_2^rho(tau)`.

The proof is a Laplace expansion of the central character integrals at the unique maximizer `U=e`; Hessian nondegeneracy is exact and all odd terms vanish by inversion symmetry. Checked exact coefficients `d_G/(2D)`: SU(2) fundamental `3/4` (matching the exact Bessel ratio `I_2(B)/I_1(B)=1-3/(2B)+...` with `B=2r`), SU(3) `4/3`, SO(3) defining `1/2`, E8 adjoint `1/2`, and `1/2` for every adjoint representation; for SO(3) spin-`l` reps the coefficient is `3/(2(2l+1))->0`, so no faithful-representation-uniform positive rate constant exists. This extends the prior rank-one saturation limit `q_G(r)->1` to an exact rate and gives a hard ceiling `c_G <= lambda_1(G,rho)/2` on any all-group contraction bound `q_G(r) <= 1-c_G/r`. A contraction upper bound remains OPEN.

## 3. Exact obstruction witnesses for the SU(2)-chain transfer (kill certificate)

The SU(2) fundamental chain obtains its coarsest-scale `(H1)` estimates through scalar-staple sums, scalar class-density Bessel multipliers, `X^2=-I/2`, and the sharp quarter `Lambda_{SU(2)}(r)=1/2`. Exact witnesses show these do not transfer to other compact simple groups:

- **SU(3) defining representation:** six unitaries `diag(1,omega^j,omega^{-j})`, `omega^2+omega+1=0`, `j=0..5`, sum to `6E_11` (rank one; `SS^*=36E_11`), so the six-staple sum is not scalar times a group element; the Fourier multiplier is non-scalar; exact unit `X` has `X^2=diag(-1/2,-1/2,0)`. For the sharp quarter, exact integration-by-parts gives `1/6 <= Lambda_{SU(3)}(0) <= 1/4`, while concentration on the stabilizer SU(2) gives `liminf_{r->infty} Lambda_{SU(3)}(r) >= 1/2`; hence any ratio constant needs `C >= 2` and `C=1` fails. The exterior route inequality `w_rho c_G<1` fails: `99/(8 pi^2)>1` (certified by `pi<3.15`).
- **SO(3) defining representation (trivial centre):** three identity and three `diag(1,-1,-1)` elements of SO(3) sum exactly to `diag(6,0,0)` (rank one); the Smith-E centre-twist lower bound is identically `0` because `|Z|=1`, so the SU(2) centre-twist mechanism is vacuous.

Therefore one compact simple group and one SU(2)-chain step with non-uniform/fundamental-representation proof inputs are exhibited: the all-groups lift is KILLED/OBSTRUCTED at verbatim/uniform SU(2)-chain transfer scope, while the SU(2) Clay cut (`B_ex`, 8 leaves) is unaffected and the pointwise all-group actual-Wilson existence/gap statement remains OPEN.

## 4. Verification and scope

Pure Python 3 standard-library checker: exact `Q(omega)` and rational arithmetic; 16-row group-rate table; SU(2)/SU(3)/SO(3) moments and rational `pi`/exponential brackets; 7 corruption-sensitivity controls; `SUMMARY PASS=31 FAIL=0 TOTAL=31`. Model-class and one-link statements are never promoted to actual 4D Wilson theorems; all actual-Wilson targets remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
