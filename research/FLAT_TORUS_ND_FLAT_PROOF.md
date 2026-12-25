# Flat-link center cocycle symmetries resolve the fixed-torus zero-temperature non-concentration condition for 4D SU(2) Wilson

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (exact symmetry lemma, all finite tori): for every torus side `L >= 2` and every `eta in {+1,-1}^4` there is a flat `Z2` 1-cocycle `s^eta` on links, with values in the center `{+I,-I}` of `SU(2)`, such that `T_eta(U)_e = s^eta_e U_e` is an involution preserving every plaquette holonomy exactly (`(T_eta U)_p = U_p`) and preserving product Haar measure. Hence every finite-temperature SU(2) Wilson measure `mu_{L,beta}` on `Lambda_L`, and every weak limit point `nu` as `beta -> infinity`, is `T_eta`-invariant.
  2. `PROVED` (flat-class sign-flip action): on flat connections, identified up to gauge with conjugacy classes of commuting holonomy quadruples `[h_0,h_1,h_2,h_3]` in `SU(2)`, the map `T_eta` sends `[h]` to `[eta h] := [eta_0 h_0, ..., eta_3 h_3]`.
  3. `PROVED` (no fixed flat class): no conjugacy class of a commuting quadruple in `SU(2)^4` is fixed by all 16 maps `[h] -> [eta h]`.
  4. `PROVED` (resolution of `(ND_flat)`): every weak limit point `nu` of `mu_{L,beta}` as `beta -> infinity` is supported on flat connections and is not supported in a single gauge class. Consequently for every fixed `L >= 2` and every integer `1 <= n < L`, `lim_{beta -> infinity} lambda_n(mu_{L,beta}) = 0`, and there exist bounded real gauge-invariant functions `f_beta` on `Lambda_L` with `E_n(f_beta)/Var(f_beta) -> 0` as `beta -> infinity`.
  5. `OPEN` (unchanged): the actual UV-wing sequence `beta_k = k+2`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0` remains open for `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)` and `(SVG-W)`. The present theorem is a fixed-torus `beta -> infinity` statement and gives neither a rate nor uniformity in `L`; it is not a UV-wing theorem.
- **Scope.** Actual 4D SU(2) Wilson lattice gauge measure on a fixed finite four-dimensional torus, all inverse couplings `0 <= beta < infinity`, and its zero-temperature weak limits; plus the exact abstract symmetry and conjugacy lemmas. Finite-group checks verify special cases only; the general proofs are in Sections 2 to 4.
- **Constants.** Cocycle: `s^eta_e = eta_mu` for a positive `mu`-directed edge with base coordinate `x_mu = L-1`, and `s^eta_e = +1` otherwise; holonomy action `h_mu -> eta_mu h_mu`; torus link count `4L^4`, plaquette count `6L^4`; exterior straight-loop count `L^3 - n^3 > 0` for `1 <= n < L`; operator identity `lambda_n = (L^4/n^4)(1 - ||Pbar_n||)` with `Pbar_n = L^{-4} sum_x P_x`.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.
- **One-line public summary.** Independent center sign-flip cocycles are exact symmetries of the finite-temperature SU(2) Wilson measure and act on flat holonomies without fixing any flat gauge class, so the zero-temperature weak limit is not confined to one gauge class and the fixed-torus resampling-Poincare constant vanishes as temperature goes to zero; the UV-wing scaling remains open.
- **Opening exploited.** The preceding-wave exact operator reduction of `(GC*_1)` and its fixed-torus flat-limit theorem, which left open the explicit non-concentration condition `(ND_flat)` on the zero-temperature weak limit measure; the opening is resolved here by exact flat-link center cocycle symmetries.
- **Ledger item moved.** `C16-L1`: the named open sub-item `(ND_flat)` moves from `OPEN` to `PROVED`; the preceding-wave fixed-torus theorem moves from `PROVED-CONDITIONAL` on `(ND_flat)` to unconditional `PROVED`; an actual-Wilson fixed-torus zero-temperature bounded gauge-invariant witness with `E_n/Var -> 0` is established. The UV-wing content of `C16-L1` remains `OPEN`.

---

## 1. Setting and inherited inputs

Let `Lambda_L = (Z/LZ)^4` with `L >= 2`, let `E_L` be its `4L^4` oriented links, and let `G = SU(2)`. Links are `U_e in G`. For a positively oriented plaquette `p` with base `x` in the `(mu,nu)` plane, `mu < nu`, the plaquette holonomy is

    U_p = U_{x,mu} U_{x+e_mu,nu} U_{x+e_nu,mu}^{-1} U_{x,nu}^{-1}.

The SU(2) Wilson action and finite-temperature measure are

    S(U) = sum_p (1 - (1/2) Re Tr U_p),      dmu_{L,beta}(U) = Z_{L,beta}^{-1} e^{-beta S(U)} dU_Haar,

where `beta in [0, infinity)` and `dU_Haar` is the product Haar measure on `G^{E_L}`. For a probability measure `mu` on `G^{E_L}`, integer `1 <= n <= L`, and anchor `x in Lambda_L`, let `V_x` be the set of links of the side-`n` cube anchored at `x`, let `P_x f = E_mu[f | F_{V_x^c}]`, and define

    E_n(f) = n^{-4} sum_{x in Lambda_L} E_mu[(f - P_x f)^2],       lambda_n(mu) = inf E_n(f)/Var_mu(f),

the infimum over nonconstant bounded real gauge-invariant `f`. The exact identity

    lambda_n(mu) = (L^4/n^4) (1 - ||Pbar_n||_{L^2_0(mu)}),       Pbar_n = L^{-4} sum_x P_x,

and the fixed-torus flat-limit semicontinuity input are taken from the preceding-wave operator reduction: for every `beta_j -> infinity` and every weak limit point `nu` of `mu_{L,beta_j}`, `nu` is supported on the compact set of flat connections `U_p = I` for all `p`, and for every bounded continuous gauge-invariant `f` and every `1 <= n < L`,

    E_n^{mu_{L,beta_j}}(f) -> 0,        E_n^nu(f) = 0,        limsup_j lambda_n(mu_{L,beta_j}) <= lambda_n(nu).

Only the open condition `(ND_flat)`, namely that `nu` is not supported in a single gauge class, was missing for the conclusion `lambda_n(mu_{L,beta}) -> 0`. The rest of the argument is self-contained.

## 2. Flat-link center cocycles are exact symmetries of the Wilson measure

### Theorem 1 (cocycle symmetry; `PROVED`)

Fix `L >= 2` and `eta = (eta_0, eta_1, eta_2, eta_3) in {+1,-1}^4`. For a positive oriented link `e = (x, mu)`, define

    s^eta_e = eta_mu if x_mu = L - 1,        s^eta_e = +1 otherwise,

and set `T_eta(U)_e = s^eta_e I * U_e`, where `s^eta_e I in {+I, -I}` is central in `SU(2)`. Then:

1. For every plaquette `p`, the product of the four signs `s^eta_e` over the boundary of `p` equals `+1`.
2. Consequently `(T_eta U)_p = U_p` exactly for every plaquette and every configuration `U`; in particular `S(T_eta U) = S(U)` and `T_eta` preserves the set of flat configurations.
3. `T_eta` is an involution of `G^{E_L}` and preserves product Haar measure; hence `mu_{L,beta}` is `T_eta`-invariant for every `beta in [0, infinity)`. The pushforward of a weak limit point `nu` is `nu` again.
4. On homotopy classes of loops, the product of signs `s^eta` around a closed loop depends only on its class in `H_1(Lambda_L; Z) = Z^4`, and along the straight loop in the positive `mu` direction based at the origin it equals `eta_mu`.

**Proof.** (1) A plaquette in the `(mu,nu)` plane with base `x` has boundary links `(x,mu)`, `(x+e_mu,nu)`, `(x+e_nu,mu)` (inverse orientation in the boundary product), and `(x,nu)` (inverse). A sign `s^eta` can be `-1` only on a `mu`-directed link whose base `mu`-coordinate is `L-1`. For a fixed pair `mu < nu`, a plaquette crosses the `mu` cut either zero times or twice: the two `mu`-directed links of the plaquette have base `mu`-coordinates both equal to `x_mu` and `x_mu` (since shifting in the `nu` direction does not change coordinate `mu`), so both are cut when `x_mu = L-1` and neither otherwise. The product of their two signs is `(eta_mu)^2 = +1`. The same argument for the `nu` direction gives `(eta_nu)^2 = +1`. Thus the four signs multiply to `+1`.

(2) Because each `s^eta_e I` is central, the product around the boundary is `(prod s^eta_e) U_p = U_p`.

(3) Since `(s^eta_e)^2 = 1`, `T_eta` is an involution. Multiplication by a fixed group element on each link preserves product Haar measure on the compact group `G^{E_L}`. Hence `mu_{L,beta} o T_eta^{-1} = mu_{L,beta}`; weak limits inherit invariance.

(4) By (1), the map `e -> s^eta_e` is a `Z2` 1-cocycle on the torus cubical complex; its holonomy is a group homomorphism `H_1(Lambda_L;Z) = Z^4 -> {+1,-1}`, so it depends only on the homology class. Along the straight `mu` loop `0, e_mu, 2e_mu, ..., L e_mu = 0`, the base `mu`-coordinate runs through `0,1,...,L-1`, so exactly one link, the one with base coordinate `L-1`, receives sign `eta_mu`; all other `mu` links have sign `+1`. No `nu`-directed link occurs in this loop, so the loop product is `eta_mu`. ∎

## 3. Flat gauge classes and the no-fixed-class lemma

### Lemma 2 (flat classes as commuting holonomies; standard, `PROVED`)

For a flat configuration (`U_p = I` for every plaquette `p`):

1. The holonomy along a closed loop depends only on its homology class in `H_1(Lambda_L;Z) = Z^4`. In particular the four straight-loop holonomies `h_mu` based at the origin commute pairwise, and the gauge-equivalence class of `U` is determined by the simultaneous conjugacy class of the quadruple `h = (h_0,h_1,h_2,h_3)` in `SU(2)^4`.
2. Conversely every commuting quadruple `h` of `SU(2)` is realized as the straight-loop holonomy tuple of a flat configuration, unique up to gauge equivalence. The action of `T_eta` on flat gauge classes is `[h] -> [eta h]`, with `(eta h)_mu = eta_mu h_mu`.

**Proof.** (1) Every contractible loop is a product of plaquette boundaries, each carrying identity holonomy; hence holonomy is homotopy invariant and defines a homomorphism `Z^4 -> SU(2)`, whose images commute. A gauge transformation conjugates all loop holonomies simultaneously. Conversely, gauge-fix along a spanning tree of the torus; flatness then expresses every link as a product of seam links carrying the four `h_mu`, and the plaquette crossing two seams closes to the commutator `h_mu h_nu h_mu^{-1} h_nu^{-1} = I`. This gives uniqueness up to gauge.

(2) For a commuting quadruple, define a seam configuration with all links equal to `I` except that every positive `mu`-directed link with base coordinate `x_mu = L-1` is set to `h_mu`. A plaquette not crossing a cut has identity product; a plaquette crossing the `mu` cut gets `h_mu * g * h_mu^{-1} * g^{-1}` where `g in {I, h_nu}` is the possibly cut `nu` link, which is `I` because `h_mu` and `h_nu` commute (and similarly in the other directions). Thus the configuration is flat, and its straight `mu` loop crosses the `mu` cut once, with holonomy `h_mu`. Finally, by Theorem 1(4), `T_eta(U)` has straight-loop holonomies `eta_mu h_mu`; since `T_eta` preserves flatness, Lemma 2(1) gives the action on classes. ∎

### Theorem 3 (no fixed flat gauge class; `PROVED`)

Let `h = (h_0,h_1,h_2,h_3)` be commuting elements of `SU(2)`. Then there exists `eta in {+1,-1}^4` such that `eta h := (eta_0 h_0, ..., eta_3 h_3)` is not simultaneously conjugate to `h`. Equivalently, no flat gauge class is fixed by all 16 maps `T_eta`.

**Proof.** Suppose for contradiction that for every `eta` the tuple `eta h` is simultaneously conjugate to `h`. Let `eta^(j)` flip only coordinate `j`: `eta^(j)_j = -1` and `eta^(j)_k = 1` for `k != j`. Then there exists `g_j in SU(2)` with

    g_j h_j g_j^{-1} = -h_j,        g_j h_k g_j^{-1} = h_k   for all k != j.

Since `SU(2)` is a subgroup of matrices and `-I != I`, the first equation gives `-h_j != h_j`, so `g_j h_j g_j^{-1} != h_j`; in particular this will conflict with `h_j` central or commuting.

Fix `j`. If some `k != j` has `h_k` noncentral, its centralizer in `SU(2)` is a maximal torus `T`. Because `h_j` commutes with `h_k`, we have `h_j in T`; because `g_j` centralizes `h_k`, we have `g_j in T`. The torus `T` is abelian, so `g_j h_j g_j^{-1} = h_j`, contradicting `g_j h_j g_j^{-1} = -h_j != h_j`. Therefore, for every `j`, all `h_k` with `k != j` are central.

Taking `j = 0` shows `h_1,h_2,h_3` are central. Taking `j = 1` shows `h_0,h_2,h_3` are central. Hence all four `h_j` are central. Conjugation acts trivially on central elements, so `g_0 h_0 g_0^{-1} = h_0`, again contradicting `g_0 h_0 g_0^{-1} = -h_0 != h_0`. ∎

## 4. Resolution of `(ND_flat)` and the fixed-torus zero-temperature theorem

### Theorem 4 (zero-temperature non-concentration and vanishing resampling constant; `PROVED`)

Fix `L >= 2` and `1 <= n < L`. Then:

1. Every weak limit point `nu` of `mu_{L,beta}` as `beta -> infinity` is supported on flat connections and is not supported in a single gauge class. Equivalently, `(ND_flat)` holds for every such `nu`.
2. There exists a continuous gauge-invariant function `f` on `G^{E_L}` with `Var_nu(f) > 0`.
3. `lim_{beta -> infinity} lambda_n(mu_{L,beta}) = 0`.
4. There exist bounded real gauge-invariant functions `f_beta` on `Lambda_L` with

    E_n^{mu_{L,beta}}(f_beta) / Var_{mu_{L,beta}}(f_beta) -> 0        as beta -> infinity.

**Proof.** The set of weak limit points is nonempty by compactness of `G^{E_L}`. By the inherited flat-limit support statement (restated in Section 1), `nu` is supported on the closed set of flat configurations. Let `C` be a gauge class and suppose `supp(nu) subset C`. For every `eta`, Theorem 1 gives `T_eta`-invariance of `nu`, hence `T_eta(supp nu) = supp nu` and `supp nu subset T_eta C`. Since distinct gauge classes are disjoint and `supp nu` is nonempty, `T_eta C = C` for every `eta`. On flat classes, Lemma 2 identifies `C` with a simultaneous conjugacy class `[h]` of commuting quadruples and `T_eta C` with `[eta h]`. Thus `[eta h] = [h]` for all `eta`, contradicting Theorem 3. Hence `supp nu` is not contained in any single gauge class.

Since `G^{E_L}` is compact Hausdorff and the gauge group `G^{Lambda_L}` is compact acting continuously, the orbit quotient `G^{E_L}/G^{Lambda_L}` is compact Hausdorff, hence normal; continuous gauge-invariant functions separate points of the quotient. Choosing two support points of `nu` in distinct gauge classes gives a continuous gauge-invariant `f` with two different values on `supp nu`, so `Var_nu(f) > 0`. This proves (1) and (2).

For (3), apply the inherited flat-limit semicontinuity: along any sequence `beta_j -> infinity` with `mu_{L,beta_j} => nu`, and for the continuous gauge-invariant `f` of (2),

    limsup_j lambda_n(mu_{L,beta_j}) <= limsup_j E_n^{mu_{L,beta_j}}(f) / Var_{mu_{L,beta_j}}(f) <= 0,

because `E_n^{mu_{L,beta_j}}(f) -> 0` and `Var_{mu_{L,beta_j}}(f) -> Var_nu(f) > 0`. Since `lambda_n >= 0`, every sequence `beta_j -> infinity` has a subsequence (by compactness) along which the limit is zero, and the bound holds along every convergent subsequence; hence `lambda_n(mu_{L,beta}) -> 0`. Item (4) follows directly from the definition of `lambda_n` as the infimum over bounded gauge-invariant functions, since at finite `beta` the density `Z^{-1} e^{-beta S}` is strictly positive and continuous with respect to Haar, so `lambda_n(mu_{L,beta}) > 0` for `1 <= n <= L` and the infimum is approached by bounded gauge-invariant functions. ∎

Notice that the proof uses only exact flatness of the cocycle symmetries and the commuting-holonomy classification; no correlation inequality, coupling monotonicity, reflection positivity, or weak-coupling expansion enters.

## 5. What this does and does not prove

- It proves `(ND_flat)` for actual 4D SU(2) Wilson on every fixed finite torus, for every weak limit point as `beta -> infinity`, and therefore upgrades the fixed-torus `lambda_n -> 0` statement to unconditional `PROVED`.
- It produces actual-Wilson bounded gauge-invariant witnesses `f_beta` with `E_n(f_beta)/Var(f_beta) -> 0` as `beta -> infinity` at fixed `L` and fixed `1 <= n < L`. These are non-Gaussian lattice-gauge witnesses, not abstract models.
- It does not prove `(GC*_1)` along the UV-wing sequence `beta_k = k+2`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0`: the limit `beta -> infinity` at fixed `L` does not control the moving-volume, logarithmically coupled regime, no rate in `beta` is proved, and the null-hypothesis boundary at finite `beta` is untouched.
- It does not close `(CD-poly-W)`, `(CD-subexp-subseq-W)` or `(SVG-W)` for actual Wilson; those remain `OPEN` in their UV-wing form. No mass gap or continuum claim is made.

## 6. Exact checks (`checks.py`, `checks.log`)

The deterministic pure-stdlib script `checks.py` runs exact `Fraction`/integer arithmetic and checks:

1. **Cocycle and holonomy identities:** for `L = 2,3,4` and all 16 sign tuples `eta`, the product of `s^eta` around every plaquette is `+1`, and the straight-loop product is `eta_mu`; link count `4L^4`, plaquette count `6L^4`, exterior loop count `L^3 - n^3 > 0` for `L = 2..8`, `1 <= n < L`.
2. **No-fixed-class lemma on finite subgroups:** exhaustive enumeration of all commuting quadruples in the quaternion groups `Q8` (736 tuples) and the binary tetrahedral group `2T` (5856 tuples); for every tuple the 16 sign flips produce at least two distinct simultaneous `SU(2)`-conjugacy classes (in fact the maximum observed orbit size is 16 on both groups).
3. **Rational-torus samples and linear-algebra audit:** 4096 commuting quadruples from rational unit quaternions in a common torus, none fixed by all 16 sign flips; the fast exact torus-conjugacy criterion agrees with an independent exact `4x4` rational nullspace solve for simultaneous conjugacy on 192 test pairs (0 mismatches).
4. **Nonabelian seam realization on the `L = 2` torus with `Q8`:** for all commuting tuples, the seam flat connection has identity plaquettes, straight holonomies equal to the tuple, and `T_eta` maps it to a flat configuration whose holonomy in the chosen direction changes sign.
5. **Inherited arithmetic:** UV-wing rate `L_k^4/n_k^4 = 2^{2k}/n_0^4` at `k = 12,16,20,40`; Wilson action range on `L = 2`; exterior straight-loop counts for `L = 4,6,8`.

The exact log ends with `SUMMARY: 119 PASS / 0 FAIL`; reproducing with `python3 checks.py` regenerates it and exits zero iff all checks pass.

## 7. Ledger update and bottom line

- **Opening exploited:** preceding-wave operator reduction plus fixed-torus flat-limit theorem and its open condition `(ND_flat)`.
- **Result:** exact flat-link center cocycle symmetries `T_eta` of the SU(2) Wilson measure and the no-fixed-flat-gauge-class theorem imply `(ND_flat)` and hence unconditional fixed-torus zero-temperature vanishing `lambda_n(mu_{L,beta}) -> 0` with actual-Wilson bounded gauge-invariant witnesses.
- **Ledger change:** `C16-L1` sub-item `(ND_flat)`: `OPEN -> PROVED`; preceding-wave Theorem 3(iii): `PROVED-CONDITIONAL -> PROVED`; actual-Wilson UV-wing `(GC*_1)` remains `OPEN` with no change to its open status.

| Claim | Label | Scope | Evidence |
|---|---|---|---|
| `T_eta` exact flat-link center cocycle symmetry of `mu_{L,beta}` | `PROVED` | all finite tori `L >= 2`, all `beta >= 0` | Theorem 1; checks sections 1 and 4 |
| No flat gauge class fixed by all 16 sign flips | `PROVED` | commuting quadruples in `SU(2)^4` | Theorem 3; checks sections 2 and 3 |
| `(ND_flat)` and fixed-torus `lambda_n -> 0` as `beta -> infinity` | `PROVED` | actual 4D SU(2) Wilson, fixed finite torus, `1 <= n < L` | Theorem 4; inherited operator reduction and semicontinuity |
| Actual-Wilson UV-wing `(GC*_1)` and covariance lower bounds | `OPEN` | UV-wing sequence `beta_k = k+2`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0` | unchanged; fixed-torus theorem not UV-wing |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
