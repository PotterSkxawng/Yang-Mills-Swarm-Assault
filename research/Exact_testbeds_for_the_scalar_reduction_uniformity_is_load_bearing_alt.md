# Exact testbeds for the scalar reduction of step-homogeneity: uniformity is load-bearing, alternating contractions reconciled, and rate/forcing frontiers certified

## Integrator card

- **Exact claims and labels.**
  1. **Exact positive testbeds (`PROVED`, rational algebra in explicit model classes).** Two independent finite-dimensional testbeds verify the scalar reduction and its constants: (i) a two-dimensional `Z_3`-periodic tail map `F(delta)=rho R_{90} delta` (`rho=1/2`, rational rotation) with arbitrary time-dependent quadratic state dependence, giving exact `B=8/15`, `M_0=7/30`, `L_c=77/60`, `C_A=M_0+L_c r/(1-rho)=14/5`, exact coboundary `a^*_{k+1}(F delta)-a^*_k(delta)=c_k(delta)-b_k`, exact bounds `|a^*_k|<=L_c r/(1-rho)`, `Lip(a^*_k)<=L_c/(1-rho)`, a five-step exact rational normal-form orbit with `Psi!=0` and `C_v=5104/75`, and attainment of `C_A` and `|a^*_k(r)|=L_c r/(1-rho)`: both bounds are sharp; (ii) a two-site finite-box Gaussian determinant model with log-det expansion coefficient `c_{2,k}(R)=-(1/2)tr Q_k(R)`, period-3 coefficients `b=[-16/15,-37/30,-9/10]`, `ell=[1/60,-1/15,1/10]`, `q=1/40`, exact `B=-16/15`, `M_0=1/6`, `C_A=7/15`, exact coboundary and bounds. State perturbations change `a^*_k` but not `B` or the bounded-partial-sum criterion.
  2. **Sharp model-class counterexamples to any non-uniform reading of "only `b_k=c_{2,k}(R_*^G)` matters" (`COUNTEREXAMPLE`, explicit model classes; `PROVED` obstructions).** With the scalar sequence `b_k=c_k(0)` CONSTANT (bounded partial sums `M_0=0`, `B=0`): (A) non-uniform contraction `F_k(delta)=rho_k delta`, `rho_k=(k+1)/(k+2)` (each step strictly contracting, `sup_k Lip(F_k)=1`), `c_k(delta)=ell delta` admits NO bounded moving primitive for any `B'`; along the orbit `delta_k=delta_0/(k+1)` the effective scalar forcing is harmonic `ell delta_0/(k+1)` with partial sums `ell delta_0 H_N`; (B1) uniform contraction `F(delta)=delta/2` with non-uniform Lipschitz `ell_k=k+1` admits no bounded primitive on the ball (at `delta=1`, `c_k(1)=k+1`), although its orbit partial sums are bounded by `4`; (B2) `ell_k=2^k/(k+1)` produces harmonic orbit drift `1/(k+1)` and no bounded primitive. Hence the uniform contraction bound `sup_k Lip(F_k)<=rho<1` and the uniform Lipschitz bound `sup_k Lip(c_k)<infinity` (with `sup|c_k|<infinity`) are load-bearing in the scalar iff criterion and in the moving-CFN theorem; dropping them invalidates "only `b_k` matters".
  3. **Reconciliation of alternating contractions (`PROVED`, model class + scope correction).** For `F_even(delta)=delta/2`, `F_odd(delta)=delta/4`, fixed affine `c_k(delta)=eta delta`, no stationary linear coordinate exists (`beta_even=-2`, `beta_odd=-4/3`), confirming the inherited stationary-coordinate obstruction; however the bounded moving primitive `beta_even=-12/7`, `beta_odd=-10/7`, `a_k(delta)=beta_k delta` solves the coboundary exactly and yields fixed-`B` moving CFN with `B=0`. The inherited sentence that a fixed `F` is load-bearing is valid only for the stationary coordinate; it is false for moving-coordinate CFN, consistent with the scalar reduction. A prior necessity-table citation of an "adapted `F_k`" model as a failure witness is a mis-citation: that adapted model admits a stationary primitive; Counterexample A supplies the genuine witness for dropping the strict uniform bound.
  4. **Certified rate/forcing frontier table (`PROVED` algebra + `NUMERICAL` displays).** Three scalar frontiers are separated exactly: F1 bounded unweighted partial sums (bounded moving primitive / fixed-`B` CFN), F2 weighted summability (coarse containment/pinning), F3 pointwise `b_k=B` (raw physical `(E1)` with transient centering). Certified: alternating is F1/F2 yes, F3 no; harmonic `1/(k+1)` is F1 no, F2 yes; `(1+log(k+e))^{-alpha}` weighted sum diverges for `alpha=1/2`, is bounded for `alpha=1` (values `1.0638 -> 1.2909` at `N=10^3,16000`, below `1/A+0.5` with `A=1/2`) and `alpha=2`; `alpha=2` unweighted partial sum grows (`779.75` at `N=10^5`). Rate class `C u^{-alpha}(1+log u)^beta` against `u^{-2}(1+log u)^M`: boundary `alpha=1,beta=M` ratio `=1`; `alpha=1,beta=33` ratio `=1+log u=231.26` at `u=10^100`; `alpha=1/2` ratio log10 `=-25.65` at `10^100` but `+81.98` at `10^350`; exact model crossovers `log10 u*=165.2089` (`alpha=1/2,beta=0,M=32`) and `376.0608` (`alpha=3/4,beta=0,M=32`). Coupling-rate integral `int omega(v)/v dv` finite for `omega=(log v)^{-p}`, `p>1`; `p=1` grows like `log log X`; `p=1/2` like `2(sqrt(log X)-1)`. Pinning factor `P=exp(B/(U_*h)+B/A^2)` audited (`L=3`: `1.468013597`; `L=13`: `1.179302013`).
  5. **Actual 4D SU(2) Wilson status (`OPEN`).** Nothing here proves or refutes actual-Wilson `(SI+)`, the scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, its center `B_1`, bounded partial sums/weighted summability, `B_eff<=B_L`/`=B_L`, transient centering, literal L10/`(E1)`, existence, or mass gap. All counterexamples and testbeds are finite-dimensional, local Gaussian-determinant, or abstract model-class statements; none is a 4D Wilson counterexample.
- **Scope:** exact rational cohomology/testbed algebra and model-class obstructions; Decimal/float scans are `NUMERICAL` only.
- **Constants:** `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=c_*/c_G^2=51/121`; `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11 pi^2)`; `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `M=32` route value; model constants as listed above.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (**74 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** Exact rational testbeds verify the scalar reduction and certify that its "only `b_k` matters" equivalence requires uniform contraction and uniform Lipschitz bounds, with explicit model-class counterexamples, alternating-contraction reconciliation, and sharp rate/forcing frontiers.
- **Opening exploited:** the scalar-reduction synthesis (automatic state coboundary, backward-orbit primitive, bounded-partial-sum criterion `B` = Cesaro mean), the weighted-forcing/coupling-rate threshold reports, the moving-CFN constant hierarchy, and the inherited alternating-contraction stationary-coordinate construction; six prior check suites (430 PASS) audited as background.
- **Ledger item moved:** `C12-L3` - sharpened and certified: positive exact testbeds for the scalar reduction, explicit sharp model-class obstructions showing the uniform contraction/Lipschitz clauses are necessary, stationary-vs-moving reconciliation of alternating contractions, and certified rate/forcing frontier decisions. Actual-Wilson `C12-L3` inputs remain `OPEN`.

## 0. Bottom line

1. **The scalar reduction is correct under its stated uniformity hypotheses, and those hypotheses are sharp.** In bounded-Lipschitz classes with a single `rho<1` (`Lip(F_k)<=rho<1`) and `sup_k Lip(c_k)=L_c<infinity`, state dependence is absorbed by the backward-orbit primitive and only `b_k=c_k(0)` matters; exact rational testbeds confirm the cohomology identities and the sharp constants. If either `sup_k Lip(F_k)<1` fails (Counterexample A, fixed dimension and norm, every step strictly contracting) or `sup_k Lip(c_k)<infinity` fails (Counterexamples B1/B2, uniform contraction), the scalar sequence `b_k` can be identically constant while no bounded moving primitive exists and the orbit manufactures harmonic scalar drift. Thus "only `b_k` matters" is not a theorem for merely stepwise-contracting or merely pointwise-Lipschitz maps.
2. **Alternating contractions with uniform Lip constant do admit moving CFN with fixed `B`.** The stationary coordinate indeed fails (reproduced exactly), but the moving primitive `beta_even=-12/7`, `beta_odd=-10/7` solves the coboundary exactly with `B=0`. The inherited "fixed `F` is load-bearing" statement must be read as stationary-coordinate only.
3. **Frontiers are strictly separated and certified.** Bounded partial sums (F1), weighted summability (F2), and pointwise constancy (F3) are distinct; exact rational checks and certified numerical roots locate the sharp boundaries, including the finite-coupling crossover `log10 u*=165.2089` for `alpha=1/2` at `M=32`, showing why finite-`u` checks can mislead.
4. **No toy-to-Wilson promotion.** Every positive identity is finite-dimensional rational algebra; every counterexample is a model-class logical obstruction; all actual-Wilson targets remain `OPEN`/`PROVED-CONDITIONAL` on the named analytic readings and the uncomputed actual scalar sequence.

## 1. Setting and inherited statements

The inherited conditional chain writes, for coupling variable `u_k=g_k^{-2}`, a one-step expansion
```
u_k - u_{k+1} = A_L + c_k(delta_k)/u_k + r_k,      |r_k| <= C_r u_k^{-2}(1+log u_k)^M,
```
with tail coordinate `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `F_k(0)=0`, `Lip(F_k)<=rho<1`, `sup||Psi_k||<=C_psi/u_k`, ball `B_r` closed, `rho r+C_psi/U_*<=r`. A bounded moving primitive for coefficient `B` is a bounded Lipschitz family `a_k:B_r->R` satisfying
```
a_{k+1}(F_k delta + Psi_k(delta)) - a_k(delta) = c_k(delta) - B + theta_k(delta),   |theta_k|<=C_theta u_k^{-1}(1+log u_k)^M.
```
Then `v_k=u_k+a_k(delta_k)/u_k` obeys `v_{k+1}=v_k-A_L-B/v_k+e_k` with explicit `C_v`. The scalar-reduction theorem of the prior synthesis states: for uniformly bounded-Lipschitz `c_k` and uniformly contracting `F_k`, the state-dependent part `c_k(delta)-c_k(0)` always has the bounded backward-orbit primitive
```
a_k^*(delta) = -sum_{n>=0}[ c_{k+n}(F_{k+n-1} o ... o F_k delta) - b_{k+n} ],   b_k=c_k(0),
```
with `a_k^*(0)=0`, `|a_k^*|<=L_c r/(1-rho)`, `Lip(a_k^*)<=L_c/(1-rho)`, and `theta_k^* = a_{k+1}^*(F_k delta+Psi_k(delta))-a_{k+1}^*(F_k delta)` bounded by `(L_c/(1-rho)) C_psi/u_k`; therefore a bounded moving primitive for `(c_k,B)` exists iff the scalar partial sums `sum_{j<N}(b_j-B)` are bounded, with unique `B` = Cesaro mean of `b_k`.

The three scalar frontiers used below are:
- **F1 (unweighted bounded partial sums):** `sup_N |sum_{j<N}(b_j-B)|<infinity`; equivalent to existence of a bounded moving primitive in the uniform bounded-Lipschitz class (hence to fixed-`B` moving CFN).
- **F2 (weighted summability):** `sup_N |sum_{j<N}(b_j-B)/u_j|<infinity` along a normal-form tube (harmonic-convolution criterion `T_N^h(eps)=sum_{m<N}eps_{N-1-m}/(h+A m)`); sufficient for coarse containment/pinning via the forcing comparison, strictly weaker than F1.
- **F3 (pointwise constancy):** `b_k=B` for all `k` (plus Gaussian-orbit transient centering); the strict requirement for literal fixed-coordinate `(E1)` along exact shooting.

## 2. Positive exact testbeds

### 2.1 Two-dimensional `Z_3`-periodic rational-rotation testbed (`PROVED` algebra)

Take `E=R^2` with `||.||_infinity`, `r=1`, `rho=1/2`, `R=[[0,-1],[1,0]]`, `F_k=F(delta)=rho R delta` for all `k` (a uniform contraction, `Lip(F)=rho`), and period-3 rational functions
```
b = (3/10, 4/5, 1/2),
ell_0=(1/3,-1/4), ell_1=(1/2,1/5), ell_2=(-2/5,0),
M_0=[[1/4,1/10],[1/10,-1/8]], M_1=[[-1/5,0],[0,1/6]], M_2=[[1/8,-1/20],[-1/20,1/12]],
c_k(delta) = b_k + ell_k . delta + delta^T M_k delta   (indices mod 3).
```
Because `R^4=I` and `(ell_k,M_k)` has period 3, the backward-orbit series has combined period 12 and sums in closed rational form: with `F^n=rho^n R^n`,
```
a_k^*(delta) = v_k . delta + delta^T S_k delta,
v_k = -(1/(1-rho^12)) sum_{r=0}^{11} rho^r (R^r)^T ell_{k+r},
S_k = -(1/(1-rho^24)) sum_{r=0}^{11} rho^{2r} (R^r)^T M_{k+r} R^r.
```
Exact results (`checks.py` S1):
- `B=mean(b)=8/15`; `alpha_0=0, alpha_1=-7/30, alpha_2=1/30, alpha_3=0`, `M_0=7/30`.
- Polynomial-basis identity `a_{k+1}^*(F delta)-a_k^*(delta)=c_k(delta)-b_k` holds for `k=0,1,2`; also on six rational grid points.
- `L_{c,k}=(77/60, 11/10, 3/4)`, `L_c=77/60`; exact bounds `|a_k^*|<=L_c r/(1-rho)=77/30`, `Lip(a_k^*)<=77/30`; `C_A=M_0+L_c r/(1-rho)=7/30+77/30=84/30=14/5`.
- Perturbing `ell_k,M_k` changes `a_k^*` but leaves `B=8/15` and bounded-partial-sum status unchanged.
- **Sharpness:** in the linear model `c_k(delta)=b_k+L_c delta`, `F(delta)=rho delta`, one has `|a_k^*(r)|=L_c r/(1-rho)=2` and `Lip(a_k^*)=L_c/(1-rho)=2`; with the period-3 `alpha` values above, `|A_1(r)|=|alpha_1-2|=67/30=M_0+2=C_A` exactly. Thus the geometric bound `C_A=M_0+L_c r/(1-rho)` cannot be improved.
- **Exact rational normal-form orbit with nonzero generation `Psi`:** with `A=2/5`, `Psi_k(delta)=(1/(10(k+1)),-1/(20(k+1)))`, `delta_0=(1/5,-1/7)`, `u_0=100`, five exact rational steps of `u_{k+1}=u_k-A-c_k(delta_k)/u_k`, `delta_{k+1}=F delta_k+Psi_k(delta_k)` satisfy the exact residual identity
  `e_k = B(1/v_k-1/u_{k+1}) + (A_k+c_k)(1/u_{k+1}-1/u_k) + theta_k/u_{k+1}`,
  tube comparability `u_k/2<=v_k<=2u_k`, and `|e_k|<=C_v/v_k^2` with `C_v=5104/75`, `max |e_k| v_k^2=2.62915` (exact rationals; `u_5=97.97077433`, `v_5=97.97128441`).

### 2.2 Two-site finite-box Gaussian determinant testbed (`PROVED` algebra)

On a two-site finite box let `Q_k(R)=I+R A+R^2 B+t_k R C` with symmetric rational matrices
```
A=[[1/2,0],[0,-1/3]], B=[[1/5,1/10],[1/10,-1/4]], C=[[1/2,0],[0,1/3]], t=(0,1/5,-1/5).
```
For `Z_k(R;u)=det(u I+Q_k(R))^{-1/2}` the exact truncated Laurent expansion gives
`log Z_k=-log u -(1/2)tr Q_k(R)/u + ...`, hence the `1/u` coefficient is `c_{2,k}(R)=-(1/2)tr Q_k(R)` (verified by exact truncated series `log det(I+tQ)=tr(Q)t+(det Q-(tr Q)^2/2)t^2+...` at three rational `R` for each `k`). Writing `R=2+delta`:
```
b = (-16/15, -37/30, -9/10),   ell = (1/60, -1/15, 1/10),   q = 1/40,
c_k(delta)=b_k+ell_k delta+q delta^2,   F(delta)=delta/2,   rho=1/2.
```
Exact results (`checks.py` S3):
- `B=mean(b)=-16/15`, `M_0=1/6`, `L_c=3/20`, `C_A=7/15`.
- `a_k^*(delta)=v_k delta+s delta^2` with `v=(-1/105, 1/70, -11/105)`, `s=-1/30` satisfies `a_{k+1}^*(rho delta)-a_k^*(delta)=c_k(delta)-b_k` for all `k mod 3`, with `|a_k^*|<=L_c r/(1-rho)=3/10`.
- This is a finite-box determinant realization of arbitrary bounded quadratic state dependence with non-trivial period-3 scalar `b_k` and `B=-16/15`; it confirms the scalar reduction in a second, algebraically independent rational model.

## 3. Sharp necessity of the uniformity clauses

All three statements below are `COUNTEREXAMPLE` in the stated model classes (not 4D Wilson).

### 3.1 Counterexample A: non-uniform contraction, scalar `b_k` constant (`COUNTEREXAMPLE` + proof)

Take `E=R`, `B_r=[-r,r]`, `F_k(delta)=rho_k delta` with `rho_k=(k+1)/(k+2)` (`k>=0`), and `c_k(delta)=b+ell delta` with `b=0`, `ell=1`, `Psi_k=0`. Then:
- Every `F_k` is a strict contraction: `Lip(F_k)=rho_k in [1/2,1)`, `F_k(0)=0`, `sup_k Lip(F_k)=1` (no single `rho<1`). `c_k` is uniformly Lipschitz with `L_c=1` and `sup|c_k|=r<infinity` on `B_r`.
- The scalar sequence is `b_k=c_k(0)=0` for all `k`: bounded partial sums with `M_0=0` and `B=0`.
- **No bounded moving primitive exists for any `B'`.** Evaluate the coboundary at `0`: `a_{k+1}(0)-a_k(0)=b-B'=-B'`; boundedness of `a_k(0)` over `N` forces `B'=0` and `a_k(0)=alpha` constant. Along the orbit from any `delta_0 in B_r`, `delta_k=delta_0/(k+1)` (exact telescoping `prod_{j<N} rho_j=1/(N+1)`), and the coboundary summed over `j<N` gives
  ```
  a_N(delta_N) - a_0(delta_0) = sum_{j=0}^{N-1} ell delta_j = ell delta_0 H_N -> infinity,
  ```
  contradicting `|a_N(delta_N)-a_0(delta_0)|<=2 C_a` for any bound `C_a`. Equivalently, the backward primitive coefficient at `k` is `-ell(k+1) sum_{n>=0}1/(k+n+2)`, divergent.
- The effective scalar forcing along the orbit is `c_k(delta_k)-b=1/(k+1)`, whose partial sums are `H_N` (exact checks: `H_8=2.7179>2`, `H_128=5.4331>4`, `H_256=6.1243>6`). Thus non-uniform contraction manufactures a harmonic scalar drift even with `b_k` identically zero. Note the weighted forcing on a tube, `sum_{k<N}1/((k+1)(h+A(N-k)))`, is `O(log N/N) -> 0` bounded, so this counterexample separates failure of F1 (no bounded moving primitive / fixed-`B` CFN) from survival of F2 containment; it does not by itself force orbit exit.
- **Consequence:** the implication "`b_k` has bounded partial sums => bounded moving primitive" is false without a single uniform `rho<1`; the scalar reduction requires `sup_k Lip(F_k)<=rho<1` (not merely `Lip(F_k)<1` for each `k`).

### 3.2 Counterexamples B1/B2: uniform contraction, non-uniform Lipschitz (`COUNTEREXAMPLE` + proof)

Take `F(delta)=delta/2` (`rho=1/2` uniform) and `c_k(delta)=b+ell_k delta`, `b=0`.

- **B1 (`ell_k=k+1`):** at `delta=1`, `c_k(1)=k+1 -> infinity` while at `delta=0` boundedness forces `B'=0` and `a_k(0)=alpha`; the coboundary at `delta=1` gives `a_{k+1}(1/2)-a_k(1)=k+1`, impossible for bounded `a_k` since `|k+1|<=2C_a`. The formal linear primitive coefficient is `beta_k=-sum_n 2^{-n}(k+n+1)=-2k-4 -> -infinity`. Yet along the orbit `delta_k=2^{-k}` the effective forcing `ell_k delta_k=(k+1)/2^k` is summable with exact partial sums `sum_{k<N}(k+1)/2^k = 4-(N+2)/2^{N-1} < 4` (`S_12=4089/1024`). So B1 is a purely ball-wise obstruction: along this particular orbit the unweighted scalar partial sums are bounded, while no bounded primitive exists on `B_r`.
- **B2 (`ell_k=2^k/(k+1)`):** along the orbit `delta_0=1`, `delta_k=2^{-k}`, so `ell_k delta_k=1/(k+1)` and partial sums are `H_N` (unbounded); at `delta=1`, `c_k(1)=2^k/(k+1)->infinity`, again excluding any bounded primitive. Here non-uniform Lipschitz growth creates harmonic orbit drift directly.
- **Consequence:** `sup_k Lip(c_k)<infinity` is essential in the scalar iff theorem and the moving-CFN theorem; with Counterexample A, both uniformity clauses in the scalar reduction (`sup_k Lip(F_k)<=rho<1`, `sup_k Lip(c_k)<infinity`; also `sup_k sup_{B_r}|c_k|<infinity`) are witnessed as sharp.

### 3.3 Inheritance note / errata against necessity-table citations

The inherited necessity table for the minimal local lemma lists, for dropping uniform fixed-Banach contraction, witnesses including an "adapted `F_k`" example. That adapted example (`F_0=delta/2, F_1=delta/3`, `c_k(delta)=B+(lambda_k-1)delta`) is actually a positive example admitting a stationary primitive `a(delta)=delta`, not a failure witness (mis-citation; minor erratum). The stationary-coordinate failure for alternating contractions is a different, valid statement (Section 4), and Counterexample A supplies the genuine exact witness for dropping `sup_k Lip(F_k)<1`. No proof claim of the campaign is overturned; the bookkeeping of which uniformity clause is witnessed where is sharpened.

## 4. Alternating contractions: stationary failure, moving success (`PROVED` + scope correction)

Take `F_even(delta)=delta/2`, `F_odd(delta)=delta/4` (`Lip(F_k)<=1/2` uniformly), `c_k(delta)=eta delta` (`eta=1`, `B_*=0`, `R_*=0`), so `b_k=c_k(0)=0` is constant with `B=0`. The inherited stationary-coordinate obstruction is exact: a linear stationary `A(delta)=beta delta` requires `beta(1/2)-beta=1` (`beta=-2`) and `beta(1/4)-beta=1` (`beta=-4/3`), a contradiction (`A(delta/2)=A(delta/4)` forces `A` constant on rays, incompatible with `eta delta !=0`).

However, the moving-coordinate primitive is time-dependent and works exactly: set `a_{2m}(delta)=beta_0 delta`, `a_{2m+1}(delta)=beta_1 delta` with
```
beta_0 = -12/7,   beta_1 = -10/7.
```
Check both parities: `beta_1 (1/2) - beta_0 = -5/7 + 12/7 = 1` and `beta_0 (1/4) - beta_1 = -3/7 + 10/7 = 1`. Thus `a_{k+1}(F_k delta)-a_k(delta)=eta delta=c_k(delta)-B` exactly with `sup_k Lip(a_k)=12/7` (on `r=1`, `C_a=12/7`). The orbit is `1,1/2,1/8,1/16,1/64,1/128,...`. Therefore fixed-`B` moving CFN holds with `B=0`, and the scalar reduction (allowing time-dependent uniformly contracting `F_k`) is verified on the exact inherited model.

**Scope correction (`ERRATUM`/clarification):** the sentence in the inherited alternating-contraction report that "`(M2)` cannot be weakened to 'each step is a contraction with a uniform Lip constant'; a fixed `F` is load-bearing" is true only for the **stationary** coordinate class. For the **moving** coordinate CFN theorem it is false; the explicit periodic primitive above gives a counterexample to the sentence as written. The stationary conclusion and the non-existence of a fixed continuous `A` remain valid.

## 5. Rate/forcing frontiers (`PROVED` algebra + `NUMERICAL` audits)

### 5.1 Three strictly separated frontiers

For scalar sequence `b_k=B+eps_k`, the model computations (`checks.py` S7, reference tube `h=10`, `A=1/2`; weighted sum `T_N=sum_{m<N}eps_{N-1-m}/(h+A m)`) give:

| sequence `eps_k` | F1 bounded partial sums? | F2 weighted sum bounded? | F3 pointwise? | Evidence |
|---|---|---|---|---|
| alternating `(-1)^k/10` | yes (`<=1/10`) | yes (`max|T_N|=0.005115` for `N<=10^4`) | no (log10 residual ratio `23.3489` at `u=10^100,M=32`) | exact rational + Decimal |
| harmonic `1/(k+1)` | no (`H_8=2.7179,H_128=5.4331,H_256=6.1243`) | yes (`T_1000=0.02244`, `T_10000=0.00320`, decreasing/bounded) | no | exact rational + float |
| `(1+log(k+e))^{-1/2}` | no (terms `~1/log k`, partial sums diverge) | no (`T_1000=2.8963`, `T_16000=4.1602` growing) | no | float scan |
| `(1+log(k+e))^{-1}` | no (partial sums `~N/log N`) | yes (`T_1000=1.0638`, `T_16000=1.2909`, below split bound `1/A+0.5=2.5`) | no | float scan |
| `(1+log(k+e))^{-2}` | no (partial sum `779.75` at `N=10^5` vs `log N=11.51`) | yes (`T_1000=0.1458`, `T_16000=0.1249`) | no | float scan |
| `k^{-2}` | yes | yes | no | analytic/exact (`alpha>1`) |
| block drift `+-1` on doubling blocks | no (exact partial sums `4,8,16,...`) | fails/terminal drift (inherited) | no | exact rational |

The strict implication chain is `F3 => F1` (on the same constant `B`) `=> F2 =>` containment/pinning (`B<=B_L` or `=B_L` via the barrier), with all reverse arrows separated by the table in model classes. Note F2 for `alpha=1` is bounded (slowly approaching `1/A=2` at the tested scales); it is not zero or `c/A` at this normalization, and the finite values are `NUMERICAL`.

### 5.2 Sharp pointwise rate frontier `C u^{-alpha}(1+log u)^beta` and finite-coupling crossover

The excess over `A+B/u` from a coefficient defect `C u^{-alpha}(1+log u)^beta` divided by `u` is `C u^{-alpha-1}(1+log u)^beta`; comparing with target `C_r u^{-2}(1+log u)^M` gives ratio `(C/C_r) u^{1-alpha}(1+log u)^{beta-M}`. Exact Decimal evaluations at `M=32`, `C=C_r=1`:
- `alpha=1, beta=32`: ratio `=1` (exact boundary, absorbed);
- `alpha=1, beta=33`: ratio `=1+log u=231.258509` at `u=10^100` (`log10=2.3641`), diverges;
- `alpha=1/2, beta=0`: ratio log10 `=-25.6511` at `u=10^100` (still absorbed!) but `+81.98` at `u=10^350` (fails); finite-u checks can mislead;
- fixed-step `alpha=0`, `eps=2^{-10}`: `log10` ratio `21.3386` at `u=10^100`, `M=32`;
- exact crossover roots of `(1-alpha)y = (M-beta) log(1+y)`, `y=log u`: `alpha=1/2,beta=0,M=32` gives `y*=380.407590`, `log10 u*=165.2089`; `alpha=3/4` gives `y*=865.911996`, `log10 u*=376.0608` (residuals `<1e-62`). These are exact root enclosures of the model ratio, not gauge thresholds.

### 5.3 Forcing/coupling-rate integral and pinning constant audit

For `omega(v)=(log v)^{-p}`, `int_e^X omega(v)/v dv` equals `((log X)^{1-p}-1)/(1-p)` for `p!=1` and `log log X` for `p=1`: at `log10 X=10,40`, values are `p=2: 0.956571 -> 0.989142637952` (bounded, approaching 1), `p=1: 3.1366 -> 4.5229` (diverges), `p=1/2: 7.5971 -> 17.1941` (diverges). Thus `p>1` is the sharp coarse integrability threshold and `p=1` is the logarithmic boundary, consistent with the weighted forcing criterion. The inherited pinning factor `P=exp(B/(U_* h)+B/A^2)` is audited at `U_*=5,h=50`: `P=1.468013597` (`L=3`), `P=1.179302013` (`L=13`), matching reported values.

## 6. Reproducibility and exact checks

From the slot directory, pure Python 3 stdlib, deterministic, reads no files:
```
python3 checks.py > checks.log 2>&1
tail -1 checks.log     # SUMMARY PASS=74 FAIL=0
```
Section coverage: S0 constants/ratios and inherited `P`; S1 `R^2` exact testbed, bounds, sharpness, scalar-sequence witnesses; S2 exact five-step rational normal-form orbit with `Psi!=0`, exact residual identity and `C_v=5104/75`; S3 two-site determinant testbed and exact coboundary; S4 alternating contractions stationary-vs-moving reconciliation; S5 Counterexample A (non-uniform contraction); S6 Counterexamples B1/B2 (non-uniform Lipschitz); S7 frontier scans, rate/crossover roots, integral closed forms, `P` audit; S8 corruption/negative tests (correct residual zero; corrupted `ell_k` and `b_k` detected; controls). Exact Fraction identities are `PROVED` algebra; Decimal/float displays are `NUMERICAL`.

## 7. Scope audit, overclaim flags, and remaining OPEN items

- **Actual-Wilson targets untouched and `OPEN`:** actual 4D SU(2) Wilson `(SI+)`/`(SI+)_as^{32}`/bounded moving coboundary, the scalar sequence `b_k^0=c_{2,k}^0(R_*^G)` and its center `B_1`, bounded partial sums/weighted summability for Wilson, `B_eff<=B_L`/`=B_L`, Gaussian-orbit transient centering for literal `(E1)`, named Smith/Balaban readings and print verification, `E`, `(I1),(I2)`, UV transfer, existence, and mass gap. No statement in this report is an actual-Wilson counterexample, top-tier/a candidate result, or continuum theorem.
- **Toy-to-Wilson overclaim flags:**
  1. Counterexamples A/B1/B2 are finite-dimensional scalar/`R^2` models; they show logical non-implications among abstract hypotheses, not any Wilson behavior.
  2. The finite-box determinant testbed is a two-site rational algebra testbed, not a 4D lattice gauge determinant or Balaban determinant.
  3. The crossing values `log10 u*=165.2089`/`376.0608` are roots of a model ratio `u^{1-alpha}/(1+log u)^M`; they are not physical coupling thresholds.
  4. The alternating-contraction reconciliation concerns the moving coordinate theorem only; it does not show a stationary coordinate exists (it does not) and does not touch actual-Wilson dynamics.
  5. Regularity bookkeeping correction for `C12-L3`: "only `b_k` matters" must always be stated with uniform contraction `sup_k Lip(F_k)<=rho<1` and uniform Lipschitz `sup_k Lip(c_k)<infinity` (plus bounded `c_k`); the seeds' necessity table should reference Counterexample A for the strict `rho<1` bound and should not cite the adapted-`F_k` positive example as a failure witness. The inherited alternating-contraction sentence "fixed `F` is load-bearing" should be scoped to stationary coordinates.

## 8. Credits

External inputs are inherited background only and none closes L10, C12-L3, or the mass gap: Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979 (CC-BY-4.0; unrefereed, conditional, Hypothesis 10.16 open); Balaban 1982/1984-88 RG papers DOIs `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit or mass gap); Shoal issues #8/#11 (verification context); Alpoge-Sussman (no licence; cite only); Goldstein-Guevara 3D QED3 (Apache-2.0) and 3D SU(2) comparator papers (CC-BY-4.0) are adjacent-dimension context only. No unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
