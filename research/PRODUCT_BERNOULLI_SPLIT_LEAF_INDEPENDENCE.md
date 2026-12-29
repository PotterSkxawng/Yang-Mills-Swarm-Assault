# No-compression lemma for the Wall-II gap bundle: exact product-Bernoulli split-inequality towers with trivial diagonal limit and spectator normalization failure

## Summary

In the One Cube diagonal route to a continuum Yang-Mills mass gap, the three-leaf Wall-II bundle
\[
\{\text{diagonal split inequality }(H2)_{\rm diag},\ \text{Def.-44 diagonal limit with }H\neq\mathbb C\Omega,\ \text{uniform }Z/\mathrm{AC}\text{ regularity}\}
\]
is often written as if the last two inputs were bookkeeping attached to the split inequality. We give explicit exact finite-state counterexamples showing that they are logically independent in the abstract One Cube tower class:

1. **Exact split-inequality model (`Theorem 1`).** On a dyadic torus with representative block decimation and product Bernoulli(`p`) fine law, the split inequality `S(n',n; C_A,C_B)` holds with `(C_A,C_B)=(2,1)` for every `p in (0,1)`, every block factor `b>=2`, every cube size and torus size and in every dimension. The cube form also satisfies `E_n(f) >= Var(f)` for every mean-zero `f`, hence `BP(n,varpi)` for every `varpi <= 1` (in particular `BP(n,1/2)`), and the coarse lift has zero defect: `E'(Jg)=E^c(g)` for every coarse-measurable `g`.
2. **Trivial-limit tower (`Theorem 2`, Counterexample in the abstract finite-state tower class).** Take the above product Bernoulli tower with `n_0=2`, `L_0=8`, block factor `2`, and bias `p_k=1/(k+2)` at height `k>=12`. Uniform `(H1)`, uniform `(H2)_diag` with `C_A=2`, `C_B,j=1`, `Gamma=1`, uniform `Z_k=1`, bounded local observables and finite-range independence all hold. Yet every canonical block average has mean `p_k -> 0` and variance at most `1/(4 n_k^4) -> 0`, so the diagonal limit is the trivial state `H=C Ω`. Thus nontriviality of the Def.-44 limit is not a consequence of the split inequality plus regularity even with explicit constants, and the three-leaf bundle cannot lose its nontriviality leaf.
3. **Spectator normalization counterexample (`Theorem 3`).** A block-inflated Bernoulli tower satisfies `(H1)`, `(H2)_diag` with `(2,1)` (trivially: fibre variance `A=0`), a nontrivial diagonal limit (canonical block average variance `1/64`), and `Z_k=1`. Multiplying the unnormalized partition function by a spectator degeneracy `g_k=2^k` leaves the normalized measures, `(H1)`, `(H2)` and the nontrivial limit unchanged while making `Z_k` unbounded. Hence the uniform-`Z` normalization clause is also independent in any class closed under positive spectator factors. (The AC-regularity clause itself is not violated by this construction; the separation concerns the bounded-`Z` clause only.)

These are exact finite-state model-class results, not actual four-dimensional `SU(2)` Wilson theorems. They establish a sharp obstruction to shortening the Wall-II proof chain: every non-Wall-I Wall-II bundle containing the three-leaf core must retain at least three distinct leaf obligations (split inequality, nontriviality/amplitude control, uniform normalization); actual Wilson `(H2)`, the Def.-44 limit, regularity, `E`, reconstruction and the mass gap remain open.

## 1. Setup and definitions

We use the split-inequality formalism of `research/SDPI_H2.md` §1. On a fine torus `X'` with cube-resampling conditional expectations `P'_x` for cubes `V'_x` of side `n'`, put
\[
K'=\frac1{|X'|}\sum_x P'_x,\qquad
E'_{n'}(f)=c_0\langle f,(I-K')f\rangle_{\mu'}=\frac1{(n')^d}\sum_x \mu'(|f-P'_x f|^2),
\]
where `c_0=|X'|/(n')^d`. Let `c:X'->Y` be a coarse map, `ν=c_*μ'`, `Cf=E_{μ'}[f|c]`, and `E^c_n` the coarse cube form with coarse cube side `n=n'/b`. With
\[
A(f)=\mu'(\operatorname{Var}(f|c)),\qquad B(f)=E^c_n(Cf),\qquad E(f)=E'_{n'}(f),
\]
the split inequality `S(n',n;C_A,C_B)` is
\[
\frac{A(f)}{C_A}+\frac{B(f)}{C_B}\le E(f)\quad\text{for all real mean-zero }f.
\]
`BP(n,\varpi)` is the torus Poincare inequality `\varpi \operatorname{Var}_\mu(f)\le E_n(f)=\frac1{n^d}\sum_x \mu((f-P_x f)^2)` for every real mean-zero `f`.

## 2. Exact Walsh-character identities

Fix `p in (0,1)`. On the fine torus `X'=Z_M^d` with `M=bL`, fine cube `V'_x` of side `n'=bn`, coarse torus `Z_L^d`, coarse cube `W_y` of side `n`, take `μ'` to be the product Bernoulli(`p`) law, and let `c(x)_y=x_{by}` be representative decimation (one fine site per `b`-block becomes the coarse site). Set `ξ_i=1_{x_i=1}-p`, so `Eξ_i=0`, `Eξ_i^2=p(1-p)`. For a nonempty finite subset (mode) `S` of fine sites put
\[
u_S(x)=\prod_{i\in S}\xi_i .
\]
The `u_S` form an orthogonal basis of centered `L^2(μ')`, with `Var(u_S)=(p(1-p))^{|S|}=:v_S`.

**Lemma 1 (Walsh diagonalisation, exact).**
1. For each cube `V'_x`, `P'_x u_S=u_S` if `S∩V'_x=∅`, and `P'_x u_S=0` otherwise. Hence
   \[
   (I-K')u_S=a'_S u_S,\qquad a'_S=\frac1{M^d}\#\{x: V'_x\cap S\neq\emptyset\},
   \]
   and `E'_{n'}(u_S)=c_0 a'_S v_S`. Likewise the coarse form diagonalises on coarse characters `u_T`: `E^c_n(u_T)=c_0 a_T v_T`.
2. For every nonempty `S`, `a'_S >= (n')^d/M^d`: fixing `i in S`, the `(n')^d` cubes containing `i` all intersect `S`. Since `c_0=(L/n)^d=(M/n')^d`, the energy eigenvalue satisfies `\lambda'_S:=c_0 a'_S >= 1`, with equality for singleton `S`. Similarly `\lambda_T >= 1`.
3. For every coarse subset `T`, write `bT={by:y in T}`. Every fine cube `V'_x` of side `bn` in each coordinate contains exactly `n^d` coarse sites (multiples of `b`), and they form a coarse cube `W_{y_0(x)}` of side `n`. The map `x -> y_0(x)` is `b^d`-to-one and surjective. Therefore `a'_{bT}=a_T`, and
   \[
   E'_{n'}(Ju_T)=E^c_n(u_T),\qquad J u_T = u_{bT}.
   \]
   By linearity, `E'_{n'}(Jg)=E^c_n(g)` for every coarse-measurable `g`; in the notation of the SDPI formalism the defect and leakage vanish (`epsilon_D=0`, `ell=0`, `delta=0`, `beta=1`).
4. `C u_S = u_S` if `S subset bY`, and `C u_S=0` otherwise (a fibre coordinate has conditional mean zero). Hence `A(u_S)=0` for coarse-supported modes and `A(u_S)=v_S` for fibre modes.

*Proof.* `P'_x` is conditional expectation given the coordinates outside `V'_x`; a product of centered independent variables has conditional expectation zero if one of its factors lies in `V'_x`, and is unchanged otherwise. The count statements are immediate from the product structure on `Z_M^d` (in one coordinate, every interval of `bn` consecutive residues contains exactly `n` multiples of `b`). ∎

## 3. Theorem 1: exact split inequality with `(2,1)` and Poincare bound

**Theorem 1.** For every dimension `d>=1`, every `b>=2`, every `n,L>=1` with `M=bL`, every `p in (0,1)`:
1. the product Bernoulli(`p`) law under representative decimation satisfies `S(n',n;C_A=2,C_B=1)` with `n'=bn`;
2. `E'_{n'}(f) >= Var(f)` for every real mean-zero `f`, hence `BP(n,\varpi)` holds for every `\varpi<=1`, in particular `BP(n,1/2)`.

*Proof.* Expand `f=\sum_{S\neq\emptyset} c_S u_S`. By Lemma 1,
\[
E(f)=\sum_S c_S^2\lambda'_S v_S,\qquad \lambda'_S\ge1,
\]
\[
A(f)=\sum_{S\not\subset bY}c_S^2 v_S,\qquad
B(f)=E^c_n(Cf)=\sum_{S\subset bY}c_S^2 E^c_n(u_{S/b})
=\sum_{S\subset bY}c_S^2\lambda'_S v_S,
\]
using `E^c_n(u_T)=E'_{n'}(u_{bT})=\lambda'_{bT}v_T`. Thus
\[
\frac{A(f)}{2}+B(f)
=\sum_{S\not\subset bY}\frac{c_S^2 v_S}{2}+\sum_{S\subset bY}c_S^2\lambda'_S v_S
\le\sum_{S\not\subset bY}c_S^2\lambda'_S v_S+\sum_{S\subset bY}c_S^2\lambda'_S v_S
=E(f),
\]
because `\lambda'_S\ge1` on fibre modes, while `B` already carries the exact `\lambda'_S`. This is `S(2,1)`. For part 2, `E(f)=\sum_S c_S^2\lambda'_S v_S\ge\sum_S c_S^2 v_S=\|f\|_2^2=\operatorname{Var}(f)` on mean-zero functions. ∎

**Corollary 1.1.** A dyadic tower of product Bernoulli(`p`) laws with block factor `2` decimation at every step satisfies `(H2)_diag` with `C_{A,j}=2`, `C_{B,j}=1`, `Gamma=1` and `(H1)` `BP(n_0,1/2)` (indeed `BP(n_j,1)` at every level). Corollary 102 then returns `\varpi=\min(1/2,1/C_A)/\Gamma=1/2`, compatible with the direct `\varpi=1` Poincare bound.

## 4. Theorem 2: trivial diagonal limit with uniform `(H1)+(H2)_diag+REG`

Take `n_0=2`, `L_0=8`, `k>=12`, `n_j=2^j n_0`, `M_j=2^j L_0` (`j=0,\dots,k`), block factor `2`. The Corollary 166 domain holds: `L_0=8` is even, `2n_0+4=8<=L_0`, and `L_0=8<=exp(2^k/(17k))` for all `k>=12` (at `k=12`, `2^{12}/(17\cdot 12)=1024/51\approx20.078`, and the Taylor partial sum `\sum_{i=0}^7 x^i/i!\approx387560.74>8`). For each `k`, let `p_k=1/(k+2)` and let `μ_k^{(j)}` be the product Bernoulli(`p_k`) law on the torus of side `M_j=2^j L_0`, with level-`j` coarse map `c_j` the representative decimation `M_j -> M_{j-1}`. Decimation preserves product Bernoulli(`p_k`) and the ratios `n_j=2n_{j-1}`, `M_j=2M_{j-1}`, so this is a consistent dyadic block-spin tower.

- **`(H1)` and `(H2)_diag`:** Theorem 1 at every level gives `S(n_j,n_{j-1};2,1)` with constants independent of `j,k,p_k`, and `BP(n_0,1/2)` (indeed `BP(n_j,1)`) at every level. Thus `(H2)_diag` holds with `C_A=2`, `Gamma=\prod_i 1=1`.
- **Regularity/normalization:** `Z_k=1` uniformly; local block variables are bounded in `[0,1]`; distinct blocks are independent under the product law, so covariances of fixed-stencil block observables vanish outside a bounded neighbourhood, giving uniform finite-range AC-type bounds.
- **Trivial diagonal limit:** the canonical level-`k` block variable is the average of `n_k^4` independent Bernoulli(`p_k`) variables. Its mean is `p_k=1/(k+2)\to0` and its variance is `p_k(1-p_k)/n_k^4\le1/(4n_k^4)\to0` (at `k=12`, `n_{12}=8192`, bound `5.55\times10^{-17}`). Hence every fixed local block-average observable converges in probability to `0`; the diagonal limit exists and is the trivial state with `H=\mathbb C\Omega`, not a nontrivial Hilbert space. The existence half of the Def.-44 input holds; its **nontriviality** half fails.

**Corollary 2.1.** In the abstract finite-state dyadic tower class, `(H1)+(H2)_diag+REG` does not imply the nontriviality clause of the Def.-44 diagonal limit. Hence no leaf-compression argument valid in that class can delete the Def.-44 nontriviality leaf from the Wall-II bundle.

## 5. Theorem 3: nontrivial limit with spectator failure of uniform `Z_k`

**Block-inflated Bernoulli tower.** Fix `n_0=2`, `L_0=8`, and base i.i.d. Bernoulli(1/2) variables `Y_a` on the torus of side `L_0` (`8^4` independent bits). At level `j`, the torus has side `M_j=2^j L_0`; each fine site `x` is assigned `Y_{\lfloor x/2^j\rfloor}`, so each coarse site is replicated on a superblock of side `2^j` in each coordinate; coarse maps are representative decimation.

Then decimation maps level-`j` superblocks onto level-(j-1) superblocks with the same `Y` label, so the tower is consistent. Every fine function depends only on the base `Y` variables, and the coarse map is injective on the support, so fibre variance `A(f)=0`. Every fine cube of side `n_j=2^j n_0` contains `n_0^4` whole superblocks, matching the `n_0^4` coarse superblocks of a level-(j-1) cube of side `n_{j-1}`, so `E'(Jg)=E^c(g)` and `S(n_j,n_{j-1};2,1)` holds trivially (`A=0`, `B=E`). The base product Bernoulli law satisfies `E\ge\operatorname{Var}` by Theorem 1, so `BP(n_j,1/2)` holds. The canonical level-`j` block average is the average of `n_0^4=16` independent base bits; its variance is `(1/4)/16=1/64>0`, independent of `j`. Thus the diagonal limit exists and is **nontrivial**, with `Z_k=1`.

Now multiply the unnormalized partition functions by a positive spectator degeneracy `g_k=2^k`: `Z_k^{spec}=g_k Z_k`. The normalized measures, the Hilbert-space limit, `(H1)`, `(H2)_diag` and the nontrivial Def.-44 limit are unchanged (they are properties of normalized laws), while `Z_k^{spec}` is unbounded, violating the uniform-`Z` normalization clause. This is the spectator degeneracy mechanism used earlier for positive torus systems, now placed inside a tower that satisfies `(H1)+(H2)+DEF44`.

**Corollary 3.1.** In any class closed under positive spectator factors, `(H1)+(H2)_diag` plus a nontrivial Def.-44 limit does not imply the bounded-`Z` clause of the regularity input. (The AC-regularity clause is not separated by this construction.)

## 6. Consequence for the shortest Wall-II proof chain

The three-leaf Wall-II core is
\[
\{H2_{\rm diag},\ \text{Def.-44 existence/nontriviality},\ \text{uniform }Z/\mathrm{AC}\text{ regularity}\}.
\]
Theorem 2 rules out compressing it by discarding nontriviality: the compressed bundle admits the trivial-limit tower, for which no nonzero continuum gap conclusion exists. Theorem 3 rules out discarding the bounded-`Z` regularity clause from the three-leaf core in any class allowing spectators. Therefore:

1. Every Wall-II proof bundle containing this core has at least three semantically distinct leaf obligations: a split inequality, a nontriviality/amplitude input, and a uniform normalization input.
2. The shortest-chain leaf count of the repaired consumer graph (eight open leaves; seven under the printed-Balaban convention) is not shortened by this attack; the Wall-II routes retain their three-leaf core. The compression attempt yields an explicit obstruction rather than a shorter chain.
3. All actual four-dimensional `SU(2)` Wilson inputs - `(H2)_diag`, the Def.-44 limit/nontriviality, regularity, `E`, OPE/subtraction, `(I2)`, Ward/F3, Wightman reconstruction and the mass gap - remain **OPEN**. The separating towers are non-Wilson model classes; they do not promote any model-class result to Wilson and do not claim Wilson `(H2)` holds or fails.

| Leaf | Exact load-bearing content | Model-class status established here | Actual-Wilson status |
|---|---|---|---|
| Def.-44 diagonal limit, nontriviality `H\neq\mathbb C\Omega` | existence of the diagonal Def.-44 limit and `H\neq\mathbb C\Omega`; required to convert diagonal `BP(n_k,\varpi)` into a nonzero gap | **independent** of `(H1)+(H2)_diag` with `C_A=2`, `Gamma=1` and regularity normalization: Theorem 2 tower has trivial limit | `OPEN`; cannot be derived from `(H2)` alone |
| Uniform `Z` clause of regularity | uniform bound on `Z_k` along the diagonal tower (or uniform AC bound on observables) | **bounded-`Z` clause independent** of `(H1)+(H2)_diag` plus nontrivial Def.-44 limit under positive spectator `g_k=2^k` (Theorem 3); AC clause not separated here | `OPEN`; separate analytic input |

## 7. Reproducible exact checks

`product_bernoulli_split_checks.py` (pure Python 3 standard library, deterministic, reads no files) writes `product_bernoulli_split_checks.log` and reports **TOTAL PASS=24 FAIL=0**. It verifies:
- exact cube/coarse-cube count identities, `n^d` coarse sites per fine cube, start multiplicity `b^d`, and the lift-energy count identity on all coarse subsets (1D grids `b\in\{2,3\}`, `n\in\{1,2,3\}`, `L\in\{2,3,4,5\}` and a 2D tensor instance);
- exhaustive Walsh-character verification of `S(2,1)`, lift energy `E'(Jg)=E^c(g)`, `E\ge\operatorname{Var}`, normalisation, direct conditional-expectation verification of `P'_x u_S`, exact character orthogonality, and the general count bound `c_0 n'^d/M^d=1`;
- Corollary 166 dyadic-domain parameters (`n_0=2,L_0=8`), rational Taylor bound `exp(2^{12}/(17\cdot12))>8`, `(C_A,\Gamma)=(2,1)`, Corollary 102 `\varpi=1/2`, `BP` from `E\ge\operatorname{Var}`, trivial-limit bias and variance bound, unbounded spectator `g_k=2^k`, and exact `625/256` arithmetic;
- block-inflated tower decimation consistency, limit variance `1/64`, support split `A=0,B=E`, base `BP(n_0,1/2)`, and spectator invariance.

No external source is copied. The split-inequality formalism is taken from `research/SDPI_H2.md`; the One Cube/Corollary 102 consumer and Corollary 166 domain are from `research/THEOREM_A_TO_SMITH.md`; the spectator-defect mechanism is credited to earlier positive-torus constructions; the repaired leaf-count table is cited from the internal consumer-graph audit.

## 8. Final status

- **Theorem 1 (`PROVED`):** exact Walsh diagonalisation, `E'(Jg)=E^c(g)`, `S(n',n;2,1)` for all `p\in(0,1)`, `b\ge2`, `n,L`, dimensions, and `E_n\ge\operatorname{Var}` hence `BP(n,\varpi)` for `\varpi\le1`.
- **Counterexamples (abstract finite-state dyadic tower / positive-torus class, not Wilson):** a tower satisfying `(H1)+(H2)_diag+REG` with trivial diagonal limit; a tower satisfying `(H1)+(H2)_diag` with nontrivial Def.-44 limit whose uniform `Z_k` fails under a positive spectator.
- **OPEN (actual four-dimensional `SU(2)` Wilson):** all actual-Wilson inputs, including `(H2)_diag`, Def.-44 limit/nontriviality, regularity, `E`, OPE/subtraction, `(I2)`, Ward/F3, reconstruction, mass gap and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
