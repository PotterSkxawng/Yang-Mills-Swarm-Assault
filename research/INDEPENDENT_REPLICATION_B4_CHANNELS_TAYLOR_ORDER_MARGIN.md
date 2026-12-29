# Independent replication and referee report: weight-6 B4 channels, Taylor-order OPE margin, and weighted-floor/norm repairs

**Abstract.** An independent from-scratch exact-arithmetic replication confirms the finite representation-theory core of the weighted OPE / Ward / reconstruction campaign: the ambient weight-6 channel multiplicity is `1373` in dimension `780`, the actual dictionary has dimension `500` with exact first-order multiplicity `889 = 36 + 473 + 380`, and the order-zero dimension-6 channel vanishes while the `d_C=5` multiplicity is `53`. It also confirms the corrected Taylor-order channel theorem: with Taylor order `m` restored, `sigma_m(w,d;kappa,theta)=max(7-w-theta, 7-m-d+kappa-theta)`, the per-step `(IB_eta)` tolerance is `kappa+eta<=m+d-5+theta`, and after fixed `{0,4,5}` subtraction the actual full Ward source has `sigma_fixed(kappa)=max(1,kappa)`, so the exact weight-floor threshold is `kappa<2`, not `kappa<1`. Several earlier reports retain the superseded `sigma=1+kappa`, `kappa<1` constant; an explicit `kappa=1` counterexample (`a^2 raw -> 0`, `sigma=1`) and the corrected replacement are given. Independent referee checks also confirm the finite/abstract centered mixed weighted-norm theorem, tower-floor constant repair, quantile-floor criterion, upper-bound-only counterexample, Gaussian-determinant retraction, and single-plaquette density formula. Every actual 4D SU(2) Wilson analytic input remains OPEN; this is finite representation theory, exact rational algebra, and finite/abstract probability, not an actual-Wilson theorem or mass-gap proof.

## 1. Independent B4 replication

All 384 signed permutation matrices were constructed literally; power traces were checked against literal matrix powers on all 384 elements; characters were built from exact integer formulas and Hom multiplicities evaluated as exact averages `(1/384) sum_g chi_A(g) chi_X(g)`. No author code was imported.

Reproduced exactly:
- `dim R4=4`, `dim L2=6`, `dim V4=21`, `dim V5=120`, `dim DF20=20`, `dim Lambda^3(L2)=20`, `dim V6big=780`.
- `Hom_{B4}(Sym^m R4 x R4, V4)=(0,3,0,12,0,31,0)` and `Hom(...,L2)=(0,1,0,3,0,8,0)` for `m=0..6`.
- Order-zero residual-frame selection: `Hom_{B4}(R4 x V4, V6big)=0`, `Hom(R4 x V4,V4)=0`, `Hom(R4 x V4,V5)=53`, and actual `Hom(R4 x V4,V6)=0`.
- Ambient first-order table `Hom_{B4}(Sym^m R4 x R4 x V4, V6big)=(0,1373,0,6841,0,19142,0,40998,0)` for `m=0..8`.
- Frame/quotient controls: `DF84=R4 x Sym^2(L2)` has `Hom(Sym^m R4 x R4, DF84)=(3,0,22,0,71,0)` and `Hom(...,V5/DF84)=(0,0,4,0,18,0)` on `m=0..5`; `Hom(R4,Q=36)=0`.
- `dim Lambda^2(L2)=6` is irreducible (`<chi,chi>=1`); `C6` on the explicit constant curvature `F01=(1,0,0), F12=(0,1,0), F02=(0,0,-1)` equals `6`.

Enlarged-ambient robustness: replacing `Sym^2 R4` by full `R4 x R4` or `Lambda^3 L2` by `Sym^3 L2` preserves order-zero vanishing but changes first-order ambient multiplicities (`1753`, `1435`), confirming that quoted multiplicities are ambient-dependent and that only an actual dictionary quotient settles the actual value.

## 2. Actual weight-6 dictionary quotient

The 16 differentiated-Bianchi relation vectors
`R_{d;abc}=S_{da} x F_{bc}+S_{db} x F_{ca}+S_{dc} x F_{ab}` in `Sym^2 R4 x L2` (dimension `60`) were constructed explicitly. Exact rational RREF gives rank `15`. Explicit `10 x 10` `Sym^2 R4` and `6 x 6` `L2` B4 actions were built; their traces matched the character formulas on all 384 elements; the 15-dimensional relation subspace was verified B4-invariant; and the quotient trace `tr_W(g)-tr_R(g)` equals the Schur character `h3*h1-h4` for all 384 elements. This independently certifies `J4=S_(3,1)R4` (`dim 45`), the bosonic quotient `V6bos=Lambda^3(L2) + [L2 x Sym^2R4 x L2] + Sym^2(L3)` (`dim 590`), and the actual dictionary
`V6 = Lambda^3(L2) + [L2 x J4] + Sym^2(L3)`, `dim V6 = 20+270+210 = 500`.

Hom tables for `S_m=Sym^m R4 x R4 x V4`, `m=0..8`:
- ambient `V6big` (dim `780`): `(0,1373,0,6841,0,19142,0,40998,0)`;
- bosonic `V6bos` (dim `590`): `(0,1048,0,5202,0,14534,0,31102,0)`;
- actual `V6` (dim `500`): `(0,889,0,4413,0,12326,0,26374,0)`.

At `m=1`, `V6big=36+632+705=1373`, `V6bos=36+632+380=1048`, `V6=36+473+380=889`; kernel excess `1373-889=484=159+325`; module kernel `780-500=280=90+190` with `L2 x R15` (dim `90`) and `Lambda^2(L3)` (dim `190`). Trivial multiplicities: `mult_1(V6)=6`, `mult_1(V6big)=7`; `Hom(S1,1)=3`, `Hom(S1,V4)=40`, `Hom(S1,V5)=0`.

Degree-5 subtraction scope: `V5=L2 x DF` (`dim 120`), total-derivative subspace `TDF=R4 x V4` (`dim 84`), quotient `Q=V5/TDF` (`dim 36`). Exact averages give `Hom(R4,V5)=Hom(R4,TDF)=3`, `Hom(R4,Q)=0`, and `Hom_{B4}(Sym^m R4 x R4,Q)=(0,0,4,0,18,0,48,0,100)` for `m=0..8`, closed form `r(r+1)^2` at `m=2r`; exact `d_C=5` subtraction must include the `Q` sector and cannot be reduced to total derivatives.

**Adjudication.** `1373` is ambient only and does not by itself prove a nonzero actual map because `V6` is a quotient of `V6big`; the actual value `889` is nonzero and closes that inference gap. Conversely, order-zero vanishing on the ambient `V6big` does imply vanishing on the actual quotient, consistent with actual `Hom(R4 x V4,V6)=0`.

## 3. Corrected Taylor-order channel margin

Let `a=L^{-N}`, `s_j=a L^j=L^{j-N}`, `j=0..N-1`, and let `m in {0,1,2}` be the Taylor order in Smith's FT1 representation. The exact step bound is
`B_j^(m)(w,d) <= C beta_N a^{w-5} L^m s_j^{m+d-w} (log)^P`.
A weight floor `w_j>=c s_j^kappa` multiplies by `s_j^{-kappa}` and damping `a^theta` by `a^theta`; dividing by the Ward prefactor `beta_N a^2` gives raw factor
`R_m = a^{w-7+theta} L^m sum_j s_j^{m+d-w-kappa}`.
With `p=m+d-w-kappa`, `sum_j s_j^p = N` if `p=0` and `(1-a^p)/(L^p-1)` if `p!=0`; hence
`sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)`.
The previously used formula `max(7-w-theta,7-d+kappa-theta)` is the `m=0` specialization only; at `m=1,w=6,d=6` it wrongly gives `1+kappa` instead of `max(1,kappa)` (e.g. `kappa=3/2`: new `3/2`, old `5/2`).

**Per-step `(IB_eta)` tolerance.** The ratio to the `(IB_eta)` right side is
`Q_j = L^m a^{w-6-theta} s_j^{m+d-w+1-kappa-eta} q_j^{-1}`, `q_j>=1`;
it is uniformly bounded iff `w>=6` and `kappa+eta <= m+d-5+theta`. For the actual first-order `(m=1,w=6,d=6)` channel the threshold is `kappa+eta<=2`; for the forbidden order-zero `(m=0,w=7,d=6)` profile it would be `<=1`.

**First-order channels at every even dimension.** In `su(2)` represented by imaginary quaternions, on the constant curvature `F01=(1,0,0), F12=(0,1,0), F02=(0,0,-1)`, let `A=sum_{i,j} F_{ij}F_{ij}` (weight 4) and `B=sum_{i,j,k} F_{ij}F_{jk}F_{ki}` (weight 6); exact quaternion arithmetic gives `A=B=-6`. Thus `tr(A^k)=(-6)^k!=0` covers every weight `4k`, and `tr(B A^k)=(-6)^{k+1}!=0` covers every weight `6+4k`, i.e. all even `d>=6`. Composing with `Hom_{B4}(S1,1)=3` gives `dim Hom_{B4}(S1,V_d)>=3` for every even `d>=6`.

**Fixed `{0,4,5}` subtraction.** Retained channels are: `m=0,w=7`, odd `d>=7`, `sigma_0=max(0,7-d+kappa)` with maximum `max(0,kappa)` at `d=7`; `m=1,w=6`, even `d>=6`, `sigma_1=max(1,6-d+kappa)` with maximum `max(1,kappa)` at `d=6`; `m=2,w=7`, odd `d>=7`, `sigma_2<=max(0,kappa-1)`. Therefore
`sigma_fixed(kappa) = max(1,kappa)` for all `kappa>=0`, and `sigma_fixed<2` iff `kappa<2`.
Removing/subtracting `d_C=6` alone leaves `sigma=max(1,kappa)` (because `m=1,d>=8` still supplies `1` and `m=0,d=7` supplies `kappa`); only cancelling the whole `m=1` Taylor order lowers `sigma` to `kappa` (`0` with a critical logarithm at `kappa=0`). Exact `(IB_eta)` window: `(0,1)` for `0<=kappa<=1`; for `1<kappa<2`, `(0,2-kappa]` if the net log power `Q<=0` and `(0,2-kappa)` if `Q>0`; equivalently `eta_max=min(1,2-max(1,kappa))`. Adaptive per-step frontier for subtraction through `M>=5`: `q_min(M)=M-4` (`M` even), `M-3` (`M` odd), e.g. `q_min(5)=q_min(6)=2`, `q_min(7)=q_min(8)=4`.

**Stale-constant erratum.** Earlier reports retain `sigma=1+kappa`, exact threshold `kappa<1` (and one states a `kappa=1` boundary failure with `a^2 raw>=1`). At `m=1,w=6,d=6,kappa=1` the exact raw factor is `a^{-1} L N` (critical logarithm); `a^2 raw = a L N -> 0`, contradicting `>=1`, and `sigma=1`, not `2`. Those lines are superseded: the exact fixed-subtraction threshold is `kappa<2`; `kappa<1` remains sufficient only. Correspondingly the quantile-floor threshold is `kappa_eff(eps)<2` for `sigma<2` (not `<1` as an "iff"; `<1` is sufficient only).

## 4. Referee checks of weighted-norm, tower-floor, quantile, Gaussian, and plaquette results

**Centered mixed weighted `L^1 -> L^p(w)` norm (finite probability space, `#atoms>=2`).** For centered `h` (`E h=0`) with conditional atom averages `g_A`, `sum_A p_A g_A=0` and `||h||_1 >= sum_A p_A|g_A|` with equality for atom-constant signs; the positive/negative simplex optimization of convex `x^p` (or linear `p=1`) gives, with `a_A=w_A p_A^{1-p}` sorted `a_(1)>=a_(2)>=...`:
- `p=1`: `C=(w_(1)+w_(2))/2`;
- `1<p<inf`: `C^p=2^{-p}(a_(1)+a_(2))`;
- `p=inf`: `C=(1/2)max_A w_A/p_A`.
Brute-force exact rational checks reproduce uniform-3 `C^2=3/2` at `g=(1,-1,0)`, lopsided `(9/10,1/10)` `C^2=25/9` at `g=(1,-9)`, `p=1` two-atom `(1,3)` value `2`, and `p=inf` value `3`. Centered floor phase diagram: `p=1`: `f<=C0`; `1<p<inf`: `f<=2^p C0^p/(p_min^{1-p}+p_second^{1-p})`; `p=inf`: `f<=2 C0 p_min`.

**Tower-floor constant.** With `q_{j,N}=E[p_N|F_j]=p_j CP_{j,N}`, the minimal terminal-normalized constant is `C_min=max_{j,A} f_j/q_{j,N}` (no `max(1,.)`). Binary depth-1 split (parent mass 1, children `(1/2,1/2)`): `CP=q=1/2`, floor `f_0=1/4` gives `C_min=1/2<1`. Three-child example `p=5/12`, children `(1/6,1/6,1/12)`: `CP=9/25`, `q=3/20`, and for floor `1/20`, `C_min=1/3` (not the printed `3/20,1/16,4/5`). Reverse-ratio audit: on three uniform atoms `q=2,w=1`, reverse ratio max `8/9` at `g=(2/3,-1/3,-1/3)` while operator norm squared `3/2` at `g=(1,-1,0)` (product `4/3 != 1`); on `(9/10,1/10)`, reverse `9/25` vs operator `25/9`. Continuous maximiser of `F(N)=L^{-delta N}(1+N log L)^Q`: `N_c=(Q/delta-1)/log L` (for `L=2,Q=2,delta=1/2`, `3/log 2~4.328`, not `3`).

**Quantile-floor criterion.** On an atomic conditioning level, an admissible weight `w(A)<=C p_A` with `w>=f` on mass `>=1-eps` exists iff `T(f/C)>=1-eps`, where `T(t)=sum_{A:p_A>=t} p_A`; sharp `C_*=f/Q(1-eps)`, `Q(1-eps)=max{t:T(t)>=1-eps}`. On a non-atomic level no positive admissible weight exists. The printed large-field upper bound alone does not produce a deterministic admissible weight: on base 2 with `c_*=7`, `q(n)=2^{-7n-n^2}<=2^{-7n}` defeats every `w_c(n)=2^{-cn}` since `w_c/q=2^{n^2-(c-7)n}->infinity`. A matching lower bound `c_1 e^{-c_*p}<=q<=c_2 e^{-c_*p}` makes `w=e^{-c_*p}` admissible with `C=c_2/c_1`.

**Gaussian step and single plaquette.** For `xi=gB`, `B~N(0,Gamma)`, `lambda_min I<=Gamma<=lambda_max I`: `P(|B|>s)<=2D exp(-s^2/(2D lambda_max))`, so `P(|xi|<=r)>=1-2D exp(-r^2/(2D lambda_max g^2))->1`; central density scales as `g^{-D}` (large as `g->0`), while `det(g^2 Gamma)^{1/2}=g^D` is a fluctuation volume, not an atom probability. A fixed chart ball can have mass `>999999/1000000` while `g^D=1/10`; hence the determinant-mass `kappa=infinity` inference is invalid and retracted. One-block nested chart steps give mass `>=49/50` uniformly in depth for `D=1,lambda_max=1,C0=1/2,a_-=1,r=3`, with multi-block threshold `r^2 a_->8D lambda_max log L`. For one Wilson plaquette, `Z(beta)=e^{-beta} 2I_1(beta)/beta`, `rho_min=e^{-2beta}/Z=e^{-beta} beta/(2I_1(beta))`, and `e^{-2beta}<rho_min<e^{-beta}` for all `beta>0`; the bounded-action `e^{-2beta N_P}` bound is a worst-case guarantee only, not a no-go on the quantile floor. Exact cubical block plaquette count is `N_P=6 n'^2(n'+1)^2<=24n'^4`, giving `rho_B>=exp(-12 beta n'^2(n'+1)^2)>=exp(-48 beta n'^4)`; `768` is a valid non-sharp bound (factor 16 at `n'=1`, up to 64 asymptotically).

**Continuous `O(4)`/`SO(4)` consistency check.** The stated `SO(4)` decomposition of the actual `V6` has dimension sum `500`; the stated `O(4)` decomposition has dimension sum `500`; the `m=1` pairing arithmetic sums to `120`; tables `B4 (0,889,0,4413,0,12326,0)`, `SO(4) (0,234,0,569,0,677,0)`, `O(4) (0,120,0,291,0,347,0)` are consistent with `O(4)<=SO(4)<=B4`. The B4 controls are independently reproduced; the continuous `SO(4)`/`O(4)` torus character integration is checked here for dimension/pairing consistency rather than independently re-integrated.

## 5. Scope and open inputs

All results above are exact finite representation theory, exact rational channel/norm arithmetic, finite/abstract probability, or kinematic finite-volume algebra. No actual 4D SU(2) Wilson estimate is proved or refuted. Still OPEN for actual Wilson: `(I1)`/weighted density or operator-representative floor with finite exponent (quantile leaf `kappa_eff(eps)<2`, large-field lower bound `LB-large-field`, chart confinement/covering `(GC)+(CC)`), `(H-OPE-ext)` analytic residual-frame OPE with exact coincident subtraction through `d_C<=5` (including the 36-dimensional `Q` sector), actual dynamical Wilson OPE coefficients (including the first-order `m=1,w=6,d_C=6` channel), `(I2)`, `E`/Hypothesis 10.16 and seed `D_N<=2/137`, Ward/F3, scalar and frame `E1`, scalar Wightman reconstruction, mass gap, and the Clay problem.

## 6. Reproducibility

The checks are pure Python 3 standard library, deterministic, exact integer/`Fraction` arithmetic, and read no external files. The replication suite covers: literal 384-element B4 matrices and trace powers; exact Hom tables and enlarged-ambient robustness; explicit differentiated-Bianchi rank 15, B4 invariance, and quotient character; actual/bosonic/ambient Hom tables through `m=8`; Q-sector table; exact `raw_m` closed forms and `sigma_m`; fixed-subtraction `sigma=max(1,kappa)` and threshold `kappa<2`; quaternion `A=B=-6`; per-step tolerance; adaptive `q_min(M)`; centered norms/tower-floor/reverse-ratio; N_c; quantile and counterexample; Gaussian/plaquette arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
