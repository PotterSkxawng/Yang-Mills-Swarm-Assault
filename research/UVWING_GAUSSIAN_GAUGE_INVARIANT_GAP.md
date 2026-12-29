# Gauge-invariant restriction of the Gaussian resampling reduction: exact strict gap, non-attainment on linear statistics, and the corrected UV-wing chain

## Integrator card

- **Exact claims / labels.**
  1. **New exact Gaussian gauge-invariant critical gap (`COUNTEREXAMPLE` + `ERRATUM` to the Gaussian sharpening claim, `PROVED` by exact Wiener-chaos diagonalization and exact rational arithmetic).** Take the one-dimensional `L=2` periodic `Z_2` lattice-gauge torus: two vertices, two oriented links, centered Gaussian link variables `X=(X_1,X_2)` with covariance `C=[[1,rho],[rho,1]]`, `|rho|<1`. The `Z_2` gauge group acts by the effective global sign flip `X -> -X`; the singleton cube family is `V_1={1}`, `V_2={2}` (`M=2` anchors, normalizing weight `m=1`), and `E_1(f)=E Var(f|X_2)+E Var(f|X_1)`. Then
     - the unrestricted constant is `lambda_1^{all} = 1-|rho|`, attained by the linear statistic `X_1+sign(rho) X_2`;
     - the gauge-invariant constant is `lambda_1^{gi} = 1-rho^2`, attained by the **quadratic** gauge-invariant statistic `H_2(X_1)+H_2(X_2)=X_1^2+X_2^2-2`;
     - **no nonconstant gauge-invariant linear statistic exists** (the first chaos is odd under the gauge flip);
     - the gap is strict: `lambda_1^{gi}-lambda_1^{all}=|rho|(1-|rho|)>0` for `0<|rho|<1`;
     - the compression is strict: `||Pbar||_{L^2_0}=(1+|rho|)/2`, while `||T_gi||:=||Pi_gi Pbar Pi_gi||_{A_0}=(1+rho^2)/2 < (1+|rho|)/2` for `0<|rho|<1`.
     At `rho=1/2`: `lambda_1^{all}=1/2`, `lambda_1^{gi}=3/4` (gap `1/4`; operator norms `||Pbar||=3/4`, `||T_gi||=5/8`). This refutes the Gaussian "infimum is attained on linear statistics" / generalized-eigenvalue formula for the gauge-invariant infimum claimed in the prior-wave operator reduction (Theorem 2 and Lemma 2.2(c) as applied to `lambda_n^{gi}`). The unrestricted equality `||Pbar_n||_{L^2_0}=||Tbar||_{H_1}` remains true for `lambda_n^{all}`.
  2. **Corrected Gaussian gauge-invariant theorem (`PROVED`, general finite gauge model).** For any gauge-invariant centered Gaussian law and any finite coordinate-block family, each conditional expectation `P_x` preserves the gauge-invariant subspace `A`; hence `Pbar_n` commutes with gauge averaging `Pi_gi` and splits `L^2=A oplus A^perp`. The gauge-invariant resampling constant is
     `lambda_n^{gi} = (M/m) (1 - ||Pi_gi Pbar_n Pi_gi||_{A_0})` (`A_0=A intersect L^2_0`, `m` the block multiplicity),
     not a first-chaos generalized eigenvalue in general. The all-chaos Gaussian lower bound `E_n(f) >= (m_C/M_C) Var(f)` (covariance spectral bounds) survives on `A` as a lower bound, but unrestricted sharpness and linear attainment do not transfer; the gauge-invariant optimizer may live in a higher Wiener chaos (quadratic in Claim 1).
  3. **Inherited-claim audit (`VERIFIED`/`PROVED`, exact arithmetic).** The unrestricted operator identity `lambda_n^{all}=(L^d/n^d)(1-||Pbar_n||_{L^2_0})` is correct; its equality with the gauge-invariant infimum is false and the corrected compressed identity is inherited from earlier compression/red-team work; independently re-certified on the `2x2` `Z_2` torus at `beta=0`: `lambda_1^{all}=1`, `lambda_1^{gi}=2`, `||Pbar||=3/4`, `||T_gi||=1/2` (32 gauge orbits of size 8, gauge-invariant characters = 32-element cycle space). Also verified: UV-wing legality and `c_G=11/(3pi^2)`, slope `1-(3/2)c_G log 2=0.613732289750...`, `L_k^4/n_k^4=2^{2k}/n_0^4`; Gaussian two-site ratios `3/4,1/2`, sharpness `N/(3N-2)>1/3`; even-parity boundary `Cov=I, E_1(x_1)=0`; `2`-bit tilted-parity `lambda_1=1-eps`; the `3`-bit law value `(3-sqrt(1+8eps^2))/2` (correct for its own 3-bit law; the earlier mis-scoping is not repeated here); smooth-mixture ratios `13/20, 301/10100, 30001/100010000`; bounded-density `a/b=1/3` PSD margins; Wilson constant-link quaternions giving `S=6L^4` and the vacuous density gate `exp(-12(k+2)2^{6k})` versus rate scale `2k log 2`. Scope note: the vertex-neighbourhood block normalization `m=n^3(n+1)` used in the recent Wilson-mixture sharpening is not the `m=n^4` base-link cube normalization of the operator reduction (`m=2` versus `n^4=1` at `n=1` in 4D); their constants must not be compared directly.
  4. **Corrected shortest UV-wing chain and precise failing lemma (`OPEN` for actual 4D SU(2) Wilson).** With `T_k=Pi_gi Pbar_{n_k} Pi_gi` acting on `A_0`, along `beta_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0`, `L_k^4/n_k^4=2^{2k}/n_0^4`:
     `(W_gi)` (bounded gauge-invariant `f_k` with `E_{n_k}(f_k)/Var(f_k)->0`) `<=>` `(O_gi)` `||T_k||_{A_0}=1-o(n_0^4 2^{-2k})`.
     The unrestricted condition `||Pbar_{n_k}||_{L^2_0}=1-o(n_0^4 2^{-2k})` is only necessary for `(W_gi)`; the converse is not available (already in non-Gaussian finite gauge models, and now also illustrated by the Gaussian strict compression gap Claim 1). The quoted conditional covariance route `(C)=>(W_gi)` is unchanged conditionally on the quoted Theorem 64/Corollary 166; no actual-Wilson witness or no-go is proved here.
  5. **Self-correction note.** An initial working premise that `P_x` might fail to preserve gauge-invariant functions was false: conditioning on exterior links commutes with gauge averaging for gauge-invariant laws (change of variables `W -> W-g`, using `mu` invariance and `f(W+g)=f(W)`). This was independently flagged by the recent red-team audit; our exact orbit check confirms it. The actual failure of the inherited identity is restriction of the variational set, not loss of invariance.
- **Scope:** Claims 1-2 concern finite-dimensional Gaussian lattice-gauge models (`1D L=2 Z_2` for the strict gap; general gauge-invariant Gaussian laws for the compression identity). Claim 3 audits model-class constants. Claim 4 is a reduction of the actual 4D SU(2) Wilson UV-wing target to an open gauge-invariant operator-rate lemma. **No finite-model, Gaussian, one-dimensional, or beta=0 statement is presented as an actual 4D SU(2) Wilson theorem; the actual-Wilson UV-wing target remains `OPEN`.** Whether the 4D cube-family specialization of the Gaussian theorem also admits a strict gauge-invariant gap is left `OPEN`.
- **Constants:** `C=[[1,rho],[rho,1]]`, `|rho|<1`; `lambda_1^{all}=1-|rho|`; `lambda_1^{gi}=1-rho^2`; gap `|rho|(1-|rho|)`; `||Pbar||_{L^2_0}=(1+|rho|)/2`; `||T_gi||=(1+rho^2)/2`; `rho=1/2`: `lambda_all=1/2`, `lambda_gi=3/4`, `||Pbar||=3/4`, `||T_gi||=5/8`; `rho=3/4`: `lambda_all=1/4`, `lambda_gi=7/16`; `2x2 Z2` beta=0: `lambda_all=1`, `lambda_gi=2`, `||Pbar||=3/4`, `||T_gi||=1/2`; UV-wing `c_G=11/(3pi^2)`, slope `0.613732289750...`, `L_k^4/n_k^4=2^{2k}/n_0^4`; density gate `exp(-12(k+2)2^{6k})`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 standard library, deterministic, exact `Fraction`/integer/`Decimal`; **291 PASS / 0 FAIL**, exit 0). Exploratory scratch scripts (`explore_op.py`, `explore_tilt.py`, `explore_gauss_gap.py`) are not certificates.
- **One-line public summary:** For a gauge-invariant Gaussian lattice-gauge model the unrestricted resampling constant is attained on linear statistics, but the gauge-invariant constant is not: its optimizer can be quadratic, it strictly exceeds the unrestricted value and its operator compression is strict; the corrected UV-wing criterion uses the compressed operator on gauge-invariant functions and the actual 4D SU(2) Wilson target remains open.
- **Opening exploited -> result -> ledger change:** prior-wave exact operator reduction and its Gaussian linear-attainment claim, plus the Wave-40 compression adjudication and Wave-51 red-team Z2 erratum (read-only) -> new exact Gaussian gauge-invariant strict-gap theorem and counterexample (1D `L=2` `Z_2` torus, exact formulas for all `rho`), corrected Gaussian gauge-invariant identity, inherited-constant audit, and restated failing lemma -> **C16-L1: unrestricted operator identity confirmed; gauge-invariant equality/linear-attainment in the Gaussian sector refuted by an exact rational counterexample and replaced by the compressed gauge-invariant operator criterion; actual 4D SU(2) Wilson UV-wing witness remains `OPEN`.**

---

## 1. Setting and the inherited claim

For a finite torus `Lambda_L=(Z/LZ)^d`, links `E`, a gauge-invariant probability measure `mu` on link configurations, a cube family `{V_x}` (`M=L^d` anchors) with every link in exactly `m=n^d` anchored cubes, and `P_x=E_mu[. | F_{V_x^c}]`, `Pbar_n=M^{-1}sum_x P_x`, the resampling functionals are

    E_n(f) = m^{-1} sum_x E_mu[Var_mu(f | F_{V_x^c})] = (M/m)( ||f||^2 - <f, Pbar_n f> )   (f mean-zero),
    lambda_n^{all}(mu) = inf_{f nonconstant} E_n(f)/Var_mu(f),
    lambda_n^{gi}(mu) = inf_{f nonconstant, gauge-invariant} E_n(f)/Var_mu(f).

The prior-wave operator reduction proved correctly that for every finite measure `mu`,

    lambda_n^{all}(mu) = (M/m)(1 - ||Pbar_n||_{L^2_0(mu)}).                                  (1.1)

It then asserted that the infimum over bounded gauge-invariant `f` equals the same expression. That assertion is false. Earlier compression work and the recent red-team audit established the correct general identity for gauge-invariant `mu`:

    lambda_n^{gi}(mu) = (M/m)(1 - ||T_n||_{A_0}),   T_n := Pi_gi Pbar_n Pi_gi,             (1.2)

where `A={f in L^2(mu): f gauge-invariant}`, `A_0=A intersect L^2_0`, and `Pi_gi` is the orthogonal projection onto `A` (gauge averaging). The key operator fact is that `P_x` *does* preserve `A`: for a gauge transformation `g` and gauge-invariant `f`,

    (P_x f)(U+g) = E[f(W) | W_{V_x^c} = U_{V_x^c}+g_{V_x^c}]
                 = E[f(W'+g) | W'_{V_x^c} = U_{V_x^c}] = E[f(W') | W'_{V_x^c} = U_{V_x^c}] = (P_x f)(U),

by the change of variable `W'=W-g`, gauge invariance of `mu`, and gauge invariance of `f`. Hence `P_x` commutes with `Pi_gi`, `L^2=A oplus A^perp` reduces `Pbar_n`, and (1.2) follows exactly as (1.1) does for the unrestricted space. The strict examples known from the prior compression work and red-team audit are non-Gaussian finite `Z_2` gauge models; the Gaussian sector's gauge-invariant sharpening had only been noted as an unresolved scope point. The present report settles it exactly.

---

## 2. Theorem A: exact Gaussian gauge-invariant strict gap and non-attainment on linear statistics

### 2.1 Model

Let `L=2` in dimension `d=1`: the torus has two vertices `0,1` and two oriented links `e_1:0->1`, `e_2:1->0`. The link variables are real `X=(X_1,X_2)` with the centered Gaussian law

    mu = N(0, C),   C = [[1, rho], [rho, 1]],   0 < |rho| < 1.

The `Z_2` lattice gauge group `{+-1}^{2}` acts on a link by multiplying its variable by the product of signs at its two endpoints; both links have the same endpoints `{0,1}`, so the effective gauge group is the single global sign flip

    X -> -X.

`mu` is gauge invariant (any centered Gaussian on `R^2` is invariant under simultaneous sign flip). The cube family at `n=1` is the singleton family `V_1={e_1}`, `V_2={e_2}`: `M=2`, `m=1`. The gauge-invariant subspace `A` consists exactly of the even functions `f(-X)=f(X)`. The two blocks and their conditional expectations are

    P_1 f = E[f | X_2],   P_2 f = E[f | X_1],   Pbar_1 = (P_1+P_2)/2,   E_1(f)=E Var(f|X_2)+E Var(f|X_1).

### 2.2 Theorem A (`PROVED`)

For every `0<|rho|<1`:

1. **Chaos decomposition and parity.** Let `H_1=span{X_1,X_2}` with inner product inherited from `L^2(mu)`. The Wiener chaos decomposition is `L^2(mu)=direct sum_{d>=0} Sym^d(H_1)`. The gauge flip acts on `Sym^d(H_1)` by `(-1)^d`, so the gauge-invariant subspace is
   `A = closure( direct sum_{d even>=0} Sym^d(H_1) )`, `A_0 = closure( direct sum_{d even>=2} Sym^d(H_1) )`.
   In particular `Sym^1(H_1) intersect A = {0}`, so **no nonconstant gauge-invariant linear statistic exists**.
2. **Action of `Pbar_1` on each chaos.** For `d>=1`, `Sym^d(span{X_1})=span{H_d(X_1)}` and `Sym^d(span{X_2})=span{H_d(X_2)}` are one-dimensional (`H_d` the probabilists' Hermite polynomial). Since conditional expectation preserves each Gaussian chaos and maps into functions of the conditioning variable,
   `P_1|_{Sym^d} = |v_d><v_d|`, `P_2|_{Sym^d} = |u_d><u_d|`,
   where `u_d=H_d(X_1)/sqrt(d!)`, `v_d=H_d(X_2)/sqrt(d!)` are unit vectors. The bivariate Gaussian Hermite identity gives
   `<u_d,v_d> = rho^d` (since `E[H_d(X_1)H_d(X_2)] = d! rho^d`).
   On `span{u_d,v_d}`, `Pbar_1=(|u_d><u_d|+|v_d><v_d|)/2` has eigenvalues `(1+-|rho|^d)/2`; this span is invariant and its orthogonal complement in `Sym^d` is annihilated by `Pbar_1` (for `d>=2`). Hence
   `||Pbar_1|_{Sym^d}|| = (1+|rho|^d)/2` for every `d>=1`.
3. **Unrestricted constant.** Over all `d>=1`, `|rho|^d <= |rho|` with equality exactly at `d=1`, so
   `||Pbar_1||_{L^2_0} = (1+|rho|)/2`, and by (1.1)
   `lambda_1^{all}(mu) = 2(1-(1+|rho|)/2) = 1-|rho|`.
   It is attained on the first-chaos linear statistic `h=X_1+sign(rho) X_2`, which has `Var(h)=2(1+|rho|)` and `E_1(h)=2(1-rho^2)`. This confirms the unrestricted equality `||Pbar_1||=||Tbar||_{H_1}` and linear attainment.
4. **Gauge-invariant constant.** `A_0` consists of the even chaoses `d>=2`; their norms are `(1+rho^d)/2` with `rho^d>=0` and maximum at `d=2` because `0<=rho^2<1` implies `rho^d<=rho^2` for even `d>=2`. Therefore
   `||T_1||_{A_0} = (1+rho^2)/2`, and by (1.2)
   `lambda_1^{gi}(mu) = 2(1-(1+rho^2)/2) = 1-rho^2`.
   The supremum is attained on the `d=2` symmetric vector `u_2+v_2`, i.e. on the gauge-invariant quadratic statistic
   `q(X)=H_2(X_1)+H_2(X_2)=X_1^2+X_2^2-2`.
   Directly, `Var(q)=4(1+rho^2)` and `E_1(q)=4(1-rho^4)`, so `E_1(q)/Var(q)=1-rho^2`.
5. **Strict gap and strict compression.** For `0<|rho|<1`,
   `lambda_1^{gi}-lambda_1^{all} = (1-rho^2)-(1-|rho|) = |rho|(1-|rho|) > 0`,
   and `||T_1||_{A_0}=(1+rho^2)/2 < (1+|rho|)/2=||Pbar_1||_{L^2_0}`. At `rho=1/2`: `lambda_1^{all}=1/2`, `lambda_1^{gi}=3/4`, gap `1/4`, `||Pbar_1||=3/4`, `||T_1||=5/8`. `square`

### 2.3 Exact values and the inherited Gaussian formula

| `rho` | `lambda_all = 1-|rho|` | `lambda_gi = 1-rho^2` | gap `|rho|(1-|rho|)` | `||Pbar||=(1+|rho|)/2` | `||T_gi||=(1+rho^2)/2` |
|---:|---:|---:|---:|---:|---:|
| `1/2` | `1/2` | `3/4` | `1/4` | `3/4` | `5/8` |
| `-1/2` | `1/2` | `3/4` | `1/4` | `3/4` | `5/8` |
| `1/3` | `2/3` | `8/9` | `2/9` | `2/3` | `5/9` |
| `3/4` | `1/4` | `7/16` | `3/16` | `7/8` | `25/32` |
| `1/4` | `3/4` | `15/16` | `3/16` | `5/8` | `17/32` |

**Consequences for the inherited Gaussian theorem.**
- The unrestricted identity `||Pbar_n||_{L^2_0}=||Tbar||_{H_1}` and the generalized-eigenvalue formula
  `lambda_n^{all}=(1/n^4) min_{a!=0} sum_x a_{V_x}^T K_{V_x} a_{V_x}/(a^T C a)`, `K_V=((C^{-1})_{VV})^{-1}`, are correct for `lambda_n^{all}`. For the gauge-invariant constant `lambda_n^{gi}` they compute the wrong object in general; in Theorem A they give `1-|rho|` while the true gauge-invariant value is `1-rho^2>1-|rho|`.
- The claim that for centered Gaussian `mu` the infimum defining `lambda_n` is attained on a linear statistic is false when `lambda_n` is the gauge-invariant infimum: here no nonconstant gauge-invariant linear statistic exists, and the minimizer is quadratic.
- The all-chaos Gaussian barrier `E_n(f)>=(m_C/M_C)Var(f)` with `m_C I<=C<=M_C I` (`m_C=1-|rho|`, `M_C=1+|rho|`) remains valid on all `f`, including gauge-invariant `f`, but is far from sharp: `(1-|rho|)/(1+|rho|) <= 1-rho^2`. Sharpness of `m_C/M_C` is an unrestricted statement and does not transfer to `lambda_n^{gi}`.
- The corrected Gaussian gauge-invariant theorem is (1.2): for any gauge-invariant Gaussian law, `lambda_n^{gi}=(M/m)(1-||Pi_gi Pbar_n Pi_gi||_{A_0})`. The restricted operator is not a first-chaos quantity: in Theorem A its norm lives entirely in the second Wiener chaos (`||T_gi|| = ||Pbar|_{Sym^2}||`), while the first chaos is purely gauge-variant.

**Scope.** Theorem A is a one-dimensional `L=2` `Z_2` lattice-gauge model with Gaussian real link variables, not a 4D SU(2) Wilson measure. It refutes the dimension-free Gaussian equality/linear-attainment statements used in the operator reduction; it does not assert a 4D cube-family Gaussian counterexample (that specialization is left open).

---

## 3. Corrected Gaussian gauge-invariant theorem and inherited operator audit

**Theorem B (`PROVED`; gauge-invariant compression for Gaussian measures).** Let `mu` be a centered Gaussian law on a finite coordinate family, invariant under a compact gauge group `K` acting orthogonally on coordinates and preserving every block `V_x` (so gauge transformations act within `V_x` and within `V_x^c`). Then `P_x` preserves the gauge-invariant subspace `A`, `Pbar_n` commutes with `Pi_gi`, and `lambda_n^{gi}=(M/m)(1-||Pi_gi Pbar_n Pi_gi||_{A_0})`.

*Proof.* The preservation/commutation argument is the change-of-variables calculation of Section 1, valid for any gauge-invariant `mu`. Orthogonality of `K` makes the gauge action unitary on `L^2(mu)`, so `Pi_gi` is an orthogonal projection. Each `P_x` is a self-adjoint orthogonal projection; preservation of `A` gives `P_x Pi_gi = Pi_gi P_x = Pi_gi P_x Pi_gi`, hence `T_n=Pi_gi Pbar_n Pi_gi=Pbar_n|_{A_0}` is self-adjoint on `A_0`, and the restricted variational identity (1.2) follows. `square`

**Inherited operator audit (exact).** On the `2x2` `Z_2` torus (`d=2`, `L=2`, `8` links, `256` equally weighted configurations, `32` gauge orbits of size `8`, blocks `V_x` = two positive links from each vertex) at `beta=0` (product Haar):

- gauge-invariant Walsh characters are exactly the `32` characters of the `5`-dimensional cycle space; every `P_x` maps all `32` orbit indicators into gauge-invariant functions;
- for a link subset `A`, `Pbar_1 chi_A = (1-N(A)/4) chi_A`, `N(A)=#{anchors x: V_x intersect A != empty}`; `N({e})=1` for a single link, so `||Pbar_1||=3/4`, `lambda_1^{all}=4(1-3/4)=1`;
- for a nonzero cycle `B`, `N(B)>=2`, with equality for the winding loop of length `2`, so `||T_1||_{A_0}=1/2` and `lambda_1^{gi}=4(1-1/2)=2`;
- thus `lambda_1^{gi}=2 > 1=lambda_1^{all}` and `||T_1||=1/2<3/4=||Pbar_1||`, independently re-certifying the earlier non-Gaussian strict gap and the correction of the unrestricted identity.

This audit uses only exact `Fraction` arithmetic and serves as an independent check of the inherited compression/red-team results; it is not claimed as new.

---

## 4. Corrected shortest UV-wing chain and precise failing lemma

Let `Lambda_{L_k}` be the 4D torus with `L_k=2^{3k/2}`, `beta_k=k+2`, `n_k=2^k n_0` (`n_0>=2` fixed), `mu_k` the actual SU(2) Wilson measure. Then `L_k^4/n_k^4=2^{2k}/n_0^4`. With `A_k`, `A_{k,0}` the gauge-invariant mean-zero subspaces and `T_k=Pi_gi Pbar_{n_k} Pi_gi`, the shortest unconditional equivalence is:

    (W_gi): exists bounded real gauge-invariant f_k with E_{n_k}(f_k)/Var_{mu_k}(f_k) -> 0
      <=>  (O_gi): ||T_k||_{A_{k,0}} = 1 - o(n_0^4 2^{-2k}).                               (4.1)

**Proof of (4.1).** For bounded gauge-invariant mean-zero `f`, the exact identity `E_{n_k}(f)= (L_k^4/n_k^4)( Var_{mu_k}(f) - <f,T_k f> )` holds by (1.2); dividing by `Var`, taking infima as in Theorem B gives `lambda_{n_k}^{gi}(mu_k)=(2^{2k}/n_0^4)(1-||T_k||_{A_{k,0}})`. Thus `lambda_{n_k}^{gi}->0` iff `1-||T_k||=o(n_0^4 2^{-2k})`, and `lambda_{n_k}^{gi}=inf E/Var` over bounded gauge-invariant functions (bounded dense in graph norm). `square`

**What is not equivalent.** Since `||T_k||<=||Pbar_{n_k}||_{L^2_0}`, `(O_gi)` implies the unrestricted condition `(O_full): ||Pbar_{n_k}||_{L^2_0}=1-o(n_0^4 2^{-2k})`, but `(O_full)` does not imply `(O_gi)`: in the non-Gaussian `Z_2` models the unrestricted norm is strictly larger than the gauge-invariant restriction, and Theorem A gives a Gaussian strict-compression example. Thus `(O_full)` is only a necessary condition for `(W_gi)`. The vertex-neighbourhood block normalization `m=n^3(n+1)` of the recent Wilson-mixture bound differs from the base-link cube normalization `m=n^4` used here, so that mixture constant must not be plugged into (4.1) without conversion.

**Status for actual 4D SU(2) Wilson.** Neither `(W_gi)` nor `(O_gi)` is proved or refuted along the UV wing:
- finite `beta` on a fixed torus: `lambda_n^{gi}(mu_{L,beta})>0` (strictly positive density; gauge-invariant `lambda` is positive), and `lambda_n^{gi}(mu_{L,beta})->0` as `beta->infinity` for fixed `n<L` under the explicit non-concentration condition on the flat limit; fixed-torus statements, not UV-wing ones;
- gates: the bounded-density gate gives only `lambda_{n_k}>=a/b>=exp(-12(k+2)2^{6k})`, vacuous against the required `o(2^{-2k})` rate; the Gaussian `m/M` gate applies only to Gaussian proxies and does not bound actual Wilson;
- the quoted conditional covariance implication `(C)=>(W_gi)` (mesoscopic covariance lower bound with exponentially/polynomially small error) is unchanged conditionally on the quoted Theorem 64/Corollary 166; no unconditional Wilson lower bound or witness exists.

---

## 5. Exact checks (`checks.py` -> `checks.log`, 291 PASS / 0 FAIL, exit 0)

Pure Python 3 standard library, deterministic, exact `Fraction`/integer arithmetic (with `Decimal` only for the UV-wing logarithm/legality values and numeric display). Sections:

- **S0:** `c_G=11/(3pi^2)`, slope `1-(3/2)c_G log2` to `1e-45`; UV legality for all even `k=12..60` (`L_0` even, `2n_0+4<=L_0`, `log L_0<=2^k/(17k)`, `3n_k-2<=d_k<=L_k/4`, `delta_k=2+slope*k`); exact `L_k^4/n_k^4=2^{2k}/n_0^4` at `k=12,16,20,40`.
- **S1:** `2x2 Z_2` torus exact certificate: 32 orbits of size 8; gauge-invariant characters = 32 cycle-space characters; every `P_x` preserves gauge invariance; `Pbar` eigenvalues `1-N(A)/4`; `N({e})=1`; `min_{B!=0 cycle}N(B)=2`; `lambda_all=1`, `lambda_gi=2`, `||Pbar||=3/4`, `||T_gi||=1/2`.
- **S2:** Theorem A for `rho=1/2,-1/2,1/3,3/4,1/4`: positive definiteness; exact `lambda_all=1-|rho|`, `lambda_gi=1-rho^2`, gap `|rho|(1-|rho|)>0`; chaos norm formula `(1+|rho|^d)/2` for `d=1..8` with maxima at `d=1` (odd) and `d=2` (even); exact witness ratios for linear `X_1+sign(rho)X_2` and quadratic `H_2(X_1)+H_2(X_2)`; exact quadratic-sector matrices `Q,V` and rational PSD/zero-determinant certificates `Q-(1-rho^2)V >= 0`, null vector `(1,1,0)`, and `Q-(1-|rho|)V >= 0`; exact headline values `rho=1/2` etc.
- **S3:** inherited constants: 2-bit tilted parity exact `lambda_1=1-eps` (`eps=1/2,3/4,1/3,4/5`); 3-bit formula `(3-sqrt(1+8eps^2))/2` correct for the 3-bit law and distinct from the 2-bit value at `eps=1/2`; Gaussian two-site ratios `3/4,1/2`, precision inverse, sharpness `N/(3N-2)>1/3`; even-parity boundary `Cov=I, E_1(x_1)=0, Var=1`; smooth-mixture ratios; bounded-density `a/b=1/3` PSD margins; constant-link quaternion action `S=6` per site; density-gate exponents `168*2^72` and dominance over `2k log2` at `k=12,16,20`; block-multiplicity note `m=n^3(n+1)=2 != n^4=1` at `n=1` in 4D.
- **S4:** negative/corruption controls: indefinite matrices rejected; `lambda_gi=lambda_all` and `||T_gi||=||Pbar||` false at `rho=1/2`; pushing the PSD eigenvalue below `1-rho^2` rejected; wrong quadratic witness `(1,0,0)` gives `15/16` not `3/4`; linear not gauge invariant while quadratic is; the 3-bit value is not the 2-bit value.

Reproduce from the report's working directory: `python3 checks.py > checks.log 2>&1` (exit `0`, final line `SUMMARY: PASS=291 FAIL=0`).

---

## 6. Limits and bottom line

- **Proved:** exact Theorem A (Gaussian gauge-invariant strict gap `1-rho^2>1-|rho|`, non-attainment on linear statistics, strict compression `(1+rho^2)/2<(1+|rho|)/2`, quadratic optimizer) for the `1D L=2 Z_2` lattice-gauge Gaussian torus; exact Theorem B (compressed gauge-invariant operator identity for gauge-invariant Gaussian laws); independent exact re-certification of the `2x2 Z_2` beta=0 gap and all inherited model-class constants; corrected failing lemma (4.1) and its one-sided relation to the unrestricted criterion.
- **Not claimed:** no 4D cube-family Gaussian strict-gap claim (left open); no actual 4D SU(2) Wilson UV-wing witness or covariance lower bound; no `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)`, mass-gap, or continuum statement. All actual-Wilson UV-wing targets remain `OPEN`.
- **Bottom line for the ledger:** the Gaussian sector's gauge-invariant resampling constant is governed by the compressed operator `Pi_gi Pbar_n Pi_gi` on the gauge-invariant mean-zero subspace, not by the first-chaos operator or its linear generalized eigenvalue; this is now certified by an exact rational Gaussian counterexample in addition to the earlier non-Gaussian finite-gauge gaps. The shortest actual-Wilson chain is the corrected `(W_gi)<=>(O_gi)` equivalence, with the precise open rate `||T_k||_{A_{k,0}}=1-o(n_0^4 2^{-2k})`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
