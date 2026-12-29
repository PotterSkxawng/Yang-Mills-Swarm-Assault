# Coupled Non-Product Character-Gibbs Coherence Counterexamples on the 4D Straight-Path Cube Geometry

**Scope.** The results below are exact finite-dimensional theorems and certified rational computations for coupled two-path character-Gibbs testbeds on the 4D straight-path cube geometry. They are **not** theorems or counterexamples for actual 4D SU(2) Wilson lattice gauge theory. Actual-Wilson all-`g`/all-order coherence `R_coh <= C n'^3`, weighted coherence, seam/common-mode elimination, uniform fibre margin, transport, mass gap and Clay remain open. The models use abstract straight-path coarse variables, not a gauge-covariant lattice link measure.

## 0. Results at a glance

1. **Exact `S_3` character-Gibbs saturation theorem (`PROVED`, model class).** On two perpendicular coarse paths whose second fine halves are coupled by the positive character interaction `W_lambda = 1 + lambda * 1[X_{0,1}=X_{1,1}] = 1 + (lambda/6)[chi_triv + chi_sign + 2 chi_std](X_{0,1}X_{1,1}^{-1})`, every single-edge marginal is **exactly uniform product Haar on `S_3 x S_3`**. With the symmetric coarse map `c_e = class(X_{e,0}X_{e,1})` and mean-zero coarse observable `g(c_0,c_1) = -s(c_0)s(c_1)` (`s` the sign character), for every cube side `n' >= 2` and every `lambda > 0`,
   \[
   R_{\rm coh}(g) = 2\,n'^3 \quad\text{exactly},
   \]
   with `N = 4 n'^6 rho^2(1-rho^2)`, `D = 2 n'^3 rho^2(1-rho^2)`, `rho = lambda/(6+lambda)`. At `lambda=0` product-Haar is degenerate (`w_x=0`, `R_coh=0/0`); every `lambda>0` jumps to the universal active-anchor ceiling `2n'^3`, even for arbitrarily small `lambda`.
2. **Binary pure cross-edge Gibbs witness (`PROVED` exact finite arithmetic / `COUNTEREXAMPLE` to `C=1` outside product laws).** Two perpendicular paths of uniform bits with weight `W = 2 + s_{0,0}s_{1,0}` have exactly uniform iid fair single-edge marginals and cross-edge covariance `E[s_{0,0}s_{1,0}]=1/2 != 0`. A simple coarse table `g(c_0,c_1)` depending on `(c_0+c_1) mod 3` gives exact `R_coh/n'^3 = 171/104` (`n'=2`), `1539/935` (`n'=3`), `1026/623` (`n'=4`), `285/173` (`n'=5`), all `>1`; with the coupling removed the same observable gives `9/11<1`.
3. **Nondegenerate-baseline `S_3` commutator-class witness (`PROVED` exact finite arithmetic).** For the symmetric commutator-class coarse map `c(x,y)=class(x y x^{-1} y^{-1}) in {0,1}` (whose product single-edge spectrum has `mu=2/9` and ratio `5/7`), tilting by the pure standard-character interaction `W=2+chi_std(X_{0,0}X_{1,0}^{-1}) = 2(1+(1/2)chi_std(...))` keeps every single-edge marginal product Haar and lifts `R_coh/n'^3` from the product-baseline `2201/2422 < 1` to exact `654289/623903 > 1` (`n'=2`) and `983971/913053 > 1` (`n'=3`).
4. **Consequence.** Independence across distinct coarse paths is load-bearing beyond the symmetric iid product-law theorem: product-Haar single-edge marginals, symmetric coarse maps and positive character interactions alone do not enforce `C=1`. Any actual-Wilson coherence proof must use 4D Wilson-specific interaction/cancellation structure.

## 1. Geometry and definitions

Each coarse straight path `e=(b,mu)` has two fine halves at base site `b` and `b+e_mu`; a cube anchor `x` of side `n'>=2` on a no-wrap torus `Lambda_M` (`M=2L` large enough) contains a half site `h` iff `(h_j - x_j) mod M < n'` for all four coordinates. For a fine law and coarse observable `g(c)`, put
`Jg = g o c`, `P'_x = E[ . | exterior_x ]`, `Q = E[ . | c ]`, `P=I-Q`, `w_x = P P'_x Jg`, and
`R_coh(g) = ||sum_x w_x||^2 / sum_x ||w_x||^2`, with `|| . ||^2 = E[ .^2]`.

Take two perpendicular coarse paths based at the same fine-link site: `e_0` along direction 0 with halves at `0=(0,0,0,0)` and `p=(1,0,0,0)`, and `e_1` along direction 1 with halves at `0=(0,0,0,0)` and `q=(0,1,0,0)`. Denote the four half variables by `X_{0,0},X_{0,1},X_{1,0},X_{1,1}`; the first halves share position `0`, the second halves sit at distinct positions `p,q`.

## 2. `S_3` character-Gibbs saturation theorem

Encode `S_3 = <r,s | r^3=s^2=e, s r = r^{-1}s>` by `r^a s^b`. Conjugacy classes are `0={e}`, `1={r,r^2}`, `2={s,rs,r^2s}`; the sign character `s_class` is `+1` on classes 0,1 and `-1` on class 2. Irreducible characters on classes `(0,1,2)` are `(1,1,1)`, `(1,1,-1)`, `(2,-1,0)`; `delta_e(XY^{-1})=(1/6)[chi_triv+chi_sign+2 chi_std](XY^{-1})`. The coarse map `class(XY)` is symmetric since `XY` and `YX` are conjugate.

Use uniform reference measure on `S_3^4` and tilt by
`W_lambda = 1 + lambda 1[X_{0,1}=X_{1,1}]` (`lambda>=0`, positive weights). Summing over edge-1 halves gives `6(6+lambda)` for every edge-0 configuration, so each single-edge marginal is exactly uniform product Haar. The second-half sign correlation is `rho=E[s(X_{0,1})s(X_{1,1})]=lambda/(6+lambda)`. Define `g(c_0,c_1)=-s(c_0)s(c_1) = -alpha beta gamma delta`, where `alpha,beta,gamma,delta` are the signs of `X_{0,0},X_{0,1},X_{1,0},X_{1,1}`; `E[g]=0` because `alpha,gamma` are independent fair signs.

**Proof of `R_coh(g)=2n'^3`.** Cube anchors containing the base position `0` contain both first halves; averaging an interior fair sign `alpha` or `gamma` gives `P'_x Jg=0`, so `w_x=0`. Any axis-aligned cube containing both `p=(1,0,0,0)` and `q=(0,1,0,0)` also contains `0`, so it contributes zero. Cubes containing `p` alone are counted by fixing the coordinate-0 cube start to `x_0=1` and choosing the other three starts in `n'` ways each: exactly `n'^3` anchors. Symmetrically `q` alone has exactly `n'^3` anchors; all other anchors have zero leakage.

On a `p`-alone anchor only `X_{0,1}` is interior. Since `E[beta | X_{1,1}] = rho delta`,
`P'_x Jg = -rho alpha gamma`. Writing `(s_0,s_1)=(alpha beta, gamma delta)` for the coarse signs, `(s_0,s_1)` is independent of `(beta,delta)` and `E[alpha gamma | s_0,s_1] = rho s_0 s_1`. Hence
`Q P'_x Jg = -rho^2 s_0 s_1` and
`w_x = rho s_0 s_1 (rho - beta delta) = rho alpha gamma (rho beta delta - 1)`.
The `q`-alone computation gives the identical function `w_x`. Therefore the `N_active = 2n'^3` active anchors all carry the same leakage. Moreover
`E[w_x^2] = rho^2 E[alpha^2 gamma^2 (rho beta delta-1)^2] = rho^2(1-rho^2)`,
so `D = 2n'^3 rho^2(1-rho^2)` and `N = (2n'^3)^2 rho^2(1-rho^2)`, giving `R_coh=2n'^3`. For every finite `lambda>0`, `0<rho<1` and `D>0`. At `lambda=0`, `rho=0`, the product-Haar law has `w_x=0` and `R_coh=0/0`; thus every `lambda>0` jumps discontinuously from the degenerate baseline to the universal anchor ceiling `2n'^3`.

## 3. Binary cross-edge witness

Two perpendicular bit paths with symmetric sum coarse map `c_e=X_{e,0}+X_{e,1}` and weight `W=2+s_{0,0}s_{1,0}` (uniform `{0,1}^4` reference, weights 3 if first halves match and 1 otherwise) again have exactly uniform iid fair single-edge marginals; the covariance `E[s_{0,0}s_{1,0}]=1/2` shows genuine non-product cross-edge correlation. For `g(c_0,c_1)=+1` when `(c_0+c_1) mod 3=0`, `-1` when `=1`, and `0` when `=2`, exact enumeration gives `R_coh/n'^3 = 171/104, 1539/935, 1026/623, 285/173` at `n'=2,3,4,5` (all `>1`). Without coupling (`W=2` constant) the same observable gives `9/11<1`.

## 4. `S_3` commutator-class standard-character witness

Let `c(x,y)=class(x y x^{-1} y^{-1}) in {0,1}` (S3 commutators are identity or 3-cycles). Tilt uniform `S_3^4` by `W=2+chi_std(X_{0,0}X_{1,0}^{-1})` (weights 4,1,2 on identity/3-cycle/transposition; `sum_g chi_std(g)=0`, so single-edge marginals remain product Haar). For `g(c_0,c_1)=-(-1)^{c_0+c_1}` (`-1` on equal classes, `+1` on unequal classes), exact enumeration gives `R_coh/n'^3 = 2201/2422 < 1` in the product baseline at `n'=2`, versus `654289/623903 > 1` at `n'=2` and `983971/913053 > 1` at `n'=3` under the standard-character tilt. This shows the failure of `C=1` does not require a degenerate baseline.

## 5. Verification

A deterministic pure-Python standard-library script using exact rational `Fraction` arithmetic performs 52 checks with 0 failures, including: `S_3` algebra/character identities; exact match of `N,D` with the analytic formulas at `n'=2,3` for `lambda=1/10,1,2,10`; exact `R_coh=2n'^3` at `n'=2..5` for `lambda=1` and `lambda=1/100`; marginal uniformity and sign-correlation checks; the binary ratios and coupling-0 sanity check; the commutator standard-character ratios and product baseline; and mutation/corruption tests rejecting `lambda=0`, first-half coupling, and `C=1` equality.

All statements are limited to the finite two-path coupled character-Gibbs/binary testbeds described above. They prove that cross-path independence is load-bearing beyond symmetric iid product laws, and they do not assert any actual 4D SU(2) Wilson theorem or counterexample.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
