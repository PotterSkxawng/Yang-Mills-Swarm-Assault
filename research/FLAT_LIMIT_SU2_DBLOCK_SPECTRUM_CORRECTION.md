# Corrected flat-limit D-block spectrum for 4D SU(2) lattice gauge theory: one-vertex holonomy-conjugation modes and the quartic ordered-limit constant

## Summary

We correct the ordered/flat-limit full-space spectrum of the fibre block `D_block` for 4D SU(2) Wilson lattice gauge theory on a legal torus `Lambda_M=(Z/M)^4`, `M=2L`, `n'=2n<M`. A previous computation gave `lambda_min(D_block^flat)=(1-1/n')^3`, attained by single-link characters, with global infimum `1/8`. That value is correct for abelian 4D Z2/U(1) gauge theory but **false for SU(2)**: for every non-block vertex `v` and noncontractible loop `gamma` based at `v`, the gauge-dependent traceless holonomy-conjugation mode
\[
f_{v,\mu}(U)=W_\gamma(U)-\tfrac12\operatorname{tr}W_\gamma(U)\,I_2,\qquad W_\gamma(U)=g_v h_\mu g_v^{-1},
\]
lies in the fibre space `H_v=ker E[cdot|c]` and is an exact eigenvector of the cube Dirichlet operator `T` with eigenvalue
\[
\lambda_{\min}(D_{\rm block}^{\rm flat,SU(2)})=\Bigl(1-\frac1{n'}\Bigr)^4,\qquad \inf_{n'\ge2}\Bigl(1-\frac1{n'}\Bigr)^4=\frac1{16}.
\]
The minimizer is a one-vertex mode; the previous argument discarded singleton vertex supports for SU(2) on the incorrect ground that a one-vertex invariant function must be constant. The missing invariant is the joint `(g_v,h)`-dependent conjugation combination `W_gamma`. The gauge-invariant flat fibre space remains trivial (`H_v^{gi}={0}`), the finite-coupling drop below `1` persists, and the actual-Wilson uniform tower fibre margin remains **open**.

## 1. Setup and gap in the cubic argument

Let `Lambda_M=(Z/M)^4`, `M=2L`, `n'=2n<M`, `n<L` (so `M>=n'+2`). Flat connections are parametrized by vertex variables `g_v in G^V` and torus holonomies `h in G^4` through `U_e=g_x U^0_e(h) g_y^{-1}`, modulo the redundancy `(g_v,h)~(g_v k^{-1}, k h k^{-1})`. The block vertices are `B={2y: y in Lambda_L}`; in the flat limit the coarse field `c` determines `(g|_B,h)`, while every non-block vertex variable `g_v` (`v notin B`) is conditionally Haar-uniform given `c`.

The earlier proof organized flat-limit functions by vertex support `S`, found the exact eigenvalue formula
\[
T f_S=\lambda(S)f_S,\qquad \lambda(S)=\frac{|\cup_{v\in S}A(v)|}{n'^4},\qquad A(v)=v-\{1,\ldots,n'-1\}^4,\quad |A(v)|=(n'-1)^4,
\]
and then excluded `|S|=1`: for Z2 because a one-vertex character is odd under the global flip `g_v->-g_v`, and for SU(2) because "a one-vertex invariant function is constant". The Z2 statement is correct; the SU(2) statement is false because invariance under `(g_v,h)~(g_v k^{-1}, k h k^{-1})` allows nonconstant functions of `W_gamma=g_v h_mu g_v^{-1}`.

## 2. Explicit one-vertex SU(2) counterexample and exact eigenvalue

Fix `v notin B` and a noncontractible loop `gamma` in direction `mu` based at `v`. Define `f=f_{v,mu}` by (1). It is invariant under the redundancy, hence a well-defined function on link configurations.

**`f in H_v`.** Given `c`, `g_v` is Haar-uniform and `h_mu` is fixed. Schur orthogonality (`int rho(g)A rho(g)^* dg = (tr A/d_r) I_r`) gives `E[W_gamma|c]=(1/2)tr(h_mu) I_2`, so `E[f|c]=0`. The mode is nonzero: with the SU(2) Weyl class measure `(2/pi)sin^2 theta dtheta` and `W=cos theta I+i sin theta n·sigma`, `|f|_F^2=2 sin^2 theta` and `E[|f|_F^2]=3/2>0`.

**Exact cube action.** Let `I_x=x+{1,...,n'-1}^4` be the vertices all of whose incident links lie inside `V_x`.
- If `v in I_x`, no outside link touches `v`; averaging over Haar `g_v` gives `P'_x f = 0`.
- If `v notin I_x`, at least one incident link is outside `V_x`. Because `M>=n'+2`, the complement of the base cube is connected and contains a noncontractible loop in every coordinate direction (a line in direction `mu` with one transverse coordinate outside the proper cube interval). Hence the outside links determine all torus holonomies `h` and the conjugation-covariant `W_gamma`, so `P'_x f=f`.

There are exactly `(n'-1)^4` anchors with `v in I_x` and `T=n'^{-4}sum_x(I-P'_x)`, so
\[
T f_{v,\mu}=\Bigl(1-\frac1{n'}\Bigr)^4 f_{v,\mu}.
\]
Since `f in H_v`, `D_block f=T f` and therefore `lambda_min(D_block^flat) <= (1-1/n')^4 < (1-1/n')^3` for every `n'>=2`. This refutes the cubic SU(2) value, the single-link minimizer claim, and the `1/8` infimum (`1/16` is the new infimum, at `n'=2`).

## 3. Exact minimum and abelian/nonabelian dichotomy

In the product Peter-Weyl/ANOVA basis of the vertex variables and holonomies, a mode with vertex support `S subset Lambda_M` has `T`-eigenvalue `lambda(S)=|cup_{v in S}A(v)|/n'^4`. Modes with `S subset B` (including holonomy-only modes) are coarse-visible and lie in `H_c`; fibre modes `H_v` have `S` containing a non-block vertex, hence `S` nonempty. Every nonempty `S` satisfies `|cup_{v in S}A(v)| >= |A(v)|=(n'-1)^4`. For two distinct vertices, the translates of the box `{1,...,n'-1}^4` overlap in at most `(n'-2)(n'-1)^3`, so
\[
|A(v)\cup A(w)|\ge 2(n'-1)^4-(n'-2)(n'-1)^3=(n'-1)^3 n',
\]
with equality for adjacent vertices.

- **SU(2) / nonabelian:** singleton supports `S={v}` with `v notin B` are admissible via `f_{v,mu}`. Hence `lambda_min(D_block^{flat,SU(2)})=(1-1/n')^4`; minimizers include all `f_{v,mu}`; global infimum `1/16` at `n'=2`. The same mechanism applies to any compact/finite group with a nontrivial conjugation action (verified exactly below for `S3`).
- **Abelian G (Z2, U(1)):** conjugation is trivial, `W_gamma=h_mu` is independent of `g_v`, and a singleton vertex function invariant under the redundancy is constant (for Z2 it is odd under the global flip). The minimal admissible support has two adjacent vertices (a single link), giving `lambda=(n'-1)^3 n'/n'^4=(1-1/n')^3` and infimum `1/8`. Thus the earlier cubic result survives precisely in the abelian branch.

## 4. Consequence for the ordered-phase fibre margin

1. **Finite-coupling drop survives.** For bounded `f_{v,mu}` (a function of the loop holonomy), the projected Rayleigh quotient at finite `beta_W` is a continuous ratio of expectations and tends to `(1-1/n')^4<1` as `beta_W -> infinity`. Hence `lambda_min(D_block^{beta_W})<1` for sufficiently large finite `beta_W` still holds for SU(2), with the sharpened limiting value `(1-1/n')^4`; no finite threshold `beta_*` is computed.
2. **Gauge-invariant sector unchanged.** Every gauge-invariant function of a flat connection is determined by holonomy class functions, hence by the coarse field: `H_v^{gi}={0}` still holds. The modes `f_{v,mu}` are gauge-dependent, not gauge-invariant; no gauge-invariant `lambda_min<1` claim is made. The uniform positivity target is not refuted since `(1-1/n')^4 >= 1/16`.
3. **Ordered-phase lower edge on any uniform fibre-margin constant.** Since the flat limit is a limit of actual Wilson measures, any uniform constant `a_0=sup alpha_D` along a tower must, at rung 1 with fine cube `n'_1=2n_0`, satisfy
   \[
   a_0\ge \alpha_D^{\rm flat}=\Bigl(\frac{2n_0}{2n_0-1}\Bigr)^4.
   \]
   This strengthens the cubic bound `(2n_0/(2n_0-1))^3` that follows from the old cubic spectrum. At `n_0=2`: `a_0>=256/81=3.160494...` (vs `64/27=2.370370...`); at `n_0=4`: `a_0>=4096/2401=1.705956...` (vs `512/343=1.492711...`). Any consumer parameter window built from the cubic exponent must be recomputed with exponent 4. All actual-Wilson tower-uniform inputs remain open.

## 5. Exact checks

A pure-Python standard-library deterministic certificate (exact integers and `Fraction`, 91 PASS / 0 FAIL, exit 0) verifies:
- legal geometry `M=2L`, `n'=2n`, `n<L`, `M>=n'+2`; exact singleton anchor count `|{x: v in I_x}|=(n'-1)^4`; cube link counts;
- 4D box size `(n'-1)^4`; exhaustive pair-union minimum `(n'-1)^3 n'` over all translations for `(M,n')=(4,2),(6,2),(6,4),(8,4)` with attainment at adjacent unit steps; 3-vertex supports above the pair bound; exact rational inequalities `(1-1/n')^4<(1-1/n')^3<1`, lower bounds `1/16`, `1/8`, equality at `n'=2`, for `n'=2..199`, plus a table;
- exact SU(2) Weyl class integrals (`E[cos^2 theta]=1/4`, `E[sin^2 theta]=3/4`, `E|f|_F^2=3/2`), rational-quaternion unitary samples, tracelessness/nonvanishing, and redundancy invariance `(g k^{-1})(k h k^{-1})(g k^{-1})^{-1}=g h g^{-1}`;
- exact finite nonabelian `S3` testbed in the rational 2D standard irrep: homomorphism, conjugation average `(1/6)sum_g rho(g h g^{-1})=(chi(h)/2)I_2`, centered mode zero `g`-mean, redundancy invariance over all `6^3` triples, exact mean Frobenius norm squared `13/6>0`; Z2 abelian singleton vanishes;
- 4D exterior-link geometry on `(M,n')=(4,2),(6,2),(6,4),(8,4),(8,6)`: every `v in I_x` has no outside incident link, every `v notin I_x` has one, the outside-link graph on `Lambda_M\\I_x` is connected, and the outside base set contains a noncontractible loop in each of the four directions;
- consumer quartic values for `n_0=2,4,8,16`, strict quartic-vs-cubic inequality, `n_0=2`: `256/81>64/27>2`; negative/tamper controls including the exact difference identity `(n'-1)^3 n'/n'^4-(n'-1)^4/n'^4=(n'-1)^3/n'^4`.

## 6. Scope

The theorem is an exact finite-torus flat-limit statement for 4D SU(2) Wilson (and separately 4D Z2 gauge), plus exact finite-group and rational SU(2) algebra. It is not an actual-Wilson uniform tower proof; actual 4D SU(2) Wilson uniform fibre margin, curvature-coupled estimates, weighted coherence, SDPI margin, the mass gap, and the Clay problem remain open. No external literature or unlicensed material is copied; the Schur conjugation-average identity is standard representation theory and is also checked exactly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
