# Sharp Boundary Certificates for Finite-Data Obstructions and the Curvature Endpoint

**Status labels:** exact finite-matrix and single-plaquette moment counterexamples/certificates (model class); one exact finite-volume finite-coupling curvature statement for 4D SU(2) Wilson lattice gauge theory; endpoint linear-algebra checks. Actual 4D SU(2) Wilson existence, mass gap, the continuum limit, and the Clay problem remain `OPEN`. No model or finite-volume statement below is promoted to an actual Wilson continuum or mass-gap theorem.

**One-line summary:** Explicit rational positive matrix pairs at trace boundary dimensions K=4,5, an exact Q(sqrt5) four-point Gauss moment witness, and the closed Bakry-Emery failure endpoint beta=1/3 sharpen the boundary cases of the cross-framework synthesis.

## 1. Explicit rational positive trace pairs at K=4 and K=5

For a finite positive trace-class transfer matrix with ordered eigenvalues, the mass gap is `-log(lambda_2/lambda_1)`. Prior sharp-boundary work proved that `K` traces leave the gap undetermined at minimal dimension `K+1`, with explicit rational entrywise-positive symmetric pairs for `K=1,2,3`. We extend the explicit rational certificates to `K=4` and `K=5`.

**Construction.** For each spectrum take a rational skew-symmetric 5x5 or 6x6 matrix `S` with entries of denominator at most 50 (listed in the companion check script), form the rational orthogonal Cayley transform `Q=(I-S)(I+S)^{-1}`, and set `M=Q diag(D) Q^T`. Exact arithmetic verifies `Q^T Q=I`, `M` symmetric rational with eigenvalues `D` (hence positive definite), and every entry of `M` strictly positive.

- **K=4:** spectra `D_A=(1,5,9,17,18)` and `D_B=(2,3,11,15,19)`. Both have `Tr^1..Tr^4 = (50, 720, 11600, 195684)`; `Tr^5` is `3371600` (A) vs `3396800` (B), difference `-25200`. The gaps are `log(18/17)=0.0571584138...` and `log(19/15)=0.2363887781...` (strict order certified by `18*15=270 < 323=19*17`). Minimum entries are `0.352941...` (A) and `0.637248...` (B). Newton elementary symmetric values `e_1..e_4=(50,890,6700,19629)` agree.
- **K=5:** spectra `D_A=(1,6,7,17,18,23)` and `D_B=(2,3,11,13,21,22)`. Both have `Tr^1..Tr^5 = (72, 1228, 23472, 472036, 9770352)`; `Tr^6` is `206349988` (A) vs `205745188` (B), difference `+604800`. Gaps are `log(23/18)=0.2451224580...` and `log(22/21)=0.0465200156...` (strict order certified by `23*21=483 > 396=22*18`). Minimum entries are `0.446996...` (A) and `0.403197...` (B). Newton `e_1..e_5=(72,1978,25824,162073,433752)` agree.

At dimension `K+1`, the `(K+1)`-th trace determines the full characteristic polynomial by Newton identities, so the obstruction disappears; the first differing trace is explicitly recorded above. This is a finite-matrix model-class statement.

## 2. Exact Q(sqrt5) four-point Gauss loop-moment witness at N=7

Let `t=chi_{1/2}(U) in [-2,2]`. Haar pushes to the semicircle law with even moments `m_{2k}=Catalan(k)`; the loop polynomials are `P_n(t)=2T_n(t/2)`. With `phi=(1+sqrt5)/2`, define the positive four-atom measure
`nu_4 = u(delta_phi + delta_{-phi}) + v(delta_{1/phi} + delta_{-1/phi})`, `u=(5-sqrt5)/20`, `v=(5+sqrt5)/20`.
Both weights are positive (`25>5`), `2u+2v=1`, and the four nodes are distinct in `[-2,2]`. Exact `Q(sqrt5)` arithmetic gives moments `m_0,m_2,m_4,m_6,m_8 = 1,1,2,5,13` (Haar `m_8=14`). Evaluating the Chebyshev loop polynomials exactly gives `W_1..W_7 = 0,-1,0,0,0,0,0` matching Haar, and `W_8(nu_4)=-1` against `W_8(Haar)=0`, mismatch exactly `-1`. This is the `r=4` case of the general theorem that the `r`-point Gauss quadrature measure matches `W_1..W_{2r-1}` and differs at `W_{2r}` by `-1`.

The minimal atom count for matching `W_1..W_N` is `r_N=ceil((N+1)/2)`; at `N=7` this is `r_7=4` (verified for `N=1..12`), and `nu_4` attains it. This is a single-plaquette moment model-class statement.

## 3. Closed Bakry-Emery failure endpoint beta=1/3 for finite-volume 4D SU(2) Wilson

Fix one link `e`, set all other links to `I`, and put `U_e(t)=-I exp(tA)` with `A in su(2)`, `|A|=1`, `A^2=-I`. Then `tr U_e(t)=-2 cos t`; each of the six plaquettes containing `e` has holonomy `U_e(t)` or its conjugate, so the restricted action is
`V(t)=6 beta (1 + cos t)`, with `V(0)=12 beta`, `V'(0)=0`, `V''(0)=-6 beta`.
On the unit round `S^3=SU(2)` with the canonical bi-invariant metric, `Ric=2g`. At `L=-I` the one-plaquette Hessian is `Hess V_p(A)=-beta|A|^2`; all six incident plaquettes sum to `-6 beta|A|^2`, hence
`(Ric + Hess V_beta)(A,A) = (2-6 beta)|A|^2` for every one-link tangent `A`.

- At `beta=1/3`, `(Ric+Hess)(A,A)=0` for every nonzero one-link `A`. For every `rho>0`, `0 < rho|A|^2`, so `Ric+Hess >= rho g` fails. Thus `CD(rho,infinity)` fails for every `rho>0` already at `beta=1/3`, and the positive-curvature failure set is the closed half-line `[1/3,infinity)`; any `beta` admitting `CD(rho,infinity)` with some `rho>0` lies in `[0,1/3)`.
- `CD(0,infinity)` (nonnegative curvature) still holds linkwise at `beta=1/3`. The global sufficient bound `rho_beta=2-30 beta` gives `1/8` at `beta=1/16`, `0` at `beta=1/15`, `-1/7` at `beta=1/14`. The exact full-CD critical coupling therefore satisfies `1/15 <= beta_CD <= 1/3`, with the endpoint `1/3` excluded from the positive-`rho` regime.
- This is an exact finite-volume actual 4D SU(2) Wilson lattice statement on every periodic torus `L>=2` with canonical product metric. It is a method-class obstruction to canonical-metric Bakry-Emery curvature certificates; it does not address continuum existence, mass gap, quotient or gauge-fixed metrics, or the Clay statement.

## 4. Schur-complement endpoint boundaries

For the scalar class `T=[[s(1+c), sqrt(c s d)],[sqrt(c s d), d]]` with normalized coupling `c`, the sharp relative-gap bound is `rho_min(c)=2 sqrt(c(1+c))-2c`, attained iff `d=s(1+c)`.

- `c=0`: at `d=s`, `T=I_2` has non-simple top eigenvalue and gap `0`, while the claimed `1-c` bound is `1`; `rho_min(0)=0`.
- `c=1/3`: `T=[[4/3,2/3],[2/3,4/3]]` has eigenvalues `2, 2/3`, gap `2/3 = 1-c = epsilon` (exact equality).
- `c=9/16`: `T=[[25/16,15/16],[15/16,25/16]]` has eigenvalues `5/2, 5/8`, gap `3/4 = rho_min(9/16)`.
- In the saturated class, `rho_min(c) >= 1-c` iff `4c(1+c) >= (1+c)^2` iff `c >= 1/3`.
- At the `epsilon=2/3` threshold, the hypothesis `0 <= C <= (1-epsilon)S = (1/3)S` still permits `C=0`; with `S=[1]`, `D=[1]`, `B=0`, `T=I_2` has gap `0 < epsilon delta_S = 2/3`. The `2x2` witness `T=[[101/100,1/10],[1/10,1]]` also satisfies `C=1/100 <= (1/3)S` with `p(3/2)=47/200>0` and `3/2 > trace/2`, giving `lambda_+ < 3/2` and gap `< 5/9 < 2/3`.

## 5. Scope and limitations

- Sections 1, 2, and 4 are exact finite-matrix, single-plaquette moment, and finite-dimensional linear-algebra results. Section 3 is an exact finite-volume actual 4D SU(2) Wilson statement for the canonical product metric.
- No result here proves or refutes actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, or the Clay problem; those remain `OPEN`.
- The companion check script is deterministic pure Python 3 standard library, exact `Fraction` and exact `Q(sqrt5)` arithmetic, no file reads and no network. Its logged transcript ends `SUMMARY PASS=71 FAIL=0`, exit 0.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
