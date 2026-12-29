# Ordered-phase block rigidity and quartic consumer window for the 4D SU(2) Wilson fibre margin

## Summary

Let `Lambda_M=(Z/M)^4`, `M=2L`, with legal cube side `n'=2n<M` (`1 <= n < L`), and let `T` be the cube-Dirichlet operator whose `H_v` compression is the fibre block `D_block`. In the flat (ordered) limit `beta_W -> infinity` of actual 4D SU(2) Wilson lattice gauge theory on a finite legal torus, we prove the following exact block structure:

1. The flat-limit operator is diagonal in the vertex-support decomposition of `L^2(mu_infty)` and has **zero cross-block coupling** `C_infty=Q T_infty P=0`.
2. Both diagonal blocks `A_infty` (coarse) and `D_infty` (fibre) have exact bottom positive eigenvalue `(1-1/n')^4`, attained by one-vertex holonomy-conjugation modes. The global full-space flat-limit minimum is `1/16` at `n'=2`.
3. `A_infty` has an infinite-dimensional kernel, the class functions of the torus holonomy tuple `h`, whereas at every finite `beta_W>0` the kernel of `A_beta` is only the constants. Consequently `lambda_min(A_beta) -> 0` and `A_beta^{-1/2}` is unbounded as `beta_W -> infinity`; the flat-limit identity `C_infty=0` does not establish a finite-`beta_W` ordered-phase bound on weighted coherence `W`.
4. In the flat-limit block, `alpha_D = alpha_SDPI = (n'/(n'-1))^4`, `kappa = rho = W = 0`, and `S_V=D_infty`.
5. Any full-space fibre-margin constant `a_0` uniform in `beta_W` along a consumer tower starting at `n_0` must satisfy
   `a_0 >= A_4(n_0) := (2n_0/(2n_0-1))^4`, `lambda_0 <= (1-1/(2n_0))^4`,
   which replaces the earlier cubic lower bound `(2n_0/(2n_0-1))^3`. The boundary-branch feasibility window is recomputed below; at `n_0=2`, `K_W=1`, `a=0` the allowed fibre-margin window is `a_0 in [256/81, 4]`, and the maximum boundary-branch parameter is `a_max=(113-8 sqrt(178))/81 in (0.077366,0.077367)` (previously `0.168033...`).

The results are exact finite-torus ordered-limit theorems and exact rational algebra. They do not prove a uniform finite-`beta_W` tower lower bound, a mass gap, or any continuum statement. The gauge-invariant sector is separate: its flat-limit fibre space is trivial, so the quartic cap applies to full-space fibre functions only.

## 1. Setup

Let `Lambda_M=(Z/M)^4`, `M=2L`, `n'=2n` with `1 <= n < L` (so `M >= n'+2`), `s=n'-1`, and let `B={2y : y in (Z/L)^4}` be the `L^4` block vertices. The straight-path `b=2` block map is `c(U)_{y,mu}=U_{2y,mu} U_{2y+e_mu,mu}`. For a positive probability measure `mu` on link configurations set

- `Q=E_mu[ . | c]`, `P=I-Q`, `H_c=Ran Q`, `H_v=ker Q`;
- for a cube anchor `x in Lambda_M`, `V_x` is the set of links based in `x+{0,...,n'-1}^4` and `P'_x f = E_mu[f | sigma(links outside V_x)]`;
- `T = n'^{-4} sum_{x in Lambda_M} (I-P'_x) = [[A,C],[C*,D]]` on `H_c oplus H_v`, `D=D_block=PTP|_{H_v}`;
- `alpha_D=1/lambda_min(D)`, `W=n'^2 ||C* A^{-1/2}||^2` (on the domain of `A^{1/2}`), `kappa=||A^{-1/2} C D^{-1} C* A^{-1/2}||`, `R=cl range C*`, `rho=||(P_R D^{-1} P_R)|_R||` (`rho=0` if `C=0`), `S_V=D-C* A^{-1} C`, `alpha_SDPI=1/lambda_min(S_V)`.

For actual 4D SU(2) Wilson measure `d mu_beta proportional to exp(beta_W sum_p s(U_p)) prod_e dU_e`, the ordered/flat limit `mu_infty` is normalized Haar measure on the closed subgroup of flat connections (all plaquette holonomies `I`). Flat connections are parametrized by vertex variables `g_v in SU(2)` and torus holonomies `h=(h_0,...,h_3) in SU(2)^4` as

`U_e = g_x U^0_e(h) g_y^{-1}`, `e=(x,y)`,

modulo the redundancy `(g_v,h) ~ (g_v k^{-1}, k h k^{-1})`, `k in SU(2)`, with `U^0(k h k^{-1})=k U^0(h) k^{-1}`. The coarse field `c` depends only on `(g|_B,h)`.

## 2. Flat-limit block theorem

Write `L^2(mu_infty)= oplus_{S subset V} H_S`, where `H_S` is the ANOVA/Peter-Weyl component whose dependence on the vertex variables `g_v` has exact nonempty vertex support `S`; `H_empty` consists of functions of `h` alone invariant under `h -> k h k^{-1}` (class functions of the torus holonomy tuple).

### Lemma 2.1 (sectors and cube action)

1. `H_c = oplus_{S subset B} H_S` and `H_v = oplus_{S not subset B} H_S`.
2. For every `S subset V`, `T_infty` preserves `H_S` and acts by
   `T_infty f_S = lambda(S) f_S`, `lambda(S)=|union_{v in S} A(v)|/n'^4`, `A(v)=v-{1,...,n'-1}^4`, `lambda(empty)=0`.

Proof. In the flat parametrization `c_{y,mu}=g_{2y}(U^0_{2y,mu}U^0_{2y+e_mu,mu})g_{2y+2e_mu}^{-1}`, so `c` depends only on `g|_B` and `h`; conversely the coarse field is a flat connection on `Lambda_L` with the same torus holonomies `h`, so `g|_B` and `h` (modulo the residual global redundancy) are determined by `c`. This gives item 1.

For item 2, the vertices whose incident links all lie in `V_x` are `I_x=x+{1,...,n'-1}^4`, so `A(v)={x: v in I_x}=v-{1,...,n'-1}^4` is a box of size `s^4`. Since `M>=n'+2`, the complement of `Q_x=x+{0,...,n'-1}^4` is connected and contains a noncontractible loop in every coordinate direction. Hence the exterior links determine every `g_v` with `v notin I_x` up to the holonomy centralizer and determine all `h_mu`; only the Haar variables `g_v` for `v in I_x` remain free. Conditional expectation `P'_x` therefore averages over `g_v` for `v in I_x`. On `H_S`, `P'_x f_S=f_S` if `S cap I_x=empty` and `P'_x f_S=0` otherwise (nontrivial vertex matrix coefficients have zero Haar mean). Thus `(I-P'_x)f_S=1_{S cap I_x != empty} f_S`, and averaging over `x` gives the number of anchors with `S cap I_x != empty`, which is `|union_{v in S} A(v)|`. QED.

### Lemma 2.2 (pair-union minimum and the `n'=2` equality case)

For distinct `v,w` one has

`|A(v) union A(w)| >= 2 s^4 - (s-1)s^3 = s^3(s+1) > s^4`.

For `s>=2` equality holds if and only if `w-v` is one of the eight unit coordinate vectors. For `s=1` (`n'=2`) every distinct pair attains the minimum `2=s^3(s+1)`.

Proof. In at least one coordinate the two cyclic boxes are distinct translates of an interval of length `s` in `Z_M`; their overlap there is at most `s-1`, while in each other coordinate it is at most `s`. Hence the intersection has size at most `(s-1)s^3`, giving the union bound. For `s>=2`, equality needs overlap `(s-1)s^3`, which forces clipping by exactly one unit in exactly one coordinate. For `s=1` the boxes are singletons, so distinct boxes are disjoint and every pair has union `2`. QED.

### Theorem 2.3 (ordered-limit block rigidity)

In the flat/ordered limit of actual 4D SU(2) Wilson on a finite legal torus:

1. `C_infty = Q T_infty P = 0` and `T_infty = A_infty oplus D_infty` with `A_infty=Q T_infty Q`, `D_infty=P T_infty P|_{H_v}`.
2. `D_infty > 0` and `lambda_min(D_infty)=s^4/n'^4=(1-1/n')^4`. It is attained by `f_{v,mu}=W_gamma - (1/2)tr(W_gamma) I_2` at any non-block vertex `v notin B`, where `W_gamma=g_v h_mu g_v^{-1}` is the holonomy of a noncontractible loop based at `v` in direction `mu`.
3. `A_infty >= 0`, `ker A_infty = H_empty` (class functions of `h`, nonzero and infinite-dimensional), and `lambda_min(A_infty|_{(ker A_infty)^perp})=(1-1/n')^4`, attained by the same singleton modes at block vertices `v in B`. In particular `ker T_infty=H_empty`.
4. In the flat-limit block, `alpha_D=alpha_SDPI=(n'/(n'-1))^4`, `kappa=rho=W=0`, `S_V=D_infty`; the Schur bracket is an equality.
5. The global ordered-limit full-space infimum is `1/16` at `n'=2`; the gauge-invariant flat fibre space is `H_v^{gi}={0}`.

Proof. By Lemmas 2.1 and 2.2, `T_infty` acts on each `H_S` by the scalar `lambda(S)`. If `S not subset B`, then `H_S subset H_v` and `T_infty H_S subset H_S subset H_v`, so `Q T_infty P=0` on every component; this proves item 1. For item 2, any nonempty `S not subset B` contains some vertex `v`, so `|union_{v in S} A(v)| >= |A(v)|=s^4`, with equality iff `S={v}`; a support with at least two vertices gives `s^3(s+1)>s^4` by Lemma 2.2. Non-block vertices exist (`15L^4>0`). For `v notin B`, `f_{v,mu}` is invariant under the flat redundancy and has vertex support `{v}`; by Schur orthogonality `E[W_gamma|c]=(1/2)tr(h_mu) I_2`, so `f_{v,mu} in H_v` and its eigenvalue is `lambda({v})=s^4/n'^4`. Item 3 is identical over `S subset B`: `S=empty` gives `lambda(empty)=0` and is precisely the invariant class functions of `h`; any nonempty `S subset B` has `|union A(v)|>=s^4`, and a block-vertex singleton `v in B` attains `s^4` with a coarse-measurable mode. Thus `ker T_infty=ker A_infty=H_empty`. Item 4 follows because `C_infty=0` gives `S_V=D_infty`, so `alpha_D=alpha_SDPI=(n'/s)^4`, while `C=0` gives `kappa=W=0` and `R=range C*={0}` gives `rho=0`. Item 5: `(1-1/n')^4` is strictly increasing in `n'>=2` with minimum `1/16` at `n'=2`; every gauge-invariant function of a flat connection factors through the coarse field because flat holonomies are coarse-visible, so `H_v^{gi}=0`. QED.

### Proposition 2.4 (singular kernel and the coherence limit)

At every finite `beta_W>0`, `ker T_beta = ker A_beta = C` (constants). In the flat limit, `ker A_infty=H_empty` is infinite-dimensional. Let `phi_0(U)=tr W_gamma(U)` be the trace of the holonomy around a fixed torus loop in direction `0`. Then `phi_0 in H_c`, has nonzero flat-limit variance, and

`lambda_min(A_beta) <= <phi_0,T_beta phi_0> / ||phi_0||^2 -> 0` as `beta_W -> infinity`.

Hence `A_beta^{-1/2}` is unbounded as `beta_W -> infinity`, and the flat-limit identity `C_infty=0` does not imply `W_beta -> 0` or provide an ordered-phase bound on `W`.

Proof. The finite-`beta_W` kernel statement is the finite-volume zero-mode classification: `ker T_beta=C`; if `f in H_c` satisfies `A_beta f=0`, then `0=<f,A_beta f>=<f,T_beta f>` gives `T_beta f=0`, hence `f` is constant, and conversely constants lie in `ker T_beta`. On `mu_infty`, `phi_0` depends on `h` only and every cube exterior determines `h`, so `P'_x phi_0=phi_0` for all `x` and `T_infty phi_0=0`, hence `phi_0 in H_empty`. At finite `beta_W`, `phi_0` is coarse-measurable because the product of coarse links along the torus loop is the fine torus-loop holonomy, so `phi_0 in H_c`. Moreover

`<phi_0,T_beta phi_0> = n'^{-4} sum_x E_beta[((I-P'_x)phi_0)^2]`.

Each term is a bounded finite ratio of Wilson expectations; by weak convergence `mu_beta -> mu_infty` on the compact link group, `(I-P'_x)phi_0=0` `mu_infty`-almost everywhere, and the finite-ratio continuity argument used for the flat-limit mode gives `<phi_0,T_beta phi_0> -> 0`. Meanwhile `||phi_0||^2 -> E_infty[(tr h_0)^2]=1` by SU(2) character orthogonality. Therefore `lambda_min(A_beta)<=<phi_0,T_beta phi_0>/||phi_0||^2 -> 0`. Since `A_beta` is positive on the orthogonal complement of constants, its smallest eigenvalue tends to zero and `A_beta^{-1/2}` is unbounded. QED.

Remark. Proposition 2.4 does not assert that `W_beta` diverges or converges; the range of `C_beta*` may or may not see the small eigenvalues of `A_beta`. It proves that continuity of `W_beta` at `beta_W=infinity` is unavailable from the flat-limit block algebra, so an argument "flat limit has `C=0,W=0`, therefore ordered-phase `(W)` holds" is invalid. Finite-`beta_W` ordered-phase coherence bounds remain open.

## 3. Correction to the quartic consumer window

### Theorem 3.1 (quartic ordered-phase cap)

Fix a consumer tower starting at coarse scale `n_0` (first rung fine cube `n'_1=2n_0`) and boundary-branch parameters `0<=a<1`, `m=1-a`, `u=2`, `r=2/(1-a)`, `K_1=a_0 K_W/(4n_0)`, `K_1^*=n_0(1-a)^2/[4(1+a)]`.

1. If a full-space fibre-margin bound `a_0` holds uniformly in `beta_W` on actual 4D SU(2) Wilson, then necessarily
   `a_0 >= A_4(n_0):=(2n_0/(2n_0-1))^4`, `lambda_0 <= (1-1/(2n_0))^4`.
2. A necessary condition for boundary-branch consumer feasibility is
   `A_4(n_0) K_W <= n_0^2 (1-a)^2/(1+a)`.
3. For `K_W=1`, condition 2 at `a=0` is `A_4(n_0)<=n_0^2`, which holds iff `n_0>=2`; the maximum allowed `a` is the smaller root
   `a_max(n_0) = (2+x-sqrt(x^2+8x))/2`, `x=A_4(n_0)/n_0^2`.
   At `n_0=1` the case `K_W=1` is infeasible (the threshold strengthens from the cubic `K_W<=1/8` to `K_W<=1/16`). At `n_0=2`: `x=64/81` and `a_max=(113-8 sqrt(178))/81 in (0.077366,0.077367)`; at `n_0=3,4,5,8` the lower decimal brackets are `0.426671, 0.588460, 0.679966, 0.808726`.
4. At `n_0=2, K_W=1, a=0` the allowed window is `a_0 in [256/81,4]`, equivalently `lambda_0 in [1/4,81/256]`. The previous cubic window `[64/27,4]` is excluded. A concrete counterexample to the cubic window is `(n_0=2, K_W=1, a=0.08, a_0=64/27)`: it satisfies the cubic budget `64/27 <= 4(0.92)^2/1.08 = 3.1348...` but violates the quartic condition `256/81 = 3.16049... > 3.1348...`.

Proof. The quartic flat-limit mode of Theorem 2.3 gives `lambda_min(D_block^{beta_W}) <= R_beta -> (1-1/n')^4`, so any uniform lower bound `lambda_0` satisfies `lambda_0 <= (1-1/n')^4`. At first rung `n'=2n_0` this is `lambda_0 <= (1-1/(2n_0))^4`, equivalent to `a_0>=A_4(n_0)`. Intersecting with the boundary feasibility `a_0 K_W <= n_0^2(1-a)^2/(1+a)` gives item 2. Item 3 solves the quadratic `(1-a)^2 >= x(1+a)`; item 4 substitutes `n_0=2` and certifies the rational/decimal bounds in the exact checks. QED.

### Corrected closed-form table

Notation: `K_W=1`, `a=0`, `a_0=A_4(n_0)` minimal, `K_0=0`, `r=2`; `log Gamma_bd = x+x^2/3` with `x=A_4(n_0)/n_0^2`; `varpi=(1/2)exp(-log Gamma_bd)`; `m_*^{imp}=varpi/(16 e^2 ell)` at `ell=2` using `e^2<7.389057`. All entries are certified by exact rational intervals and integer square-root bounds.

| `n_0` | `A_4(n_0)` | `(1-1/(2n_0))^4` | `K_W` cap at `a=0` | `a_max` (`K_W=1`) | `log Gamma_bd` | `varpi` floor | `m_*^{imp}` floor (`ell=2`) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16 | 1/16 | 1/16 | infeasible for `K_W=1` | - | - | - |
| 2 | 256/81 | 81/256 | 81/64 | `(113-8 sqrt(178))/81 = 0.077366..0.077367` | 19648/19683 | 0.184267 | 0.00077930 |
| 3 | 1296/625 | 625/1296 | 625/144 | 0.426671..0.426672 | 96912/390625 | 0.390143 | 0.00165000 |
| 4 | 4096/2401 | 2401/4096 | 2401/256 | 0.588460..0.588461 | 1909504/17294403 | 0.447732 | 0.00189356 |
| 5 | 10000/6561 | 6561/10000 | 6561/400 | 0.679966..0.679967 | 8033200/129140163 | 0.469844 | 0.00198708 |
| 8 | 65536/50625 | 50625/65536 | 50625/1024 | 0.808726..0.808727 | 156568576/7688671875 | 0.489921 | 0.00207198 |

At the corrected minimal point `n_0=2, a=0, K_W=1, a_0=256/81`: `K_1=32/81<=1/2`, `K_inf=64/81`, `log Gamma_bd=19648/19683=0.998222...`, `Gamma<=2.7134...`, `varpi>=0.184267`, `m_*^{imp}>=0.00077930` at `ell=2`. Earlier cubic-based rows with `log Gamma_bd=1552/2187` and `varpi>=0.245908` are internally valid for the cubic input `a_0=64/27` but that input is not admissible for full-space actual SU(2) Wilson. Any consumer calculation that used the cubic `A_ord(n_0)=(2n_0/(2n_0-1))^3`, `a_max=0.168033...`, `a_0=64/27`, or thresholds derived from them must be updated using `A_4(n_0)`.

### Scope lock for the gauge-invariant sector

The quartic modes are one-vertex holonomy-conjugation modes and are gauge-dependent. In the flat limit the gauge-invariant fibre space is trivial (`H_v^{gi}={0}`), and at `beta_W=0` the gauge-invariant fibre bottom is `lambda_min(D_block^{gi})=1+2/n'>1` from the corrected unit-plaquette anchor count `N_hit=n'^3(n'+2)`. Hence the ordered-phase cap `a_0>=A_4(n_0)` applies to the full-space fibre margin only; a gauge-invariant restricted margin needs its own lower bound and constants.

## 4. Audit note on the earlier flat-limit check record

The main quartic flat-limit theorem (the explicit one-vertex mode, eigenvalue `(1-1/n')^4`, and the lower bound over all vertex supports) is correct and is independently reproduced here. The archived check record of the earlier flat-limit manuscript, however, has two defects:

1. Its archived check log is empty (0 lines), and the manuscript prints a literal placeholder instead of the summary line. Rerunning the archived check script gives `SUMMARY PASS=88 FAIL=3`.
2. The three failures are auxiliary, not in the quartic eigenvalue theorem: two are the equality-characterization check at `n'=2` (where `s=1` and every distinct vertex pair attains the pair minimum `2`, at `M=4` all `255` nonzero offsets and at `M=6` all `1295`), and one is the finite `S_3` testbed norm. In the testbed basis `f_1=e_0-e_1`, `f_2=e_1-e_2` the invariant Gram matrix is `[[2,-1],[-1,2]]`, not the identity; the naive coordinate Frobenius average of the centered mode is `13/6`, while the invariant Hilbert-Schmidt average is `3/2`. The SU(2) Weyl class integral `E|f|_F^2 = E[2 sin^2 theta] = 3/2` is correct.

The corrected equality statement is: for `s=1` every distinct vertex pair attains the pair-union minimum `2`; for `s>=2` (legal `n'>=4`) equality holds exactly at the eight unit steps. The lower bound `s^3(s+1)>s^4` and the quartic bottom are unaffected.

## 5. Reproducible exact checks and open scope

A deterministic pure standard-library Python check script (no file reads, exact `fractions.Fraction` and integer arithmetic, plus high-precision rational alternating-series and integer-square-root bounds) runs 123 checks with 0 failures. It covers: torus geometry and box sizes; exhaustive pair-union minima on `(M,n')=(4,2),(6,2),(6,4)`; the `s=1` all-offset equality counts (`255` and `1295`); B-vertex pair minima above `s^4`; quartic value/infimum/monotonicity tables; exact Wallis/Weyl SU(2) moments; exact rational `S_3` representation, invariant Gram matrix, naive average `13/6` and invariant average `3/2`; simultaneous-conjugation orbit counts for holonomy tuples (`16` for `Z2`, `251` for `S_3`); exact block values `alpha_D=alpha_SDPI=(n'/(n'-1))^4` and `S_V=D` for `n'=2..100`; quartic `A_4(n_0)` tables for `n_0=1,2,3,4,5,8`; exact radical/decimal brackets for `a_max`; the counterexample at `a=0.08`; exact rational exponential bounds for `log Gamma_bd=19648/19683`; and tamper controls.

Open: actual 4D SU(2) Wilson uniform finite-`beta_W` tower fibre margin `(F)`, weighted coherence `(W)`, coarse SDPI margin `(S)`, relative excess `(B)`, common-mode/seam control `(SO)/(CM)`, coarse base bound `(H1)`, mass gap, and continuum existence remain open. Nothing here is promoted beyond the stated finite-torus ordered-limit theorems and exact consumer algebra.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
