# Pinned Gaussian-determinant shift in the SU(2) Wilson plaquette: exact rational `B_eff` residual and non-universality

## Integrator card

- **Exact claims / labels.**
  - **PROVED (exact finite-dimensional identity):** multi-field Gaussian-determinant tail theorem. For covariance `C(A)=H(A)^{-1}` and `E_1(A)=−½ log det H(A)`, the determinant-source contribution to `z_2` is
    `F_2^det(A)=½ Σ_{ij} C_{ij}(A)[E_{1,ij}(A)+E_{1,i}(A)E_{1,j}(A)] + Σ_i E_{1,i}(A) a_i(A)`,
    where `a_i=E_A[V_3(B)B_i]`; the `L/Q` split and `c_2^det=D_2 F_2^det` follow exactly.
  - **PROVED (exact rational computation in a finite local SU(2) Wilson model):** pinned single-plaquette `m²=1` gives `L_det=−653/6144`, `Q_det=967/9216`, `c_2^det=−25/18432`; `m²=1/2` gives `(L,Q,c_2)=(−3541/7776, 2111/3888, 227/2592)`; `m²=2` gives `(−38087/1990656, 20425/995328, 307/221184)`. Pure value `c_2^0=1507/6144` is independently reproduced.
  - **COUNTEREXAMPLE (finite local/model class only, NOT actual 4D Wilson):** the determinant contribution has **no universal sign or vanishing**: it is negative at `m²=1`, positive at `m²=1/2` and at `m²=2`, and its two parts cancel to 1.4% at `m²=1`. In the scalar-contraction cascade `V∞=(I−M0)^{-1}R_G` with `R_G=E_1` and contraction `λ∈[0,1)`, `B_eff(λ)=c_2^0+L_det/(1−λ)+Q_det/(1−λ)^2` is strictly increasing in `t=1/(1−λ)≥1` and satisfies `B_eff(λ)≥281/1152=0.2439236… > 3/20 > B_L(13)>B_L(3)` for every `λ∈[0,1)`. Thus determinant-only feedback cannot cancel to `B_L` in this pinned model.
  - **OPEN:** actual 4D SU(2) Wilson Balaban/Smith `R_G,M0`, actual `B_eff`, `B_eff=B_L`, `(O4c)` unconditional, mass gap. No actual-4D counterexample is constructed.
- **Scope.** Finite local one-plaquette SU(2) Wilson action with a gauge-fixing mass regulator `m²`; exact rational arithmetic. Not Balaban's 4D straight-path block covariance; model numbers are not values of 4D SU(2) Yang-Mills and are not compared as such with `B_L`.
- **Constants checked.** `c_2^0(m²=1)=1507/6144=0.245279947917…`; `L_det=−653/6144`, `O_2-channel=1909/18432`, `V_3O_1-channel=−967/4608`, `Q_det=967/9216`, `c_2^det=−25/18432`; `m²=1/2`: `c_2^det=227/2592`; `m²=2`: `c_2^det=307/221184`; `B_eff(0)=281/1152>3/20`, and inherited certified bracket `149/1000<B_L(13)<3/20`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, no file reads, no network); `checks.log` (`SUMMARY PASS=32 FAIL=0 TOTAL=32`); `table_det_shift.csv`; `table_cascade.csv`.
- **One-line public summary.** Exact rational computation shows the pinned SU(2) Wilson-plaquette Gaussian-determinant contribution to the two-loop block coefficient is regulator-dependent in sign, cancels internally at `m²=1`, and in an exact cascade pushes `B_eff` strictly above `B_L(13)` for every contraction factor in `[0,1)`.
- **Opening exploited.** The Gaussian-determinant source `R_G` in the residual decomposition `B_eff−B_L=(c_2^0−B_L)+L(V∞)+Q(V∞,V∞)`, previously evaluated only in a 0D scalar toy (value `5/4`), together with the exact rational SU(2) plaquette covariance-jet machinery (`c_2^pure=1507/6144`).
- **Ledger item moved.** Pinned Gaussian-determinant `B_eff` exact computation: from no computation/`OPEN` to exact rational computation in the pinned SU(2) plaquette model plus exact `L_det,Q_det,c_2^det` formulas and an explicit `B_eff(λ)>B_L(13)` cascade no-go (model scope); secondary exact-residual item: sign non-universality and no determinant-only cancellation. Actual-Wilson 4D targets remain `OPEN`.

---

## 0. Bottom line

1. The Gaussian determinant `log Z=−½ log det H(A)` is the `g=0` source `R_G` in Smith's activity map; it is not optional and not fixed by gauge invariance or Wick combinatorics. The general exact identity is derived in §1.
2. In the pinned single SU(2) Wilson plaquette with mass regulator `m²=1`, the determinant contribution to the mixed two-derivative coefficient `c_2` is exactly
   `c_2^det = −25/18432 = −0.001356336806… ≠ 0`,
   with linear/quadratic split `L_det=−653/6144=−0.106282552083…` and `Q_det=967/9216=+0.104926215278…`. The two pieces cancel to 98.7%; the residual is negative.
3. Changing the regulator `m²` flips the sign: `c_2^det(m²=1/2)=227/2592=+0.087577160494…>0` and `c_2^det(m²=2)=307/221184=+0.001387984664…>0`. Hence **no universal sign, vanishing, or regulator-independent value** holds for the Gaussian-determinant contribution, even in a gauge-invariant SU(2) Wilson plaquette. The scalar 0D toy also realizes both signs (`+5/4` and `−5/4`).
4. In the exact linear cascade with scalar contraction `λ∈[0,1)` acting on the determinant activity, `B_eff(λ)=c_2^0+L_det/(1−λ)+Q_det/(1−λ)^2`. At `m²=1`, writing `t=1/(1−λ)≥1`,
   `B_eff=1507/6144 − 653 t/6144 + 967 t²/9216`, with derivative `≥−653/6144+2·967/9216=1909/18432>0`; therefore `B_eff(λ)≥B_eff(0)=281/1152=0.243923611111… > 3/20 > B_L(13)>B_L(3)` for **all** `λ∈[0,1)`. Thus the pinned determinant cascade cannot tune `B_eff` down to `B_L`; contraction makes the excess worse, not better.
5. The cubic-vertex channel `E[V_3 O_1]` is load-bearing: omitting it gives a wrong positive number (`427/2048`) at `m²=1` instead of `−25/18432`, because that channel equals `−967/4608`. Any determinant-tail computation using only `E[O_2]+½E[O_1]²` is incomplete.
6. Scope is strictly local/finite. The actual 4D Balaban/Smith `R_G`, `M0`, `B_eff`, `B_eff=B_L`, `(O4c)` and mass gap remain `OPEN`; no claim is made that actual 4D Wilson fails.

---

## 1. Exact multi-field Gaussian-determinant tail theorem (`PROVED`)

Let `A` denote the background link coordinates and `B=(B_1,…,B_N)` the fluctuation coordinates with Gaussian covariance `C(A)=H(A)^{-1}`, where `H(A)` is symmetric positive definite and analytic in `A`. Let
\[
E_1(A):=-\tfrac12\log\det H(A),\qquad
O_A(B):=E_1(A+B)-E_1(A)
=E_{1,i}(A)B_i+\tfrac12E_{1,ij}(A)B_iB_j+O(B^3).
\tag{1.1}
\]
The old-action tail generated by the Gaussian determinant is `O_A(B)`. In the exact order-`g²` functional `z_2(A)=E_A[\mathfrak W_{A,2}+½\mathfrak W_{A,1}²]` with `\mathfrak W_{A,1}=V_{A,3}+O_{A,1}` and `\mathfrak W_{A,2}=V_{A,4}+O_{A,2}`, the contribution of `O_A` is
\[
F_2^{\rm det}(A)=E_A[O_{A,2}+V_{A,3}O_{A,1}+\tfrac12 O_{A,1}²].
\tag{1.2}
\]
This is the exact quadratic tail law with `V_3` and `O_1` (all 23 Wick pairings; `qC,rCC,aaC,avCC,vvCCC` channels). By Wick's theorem,
\[
E_A[O_{A,2}]=\tfrac12 C_{ij}E_{1,ij},\qquad
\tfrac12 E_A[O_{A,1}²]=\tfrac12 C_{ij}E_{1,i}E_{1,j},\qquad
E_A[V_{A,3}O_{A,1}]=E_{1,i}\,a_i,
\tag{1.3}
\]
where
\[
a_i(A):=E_A[V_{A,3}(B)B_i].
\tag{1.4}
\]
Therefore
\[
\boxed{\;F_2^{\rm det}(A)=
\underbrace{\tfrac12 C_{ij}E_{1,ij}+E_{1,i}a_i}_{=:F_{2,L}^{\rm det}(A)}
+\underbrace{\tfrac12 C_{ij}E_{1,i}E_{1,j}}_{=:F_{2,Q}^{\rm det}(A)}\;}
\tag{1.5}
\]
and the determinant contribution to `c_2` is
\[
c_2^{\rm det}=D_2F_2^{\rm det}:=
\sum_{\mu\ne\nu}\sum_x x_\mu x_\nu\,
\partial_{A_\mu^a(0)}\partial_{A_\nu^a(x)}F_2^{\rm det}(A)\big|_{A=0},
\qquad
L_{\rm det}=D_2F_{2,L}^{\rm det},\quad Q_{\rm det}=D_2F_{2,Q}^{\rm det}.
\tag{1.6}
\]
The same formulas hold for a multi-component covariance with both `L` and `Q` given by (1.5); the prior 0D scalar determinant toy is the special case `V_3=0`, `N=1`, `D=C^{-1}`, where `F_2^{\rm det}=½C(E_1''+E_1'^2)`.

**Proof.** Expand (1.1); use `E_A[B_iB_j]=C_{ij}` and the degree-4 Wick moment `E[B_iB_jB_kB_l]=C_{ij}C_{kl}+C_{ik}C_{jl}+C_{il}C_{jk}`. The last term of (1.3) is the definition of `a_i`; no Gaussian computation beyond (1.4) is required. ∎

**0D validation.** For `D=1+A_0²+2A_1²+cA_0A_1`, `C=1/D`, `E_1=−½\log D`, exact rational expansion of `½C(E_{1,00}+E_{1,0}²)` gives `∂_0∂_1F_2^{\rm det}(0)=\frac52 c`; at `c=1/2` this is `5/4` (reproducing the prior toy), at `c=−1/2` it is `−5/4`. The sign of the scalar determinant shift is not fixed.

---

## 2. Pinned SU(2) Wilson plaquette: exact computation (`PROVED` finite model)

Take one SU(2) Wilson plaquette with four links `U_k=\exp(\frac i2\sigma_aY_{k,a})` (`k=0,1,2,3`, `a=1,2,3`; 12 real link coordinates, quaternion algebra with `e_1e_2=−e_3`),
\[
S_W(Y)=1-\tfrac12\operatorname{Re}\operatorname{Tr}(U_0U_1U_2U_3),
\]
background coordinates `A_0=Y_{0,1}` and `A_1=Y_{2,1}` (indices `0` and `6`), mass-regulated fluctuation Hessian
\[
H(A)=\frac{\partial^2 S_W}{\partial Y^2}\Big|_{B=0}+m^2 I_{12},
\]
and `C(A)=H(A)^{-1}`, `E_1(A)=−½\log\det H(A)`. All quantities are evaluated in exact rational jets `D(c,x,y,xy)` in `(A_0,A_1)` with `A_0²=A_1²=0`.

**Method (all exact `Fraction`).**
1. Build `S_W(Y)` as a sparse polynomial of total degree `≤4` in the 12 link coordinates (369 monomials; no linear term). Its Hessian `H(X)` is a `12×12` matrix of polynomials of degree `≤2` in the 12 coordinates (computed by exact monomial differentiation).
2. For fixed rational `m²`, evaluate `H(A)` and `∂_{Y_a}H(A)`, `∂_{Y_a}∂_{Y_b}H(A)` as exact `D` jets. Invert `H(A)` over `D` jets to obtain `C(A)` (validated against an independent 24-jet/Wick background construction; both agree entrywise).
3. Compute `E_{1,i}=−½ tr(C H_i)` and `E_{1,ij}=−½[tr(C H_{ij})−tr(G_iG_j)]`, `G_i=C H_i`, checked symmetric in `(i,j)`.
4. Compute `a_i(A)=E_A[V_{A,3}(B)B_i]` by exact Gaussian moments with covariance `C(A)` (degree-4 Wick recursion; independent implementation of `V_3(A)` with background dual jets), then `L_det,Q_det,c_2^det` from (1.5)-(1.6).
5. Independently reproduce the inherited pure value `c_2^0(m²=1)=1507/6144` from the same exact moments.

**Exact table (`table_det_shift.csv`).**

| `m²` | `L_det` | `Q_det` | `c_2^det=L+Q` | decimal | sign |
|---:|---:|---:|---:|---:|---:|
| `1/2` | `−3541/7776` | `2111/3888` | `227/2592` | `+0.087577160494` | `+` |
| `1` | `−653/6144` | `967/9216` | `−25/18432` | `−0.001356336806` | `−` |
| `2` | `−38087/1990656` | `20425/995328` | `307/221184` | `+0.001387984664` | `+` |

**Channel decomposition at `m²=1`.**
\[
\underbrace{\tfrac12 C_{ij}E_{1,ij}}_{=F_{2,L}^{\rm det}\text{ Jacobian part}:\,1909/18432}
+\underbrace{E_{1,i}a_i}_{V_3O_1\text{ channel}:\,-967/4608}
=\underbrace{L_{\rm det}}_{-653/6144},\qquad
\underbrace{\tfrac12 C_{ij}E_{1,i}E_{1,j}}_{Q_{\rm det}:\,967/9216}.
\]
Thus `c_2^det=−25/18432`; the two parts `L` and `Q` cancel to `25/1959≈1.28%`, and the sign is the opposite of the `O_2+O_1²` truncation (`+1909/18432+967/9216=+427/2048`), showing that the cubic-vertex channel is indispensable.

---

## 3. Cascade `B_eff(λ)` and exact no-cancellation (`PROVED` finite model / `COUNTEREXAMPLE` model class)

Identify the one-step determinant source with `R_G=O_E` (its `z_2` functional is `F_2^det`) and take the linear carrying map to be scalar contraction `M_0=λ` on this activity (`0≤λ<1`). Then
\[
V_\infty=(I-M_0)^{-1}R_G=\frac{1}{1-\lambda}R_G,
\qquad
B_{\rm eff}(\lambda)=c_2^0+\frac{L_{\rm det}}{1-\lambda}+\frac{Q_{\rm det}}{(1-\lambda)^2}
=c_2^0+L_{\rm det}t+Q_{\rm det}t^2,
\quad t=\frac1{1-\lambda}\ge1.
\tag{3.1}
\]
For `m²=1`:
\[
B_{\rm eff}(t)=\frac{1507}{6144}-\frac{653}{6144}t+\frac{967}{9216}t^2,\qquad
B_{\rm eff}'(t)=-\frac{653}{6144}+\frac{967}{4608}t\ge \frac{1909}{18432}>0,
\tag{3.2}
\]
and
\[
B_{\rm eff}(1)=\frac{281}{1152}=0.243923611111\ldots>\frac{3}{20}=0.15>B_L(13)>B_L(3),
\tag{3.3}
\]
using the inherited certified bracket `149/1000<B_L(13)<3/20`. Hence
\[
\boxed{\;B_{\rm eff}(\lambda)>\frac{281}{1152}>\frac{3}{20}>B_L(13)>B_L(3)
\quad\text{for every }\lambda\in[0,1).\;}
\tag{3.4}
\]
Exact cascade values (`table_cascade.csv`): `λ=0`: `281/1152≈0.243923611111`; `λ=1/4`: `48125/165888≈0.290105372299`; `λ=1/2`: `8339/18432≈0.452419704861`; `λ=3/4`: `27629/18432≈1.498969184028`; `λ=9/10`: `178331/18432≈9.675075954861`.

**Consequences.**
1. **No universal determinant sign/vanishing (`COUNTEREXAMPLE`, local model class).** `c_2^det` changes sign as the mass regulator moves from `m²=1` to `m²=1/2` or `m²=2`; the 0D toy changes sign with the covariance cross term. Structural gauge invariance, Hermiticity, Wilson positivity and Wick combinatorics do not force `L_det=Q_det=0`, `c_2^det=0`, or a fixed sign.
2. **No determinant-only cancellation to `B_L` in the pinned cascade.** In the `m²=1` model with any contraction `λ∈[0,1)`, `B_eff(λ)` stays strictly above `B_L(13)` and `B_L(3)`; the feedback does not tune the coefficient down to the continuum two-loop value. Small `|c_2^det|` at `m²=1` is an accidental near-cancellation of `L_det` and `Q_det`, not a structural zero.
3. **Residual in the renormalization chain.** For the residual decomposition `B_eff−B_L=(c_2^0−B_L)+L(V∞)+Q(V∞,V∞)` with `V∞=(I−M0)^{-1}R_G`, this is an exact gauge-invariant Wilson realization where `R_G` alone produces nonzero `L,Q` of either sign and where the determinant cascade cannot achieve `B_eff=B_L`. It does **not** compute the actual Balaban/Smith 4D `R_G,M0`; it proves that anything short of an actual 4D determinant/feedback computation (or an exact structural theorem for it) cannot justify `B_eff=B_L` or `B_eff≤B_L`.

---

## 4. Scope and verdict summary

- **Pinned Gaussian-determinant `B_eff` exact computation:** exact weighted determinant-tail identity (1.5) is `PROVED` for arbitrary finite-dimensional analytic Gaussian covariance; the pinned SU(2) Wilson-plaquette `L_det,Q_det,c_2^det` are computed in exact rational arithmetic for `m²∈{1/2,1,2}` (`PROVED`, finite model); sign non-universality and cascade exclusion (3.4) are `COUNTEREXAMPLE` in the stated local/model class. The actual 4D pinned Balaban determinant `R_G,M0` evaluation remains `OPEN`.
- **Exact residual `B_eff−B_L`:** in the local pinned determinant cascade, the exact residual is positive and bounded below by `281/1152−B_L(13)>0.0939` for all `λ∈[0,1)`; no determinant-only cancellation. This sharpens the residual discussion from abstract/0D-toy statements to an exact gauge-invariant SU(2) Wilson local model.
- **Not claimed:** actual 4D SU(2) Wilson `(O4c)` unconditional, actual Balaban `R_G,M0`, actual `B_eff=B_L`, `B_eff≤B_L`, `(SI+)`, history independence, Smith `E`, mass gap, Clay. No actual-4D counterexample. The mass `m²` is an explicit gauge-fixing regulator, not a Balaban block covariance; values are not physical 4D SU(2) numbers and are not compared numerically with `B_L` as if physical.

---

## 5. Reproducibility and audit trail

From this directory:
```sh
python3 checks.py
```
Pure Python 3 standard library, deterministic, no file reads, no network; writes `checks.log` (`SUMMARY PASS=32 FAIL=0 TOTAL=32`, runtime about 39 s), `table_det_shift.csv`, `table_cascade.csv`. Checks include: polynomial degree bounds, 0D determinant toy `±5/4`, exact `E_{1,ij}` symmetry, equality of `C(A)` from two independent background-jet constructions, exact rational `L_det,Q_det,c_2^det` at three masses, independent reproduction of `c_2^0=1507/6144`, sign-change certificate, exact cascade values and the exact certificate `B_eff(λ)≥281/1152>3/20` for all `λ∈[0,1)`.

**Audit note / pitfall.** A computation that keeps only `E[O_2]+½E[O_1]²` and drops `E[V_3O_1]` gives `+427/2048` at `m²=1` instead of the correct `−25/18432`; the dropped channel equals `−967/4608`. All 23 Wick pairings must be retained.

**Dependencies/credits.** Seed method for exact rational SU(2) plaquette covariance jets and pure value `c2^pure=1507/6144`: prior exact-rational plaquette computation (same campaign, credited); scalar determinant toy `5/4`: prior 0D scalar determinant analysis; residual decomposition and linear-source cascade: prior wave residual analysis; base Jacobian/Wick formulas: prior campaign Wick audits. No external unlicensed material copied; no network.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
