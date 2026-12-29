# Taylor-order-resolved channel margin and the first-order dimension-6 obstruction

**Abstract.** The weighted channel exponent used in the Wilson OPE / Ward reconstruction programme is corrected to include the Taylor order `m`. For a channel of Taylor order `m`, weighted order `w`, dimension `d`, weight floor exponent `kappa`, and damping `theta`, the exact raw exponent is
`sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)`,
and the exact per-step `(IB_eta)` tolerance is `kappa+eta <= m+d-5+theta`. With the order-zero `B_4` selection rule (no `d=0,4,6` residual-frame channels) and fixed `{0,4,5}` subtraction, the full Ward source has `sigma_fixed(kappa)=max(1,kappa)`, so the threshold is `kappa<2`, not `kappa<1`. First-order channels exist at every even dimension `d>=6` (explicit nonzero single-trace scalar words), so dynamically removing the first-order `d_C=6` channel leaves `sigma` unchanged; only cancelling the entire first-order Taylor order lowers it to `kappa` (`0` with a critical logarithm only at `kappa=0`). All actual 4D SU(2) Wilson dynamical inputs remain open; the results are exact finite algebra and representation theory.

## 1. Exact Taylor-order weighted formulas

Let `L>=2`, `N>=1`, `a=L^{-N}`, `s_j=aL^j`, `j=0,...,N-1`. For Taylor order `m`, weighted order `w`, and channel dimension `d`, the step-`j` lattice bound is
`B_j^(m)(w,d) <= C beta_N a^{w-5} L^m s_j^{m+d-w} (1+log(1/s_j))^P`.
With a weight floor `w_j >= c s_j^kappa` (loss `s_j^{-kappa}`) and damping `a^theta`, the raw factor after dividing by the Ward prefactor is
`R_m = a^{w-7-theta} L^m sum_j s_j^{m+d-w-kappa}`.
Since `sum_j s_j^p = (1-a^p)/(L^p-1)` for `p!=0` and `=N` for `p=0`, the growth exponent is
`sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)`, with a critical logarithmic factor exactly when `m+d=w+kappa`.

**Theorem 1 (order-aware exponent).** The above `sigma_m` is exact.

**Proof.** Split into `p=m+d-w-kappa>0`, `<0`,`=0`: for `p>0` the sum tends to `1/(L^p-1)`, giving exponent `7-w+theta`; for `p<0` the sum is asymptotic to `a^p/(L^p-1)`, giving `7-w+theta-p=7-m-d+kappa+theta`; for `p=0` a factor `N=log(1/a)/log L` appears. Taking the maximum gives the claim. q.e.d.

The formula `max(7-w-theta,7-d+kappa-theta)` used previously is the `m=0` specialization; it overstates `sigma` by `1` on first-order (`m=1`) channels.

**Theorem 2 (per-step tolerance).** The ratio of the floored, damped bound `B_j^(m)` to the per-step `(IB_eta)` right side (after the standard producer bound) is
`Q_j = L^m a^{w-6-theta} s_j^{m+d-w+1-kappa-eta}`.
For `w>=6`, `sup_{a,j} Q_j < infinity` iff `kappa+eta <= m+d-5+theta`.

**Proof.** Put `r=m+d-w+1-kappa-eta`. If `r>=0` the maximum of `s_j^r` is at `s_j=1/L`, giving `Q_max=L^{m-r}a^{w-6-theta}`, bounded for `w>=6` (and vanishing for `w>6`). If `r<0`, the maximum is at `s_j=a`, giving `Q_max=L^m a^{m+d-5+theta-kappa-eta}`, bounded iff `kappa+eta<=m+d-5+theta`. q.e.d.

For the actual first-order `m=1,w=6,d=6` channel the condition is `kappa+eta<=2`; `kappa+eta<=1` is the bound for the order-zero `m=0,w=7,d=6` channel, which is absent by the `B_4` selection rule.

## 2. First-order channels at every even dimension

Let `F_{ij}` be su(2)-valued and define the scalar single-trace words
`A=sum_{i,j} F_{ij}F_{ij}` (weight 4), `B=sum_{i,j,k} F_{ij}F_{jk}F_{ki}` (weight 6).
Both are `B_4`-invariant Lorentz scalars. On the explicit integer constant curvature `F_{01}=(1,0,0)`, `F_{12}=(0,1,0)`, `F_{02}=(0,0,-1)`, exact quaternion arithmetic gives `A=B=-6`. Hence `tr(A^k)=(-6)^k` is a nonzero scalar word of weight `4k` for every `k>=1`, and `tr(B A^k)=(-6)^{k+1}` is a nonzero scalar word of weight `6+4k` for every `k>=0`. These cover every even `d>=6`.

**Theorem 3 (even-weight tower).** For every even `d>=6`, `dim Hom_{B4}(S_1,V_d) >= 3`, where `S_1=R4 x R4 x V4` is the first-order Taylor source.

**Proof.** The scalar words above are nonzero elements of the weight-`d` single-trace gauge-invariant dictionary `V_d`. Since `Hom_{B4}(S_1,1)=3` (exact character average over all 384 signed permutation matrices), composing the three invariant functionals with the inclusion of any nonzero `B_4`-invariant scalar gives three independent equivariant maps `S_1->V_d`. q.e.d.

For `d=6` the exact `B_4` character of the 500-dimensional dictionary `V_6 = Lambda^3(L^2) (+) [L^2 x J_4] (+) Sym^2(DF)` gives `Hom_{B4}(S_1,V_6)=889`, consistent with the exact multiplicity obtained elsewhere; the theorem needs only nonvanishing.

## 3. Corrected margin, window, and first-order decision

With the order-zero `B_4` selection and exact subtraction of `{0,4,5}`, the retained channels are `m=0,w=7,d>=7` odd (giving `max(0,kappa)`), `m=1,w=6,d>=6` even (at `d=6`, `max(1,kappa)`), and `m=2,w=7,d>=7` (giving `<=max(0,kappa-1)`). Hence the exact worst exponent is
`sigma_fixed(kappa) = max(1,kappa)`.
Therefore `sigma_fixed(kappa)<2` iff `kappa<2`. The exact `(IB_eta)` window is `(0,1)` for `0<=kappa<=1`, and `(0,2-kappa]` if the net log power is `<=0` otherwise `(0,2-kappa)` for `1<kappa<2`.

**Corollary 1 (removal of first-order `d_C=6` is power-neutral).** Removing the `m=1,d=6` channel leaves `sigma_fixed=max(1,kappa)` for every `kappa>=0`: `m=1,d>=8` channels supply `1`, and `m=0,d=7` supplies `kappa`. The per-step tolerance remains `2`. Only cancellation of the entire `m=1` Taylor order gives `sigma=kappa` (`0` with a critical logarithm at `kappa=0`). In particular the previously conjectured upgrade "first-order `d_C=6` vanishes => `sigma=0`" is false; `kappa<2` is already the fixed-subtraction tolerance, not a consequence of `d_C=6` removal.

**Minimal subtraction.** `{0,4,5}` remains the unique inclusion-minimal set (`{4,5}` if `d_C=0` is killed by connectedness): `m=0,d=5` has multiplicity `53` and `sigma=2`, while the first-order channels at `d=0` (`Hom=3`) and `d=4` (`Hom=40`) give `sigma=6+kappa` and `2+kappa`. First-order `d=5` vanishes by central parity.

**Adaptive frontier.** Subtracting all `d<=M` (`M>=5`) has sharp per-step floor
`q_min(M)=M-4` if `M` is even and `M-3` if `M` is odd (`q_min(5)=q_min(6)=2`, `q_min(7)=q_min(8)=4`, `q_min(9)=6`). No finite `M` lowers the raw baseline below `1` while the first-order Taylor order is present.

## 4. Corrections to earlier statements

1. The weighted formula `max(7-w-theta,7-d+kappa-theta)` omitted the Taylor order `m`; the exact formula is Theorem 1.
2. The `kappa+eta<1` bound for the first-order `w=6,d_C=6` channel came from applying the order-zero `d_C=6` bound; the actual first-order channel allows `kappa+eta<=2` (Theorem 2). The tolerance `kappa<2` is correct, but the exponent is `sigma=max(1,kappa)` (`sigma=1` at `kappa=0`), not `0`.
3. Dynamical vanishing or subtraction of the first-order `d_C=6` channel does not lower `sigma`; only removal of the whole first-order Taylor order does (Corollary 1).
4. The `sigma=1` scenario window `eta_max=1-kappa` is replaced by `eta_max=min(1,2-max(1,kappa))`.

## 5. Reproducibility and scope

The accompanying deterministic pure-Python 3 standard-library script `checks.py` (no third-party imports, no file reads) verifies 1589 assertions with 0 failures: exact 384-element `B_4` character averages, dimensions and Hom values, the quaternion words `A=B=-6`, exact rational sums for `L=16` on `N=1..6` and quarter-grid `kappa`, raw-factor identities, the `kappa=3/2` counterexample to the old formula, worst-case exponent tables and eta windows, per-step ratio boundedness/divergence, and the adaptive frontier `q_min(M)`.

Scope: these are exact finite representation-theoretic and algebraic statements about the Taylor-order channel envelope. No actual 4D SU(2) Wilson OPE, coincident subtraction, Ward/F3 identity, reconstruction, or mass-gap theorem is claimed or refuted; those dynamical inputs remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
