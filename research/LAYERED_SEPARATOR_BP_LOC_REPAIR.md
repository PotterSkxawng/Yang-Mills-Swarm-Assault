# Repaired cube-resampling gap for the full-support layered sign-character separator: `BP_loc(n', 1-m^4)` restored

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (repaired theorem, finite-group layered pure-link class). In the full-support layered sign-character model (finite group `G` with a nontrivial homomorphism `chi: G -> {+1,-1}`, legal geometry `b=2^k >= 2`, `n0 >= 2`, even `L0 >= 2 n0 + 4`, `M = b L0`, `n' = b n0`, `0 < m < 1`) and for every local real mean-zero function `f` supported in a box of side `<= M/2` (in particular every local gauge-invariant `f`), `E_{n'}(f) >= (1-m^4) Var_mu(f)`. Equivalently `BP_loc(n', 1-m^4)` with contraction rate `eps = (1-m^4) n'^4/M^4 = (1-m^4)(n0/L0)^4`. At `m = 1/2`, `BP_loc(n', 15/16)`.
  2. `PROVED` (corrected matched-mode norm and exterior orthogonality). Using the corrected conditional-expectation formula with the exterior latent posterior `delta_out`, the cube projections `P_x phi` of distinct matched product-Haar basis modes are orthogonal under the exterior marginal, and `||P_x phi||^2 = m^{2|T|} E[delta_out^2]^{1_{|T| odd}} ||phi||^2`: at most `m^2 ||phi||^2` for a one-line match (`|T| = 1`) and at most `m^4 ||phi||^2` for `|T| >= 2`.
  3. `PROVED` (cube-overlap counting lemma). For every nonempty link support `A` in a local box, with `count(A)` the number of cube translates intersecting `A`, `match_1(A)` the number matching `A` as one full inside line segment, and `match_{>=2}(A)` the number matching two or more: `count(A) - m^2 match_1(A) - m^4 match_{>=2}(A) >= (1-m^4) n'^4`.
  4. `PROVED` (restored separator). At `m = 1/2`, `E + FVC + (H1) + RP/rank-one transfer + BP_loc(n', 15/16) =/=> (H2)_diag` in the full-support layered pure-link model for every finite group `G` with a `Z2` quotient (including nonabelian `S3`, `D8`, `S4`), with the surviving split lower bound `C_A >= (9/16) m^2 L0/n0 = 9 L0/(64 n0) -> infinity` along `L0 = 2^j`, `n0` fixed.
  5. `ERRATUM` recorded, not used. The prior per-cube phase bound `||P_x phi||^2 <= m^4 ||phi||^2` is false (a companion erratum exhibits `1/10 > 1/16` at the degenerate two-non-hit-line toy where the missing posterior factor equals `m^2`). The proof below does not use that bound; the withdrawn `15/16` conclusion is re-established by an averaged argument.
  6. `OPEN`: actual finite-beta 4D SU(2) Wilson `(H1)`, `(H2)_diag`, `BP_loc`, lifting of the layered separator to Wilson Gibbs measures, existence, and mass gap.
- **Scope:** exact finite-algebra / model-class theorem for the constrained full-support layered pure-link finite-group model (independent spatial time slices, no temporal plaquettes, temporal links Haar). Nothing here is an actual 4D SU(2) Wilson theorem, and no testbed result is promoted to Wilson scope.
- **Constants:** `1-m^4` (`15/16` at `m = 1/2`); `eps = (1-m^4)(n0/L0)^4`; `(2n'-1) n'^3`; `2(n'-1) n'^3`; `E[delta_out^2]` at `m = 1/2`: `1/4` (`K=1`), `2/5` (`K=2`), `1 - 1.472754e-16` at the minimal legal `K = M^2 - n'^2 = 240`; split constant `(9/16) m^2 = 9/64`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure standard-library exact arithmetic, deterministic, reads no files, **70 PASS / 0 FAIL**).
- **One-line public summary:** A repaired averaged cube-counting proof restores the exact `BP_loc(n', 1-m^4)` (`15/16` at `m=1/2`) gap for the full-support layered sign-character separator after the per-cube phase bound was refuted.
- **Opening exploited:** the withdrawn per-cube `1-m^4` phase bound of the full-support layered sign-character separator and its companion erratum (which supplied the exact posterior-corrected cube conditional expectation and left `BP_loc(n', 1-m^4)` for gauge-invariant local functions `OPEN`).
- **Ledger item moved:** block-averaging bridge `BP_loc` separator constant: the `BP_loc(n', 15/16)` hypothesis of the layered `(H2)_diag` counterexample is restored as `PROVED` from `OPEN/withdrawn`; feeds the harvest item and the global live ledger.

**Opening -> result -> ledger change.** The companion erratum refuted the per-cube phase bound and withdrew the `BP_loc(n', 15/16)` separator proof. Result: the same constant is proved by an averaged argument (corrected matched-mode norm + exterior orthogonality + a cube-overlap counting lemma). Ledger change: `BP_loc(n', 1-m^4)` for the sign-character layered model moves from `OPEN (withdrawn)` to `PROVED`; the full-support layered separator with `BP_loc(n', 15/16)` is restored as `PROVED`; actual-Wilson statuses are unchanged (`OPEN`).

---

## 1. Setting and notation

Fix a finite group `G` with a nontrivial homomorphism `chi: G -> {+1,-1}` (for example the sign character of `S3`, `D8`, or `S4`). Fix `b = 2^k >= 2`, `n0 >= 2`, even `L0 >= 2 n0 + 4`, `M = b L0`, `n' = b n0`, and `0 < m < 1`. The model is the full-support layered pure-link `G`-model on the 4D torus `Lambda_M^4`:

- Coordinates are `(x1, y2, y3, t)` with `x1, y2, y3, t in Z_M`; direction-1 lines `l_{y,t}` run along `x1` at fixed transverse `y = (y2,y3)` and time `t`.
- On each time slice `t` independently: draw `tau_t in {+1,-1}` uniformly; conditional on `tau_t`, draw line holonomies `sigma_y in G` independently with density `q_{tau_t}(h) = (1 + tau_t m chi(h))/|G|` relative to Haar; conditional on `sigma_y`, draw the `M` links on `l_{y,t}` uniformly subject to the product constraint `prod_e U_e = sigma_y`. All non-direction-1 links are independent Haar; time slices are independent.
- The measure `mu` has full support with `(1-m)^{|S|} <= dmu/dHaar <= (1+m)^{|S|}`, exact product-Haar marginals on every local box of side `<= M/2`, coarse `(H1)` product-Haar pushforward, reflection positivity, and `E/FVC = 0`.

Cube translates `V_x` are indexed by `x in (Z_M)^4` and contain `n'` consecutive links per coordinate; a cube contains `n'^4` links in each direction and meets `n'^3` direction-1 lines, each in a full inside segment `A_l` of length `n' < M/2` links. For a local function `f` supported in a box `B` of side `<= M/2`, set `P_x f = E_mu[f | links outside V_x]` and

```
E_{n'}(f) = n'^{-4} sum_x ||f - P_x f||^2 ,      Var_mu(f) = ||f - mu(f)||^2 .
```

`BP_loc(n', varpi)` is equivalent to `E_{n'}(f) >= varpi Var_mu(f)` for every local mean-zero `f` (here even without restricting to gauge-invariant `f`).

## 2. Corrected matched-mode lemma and exterior orthogonality

Because `B` has side `<= M/2 < M`, every direction-1 line meets `B` in a proper subset of its links. Under `mu`, the link variables of any such proper subset are product Haar and independent of the line holonomies `sigma` and of `tau`; hence the marginal of `mu` on `links(B)` is product Haar. Expand a local mean-zero `f` supported in `B` in the product-Haar Peter-Weyl basis of `L^2(links(B))`:

```
f = sum_phi c_phi phi ,       ||f||^2 = sum_phi |c_phi|^2 ,       A_phi = support(phi) != empty.
```

**Lemma 2.1 (matched-mode conditional expectation).** Fix a cube `V_x`. Then `P_x phi = 0` unless `A_phi cap V_x` is exactly the union of the full inside segments `A_l` of a nonempty set `T` of direction-1 lines met by `V_x`, with every link in those segments carrying the sign character `chi`. In the matched case, writing `phi = (prod_{l in T} chi(A_l)) phi_out` with `phi_out` a basis element supported in `links(B) \\ V_x`, and `D_l` for the exterior segment product of a hit line,

```
P_x phi = m^{|T|} delta_out^{|T| mod 2} chi(D_T) phi_out ,
chi(D_T) = prod_{l in T} chi(D_l),
```

where `delta_out = E[tau_t | exterior non-hit line holonomies] = O_out/E_out in [-1,1]` is the posterior latent mean from the non-hit lines of that slice.

This is the companion erratum's exact formula; the prior report's phase rule omitted `delta_out` for odd `|T|` and asserted `|T| >= 2` with bound `m^{2|T|} <= m^4`, which is false for `|T| = 1`. The formula follows by expanding the conditional interior density `sum_T m^{|T|} (prod_{l in T} chi(A_l) chi(D_l))` against `phi` and averaging `tau^{|T|}` over the posterior given the exterior non-hit lines; the hit-line exterior segments are proper subsets, hence product-Haar and independent of `tau`. All other basis modes integrate to zero by Haar orthogonality.

**Lemma 2.2 (orthogonality and norm of matched images).** Fix `V_x`.
1. If `phi != phi'` are two distinct matched basis modes at `V_x`, then `<P_x phi, P_x phi'>_{mu_out} = 0`.
2. `||P_x phi||^2 = m^{2|T|} E[delta_out^2] \, ||phi||^2` when `|T|` is odd, and `||P_x phi||^2 = m^{2|T|} ||phi||^2` when `|T|` is even. Since `delta_out^2 <= 1` and `m < 1`, this is `<= m^2 ||phi||^2` for `|T| = 1` and `<= m^4 ||phi||^2` for `|T| >= 2`.

*Proof.* (2) The exterior factor `chi(D_T) phi_out` is a product of proper-segment characters on every line (hit-line outside segments have length `M-n' < M`; `phi_out` is supported in `B \\ V_x`, and `B` meets every line in a proper subset). Such characters are orthonormal under the exterior marginal and independent of the full-line holonomies that determine `delta_out`; also `E[delta_out] = 0` by `tau -> -tau` symmetry. Hence for odd `|T|` the squared norm is `m^{2|T|} E[delta_out^2] E[|phi_out|^2] = m^{2|T|} E[delta_out^2]`, and for even `|T|` it is `m^{2|T|}`.

(1) If `chi(D_T) phi_out` and `chi(D_T') phi_out'` differed by a full-line character, then `phi_out phi_out'` would be supported on the full outside segment `D_l` of some hit line `l in T Delta T'` (symmetric difference of link supports). But `phi_out phi_out'` is supported in `B \\ V_x`, which cannot contain all of `D_l`: the outside segment has `M - n' > M/2 >= side(B)` links, while the box intersects any line in at most `side(B)` links. A full-line character is not orthogonal to the line-holonomy law; any other non-identical product of proper-segment characters has mean zero under `mu_out`. Hence the exterior functions are orthonormal. ∎

## 3. Cube-overlap counting lemma

For a nonempty set `A` of links in `B`, define:

- `count(A) = #{x in (Z_M)^4 : A cap V_x != empty}`;
- `match_1(A) = #{x : A cap V_x` is the full inside segment `A_l` of exactly one direction-1 line `l` of `V_x`, all links carrying the matched character `}`;
- `match_{>=2}(A) = #{x : A cap V_x` is a union of full inside segments of at least two direction-1 lines, all matched `}`.

**Lemma 3.1 (cube-overlap counting).** For every nonempty link set `A` and every `0 < m < 1`,

```
count(A) - m^2 match_1(A) - m^4 match_{>=2}(A) >= (1-m^4) n'^4 .
```

*Proof.* (i) If `A` is not matchable (`match_1 = match_{>=2} = 0`), then `A` contains some link `e`; the `n'` intervals in each coordinate that contain the base point of `e` give `count(A) >= count({e}) = n'^4`, and `n'^4 >= (1-m^4)n'^4`.

(ii) If `A` is matchable, it contains some full inside segment `A_l` of `n'` consecutive links on a direction-1 line. In direction `x1`, exactly `2n'-1` intervals of length `n'` intersect a fixed segment of `n'` consecutive links; the other three coordinate intervals must contain the line's transverse position and time, `n'` choices each. Hence

```
count(A) >= count(A_l) = (2n'-1) n'^3 .
```

Of the `(2n'-1) n'^3` cubes intersecting `A_l`, at most `n'^3` contain all of `A_l` (the `x1` interval is then fixed, with `n'` transverse choices per remaining coordinate), and only such cubes can be in `match_1(A)` when `A cap V_x` is a single full segment: `A_l cap V_x` is on line `l`, so a cube intersecting `A_l` and matching one line must match line `l` itself and contain all of `A_l`. Cubes disjoint from `A_l` contribute nonnegatively to `count(A) - match_1(A)`. Therefore

```
count(A) - match_1(A) >= (2n'-1) n'^3 - n'^3 = 2(n'-1) n'^3 =: d0 .
```

Write `C = count(A)`, `M1 = match_1(A)`, `M2 = match_{>=2}(A)`. Since `M2 <= C - M1` and `M1 <= C - d0`, we have `C - m^2 M1 - m^4 M2 >= C - m^2 M1 - m^4 (C - M1) = (1-m^4) C - m^2(1-m^2) M1`. Two cases, with `x := m^2 in [0,1]`.

- *Case 1: `x <= 1 - 1/n'`.* Dropping `-m^2(1-m^2)M1` and using `M1 + M2 <= C` gives `C - m^2 M1 - m^4 M2 >= (1-m^2) C >= (1-m^2)(2n'-1) n'^3`. Since `x <= 1 - 1/n'` is equivalent to `2n'-1 >= (1+x)n'`, this is at least `(1-x)(1+x) n'^4 = (1-m^4) n'^4`.
- *Case 2: `x > 1 - 1/n'`.* Using `M1 <= C - d0` in the bound above,

```
C - x M1 - x^2 M2 >= (1-x^2) C - x(1-x) M1 >= (1-x^2) C - x(1-x)(C - d0)
                    = (1-x)(C + x d0)
                   >= (1-x)[(2n'-1) + 2x(n'-1)] n'^3 .
```

Now `2n'-1 + 2x(n'-1) - (1+x)n' = (n'-1) + x(n'-2) >= 0` for every `n' >= 2`, `x >= 0`. Hence the last display is at least `(1-x)(1+x) n'^4 = (1-m^4) n'^4`. ∎

(The single-line segment is the extremal configuration: for a length `L >= n'` stretch on one line, `count - m^2 match_1 = [(1-m^2)L + (n'-1)(1+m^2)] n'^3`, which is minimized at `L = n'` and then equals `(2n'-1-m^2) n'^3 >= (1-m^4) n'^4`.)

## 4. Averaged energy lower bound and the repaired theorem

**Theorem 4.1 (`PROVED`).** In the setting of Section 1, for every local real mean-zero function `f` supported in a box of side `<= M/2`,

```
E_{n'}(f) >= (1 - m^4) ||f||_2^2 .
```

Equivalently, `BP_loc(n', 1 - m^4)` holds with `eps = (1-m^4) n'^4/M^4`, for all local real mean-zero `f` supported in a box of side `<= M/2` (gauge-invariant or not).

*Proof.* Expand `f = sum_phi c_phi phi` as in Section 2. Fix a cube `V_x`. Let `f_out^x` be the sum of modes with `A_phi cap V_x = empty` and `f_in^x = f - f_out^x`. Since `P_x` is the `L^2(mu)`-orthogonal projection onto functions of the exterior links, `P_x f_out^x = f_out^x` and

```
||(I - P_x) f||^2 = ||(I - P_x) f_in^x||^2 = ||f_in^x||^2 - ||P_x f_in^x||^2 .
```

By orthonormality of the product-Haar basis under `mu`, `||f_in^x||^2 = sum_{phi : A_phi cap V_x != empty} |c_phi|^2`. By Lemma 2.1 and Lemma 2.2(1), `P_x f_in^x = sum_{phi matched at x} c_phi P_x phi` with orthogonal images, so

```
||P_x f_in^x||^2 = sum_{phi matched at x} |c_phi|^2 ||P_x phi||^2 .
```

Using Lemma 2.2(2), summing over all `M^4` cube translates `x` and swapping the finite sums gives

```
E_{n'}(f) = n'^{-4} sum_phi |c_phi|^2 [ count(A_phi)
            - sum_{x matched to phi} ||P_x phi||^2 / ||phi||^2 ]
        >= n'^{-4} sum_phi |c_phi|^2 [ count(A_phi) - m^2 match_1(A_phi) - m^4 match_{>=2}(A_phi) ] .
```

By Lemma 3.1 the bracket is at least `(1-m^4) n'^4` for every `phi`. Hence `E_{n'}(f) >= (1-m^4) sum_phi |c_phi|^2 = (1-m^4) ||f||^2 = (1-m^4) Var_mu(f)`. ∎

**Remark (where the prior proof failed and why the constant survives).** The prior proof asserted `||P_x phi||^2 <= m^4 ||phi||^2` for every cube-intersecting mode and then multiplied by `count(A_phi) >= n'^4`. The companion erratum shows the per-cube assertion is false when `|T| = 1` is odd: the correct factor is `m^2 E[delta_out^2]`, which approaches `m^2` (at `m=1/2`, `1/4`, not `1/16`) as the number `K` of non-hit lines grows (`K = 240` already gives `1/4 - 3.68e-17` in every legal geometry). The argument above uses the per-cube bound only mode-by-mode and averages over all cube translates; matched modes then pay a counting factor `count(A)/n'^4 >= (2n'-1)/n' >= 7/4` (for `n' >= 4`), more than compensating the larger `|T| = 1` capture.

## 5. Restoration of the layered separator at `m = 1/2`

Take `m = 1/2` (so `0 < m < 1` and `1 - m^4 = 15/16`). For every finite group `G` with a nontrivial `chi: G -> {+1,-1}`:

- The measure `mu` has full support with positive density `(1/2)^{|S|} <= dmu/dHaar <= (3/2)^{|S|}`, exact product-Haar local marginals, coarse `(H1) BP(n0,1)`, reflection positivity, rank-one time transfer, and exact `E/FVC` (`D = 0`).
- By Theorem 4.1, `BP_loc(n', 15/16)` holds on the fine torus.
- The global winding-line observable `f_4` (average of `chi` over the `M^2 - L_0^2` wrapping lines of a time slice) has `E[f_4 | coarse] = 0`, `Var(f_4) >= m^2 = 1/4`, and `E'_{n'}(f_4) <= (16/9)(n0/L0)`; this computation does not use the phase bound. Every composite split `S(n', n0; C_A, C_B)` therefore forces

```
C_A >= Var(f_4) / E'_{n'}(f_4) >= (9/16) m^2 L0/n0 = (9/64) L0/n0 ,
```

which diverges along `L0 = 2^j` with `n0` fixed. Consequently

```
E + FVC + (H1) + RP/rank-one transfer + BP_loc(n', 15/16)  =/=>  (H2)_diag
```

is `PROVED` in the constrained full-support layered pure-link class for every such `G` (in particular nonabelian `S3`, `D8`, `S4`). This restores the statement withdrawn after the per-cube erratum, at the same constant `15/16`; the previously verified weaker rate `BP_loc(n', 3/4)` from the independent contraction argument remains valid and is superseded here.

## 6. Exact checks and reproducibility

`checks.py` is pure standard-library Python (`fractions`, `math`, `random` with a fixed seed), deterministic, reads no files, and prints **70 PASS / 0 FAIL** (log in `checks.log`):

1. **Cube-count identities** on `(Z_M)^4` for `(M,n') = (6,2), (8,2), (12,4)`: a fixed link lies in `n'^4` cubes; a full inside segment of `n'` links on a line has `count = (2n'-1) n'^3`, `match_1 = n'^3`, and `count - match_1 = 2(n'-1) n'^3`.
2. **Cube-overlap counting lemma:** exact enumeration over all `4095` nonempty subsets of a 12-link test configuration at `(M,n') = (6,2)` plus `400` structured/random supports at `(6,2)` and `120` at `(8,2)`: zero violations of `count - m^2 match_1 - m^4 match_{>=2} >= (1-m^4) n'^4` for `m in {1/10, 1/4, 1/2, 3/4, 9/10, 99/100}`, and zero violations of the structural bounds `count >= n'^4`, `count >= (2n'-1) n'^3` (matchable), and `count - match_1 >= 2(n'-1) n'^3` (`match_1 > 0`).
3. **Posterior moments and legal geometry:** exact `E[delta_out^2]` at `m = 1/2` for `K = 1,2,3,4,6` reproduces `1/4`, `2/5`, and the erratum probes `1/10`, `31/205`, `5471/29930`, `29/224`; legal geometries `(n0,L0,b) = (2,8,2),(2,10,2),(3,10,2),(2,12,2),(2,8,4)` give `K = M^2 - n'^2 = 240, 384, 364, 560, 960`; at `K = 240`, `E[delta_out^2] = 1 - 1.472754e-16` exactly, so the one-line matched capture is `1/4 - 3.68e-17 > 1/16`, and the single full-segment mode at `n' = 4` has `E_{n'}/Var = (7 - m^2 E[delta_out^2])/4 = 1.6875... >= 15/16`.
4. **Algebra inequalities:** `(2n'-1-x)/n' >= 1-x^2` (minimum `1 - 1/n' - 1/(4n'^2) > 0` at `x = 1/(2n')`) on a rational grid for `n' in {2,3,4,5,6,8,12,16}`; Case 1 (`(1+x)n' <= 2n'-1` when `x <= 1-1/n'`); Case 2 (`(n'-1)+x(n'-2) >= 0`); and worst-case bracket checks over integer `(C, M1, M2)` grids.

## 7. Scope, labels, and what remains open

- **Proved:** the repaired `BP_loc(n', 1-m^4)` theorem (Theorem 4.1) and the restored `m = 1/2` layered separator with `BP_loc(n', 15/16)` and `C_A >= (9/64) L0/n0`, in the constrained full-support layered sign-character pure-link class.
- **Erratum / not used:** the per-cube bound `||P_x phi||^2 <= m^4` for odd one-line matches; any citation of the prior per-cube proof should be replaced by the averaged proof above.
- **Open:** actual finite-beta 4D SU(2) Wilson `(H1)`, `(H2)_diag`, `BP_loc`, every actual-Wilson bridge and separator input, existence, uniqueness, mass gap, and the Clay problem. The layered pure-link measures are constrained model-class counterexamples, not finite-beta 4D SU(2) Wilson Gibbs measures.
- **Unchanged survivors:** the `C_A >= (9/16) m^2 L0/n0` split obstruction, the full-support/positive-density/probability-law checks, the `Z2`-quotient class-function verification for `S3, D8, S4`, and the independent weaker `1-m^2` contraction rate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
