# Certified symbolic and interval bundle for the moving-CFN residual identity, sharpened C_v, B uniqueness, and saturated transients

**Scope.** Exact algebra, rigorous rational-interval arithmetic, finite-horizon certificates, and stated difference-equation/model-class checks. Nothing here is an actual 4D SU(2) Wilson theorem: the actual-Wilson step-homogeneity/coboundary hypotheses, `B_eff` comparison, transient constancy, literal L10/E1, and mass gap remain open.

This bundle accompanies the literal-L10/moving-CFN line (centered-feedback normal form `v_{k+1}=v_k-A-B/v_k+e_k`, `|e_k|<=C_v v_k^{-2}(1+log v_k)^M`) and makes five computational claims machine-checkable. Run `python3 certify.py` to regenerate `certificates.json`, verify it, and execute 18 corruption controls; run `python3 verify_cert.py certificates.json` for an independent from-scratch verification pass. Expected: 21 PASS / 0 FAIL and `VERIFY PASS`.

## 1. Universal residual identity (exact polynomial certificate)

With `v=u+a/u`, `up=u-beta`, `beta=A+c/u+r`, `ap=a+c-B+theta`,
`e = vp-v+A+B/v`, `vp=up+ap/up`, and
`rhs = -r + theta/up + (c+a-B)*beta/(u*up) - B*a/(u^2*v)`.
Put `Nup=u^2-A*u-c-r*u`, `Nv=u^2+a` and clear the common denominator `D=u*Nup*Nv`. The numerator of `e-rhs` is the polynomial
```
(Nup^2+ap*u^2)*Nv - Nup*Nv^2 + A*u*Nup*Nv + B*u^2*Nup
 + r*u*Nup*Nv - theta*u^2*Nv - (c+a-B)*(A*u+c+r*u)*Nv + B*a*Nup,
```
which expands to the zero polynomial over Q[u,A,B,c,a,r,theta]. The verifier rebuilds the sparse polynomial independently and checks four exact rational witness tuples, including signed terms. This proves the moving-CFN residual identity everywhere denominators are nonzero.

## 2. Sharpened C_v dominance (orthant certificate)

Let `b=|B|` and `z=2^M>0`. On the orthant `A,b,C_c,C_a,C_r,C_theta >= 0`,
```
C_v^old - C_v^new
 = (56/3) A b + (56/3) A C_c + (56/3) A C_a
   + (152/27) b C_a + (20/9) z C_r + (112/9) z C_theta,
```
where
`C_v^old = 4[6A(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_theta)]` and
`C_v^new = (16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]`.
Every coefficient is positive and every monomial nonnegative on the orthant, so `0 < C_v^new <= C_v^old` for non-trivial data. This is a safe bound comparison, not optimality. For the exact 8-step alternating example `A=2/5, B=1/16, C_c=13/80, C_a=1/10, C_r=C_theta=0, M=0, U*=100`: `C_v^new=478/675≈0.708148 < C_v^old=317/100`, the domain and step margin hold, and `max |e_k|v_k^2≈0.0403325 <= 478/675` exactly over Q.

## 3. B uniqueness (exact algebra and finite-horizon certificate)

For an exact bounded moving coboundary `a_{k+1}(F_k delta)-a_k(delta)=c_k(delta)-B` at `delta=0` (`F_k(0)=0`), summing gives `a_N(0)-a_0(0)=sum_{k<N}(c_k(0)-B)`; boundedness for `B,B'` gives `N|B-B'| <= M(B)+M(B')` for every `N`, hence `B=B'`. With tolerance `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M` and `Lip(d)<=2L_a`, subtracting two coboundaries gives
`N|B-B'| <= 2C_a + 2C_theta sum u_k^{-1}(1+log u_k)^M + 2L_a C_psi sum u_k^{-1}`; along exact shooting with `u_k>=h+(A_L/2)(N-k)` the right side is `2C_a+O((log N)^{M+1})`, so `B=B'`.

Finite certificate for `b_even=4/5, b_odd=3/10`, `M=1/4`: `B=11/20` has exact partial-sum defect `1/4`; intersecting `|sum_{k<N}(b_k-B')|<=1/4` for `N=1..52` gives `[11/20, 577/1040]`, width `1/208=2M/52`, shrinking to the unique `B=11/20`.

## 4. Saturated B_eff=B_L transient (exact model-class certificate)

For `R_{k+1}=R_k/2+1`, `c_2(R)=B_L-2+R`, `R_*=2`, the offsets are `c_{2,k}-B_L=-2^{1-k}` (`-2,-1,-1/2,...`, limit 0). Exactly:
- `inf_beta sup_{k>=0}|-2^{1-k}-beta|=1`, attained at `beta=-1`. A four-piece linear certificate establishes the lower bound: `|beta|>=2` on `(-inf,-2]`, `|beta|>=1` on `[-2,-1]`, `|beta+2|>=1` on `[-1,0]`, `|beta+2|>=2` on `[0,inf)`; at `beta=-1` the largest distance is 1.
- `sum_{k<N}2^{1-k}=4(1-2^{-N})<4`, limit 4. If `u_k>=h`, then `sum_{k<N}|c_{2,k}-B_L|/u_k <= (1/h)*4(1-2^{-N}) < 4/h` (at `h=50`, `<0.08`), and `4/h` is sharp as `h` and `N` grow. Normal-form two-sided pinning survives, while pointwise raw-coordinate `(E1)` fails for every fixed `B` in this model class.

## 5. Rigorous interval enclosures

Exact `Fraction` interval arithmetic uses Machin's formula for pi and the `2 atanh` series for logarithms with explicit geometric remainders (dyadic endpoints at `2^-80`). Certified results:
- `c_G=0.37151100668857184...`, `c_*=0.05817389944321123...`, `gamma_2=51/121` exactly, `A_L(3)=0.4081465573235253...`, `B_L(3)=0.06391056080805477...`, `A_L(13)=0.952906917895741...`, `B_L(13)=0.1492131059978967...`.
- Equation `32 ln(1+z)-2z-ln(A_L/4)=0`: `L=3` root has `log10` in `[30.0322424011,30.0322424029]` (reported `30.032242`); `L=13` root in `[29.7934469526,29.7934469544]` (reported `29.793447`). Endpoint signs are strict and `f''=-32/(1+z)^2<0`, `f(0)>0`, `f'(0)=30>0` give uniqueness.
- Equation `32 ln(1+z)-z=0`: root `log10` in `[70.8955908690,70.8955908708]` (reported `70.895591`); `f(0)=0`, `f'(0)=31>0`, strict concavity give uniqueness for `z>0`.
- Barrier sums (`L=13, M=2, C_F=1`): rigorous lower bound `S_lo(1466)=0.25007385922994024... > 1/4`, rigorous upper bound `S_hi(1467)=0.2499715476944378... < 1/4`, confirming the corrected bracket `h_min=1467`.

## 6. Adversarial finite exact test and corruption controls

Sixteen deterministic exact rational tuples satisfying all domain/margin/parameter bounds were evaluated; all satisfy `|e|v^2 <= C_v^new`, with maximum ratio `137763775324399075877961/1019701336568862335360000 ≈ 0.13510208`. This is a finite stress check, not a sharpness proof. The generator mutates a deep copy of the certificate 18 ways (identity term, witness, C_v coefficients/values, uniqueness `B`/`M`, transient minimax/sum/limit, threshold value/interval/bracket, constants, barrier, stress ratio); all 18 are rejected by the verifier. `checks.log` records 21 PASS / 0 FAIL; `verify.log` records `VERIFY PASS`.

## Files

- `CERTIFIED_BUNDLE.md` (this document)
- `certify.py` (generator, verifier call, corruption controls)
- `verify_cert.py` (independent checker)
- `certificates.json` (generated machine-checkable certificate bundle)

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
