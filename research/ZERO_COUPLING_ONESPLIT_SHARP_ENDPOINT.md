# Zero-coupling endpoint of the One Cube split inequality: exact sharp constants and SDPI coefficients for product-Haar Wilson

## Integrator card

- **Exact claims / labels.**
  1. **`PROVED` (actual 4D SU(2) Wilson at `beta_W=0`, every legal torus and every `b>=2` split `n'=bn`).** Under product Haar the One Cube split inequality `S(n',n;C_A,C_B)` diagonalises exactly in the link-support ANOVA basis. Its optimal constants are
     `C_A^*(n') = n'/(n'+2) = 1/(1+2/n')`, `C_B^* = 1`.
  2. **`PROVED` (sharpness).** A free unit plaquette attains `C_A^*`; a noncontractible straight winding loop attains `C_B^*`. The coarse-fine anchor coupling gives `N_{n'}(Path(A)) >= b^4 N_n(A)` for every coarse link set `A`.
  3. **`PROVED` (exact SDPI triple at `beta_W=0`).** In the block dictionary of the SDPI/Gram chain, `(alpha,beta_0,beta,kappa,delta) = (n'/(n'+2), 1, 1, 0, 0)`.
  4. **`PROVED` (dyadic `(H2)_diag` zero-coupling endpoint).** At `beta_W=0`, on every legal dyadic tower the diagonal split inequality holds at every level with `C_{A,j}^* = n_j/(n_j+2) < 1`, `C_{B,j}^* = 1`. Hence `(H2)_diag` holds at `beta_W=0` with uniform `(C_A,Gamma)=(1,1)`; the value `C_A=1` is the smallest uniform-in-all-levels constant and `Gamma=1` is exact. Corollary 102 returns `varpi=min(1/2,1/C_A)/Gamma=1/2`.
  5. **`ERRATUM` (inherited product-Haar plaquette anchor count).** The previously recorded zero-coupling sharp `BP` constant `(1+1/n)^2` uses a four-corner surrogate for the base points of a unit plaquette. A four-link plaquette has only three distinct link-base vertices, so its anchor count is `n^2((n+1)^2-1)=n^3(n+2)`, not `(n+1)^2 n^2`. The exact sharp product-Haar `BP`/`BP_loc` constant is `1+2/n` (e.g. `n=2`: `2`, not `9/4`), and the corresponding vertical coefficient is `n/(n+2)` rather than `(n/(n+1))^2`. This corrects only the zero-coupling sharp value; positive-coupling statements and all `OPEN` statuses are unaffected.
  6. **`OPEN`.** Actual 4D SU(2) Wilson `(H2)_diag` at `beta_W>0` remains `OPEN`. The product-Haar diagonalisation fails at positive coupling because exterior conditionals couple to cube-intersecting ANOVA components; no positive-coupling theorem or counterexample is claimed here.
- **Scope.** Actual finite-`beta` 4D SU(2) Wilson measure at `beta_W=0` (where it is exactly product Haar), all finite tori with `L` even and `L>=2n+4`, straight-path block maps of any block side `b>=2`, and the exact finite-dimensional/Hilbert-space split-inequality and SDPI-block algebra. The `beta_W>0` leaf is untouched and stays `OPEN`. No continuum, mass-gap, or Clay claim is made.
- **Constants.** `C_A^*(n')=n'/(n'+2)`: `n'=2: 1/2`, `4: 2/3`, `8: 4/5`, `16: 8/9`; `C_B^*=1`; plaquette count `n^3(n+2)`; four-corner overcount `n^2`; corrected `BP` constant `1+2/n` (`n=2,4,8: 2, 3/2, 5/4`); old-minus-new `1/n^2`; `(alpha,beta_0,beta,kappa,delta)=(n'/(n'+2),1,1,0,0)`; uniform `(C_A,Gamma)=(1,1)`; Cor. 102 `varpi=1/2`; `beta=2` fine lift of a coarse plaquette has surplus `b^2 n0^2(b^2-1)=48` at `(b,n0)=(2,2)`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, exact `Fraction`/integer arithmetic, deterministic, no file reads); `checks.log` (**SUMMARY PASS=186 FAIL=0 TOTAL=186**).
- **One-line public summary.** At zero coupling the One Cube split inequality for actual product-Haar Wilson is solved exactly: its sharp constants are `C_A^*=n'/(n'+2)` and `C_B^*=1`, the SDPI triple is `(n'/(n'+2),1,1,0,0)`, dyadic `(H2)_diag` holds with `(C_A,Gamma)=(1,1)`, and the inherited zero-coupling `BP` constant `(1+1/n)^2` is corrected to `1+2/n`.
- **Opening exploited.** The exact split-inequality formulation and two-block Riesz criterion of `SDPI_H2`; the sharp block/SDPI dictionary of the SDPI Gram chain; the product-Haar zero-coupling endpoint and cycle-support lemmas; the One Cube split inequality `S(n',n;C_A,C_B)`. New method: exact link-support ANOVA diagonalisation at `beta_W=0` combined with a coarse-to-fine anchor-count coupling.
- **Ledger item moved.** mass-gap routeI/H2 split-inequality leaf (`C22-L3`): moved from wholly `OPEN` to **zero-coupling endpoint `PROVED` with sharp constants**, `beta_W>0` remains `OPEN`; plus an exact erratum to the inherited product-Haar `BP` sharp constant.

---

## 1. Setting and definitions

Let `Lambda_M^4` be the fine 4D torus of side `M=bL`, `Lambda_L^4` the coarse torus, `b>=2`, with legal geometry `L` even and `L>=2n+4`, `n>=2`, `n'=bn`. A link is `e=(v,mu)` with base vertex `v in Lambda_M^4`, direction `mu in {1,2,3,4}`. For a cube anchor `x`, let `V_x` be the set of links with base point in `x+{0,...,n'-1}^4`. For a real gauge-invariant `f` on fine product-Haar links, set

`P'_x f = E_haar[f | links outside V_x]`, `E'_{n'}(f) = n'^{-4} sum_x ||f - P'_x f||_2^2`.

Let `c_b` be the straight-path block map: each coarse link `(y,mu)` is the ordered product of the `b` fine links based at `b y + t e_mu`, `t=0,...,b-1`. The path links are disjoint, and the coarse variables are i.i.d. Haar, independent of the free (non-path) links. For `f in L^2_0`,
`A(f) = mu(Var(f | c_b)) = ||f - E[f|c_b]||^2`,
`B(f) = E_n^c(Cf)` where `Cf=E[f|c_b]` (coarse cube form of side `n`), and
`S(n',n;C_A,C_B)` is `A(f)/C_A + B(f)/C_B <= E'_{n'}(f)` for all real gauge-invariant `f`.

This is exactly the One Cube split inequality (`WALLS_EQ` (1.1)) and the SDPI form of `SDPI_H2` §1.

## 2. Theorem 1: product-Haar ANOVA diagonalisation (`PROVED`)

Expand `f = sum_{B subset E_fine} f_B` in the product-Haar coordinate ANOVA decomposition, where `f_B` is mean zero in every link `e in B`. Gauge invariance is preserved by each coordinate conditional projection, so every `f_B` is gauge invariant. For `B != empty` with `f_B != 0`, the base-point graph of `B` has minimum degree at least `2`; in particular `B` contains a cycle and `B` meets a least two coordinate directions if contractible.

Because product Haar makes `P'_x f_B = 0` whenever `V_x cap B != empty` and `P'_x f_B=f_B` otherwise, orthogonality of ANOVA components gives

`E'_{n'}(f) = sum_{B != empty} N_{n'}(B) n'^{-4} ||f_B||_2^2`,   (2.1)

where `N_{n'}(B)` is the number of cubes `V_x` whose anchor window hits a link base point of `B`.

Conditional expectation onto `c_b` is also diagonal in this basis:
- If `B` contains a free link, `E[f_B | c_b]=0` because `f_B` is mean zero in that free link and free links are independent of `c_b`.
- If `B` lies on path links but is not a union of complete paths, some path is used in a proper nonempty subset; the coarse path product is independent of the product of the used subset, so the mean-zero component integrates to zero.
- If `B = Path(A) := union_{e in A} Path(e)` is a union of whole coarse paths, then `f_B` is coarse-measurable and `E[f_B|c_b]=f_B`.

Consequently, with `g=Cf` and its coarse ANOVA `g = sum_A g_A`,

`A(f) = sum_{B not complete-path union} ||f_B||_2^2`,   (2.2)
`B(f) = sum_{B=Path(A)} (N_n(A)/n^4) ||f_B||_2^2`,   (2.3)
`E'_{n'}(f) = sum_{B} (N_{n'}(B)/n'^4) ||f_B||_2^2`.   (2.4)

The three quadratic forms are simultaneously orthogonal and diagonal. Therefore `S(n',n;C_A,C_B)` holds if and only if both scalar families hold:
(i) `1/C_A <= N_{n'}(B)/n'^4` for every admissible nonempty `B` that is not a complete-path union;
(ii) `(N_n(A)/n^4)/C_B <= N_{n'}(Path(A))/n'^4` for every admissible coarse link set `A`.
This exact diagonalisation is the new mechanism; it reduces the split inequality to two deterministic anchor-count problems.

## 3. Theorem 2: exact sharp split constants at `beta_W=0` (`PROVED`)

### 3.1 Cycle anchor lemma

**Lemma.** Let `B != empty` be a set of links on `Lambda_M^4` whose base-point graph has minimum degree `>=2`, and let `2n+4 <= M`, `n>=2`. Then
`N_n(B) >= n^2[(n+1)^2 - 1] = n^3(n+2)`.
Equality holds for the four links of a unit plaquette.

*Proof.* `B` contains a cycle. If the cycle winds around a coordinate direction, its base points meet every length-`n` interval in that coordinate and at least two values in another coordinate? In a torus a straight winding loop has `M` base points in one direction, so `N_n >= M n^3 > n^3(n+2)` by `M>=2n+4`. If contractible, a simple hypercubic cycle uses at least two coordinate directions and its base-point set projected onto those two directions has at least three points, not all on a coordinate line (the minimum is the L-shape `{(0,0),(1,0),(0,1)}` of a unit plaquette). In one coordinate a set of at least two values meets at least `n+1` length-`n` intervals. The product of the two `(n+1)`-element interval families has one pair that hits only the missing fourth corner `(1,1)` in the minimal L-shape case, so at least `(n+1)^2 -1` pairs hit the three points; all other cases have at least `(n+1)^2` pairs. The remaining two coordinates each contribute a factor `n`, giving `N_n(B) >= n^2[(n+1)^2-1]`. Equality is attained by the unit plaquette L-shape. ∎

This also exposes the inherited four-corner overcount: replacing the L-shape by four corners adds `n^2` anchors, i.e. one pair in the two used coordinates times `n^2` in the transverse coordinates.

### 3.2 Sharp `C_A^*`

By (2.1)-(2.4) and the lemma, every non-coarse-union component obeys
`1/C_A <= N_{n'}(B)/n'^4 >= n'^2[(n'+1)^2-1]/n'^4 = (n'+2)/n'`,
hence `C_A >= n'/(n'+2)`. Choose a free unit plaquette `p` in directions `3,4` at a base with first two coordinates not divisible by `b`; all four links are non-path, and `f=Re Tr U_p` is gauge invariant with ANOVA support exactly `p`. Then `f_p=f`, `E[f|c_b]=0`, and `N_{n'}(p)=n'^3(n'+2)`, so `A(f)=||f||^2` and `E'_{n'}(f)=((n'+2)/n')||f||^2`. Thus
`C_A^*(n') = n'/(n'+2) = 1/(1+2/n')`   (3.1)
is exact and is attained on actual SU(2) Wilson at `beta_W=0`.

### 3.3 Sharp `C_B^* = 1`

**Upper bound (coarse-fine anchor coupling).** For a fine anchor `x in Z_M^4`, write `x_nu = b q_nu + r_nu`, `0<=r_nu<b`, and set `s_nu = 1_{r_nu>=1}`, `y = q+s in Z_L^4`. If a coarse link `e=(v,mu)` has base vertex `v in y+{0,...,n-1}^4`, then `b v in x+{0,...,n'-1}^4`: in each coordinate, if `s_nu=0` then `r_nu=0` and `b v_nu in [bq_nu, bq_nu+b(n-1)]`; if `s_nu=1` then `1<=r_nu<=b-1` and `b v_nu in [bq_nu+b, bq_nu+bn] subset [bq_nu+r_nu, bq_nu+r_nu+bn-1]`. Hence the time-zero link of `Path(e)` lies in `V_x`. So whenever the coarse cube anchored at `y` hits `A`, every fine `x` over `y` hits `Path(A)`. Each `y` has exactly `b^4` preimages `x` (per coordinate: one choice `r=0,s=0`, plus `b-1` choices `r=1..b-1,s=1`). Therefore
`N_{n'}(Path(A)) >= b^4 N_n(A)`   (3.2)
for every coarse link set `A`. Dividing by `n'^4=b^4 n^4` gives `(N_n(A)/n^4) <= N_{n'}(Path(A))/n'^4`; hence `C_B=1` suffices.

**Lower bound (sharpness).** Take a noncontractible straight winding loop `A` of `L` coarse links in one direction. Then `N_n(A)=L n^3`, while `Path(A)` is the straight fine winding loop of `M=bL` links and `N_{n'}(Path(A))=M n'^3`. Therefore
`N_{n'}(Path(A))/n'^4 = M/n' = bL/(bn) = L/n = N_n(A)/n^4`,
so the ratio is exactly `1`. The function `g=Re Tr` of the ordered product of the `L` coarse links along the loop is gauge invariant with ANOVA support exactly `A`; its pullback `g o c_b` is the corresponding fine winding-loop trace with ANOVA support exactly `Path(A)`. Hence
`C_B^* = 1`   (3.3)
is exact and attained. (A coarse unit plaquette already gives a strict ratio `<1`: `N_n=n^3(n+2)`, `N_{n'}=n'^2[(n'+b)^2-1]`, with surplus `N_{n'}-b^4N_n=b^2n^2(b^2-1)>0`.)

### 3.4 Exact SDPI triple

At `beta_W=0`, the Riesz operator `T` of `E'_{n'}` is diagonal in the ANOVA basis, and `T_A=I-Pi` and `T_B` are supported on complementary sets of ANOVA supports (non-complete-path versus complete-path unions). Thus the off-diagonal block `C` in the `H_c direct-sum H_v` decomposition vanishes, and:
- `alpha = ||T^{-1/2}T_A T^{-1/2}|| = sup_{B non-path} n'^4/N_{n'}(B) = C_A^* = n'/(n'+2)`;
- `beta = ||T^{-1/2}T_B T^{-1/2}|| = sup_A (N_n(A)/n^4)/(N_{n'}(Path(A))/n'^4) = C_B^* = 1`;
- `beta_0 = ||A^{-1/2}B_cA^{-1/2}|| = beta = 1` (since `C=0` and `A=T|_{H_c}`);
- `kappa = ||A^{-1/2} C D^{-1} C^* A^{-1/2}|| = 0`, `delta = 0`.

So `(alpha,beta_0,beta,kappa,delta)=(n'/(n'+2),1,1,0,0)`. The sharp Gram closure constant is `C_B^*(n)=1`; the `beta_0` and `kappa` bounds are saturated exactly at zero coupling with `K_0=K_1=0`.

## 4. Corollary: `(H2)_diag` at `beta_W=0` (`PROVED`)

Consider a dyadic tower `n_j=2^j n_0` (`j=0,...,k`), fine side `n_j`, coarse side `n_{j-1}`, so `b=2`, `n'=n_j`. Theorem 2 gives at every step `j=1..k` the split inequality with
`C_{A,j}^* = n_j/(n_j+2)`, `C_{B,j}^* = 1`.
The sequence `n_j/(n_j+2)` increases to `1`, and `C_{A,j}^*<1` for every finite `j`. Therefore `(H2)_diag` holds at `beta_W=0` on every legal torus with
`C_A = 1`, `Gamma = prod_{j=1}^k C_{B,j}^* = 1`   (4.1)
(uniform in `k,L_{0,k},j`). The uniform value `C_A=1` is the smallest constant valid for all levels: for any `C_A<1`, `n_j/(n_j+2)>C_A` for all sufficiently large `n_j`, and no larger `C_{B,j}` can compensate because the inequality is diagonal and a free plaquette has `B=0`. Also `Gamma=1` is exact. Corollary 102 then returns `varpi = min(1/2,1/C_A)/Gamma = 1/2`.

The scope boundary is sharp: this proof is specific to product Haar (`beta_W=0`). At `beta_W>0` the identity `P'_x f_B=0` for `B cap V_x != empty` fails because `f_B` correlates with exterior links; the ANOVA forms acquire off-diagonal exterior-leakage cross terms and `C=0` fails. The `beta_W>0` `(H2)_diag` leaf remains `OPEN`; the exact zero-coupling values are boundary data, not a positive-coupling estimate.

## 5. Erratum to the inherited zero-coupling `BP` constant (`ERRATUM`)

The accepted accounting recorded the sharp product-Haar `BP`/`BP_loc` constant as `(1+1/n)^2` and its plaquette anchor count as `(n+1)^2 n^2`. The anchor-count argument used a four-corner set `{(0,0),(1,0),(0,1),(1,1)}` as the base points of a unit plaquette. A lattice plaquette has four links but only three distinct link-base vertices `{(0,0),(1,0),(0,1)}` (the fourth corner is not the base point of any edge of the plaquette). The exact count is therefore
`N_n(p) = n^2[(n+1)^2 -1] = n^3(n+2)`   (5.1)
rather than `(n+1)^2 n^2`; the four-corner surrogate overcounts by exactly `n^2` anchors. Consequently the exact sharp product-Haar `BP` and `BP_loc` constants at cube side `n` are
`varpi_*(n; beta_W=0) = N_n(p)/n^4 = 1+2/n`   (5.2)
(not `(1+1/n)^2`), with `n=2` giving `2` instead of `9/4` (difference `1/4`), `n=4`: `3/2` instead of `25/16`, `n=8`: `5/4` instead of `81/64`. The corresponding vertical/SDPI coefficient is `n/(n+2)` (not `(n/(n+1))^2`). The lower-bound proof remains valid with the corrected constant; positive-coupling (`beta_W>0`) `BP`/`BP_loc`/`(H1)` statements stay `OPEN` and are unaffected. Two independent exact checks in `checks.py` (`S1`) recompute the 3-base and 4-corner counts by exhaustive enumeration on `Lambda^4` for `n=2,3,4,5` and confirm the `n^2` gap; the 2D lift count `(n'+b)^2-1` is also checked exhaustively.

## 6. Certified checks and reproducibility

`checks.py` (pure Python 3 standard library, deterministic, no network, no file reads, exact `Fraction`/integer arithmetic) produced `checks.log`: **SUMMARY PASS=186 FAIL=0 TOTAL=186**. Sections:
- `S1`: exhaustive 4D anchor counts for the true 3-base plaquette and the 4-corner surrogate, `n=2..5`; confirms `n^3(n+2)`, `(n+1)^2n^2`, gap `n^2`, true BP `1+2/n`, old BP `(1+1/n)^2`, strict order.
- `S2`: exact `C_A^*=n'/(n'+2)` and strict comparison with the old `(n'/(n'+1))^2` for `n'=2..16`.
- `S3`: coupling inequality and surplus formula for coarse plaquettes `b=2..5`, `n0=2..6`; brute 2D lifted boundary counts for `b=2,3`; exact winding-loop equality and ratio `1` for `L=8,12,16`, `b=2,3,4`.
- `S4`: exact SDPI triple `(n'/(n'+2),1,1,0,0)` at `n'=4,8,16`.
- `S5`: dyadic tower steps `k=1..9`, `C_A,j^*<1`, monotonicity, `C_B,j^*=1`, `Gamma=1`, uniform `C_A=1`, sharpness for `C_A<1`, Cor. 102 `varpi=1/2`.
- `S6`: erratum arithmetic and explicit `beta_W>0` OPEN flag.

No external papers or unlicensed material were used; all proofs and arithmetic are original for this report. Internal read-only openings are credited through the campaign ledger. Public files contain no private paths or tool names.

## 7. Final labels

- **`PROVED`:** Theorem 1 product-Haar ANOVA diagonalisation; cycle anchor lemma; sharp `C_A^*=n'/(n'+2)`, `C_B^*=1`; exact SDPI triple; exact dyadic `(H2)_diag` at `beta_W=0` with `(C_A,Gamma)=(1,1)`; all exact arithmetic in `checks.py` (186 PASS / 0 FAIL).
- **`ERRATUM`:** inherited zero-coupling `BP`/`BP_loc` constant `(1+1/n)^2` corrected to `1+2/n` (plaquette has three link-base vertices, not four corners).
- **`OPEN`:** actual 4D SU(2) Wilson `(H2)_diag` and `BP`/`BP_loc` at `beta_W>0`; all positive-coupling mass-gap routeI/H2 leaves; continuum mass gap. No positive-coupling, toy, or model-class promotion is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
