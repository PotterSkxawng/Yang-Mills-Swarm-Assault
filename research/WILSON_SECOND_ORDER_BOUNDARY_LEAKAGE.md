# Actual 4D SU(2) Wilson Coherence: First-Order Plaquette-Channel Audit and Exact Second-Order Boundary Leakage

**Scope.** The exact results below concern actual 4D SU(2) Wilson lattice gauge theory on a finite periodic no-wrap torus with the `b=2` straight-path block map, even cube side `n'=2n >= 2`, and the base-in-cube convention unless stated otherwise. The second-order theorem concerns the single coarse-path trace observable `g=Tr_fund(U_e)`, a mean-zero coarse link character (gauge invariance is not needed for the first-order all-coarse theorem being audited). Orders are fixed Taylor orders at `beta_W=0` and are not uniform in `n'`. No all-order actual-Wilson coherence bound `R_coh <= C n'^3`, weighted coherence, mass gap, or continuum claim is proved or refuted.

## 0. Results at a glance

1. **First-order theorem audit (valid, one notation erratum).** The first-order actual-Wilson bound `R_coh^(1)(g) <= 3 n'^2` (base-in-cube) or `<= 5 n'^2` (closed-link) for every mean-zero coarse `g` is confirmed, including its active-anchor counts `3n'^2` / `5n'^2` and the inherited signed cut count `n'^3` per sign. The only correction is notational: the plaquette channel space `H_{S(p)}` must be the module of functions multilinear in the four path-fibre matrix entries with coefficients depending on coarse links, not the constant-coefficient tensor product printed in the original write-up. The bound and constants are unchanged.
2. **Exact second-order Wilson leakage (new).** For the single coarse-path observable `g=Tr_fund(U_e)` and any cube anchor containing both fine halves of `e`, the first-order coefficient vanishes and the exact `beta_W^2` coefficient is
   `w_x^(2)(g) = (1/16) sum_{nu,mu in R(x)} Tr(P3_nu^{-1} P0_nu P1_nu P1_mu^{-1} Q0_mu Q1_mu)`,
   where `R(x)={nu in {1,2,3}: x_nu=y_nu}` is the set of low transverse faces. The `|R(x)|^2` trace words are pairwise orthogonal with squared norm `1`, are fibre-mean-zero, and give `||w_x^(2)(g)||^2 = |R(x)|^2/256`. Anchors with `R(x)=empty` (deep and high-face anchors) have zero second-order coefficient.
3. **New `Theta(n'^3)` boundary support outside the first-order active set.** A fixed coarse path has `(n'-1)n'^3` containing anchors, of which `2n'^3` are cut (the first-order active set) and `(n'-2)^4` are deep (all through-plaquettes interior). The second-order low-face support has `(n'-1)(n'^3-(n'-1)^3) = 3n'^3 - 6n'^2 + 4n' - 1` anchors, all outside the cut set, and total squared norm
   `sum_x ||w_x^(2)(g)||^2 = 3(n'-1)n'(n'+2)/256 = (3/256)n'^3 + O(n'^2)`
   (values `3/32, 27/32, 45/16, 105/16` at `n'=2,4,6,8`; support counts `7,111,455,1183`).
4. **Orderwise obstruction to lifting the first-order mechanism.** The first-order proof relies on leakage being supported on cut/active anchors with fixed plaquette incidence `3n'^2` or `5n'^2` and on orthogonal plaquette channels. At order `beta_W^2` a new boundary-layer support of size `3n'^3+O(n'^2)` appears; at general order `k`, connected-cluster localization confines the order-`k` support to a boundary shell of thickness `O(k)` and cardinality `O(k n'^3)`. Thus no `k`-uniform fixed-incidence constant follows from order-by-order expansion; an all-order proof needs a resummation such as exponential boundary-cluster decay. This does not refute `R_coh <= C n'^3`.
5. **All-order conditional proof chain.** A boundary-weighted Gram condition `|<w_x,w_y>| <= a_{xy}||w_x|| ||w_y||` with `sup_x sum_y a_{xy} <= C n'^3` yields `R_coh <= C n'^3` by the Schur test. It permits the non-diagonal cross-`A` entries known to occur at order `beta_W^2`, unlike cut-path orthogonality (which fails at small nonzero coupling). Verifying this weighted bound at finite coupling remains the exact missing Wilson input; all-order `R_coh <= C n'^3` remains open.

## 1. Definitions

Fine torus `Lambda_{2L}` of even side `2L`, fine links in `SU(2)`, Haar measure `dU`. Coarse links are straight-path products `U_e=U_{e,0}U_{e,1}` of two consecutive fine links; each fine link belongs to exactly one coarse path. Let `chi_{1/2}(U_p)=Tr_fund(U_p)` for unit fine plaquettes and
`dmu_beta(U) = Z(beta)^{-1} exp(beta_W F_1(U)) dU`, `F_1(U) = sum_p cos theta_p = (1/2) sum_p chi_{1/2}(U_p)`.
For a coarse function `g`, put `Jg=g o c`, `Q_beta=E_beta[.|c]`, `P_beta=I-Q_beta`, `P'_{x,beta}=E_beta[.|ext_x]` for the exterior fine links of cube `x`, and
`w_x^beta(g)=P_beta P'_{x,beta} Jg`, `R_coh^beta(g)=||sum_x w_x^beta(g)||^2 / sum_x ||w_x^beta(g)||^2`.

Base-in-cube convention: a fine link `(v,mu)` is inside `V'_x` iff its base site `v` lies in `x+[0,n'-1]^4`. Closed-link convention uses both endpoints. For the second-order theorem translate the coarse path to `e=(y,0)` with `y=(0,0,0,0)`, first fine link `A=U_{(0,0,0,0),0}`, second `B=U_{(1,0,0,0),0}`; `U_e=AB`.

## 2. First-order audit

Since `Q_beta Jg=Jg`, `w_x^beta=P_beta(P'_{x,beta}Jg-Jg)`. At `beta_W=0`, `E_0[Jg|ext_x]` is coarse-measurable, so differentiation at zero gives `w_x^(1)=P_0 Cov_0(Jg,F_1|ext_x)`. For an active fine plaquette `p` (at least one link inside `V'_x`, no coarse path of its four-path set `S(p)` fully inside), the plaquette trace is linear in one half-link of each path in `S(p)`. In factorized coordinates `(B_e,U_e)` on each coarse path (first half `B_e`, second half `B_e^{-1}U_e`, with `B_e,U_e` independent Haar), integrating all inside variables gives a function multilinear of degree one in each `B_e`, `e in S(p)`, with zero mean in every such fibre factor, and independent of `B_{e'}` for `e' not in S(p)`. Its coefficients depend on coarse links `U`; hence the natural channel space is the module generated by these fibre-linear functions over `L^2(dU)`. For distinct path sets `S(p)!=S(p')`, choosing `e` in the symmetric difference makes the two channels orthogonal by fibre integration. Each fixed plaquette is active at exactly `3n'^2` anchors (base-in-cube) or `5n'^2` anchors (closed-link); Cauchy-Schwarz per channel gives the first-order bound. Independent enumeration confirms `12,48,108` (base) and `20,80,180` (closed-link) at `n'=2,4,6`, and `8,64` signed cut anchors per sign at `n'=2,4`.

## 3. Exact second-order expansion

Let `F=F_1`, `f=Jg`. The conditional expectation expands as
`E_beta[f|ext] = f_0 + beta delta_1 + beta^2 delta_2 + O(beta^3)`, with
`delta_1=E_0[fF|ext]-f_0 E_0[F|ext]`,
`delta_2=(1/2)E_0[fF^2|ext]-E_0[fF|ext]E_0[F|ext]-(1/2)f_0 E_0[F^2|ext]+f_0 E_0[F|ext]^2`.
With `Q_beta=Q_0+beta Q_1+O(beta^2)`, `Q_1 h=Cov_0(h,F|c)`, and `P_beta Jg=0`,
`w_x^beta(g)=beta P_0 delta_1 + beta^2(P_0 delta_2-Q_1 delta_1)+O(beta^3)`.

For `g=Tr_fund(U_e)=Tr(AB)` and an anchor containing both `A,B`:
`f_0=0` (Haar average over `A` or `B`), and `delta_1=0` because a unit plaquette contains at most one of the two collinear consecutive links `A,B`, so the other link appears once and integrates to zero. Hence `w_x^(1)=0` and `w_x^(2)=P_0 delta_2=(1/2)P_0 E_0[fF^2|ext]`.

For a plaquette `p` through `A` and `q` through `B` with all other links exterior, oriented as `chi_p=Tr(P0 P1 A^{-1}P3^{-1})` and `chi_q=Tr(Q0 Q1 B^{-1}P1^{-1})`, Schur orthogonality of SU(2) matrix entries,
`int A_{ij}(A^{-1})_{j'k'} dA = (1/2) delta_{ik'} delta_{jj'}` (and similarly for `B`), gives the exact pair identity
`E_{A,B}[Tr(AB) Tr(P0 P1 A^{-1}P3^{-1}) Tr(Q0 Q1 B^{-1}P1^{-1})] = (1/4) Tr(P3^{-1}P0Q0Q1)`.
With `F_1=(1/2)sum chi_p`, the cross term in `(1/2)E[fF_1^2|ext]` has coefficient `(1/2)(1/2)^2=1/8` per ordered pair and `2/8=1/4` per unordered pair, then times `1/4` from the pair integral gives `1/16`.

For `nu in {1,2,3}` define exterior links
`P0_nu=U_{y-e_nu,0}`, `P1_nu=U_{y+e0-e_nu,nu}`, `P3_nu=U_{y-e_nu,nu}`, `Q0_nu=U_{y+e0-e_nu,0}`, `Q1_nu=U_{y+2e0-e_nu,nu}`.
For an anchor `x` containing `A,B`, let `R(x)={nu: x_nu=y_nu}`. Enumerating all plaquettes through `A` and `B` and retaining pairs in which every inside link has even multiplicity (otherwise Haar integration annihilates the term; pairs with all links interior give an `ext`-independent constant annihilated by `P_0`) leaves exactly the `|R(x)|^2` pairs indexed by `nu,mu in R(x)`, yielding
`w_x^(2)(g) = (1/16) sum_{nu,mu in R(x)} Tr(P3_nu^{-1} P0_nu P1_nu P1_mu^{-1} Q0_mu Q1_mu)`.
Each term is annihilated by the fibre average `Q_0` (each single-half link is a first- or second-half fibre variable linear and mean-zero in its fibre; in the diagonal `nu=mu` case `P3_nu,Q1_nu` are such variables while `P0_nu Q0_nu` is the coarse link), so `P_0` fixes each term. The exact Gram matrix of the 9 possible words (`nu,mu in {1,2,3}`) is the identity: diagonal `1`, all off-diagonals `0`. Therefore `||w_x^(2)||^2=|R(x)|^2/256`.

Anchor counts: containing both halves `(n'-1)n'^3`; cut `2n'^3`; deep with all through-plaquettes interior `(n'-2)^4`; anchors with `r` low transverse faces `C(3,r)(n'-1)^{4-r}`. Hence the low-face support (all outside the cut set) has `(n'-1)(n'^3-(n'-1)^3)` anchors and total squared norm
`sum_{r=1}^3 C(3,r)(n'-1)^{4-r} r^2/256 = 3(n'-1)n'(n'+2)/256 = (3/256)n'^3+O(n'^2)`.
Anchors with `R(x)=empty`, including high-face anchors `x_nu != y_nu` for all transverse `nu`, have zero second-order coefficient.

## 4. Orderwise shell obstruction and all-order conditional chain

At order `k`, writing `E_beta[f|ext]=d/d epsilon log E_0[e^{beta F+epsilon f}|ext]|_{epsilon=0}` shows that the `beta^k` coefficient is a sum of joint cumulants of `k` plaquettes and one `f`. By the connected-cluster identity, `w_x^(k)` vanishes unless a connected set of at most `k` adjacent plaquettes meets both the support of `g` and the boundary of cube `x`. For a single-path support, the affected anchors lie in a boundary shell of thickness `O(k)`; the shell has `O(k n'^3)` anchors, and at `k=2` the new low-face support above already contributes `3n'^3+O(n'^2)` anchors and `(3/256)n'^3+O(n'^2)` squared norm. Therefore the first-order fixed-incidence plaquette-channel geometry does not extend termwise to all orders.

For a conditional all-order route, say the boundary-weighted Gram bound holds with constant `C` if there exist nonnegative symmetric weights `a_{xy}` such that `|<w_x^beta(g),w_y^beta(g)>_beta| <= a_{xy}||w_x^beta(g)|| ||w_y^beta(g)||` for all mean-zero coarse `g` and `sup_x sum_y a_{xy} <= C n'^3`. Then
`||sum_x w_x||^2 <= sum_{x,y} a_{xy}||w_x||||w_y|| <= sum_x (sum_y a_{xy})||w_x||^2 <= C n'^3 sum_x||w_x||^2`,
so `R_coh^beta(g)<=C n'^3`. This condition allows non-diagonal cross-`A` inner products and does not assume cut-path orthogonality; the first-order theorem supplies it at first order with `C=3` or `5` and the stronger exponent `n'^2`. Proving it at finite `beta_W` (for example from exponentially decaying boundary-cluster weights whose shell sum is `O(n'^3)`) is the remaining open Wilson input. All-order actual-Wilson `R_coh<=C n'^3` remains open.

## 5. Verification summary

All exact identities were checked with pure standard-library Python using exact rational arithmetic after averaging over a 120-element binary-icosahedral spherical 11-design (exact for link degree at most 11): 48 checks pass with 0 failures, covering design moments and Schur orthogonality; the active-anchor and signed-cut geometry; anchor classifications and the low-face/parity pair classification at `n'=2,4,6,8`; the SU(2) pair-integral identity to `10^-10`; the exact 9-word Gram matrix; and the closed-form norm sums and support counts. No numerical simulation or Monte Carlo input is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
