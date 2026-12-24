# Quartic ordered-phase cap on the fibre margin and revised H2 / mass-gap consumer constants

**Scope and labels:** `PROVED` (exact finite block algebra, exact rational arithmetic, or the finite-torus ordered-phase actual 4D SU(2) Wilson theorem quoted below), `PROVED-CONDITIONAL` (consumer chain; actual-Wilson inputs `OPEN`), `COUNTEREXAMPLE` (named model/operator class, not actual weak-coupling Wilson), audit/erratum, `OPEN` (actual finite-coupling 4D SU(2) Wilson fibre margin, weighted coherence, SDPI margin, coarse excess, all-tori coarsest-scale `BP`, Smith `E`, `(H2)`, `BP_loc`, continuum mass gap). No weak-coupling actual-Wilson theorem, continuum mass gap, or Clay claim is made.

## 1. Verdict

In the ordered/flat limit of actual 4D SU(2) Wilson lattice gauge theory on a legal 4D torus (`M = 2L`, `n' = 2n < M`), the full-space fibre block has exact minimum
\[
\lambda_{\min}(D_{\mathrm{block}}^{\mathrm{flat,SU(2)}}) = \Bigl(1-\frac1{n'}\Bigr)^4,
\tag{1}
\]
attained by gauge-dependent one-vertex holonomy-conjugation modes `f_{v,mu}=W_gamma-(tr W_gamma/2)I_2` at non-block vertices (`H_v`), with global infimum `1/16` at `n'=2` and limit `1`. For abelian `Z_2/U(1)` the singleton mode is inadmissible and the cubic `(1-1/n')^3` (infimum `1/8`) survives; for SU(2) the cubic constant is false. At finite large `beta_W` the projected mode has Rayleigh quotient `R_beta -> (1-1/n')^4`, while `lambda_min(D_block^beta) <= R_beta`. Hence any constant `lambda_0>0`, equivalently `a_0 = 1/lambda_0`, with `lambda_min(D_block^beta) >= lambda_0` for every `beta_W > 0` must obey
\[
\boxed{\ \lambda_0 \le \Bigl(1-\frac1{n'}\Bigr)^4,\qquad a_0 \ge \Bigl(\frac{n'}{n'-1}\Bigr)^4.\ }
\tag{2}
\]
On a dyadic tower with coarse start `n_0` (first rung cube side `n'_1 = 2n_0`),
\[
\lambda_0 \le \Bigl(1-\frac1{2n_0}\Bigr)^4,\qquad
a_0 \ge A_{\mathrm{ord}}(n_0):=\Bigl(\frac{2n_0}{2n_0-1}\Bigr)^4,
\tag{3}
\]
with `A_ord(1..5) = 16, 256/81, 1296/625, 4096/2401, 10000/6561` and caps `1/16, 81/256, 625/1296, 2401/4096, 6561/10000`. This does not refute a positive uniform bound (the right side is `>=1/16` for `n'>=2`), but it excludes `lambda_0=1` and the earlier sample point `n_0=2, a_0=2, K_W=1` (`lambda_0=1/2 > 81/256`) for any full-range uniform full-space fibre margin. The mode is full-space and non-gauge-invariant; the flat-limit gauge-invariant fibre space is trivial, and no gauge-invariant cap is claimed. The result is finite-torus and ordered-phase, not weak coupling.

The boundary-branch Gram budget is
\[
a_0 K_W \le \frac{n_0^2(1-a)^2}{1+a}\qquad(0\le a<1,\ K_1=\frac{a_0K_W}{4n_0}\le K_1^*=\frac{n_0(1-a)^2}{4(1+a)}).
\tag{4}
\]
Intersecting with (3) gives `A_ord(n_0) K_W <= n_0^2(1-a)^2/(1+a)`. For `K_W=1`, the raw start capacity is `K_W <= n_0^2/A_ord(n_0) = 1/16, 81/64, 625/144, 2401/256` at `n_0=1..4`; at `n_0=2` one has `a <= (113-8 sqrt(178))/81 = 0.0773665...` and raw window `a_0 in [256/81, 4]`.

Moreover the SDPI margin `(S)` (`alpha_SDPI <= u-m`) implies raw fibre margin (`alpha_D <= alpha_SDPI`) and `alpha_D >= A_ord(n_0)`; in the boundary branch `u-m = 1+a`, so any full-range actual-Wilson `(S)` margin must obey `a >= A_ord(n_0)-1`. The combined boundary-branch window is therefore
\[
A_{\mathrm{ord}}(n_0)-1 \le a \le a_{\max}(n_0,K_W),\qquad a<1.
\tag{5}
\]
For `K_W=1`, (5) is empty for `n_0<=4` and first nonempty at `n_0=5`, where `a_min=3439/6561=0.524158... <= a <= 0.679967...`; at `n_0=6`, `a in [6095/14641=0.416297..., 0.738477...]`. Thus a full-range actual-Wilson `(S)` boundary-branch consumer cannot start at `n_0=2`; the raw `n_0=2` window treats `(S)` as an independent hypothetical input.

## 2. Revised consumer cards (`PROVED-CONDITIONAL`; actual-Wilson inputs open)

Notation: tower `n_j=2^j n_0`, `n'_j=n_j=2n_{j-1}`, `L_j=2^j L_0`; block data `(A_j,C_j,D_j)`, `alpha_{D,j}=lambda_min(D_j)^{-1}`, `W_j=n_j^2||C_j^*A_j^{-1/2}||^2`, `kappa_j=||A_j^{-1/2}C_jD_j^{-1}C_j^*A_j^{-1/2}||`, `S_{V,j}=D_j-C_j^*A_j^{-1}C_j`, `alpha_{SDPI,j}=lambda_min(S_{V,j})^{-1}`, `beta_{0,j}=||A_j^{-1/2}B_{c,j}A_j^{-1/2}||`; `R=cl range C_j^*`, effective margin `rho_j=1/lambda_min(D_j|_R)`; `ell=n_0 a_lat` (`a_k=2^{-k}a_lat`) is physical and distinct from fibre margin `a_0`.

### Card H2

**Hypotheses** uniformly over rungs `j=1..k` and intermediate laws: either the effective margin `(F_eff)` `rho_j<=R_D`, or the raw fibre margin `(F)` `alpha_{D,j}<=a_0`, or `(S)` alone (which implies `rho_j<=alpha_{D,j}<=u-m`); `(W)` `W_j<=K_W<infinity`; `(S)` `alpha_{SDPI,j}<=u-m` for `m>0`, `u>m`, `r=u/m>1` (boundary branch `u=2`, `m=1-a`, `r=2/(1-a)`); `(B)` `beta_{0,j}<=1+K_0/n_{j-1}`; and side conditions `n_{j-1}>K_1` for all `j`, `n_0>=2K_1`, with `K_1=min(R_D,u-m)K_W/8` in the effective form (raw form `K_1=a_0K_W/(4n_0)`, sharp level-uniform; `a_0K_W/8` is the `n_0=2` special case).

**Actual-Wilson admissibility addendum:** if `(F)` is full-space and uniform in `beta_W`, then `a_0>=A_ord(n_0)` and, in the boundary branch with `(S)`, (4)-(5) apply; for `K_W=1` the full-range boundary branch requires `n_0>=5`. If `(F_gi)` is gauge-invariant or weak-window only, state that explicitly; if only `(F_eff)` is assumed, the ordered-phase cap does not directly constrain `R_D` unless the soft mode lies in `R`.

**Effective-margin refinement and sharp Schur ceiling:** `kappa<=rho W/n'^2`, `(S)=>(F)=>(F_eff)` strictly, and under `alpha_D<=a_0`, `W<=K_W`, `0<=T<=c_0I`: with `q=a_0K_W/n'^2`, if `q<1` then `sup alpha_SDPI=a_0/(1-q)` (attained), while if `q>=1` then `alpha_SDPI` is unbounded. So `(F)+(W)` bounds `(S)` only when `a_0K_W<n'^2`, with the sharp ceiling; otherwise `(S)` is indispensable.

**Conclusion:** with `C_A:=u`,
\[
C_{B,j}=C_B^*(n_{j-1}):=\Bigl(1+\frac{K_0}{n_{j-1}}\Bigr)\Bigl(1+\frac{rK_1}{n_{j-1}-K_1}\Bigr),
\]
`(H2)` holds on the tower, and if `n_0>=2K_1` then with `K_inf:=K_0+rK_1`,
\[
\Gamma_k=\prod_{j=1}^k C_{B,j}\le\exp(\Gamma_{\mathrm{bd}}),\qquad
\Gamma_{\mathrm{bd}}=\frac{2K_\infty}{n_0}+\frac{8rK_1^2}{3n_0^2}.
\]
Without `n_0>=2K_1` the exponential bound fails (`n_0=1000,K_1=999,r=11/10,K_0=0`: `C_B^*(n_0)=1099.9>e^{5.12527}`); use the exact product or a later start level.

**Certified constant points** (`K_W=1, K_0=0`; exact rational `exp` intervals and exact 60-level products with proved tails):

| Point | `n_0` | `a` | `a_0` | `K_1` | `r` | `Gamma_bd` | `Gamma` bound | `varpi` closed / product | `m_*^{imp}` at `ell=2` closed / product |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| raw | 2 | 0 | 256/81 | 32/81 | 2 | 19648/19683 | 2.713453 | 0.184267 / 0.225537 | 0.00077931 / 0.00095385 |
| raw | 4 | 0 | 4096/2401 | 256/2401 | 2 | 1909504/17294403 | 1.116738 | 0.447733 / 0.449426 | 0.00189356 / 0.00190073 |
| raw | 5 | 0 | 10000/6561 | 500/6561 | 2 | 8033200/129140163 | 1.064181 | 0.469845 / 0.470426 | 0.00198708 / 0.00198954 |
| `(S)`-consistent | 5 | 3439/6561 | 10000/6561 | 500/6561 | 6561/1561 | 573800/4389309 | 1.139657 | 0.438728 / 0.440484 | 0.00185548 / 0.00186291 |
| `(S)`-consistent | 6 | 6095/14641 | 20736/14641 | 864/14641 | 14641/4273 | 4271904/62560993 | 1.070670 | 0.466998 / 0.467555 | 0.00197504 / 0.00197740 |

`varpi` uses `u=2,m=1` (raw) or `u=2,m=1-a` (`(S)`-consistent) and the rigorous `e^2<7.389057`. The seed point `n_0=2, a_0=2` (`Gamma_bd=7/12`, `Gamma_k<=1.792002`, `varpi>=0.279017`, exact product `1.651198`) is algebra-only for full-range `(F)`; its closed-form `varpi` exceeds the quartic raw `n_0=2` value by factor `exp(32665/78732)=1.5142...`, and the first actual-Wilson full-range boundary-branch-compatible certified value is the `(S)`-consistent `n_0=5` floor `0.438728`.

### Card BP / mass gap

Assume Card H2 (with addendum; effective form `(W),(S),(B)` suffices), plus `(H1)` `BP(n_0,varpi_0)` on the coarsest block-variable law (actual-Wilson all-tori `(H1)` is `OPEN`; the proven Cor. 166 window gives `varpi_0=1/2` only for `k>=12`, `b=2^k`, `0<=beta_k<=k+2`, even `2n_0+4<=L_0<=e^{2^k/(17k)}`), plus the Def.-44 diagonal continuum limit, nontriviality, bounded-`Z`/AC regularity and repaired Theorem A' inputs (`OPEN` for actual Wilson). Then Cor. 102 gives
\[
BP(n_k,\varpi),\qquad \varpi=\frac{\min(\varpi_0,1/u)}{\Gamma_k}\ge\frac{\min(\varpi_0,1/u)}{\exp(\Gamma_{\mathrm{bd}})},
\]
and every continuum limit satisfies `sigma(H) subset {0} union [m_*^{Cor102},infinity)` with
\[
m_*^{Cor102}=\frac{16\varpi}{625e^2\ell},\qquad
m_*^{imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}m_*^{Cor102},\qquad \ell=n_0a_lat.
\]
Certified floors at `ell=2` are in the table; `m_*^{imp}>0` survives all corrections. All actual-Wilson inputs remain open.

### Card E (Smith `E`, independent of fibre margin)

Smith `E` uses weights `w=(8,4,2,1)`: `D_N(h;S)=\sum_i w_i[2\log(1+\theta_i(S))-\log(1+\theta_i(2S))]\le 2/137` for all large `N` at one physical box `ell_0`, equivalently `(B_*)` or the FVC package. There is no fibre-margin edge. In the constrained pure-link flat-refined `Z_2` model, `(H2)` and `BP_loc(n_k,1)` hold with `(C_A,C_B,\Gamma)=(1,1,1)` but `D=45\log 2=31.1916>2/137`; conversely in the forward pure-link separator `E`, FVC, `(H1)`, reflection positivity/rank-one transfer and `BP_loc(n',1)` hold while `E'_{n'}(f_4)=0`, `Var(f_4)=v>0`, `E[f_4|c_b]=0` forces `C_A=\infty`. Actual-Wilson `E`, `(B_*)`, `E=>H2`, `H2+BP_loc=>E`, and the constructive-existence gates remain open.

## 3. Corrections and errata

1. **Quartic SU(2) spectrum supersedes cubic:** `(1-1/n')^3` and `A_ord=(2n_0/(2n_0-1))^3` are withdrawn for SU(2); the one-vertex holonomy-conjugation mode gives exact `(1-1/n')^4`, infimum `1/16`, and caps `lambda_0 <= (1-1/(2n_0))^4`, `a_0 >= (2n_0/(2n_0-1))^4`. Cubic survives only for abelian `Z_2/U(1)`.
2. **Seed sample `a_0=2` at `n_0=2` excluded:** full-range uniform actual-Wilson `(F)` requires `a_0>=256/81`; the sample is algebra-only for a restricted weak window.
3. **`(S)`-consistency start-scale floor:** since `(S)=>(F)` and `alpha_D>=A_ord(n_0)`, boundary-branch `(S)` requires `a>=A_ord(n_0)-1`; with `K_W=1` the combined window is empty for `n_0<=4` and first nonempty at `n_0=5` (`a in [3439/6561,0.679967]`).
4. **Literal `sup q<infinity` / `sup c_*<infinity` iff fails without a `W` lower bound:** `A=1, C=D=1/n'^2` gives `T>=0`, `W=kappa=1/n'^2`, `q=c_*=n'^2->infinity`, while `(W)` (`K_W=1`) and M2 (`K_1=1`) hold. Correct criterion is `sup rho<infinity` on the maximal class (`rho<=alpha_D`), or `sup_{0<W<=K_W} qW`; fibre margin remains the sufficient worst-case certificate.
5. **`varpi` digits:** exact `(1/2)e^{-7/12}=0.279017572885...`; certified interval `(0.2790175728, 0.2790175729)`. Earlier printed `0.279018` (rounded up), `0.2790175730` (lower endpoint too high) and `0.2790175986` (typo) are wrong; use `varpi>=0.279017`.
6. **2D Z2 `4x2` enumeration at `m=1/2`:** independent exhaustive `2^16` enumeration gives `P(+)=387/514`, `E[\sigma_p]=2P(+)-1=130/257`, `P(-1)=127/514`. Earlier values `E=387/514` (actually `P(+)`) and `P(-1)=127/1028` (half the true value) are wrong, and an earlier "exact match" replication of them is refuted. GKS `E>=1/2`, `P(-1)<=1/4` survive.
7. **Ordered-phase scope:** quartic holds in the flat/ordered limit on legal tori `n'=2n<M` in full space, attained by non-gauge-invariant one-vertex modes; at finite large `beta_W` only convergence of the projected Rayleigh quotient and `lambda_min<=R_beta` are asserted; gauge-invariant flat fibre space is trivial; not weak coupling, not a positivity refutation. The values are exact caps on any full-range uniform `lambda_0`.
8. **Wrap boundary and model-class scope:** if `n'>=M`, `D_block=c0 I` on `H_v` with `c0=(M/n')^4` (`lambda_min=1` at `n'=M`; `c0<1` for `n'>M`); `n'>M` is non-legal wrap, not a Wilson counterexample. Consumer towers always satisfy `n'<M`. A 4D positive local massive Gaussian at `M=4,n'=2` has an exact fibre Rayleigh quotient `5/7<1` (non-gauge model class); literal `J<=1/2` SU(2) character truncation yields a negative plaquette weight at `beta_W=2` (truncation-method obstruction only).
9. **Stale product-Haar baseline:** base-in-cube unit-plaquette count is `n'^3(n'+2)` with `T`-eigenvalue `1+2/n'` (`2, 5/3, 3/2` at `n'=2,3,4`), not `(n'+1)^2n'^2` / `(1+1/n')^2`; the ordered-phase theorems are unaffected.
10. **Notation:** hidden-layer fine cube side `n'_j=2n_j` (not `n_j`); weighted coherence `R_w=W=R_{coh}L/n'^2` (not `n'^6 W`); `ell=n_0a_lat` uses lattice spacing, not fibre margin.

**Preserved non-errata:** block sandwich `W/(c_0n'^2)<=kappa<=alpha_DW/n'^2`; effective bound `kappa<=rho W/n'^2` and hierarchy `(S)=>(F)=>(F_eff)`; Schur bracket `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)` with equality family `T_c=[[1,c],[c,1]]`; sharp `K_1=a_0K_W/(4n_0)`; necessity of `n_0>=2K_1`; S1 admissibility `c_0>=1+1/n'^2`; S2 non-realizability; product-Gaussian/Haar spectra; hidden-layer `SU(2)xZ2` model-class counterexample; dense reflection-positive common mode `720/47`; layered separator `E'=0, C_A=\infty`; non-gauge 4D Z2 Ising ordered-phase witness.

## 4. Missing actual-Wilson inputs (all `OPEN`)

| Node | Exact statement needed | Consumer |
|---|---|---|
| `(F)` full-space | Uniform `alpha_{D,j}<=a_0` (or `q_j<=a_0`) on every rung, torus, `beta_W`, intermediate law; if uniform in `beta_W`, necessarily `a_0>=A_ord(n_0)=(2n_0/(2n_0-1))^4`, and boundary `(S)` needs `a>=A_ord(n_0)-1` | raw transport `K_1=a_0K_W/(4n_0)` |
| `(F_eff)` | Uniform `rho_j<=R_D`, `rho=1/lambda_min(D|_R)`, `R=cl range C^*` | effective transport `K_1=min(R_D,u-m)K_W/8` |
| `(W)` | Uniform `W_j<=K_W` | Card H2 |
| `(S)` | Uniform `alpha_{SDPI,j}<=u-m`, `m>0`, `u>m` (implies `(F)` with `A_D=u-m`; full-range actual-Wilson needs `u-m>=A_ord(n_0)`; boundary start floor `n_0>=5` at `K_W=1`) | Card H2 (`C_A=u`, `r=u/m`) |
| `(B)` | Uniform `beta_{0,j}<=1+K_0/n_{j-1}` | Card H2 (`C_B^*`) |
| `(H1)` | Coarsest-scale `BP(n_0,\varpi_0)` on all tori | Card BP via Cor. 102 |
| Bridges | `E=>H2` (single-slice spatial fibre + Schur control) and `H2+BP_loc=>E` (finite-box thermal/multiplicity + unique-vacuum trace budget) | mass-gap route / mass-gap routeI |
| Continuum | Def.-44 diagonal limit, nontriviality, bounded-`Z`/AC, OS/regularity inputs | `BP => mass gap` |

Nothing here is an actual finite-coupling 4D SU(2) Wilson estimate, continuum mass-gap proof, or Clay claim; all such targets remain open.

## 5. Reproducibility

An accompanying exact-rational check script (`checks.py`, pure Python 3 standard library, deterministic) logs 275 PASS / 0 FAIL and certifies: quartic values `(1-1/n')^4`, cubic-quartic difference identity, `A_ord(n_0)` identities and values; quartic capacity table, exact feasibility algebra, rational brackets for raw `a_max` and the `(S)`-consistency floor (`n_0<=4` empty, `n_0=5,6` nonempty); rigorous Taylor/geometric rational intervals for all `exp` bounds; seed and revised `varpi`/`m_*^{imp}` values for raw `n_0=2,4,5` and `(S)`-consistent `n_0=5,6`, including exact 60-level dyadic products with proved tails; the effective-margin witness, Schur ceiling `q=1/2 -> alpha_SDPI=4`, `q`-counterexample, `T_c` equality, missing-`n_0>=2K_1` counterexample, Smith weights/flat-`Z_2` separation; the wrap-boundary and Gaussian algebra; and a fresh exhaustive `2^16` 2D Z2 `4x2` enumeration confirming `130/257`, `387/514`, `127/514`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
