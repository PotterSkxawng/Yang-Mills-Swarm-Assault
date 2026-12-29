# Leading positive-coupling deficit of the actual-Wilson cube-resampling margin for a unit plaquette

## Integrator card

- **Exact claims and labels.**
  1. **`PROVED` (actual 4D SU(2) Wilson measure, every finite periodic torus `Lambda_L` with `L` even and `L >= 2n+4`, `n >= 2`).** Let `f_p(U) = Re Tr U_p` for a fixed unit plaquette `p`, and let
     \[
     \lambda_{f_p}(n;\beta_W):=\frac{E_n^{\beta_W}(f_p)}{\operatorname{Var}_{\beta_W}(f_p)},
     \qquad
     E_n^{\beta_W}(f)=\frac1{n^4}\sum_{x\in\Lambda_L}\mu_{\beta_W}\big[(f-P_x^{\beta_W}f)^2\big],
     \]
     where `P_x^{\beta_W} f = E_{\mu_{\beta_W}}[f \mid \sigma(\text{links outside }V_x)]` and `V_x` is the pinned cube of links with base point in `x+[0,n)^4 mod L`, with Wilson density proportional to `exp((beta_W/2) sum_q Re Tr U_q)`. Then as `beta_W -> 0^+`,
     \[
     \boxed{\ \frac{E_n^{\beta_W}(f_p)}{\operatorname{Var}_{\beta_W}(f_p)}
       = 1+\frac{2}{n}-\frac{\beta_W^2}{4n^2}+O(\beta_W^3).\ }
     \tag{A}
     \]
     The remainder is taken on each fixed finite torus; the coefficient `-1/(4n^2)` is exact, rational, strictly negative, and independent of the torus side `L`.
  2. **`PROVED` (first variation is zero).** The linear term in `beta_W` vanishes: every cube conditional expectation `P_x^{beta_W}f_p` starts at order `beta_W` as `beta_W h_x + O(beta_W^2)`, with `h_x` constant for every cube not meeting `p` in exactly one link. Hence the positive-coupling deficit from the zero-coupling value `1+2/n` is quadratic in `beta_W`, with the exact universal coefficient `1/(4n^2)`.
  3. **`PROVED` consequence (`BP_loc` positive-coupling margin obstruction, quantitative form).** For every fixed legal finite torus and every `n>=2`, the optimal `BP_loc`/`BP` constant on that torus satisfies
     \[
     \lambda_*(n;\beta_W)\le \lambda_{f_p}(n;\beta_W)
       =1+\frac{2}{n}-\frac{\beta_W^2}{4n^2}+O(\beta_W^3)
       <1+\frac{2}{n}\qquad(\beta_W>0\ \text{small}).
     \tag{B}
     \]
     In particular the zero-coupling constant `1+2/n` is approached from below with a nonzero quadratic curvature, and no torus-independent first-order correction to `1+2/n` exists at the level of the single-plaquette trial observable. At `n=2` the exact leading deficit is `beta_W^2/16`; at `n=3`, `beta_W^2/36`; at `n=4`, `beta_W^2/64`.
  4. **`OPEN` (unchanged).** Actual-Wilson all-tori `(H1)` at `beta_W>0` outside the strong-coupling window, uniform-in-torus/weak-coupling positive `BP_loc`/`BP` lower margins, exact positive-coupling optimal constants, full `BP` at weak coupling, `(H2)`/`(H2)_diag`, and mass gap remain `OPEN`. No `C08-L1`/H2 claim is made.
- **Scope.** Actual 4D SU(2) Wilson measure on finite periodic tori; small-coupling asymptotic `beta_W -> 0^+` on each fixed finite torus. Exact rational geometry and SU(2) Haar moment certificates. No continuum, infinite-volume, or mass-gap claim.
- **Constants.** Exact leading coefficient `1/(4n^2)` (values `n=2: 1/16`, `n=3: 1/36`, `n=4: 1/64`, `n=8: 1/256`); zero-coupling sharp value `1+2/n` (values `n=2: 2`, `n=3: 5/3`, `n=4: 3/2`); single-link cubes `2n^3`; `sum_x |S_x| = 4n^2`; Haar identities `E[(ReTr U)^2]=1`, `E[tr(U A) tr(U B)] = (1/2) tr(A B^{-1})`.
- **Files.** `CLAIM.md`, `REPORT.md` (this file), `checks.py` (pure Python 3 standard library, exact `Fraction`/integer arithmetic, deterministic), `checks.log` (`58 PASS / 0 FAIL`, exit 0), `results.json`.
- **One-line public summary.** Exact small-coupling expansion of the actual-Wilson cube-resampling quotient for a unit-plaquette trace: `E_n(f_p)/Var(f_p) = 1+2/n - beta_W^2/(4n^2) + O(beta_W^3)`, proving a universal quadratic positive-coupling deficit with torus-independent coefficient from local cubes meeting the plaquette in one link.
- **Opening exploited.** The corrected zero-coupling sharp constant `1+2/n` for `BP`/`BP_loc` (the four-plaquette-link base-point count `n^3(n+2)` over three corners) and the exact positive-coupling variance-deficit identity
  `E_n^beta(f_p)/Var_beta(f_p) = 1+2/n - (n^4 Var_beta(f_p))^{-1} sum_{x: V_x cap p != empty} Var_beta(P_x^beta f_p)`.
- **Ledger item moved.** C08-L2 (actual-Wilson `(H1)` all tori, `BP(n0,varpi)`, `BP_loc` margins): sharpens the positive-coupling upper-margin obstruction from strict inequality to the exact leading quadratic deficit coefficient `1/(4n^2)` on every finite legal torus; leaves all-tori weak-coupling `(H1)` and uniform positive margins explicitly `OPEN`, with the exact coefficients stated.

---

## 1. Setting and inherited identity

Let `Lambda_L = (Z/LZ)^4` with `L` even and `L >= 2n+4`, `n >= 2`. A link `e=(x,mu)` has base point `x` and endpoint `x+e_mu`; link variables `U_e in SU(2)`. The cube `V_x` is the set of links with base point in `x+[0,n)^4 mod L`; each link belongs to exactly `n^4` cubes. The actual SU(2) Wilson measure at coupling `beta_W >= 0` is
\[
d\mu_{\beta_W}(U)=Z^{-1}\exp\Big(\beta_W S(U)\Big)\,dU_{\rm Haar},
\qquad
S(U)=\frac12\sum_{q}\operatorname{Re}\operatorname{Tr} U_q,
\]
where the sum is over all positively oriented unit plaquettes `q` and `beta_W cos theta = (beta_W/2) Re Tr`. Let `p` be a fixed unit plaquette and `f_p = Re Tr U_p`.

For any real gauge-invariant `f`,
\[
\frac{E_n^{\beta_W}(f)}{\operatorname{Var}_{\beta_W}(f)}
 =\frac{N(B(f))}{n^4}
  -\frac{1}{n^4\operatorname{Var}_{\beta_W}(f)}
   \sum_{x:\,V_x\cap \operatorname{supp}(f)\neq\emptyset}
     \operatorname{Var}_{\beta_W}\big(P_x^{\beta_W}f\big),
\tag{1.1}
\]
where for `f_p`, the cubes meeting the support are the cubes meeting `p`, `N(p)=n^3(n+2)` (the three base points `{0,e_1,e_2}` of the four plaquette links give anchor union `((n+1)^2-1)n^2`), and hence `N(p)/n^4=(n+2)/n=1+2/n`. Formula (1.1) is the variance decomposition `E[(f-P_x f)^2]=Var(f)-Var(P_x f)` summed over the `N(p)` meeting cubes; it is the inherited exact positive-coupling strict-margin identity.

At `beta_W=0`, `mu_0` is product Haar on all links and `P_x^0 f_p = 0` for every cube meeting `p` (integrating any link of `p` inside the cube gives zero mean), so `lambda_{f_p}(n;0)=1+2/n` (the corrected zero-coupling sharp value).

## 2. First variation of the cube conditional expectation

Write `O` for the links outside `V_x` and `I` for the links inside `V_x`. Since `mu_beta` has density `e^{beta S}/Z` relative to product Haar,
\[
P_x^\beta f_p
 =\frac{E_0[f_p e^{\beta S}\mid O]}{E_0[e^{\beta S}\mid O]}.
\]
Because `E_0[f_p\mid O]=P_x^0 f_p=0` whenever `V_x` meets `p`, differentiating at `beta=0` gives
\[
g_x(\beta):=P_x^\beta f_p=\beta h_x+O(\beta^2),
\qquad
h_x:=E_0[f_p S\mid O]=E_0[f_p S\mid U_O],
\tag{2.1}
\]
where the second identity uses that `f_p` and `S` are functions of links. Since `S=(1/2)\sum_q ReTr U_q`,
\[
h_x=\frac12\sum_q E_0\big[f_p\operatorname{Re}\operatorname{Tr}U_q\mid U_O\big].
\tag{2.2}
\]

**Lemma 1 (`PROVED`).** The random variable `h_x` is constant in `U_O` unless `V_x cap p` is exactly one link of `p`. In that single-link case, writing that link as `e` and the product of the other three links of `p` as `A`, one has
\[
h_x=\frac12+\frac14\sum_{q\in S_x}
  \operatorname{Re}\operatorname{Tr}(A B_q^{-1}),
\tag{2.3}
\]
where `S_x` is the set of plaquettes `q != p` containing `e` such that every other link of `q` lies outside `V_x`, and `B_q` is the ordered product of the other three links of `q` (with inverse orientation as it enters `ReTr U_q` after factoring `U_e`).

*Proof.* Consider a term `q` in (2.2).

- If `q` has no link in `I`: `ReTr U_q` is `O`-measurable and factors out of `E_0[f_p|O]=0`; contribution `0`.
- If `q` is fully in `I`: the expectation is the constant `E_0[f_p ReTr U_q]`, independent of `U_O`.
- If `q` has a link `h in I` not in `p`: integrating over `U_h` alone in `ReTr U_q` gives `0` (the Haar integral of a matrix element is zero), and `f_p` does not depend on `U_h`; contribution `0`.
- If `q=p` and `I cap p` is nonempty: pick an inside link `e` of `p`. Since `U_e` is independent Haar of the other links, `U_e A` is Haar for fixed `A`, so `E_0[f_p^2|O]=E_0[(ReTr U)^2]=1` is a constant independent of `U_O`. Its contribution to `h_x` is `1/2`.
- If `q != p`: two distinct unit plaquettes share at most one link, so `I cap q subset I cap p` requires `I cap q = {e}` with `e in I cap p`. Then `U_q = U_e B_q` with `B_q` made of outside links, and by the SU(2) Haar identity of Lemma 3 below,
  `E_0[f_p ReTr U_q|O] = E_0[(ReTr(U_e A))(ReTr(U_e B_q))] = (1/2) ReTr(A B_q^{-1})`, provided `I cap p={e}`. If `I cap p` contains another link `e'!=e`, then `A` contains the independent Haar link `U_{e'}` (or its inverse) linearly, and its Haar average gives zero.
- Consequently, if `|I cap p|>=2`, all `q != p` contributions vanish or are zero except `q=p`'s constant; the remaining terms are constant in `U_O`. If `|I cap p|=1`, with `e` the unique inside link, only `q=p` (constant `1/2`) and `q in S_x` contribute, each with coefficient `1/2` from `S` and `1/2` from the Haar identity, giving (2.3). ∎

## 3. Geometry of single-link cubes

Let `p` be the unit plaquette in the `(1,2)` coordinate plane with positive links based at `0` and `e_1,e_2`: explicitly the four links are
- `e_1^{(0)}` (direction 1 at base `0`) and `e_2^{(0)}` (direction 2 at base `0`);
- `e_1^{(2)}` (direction 2 at base `e_1=(1,0,0,0)`, call it `e_3`);
- `e_2^{(1)}` (direction 1 at base `e_2=(0,1,0,0)`, call it `e_4`).

Because `V_x` contains all links whose base point lies in `x+[0,n)^4`, any cube containing `0` contains both links based at `0`; any cube containing `e_1` or `e_2` gives links `e_3`,`e_4` uniquely. Hence `|V_x cap p|=1` occurs exactly when `V_x` contains the base point `e_1` but neither `0` nor `e_2` (single link `e_3`), or symmetrically contains `e_2` but neither `0` nor `e_1` (single link `e_4`).

**Lemma 2 (`PROVED`).** On `Lambda_L` with `L>=2n+4`, there are exactly `n^3` cubes `V_x` meeting `p` in the single link `e_3`, and exactly `n^3` meeting `p` in the single link `e_4`; total `2n^3`. Moreover
\[
\sum_{x:\,|V_x\cap p|=1}|S_x|=4n^2.
\tag{3.1}
\]

*Proof.* Consider `e_3` at base `b=e_1=(1,0,0,0)`. A cube `V_x` contains `b` but excludes both `0` and `e_2`, which have first coordinate `0`. Thus its first-coordinate interval `[x_1,x_1+n-1] mod L` must contain `1` and exclude `0`; for `L>=2n+4` the only such `n`-interval is `x_1=1` with base coordinates `{1,...,n}`. In the second coordinate it only has to contain `b_2=0` (since any cube with `x_1=1` already excludes `0` and `e_2` by their first coordinate `0`), giving `n` choices `x_2 in {1-n,...,0}`. In coordinates `3,4` it must contain `b_3=b_4=0`, giving `n` choices each. Hence `n^3` cubes for `e_3`; by coordinate symmetry `n^3` for `e_4`.

Now fix one such cube for `e_3`. The six plaquettes containing `e_3` are indexed by the three other directions `nu in {1,3,4}` (in coordinates indices 0,2,3; direction 1 is the edge direction) and two sides. For each `nu`, the forward square at base `b` contains another link with base `b` inside `V_x`, so it cannot belong to `S_x`. The backward square at base `b-e_nu` has its other links based at `b-e_nu` and `b-e_nu+e_1` (the latter with the edge direction incremented). For `nu=0`, this backward square is `p` itself and is excluded from `S_x`. For `nu=2` (and symmetrically `nu=3`), the two other bases both have the same `nu`-coordinate `-1`; all their coordinates other than `nu` lie in the cube except `nu`-coordinate `-1` (which is outside iff the cube's `nu`-coordinate is `0`, because the cube's `nu`-interval contains `0`). Thus
\[
q_{\nu}^-\in S_x \iff x_\nu=0\qquad(\nu=2,3),
\]
independently of `x_1=1` and `x_2`. Summing over the `n^3` cubes of `e_3`: `x_2` has `n` choices, `x_3,x_4` each have `n` choices; the condition `x_\nu=0` for a given `nu in {2,3}` holds for `n` choices of that coordinate times `n` choices of the other coordinate, and `n` choices of `x_2`, hence `n^2` cubes for each `nu`. Therefore `sum |S_x| = 2n^2` for `e_3`; by symmetry `2n^2` for `e_4`; total `4n^2`. ∎

The exact enumeration in `checks.py` confirms for `n=2,3,4,5` (and `L` larger than minimal) the single-cube count `2n^3`, the histograms of `|S_x| in {0,1,2}`, and `sum |S_x|=4n^2`.

## 4. Exact SU(2) Haar variance and leading coefficient

**Lemma 3 (`PROVED`, SU(2) Haar).** For Haar probability `dU` on `SU(2)` and fixed `A,B in SU(2)` (or complex matrices in the fundamental representation),
\[
\int_{SU(2)} \operatorname{Re}\operatorname{Tr} U\,dU=0,\qquad
\int_{SU(2)} (\operatorname{Re}\operatorname{Tr} U)^2\,dU=1,\qquad
\int_{SU(2)} \operatorname{Tr}(U A)\operatorname{Tr}(U B)\,dU=\frac12\operatorname{Tr}(A B^{-1}).
\tag{4.1}
\]
The last identity is exact for all `A,B in SU(2)` (using `B^{-1}=B^\dagger` and reality of the trace of a product of SU(2) elements; equivalently `(1/2)tr(A^\dagger B)` has the same real value).

*Proof.* Use the fundamental character orthogonality or quaternion coordinates `U(a,b,c,d)` with `a^2+b^2+c^2+d^2=1` and uniform measure on `S^3`. The entries are linear in `(a,b,c,d)`; the quadratic monomial moments are `E[a^2]=...=E[d^2]=1/4` and `E[x_i x_j]=0` for `i!=j`. This gives `E[Tr U]=0`, `E[(Tr U)^2]=1`, and for fixed `A=(A_{ij}), B=(B_{kl})`,
`E[Tr(UA)Tr(UB)] = (1/2) sum_i,j,k,l epsilon_{ik}epsilon_{jl} A_{ji} B_{lk} = (1/2) Tr(A^{-1}B)` (using the SU(2) identity `epsilon^T A^T epsilon=A^{-1}`; for SU(2) `Tr(A^{-1}B)=Tr(A B^{-1})` is real). ∎

`checks.py` certifies (4.1) by exact rational polynomial integration over `S^3` for 25 rational unit-quaternion pairs `(A,B)` including noncommuting pairs.

**Lemma 4 (`PROVED`).** For each cube `V_x` with `|V_x cap p|=1`, write `A` for the product of the other three links of `p` and `B_q` for the other three links of `q in S_x`. Then the elements `A` and `{B_q}_{q in S_x}` are products of three independent Haar links on pairwise disjoint link sets, hence independent Haar elements of `SU(2)`. Consequently
\[
\operatorname{Var}_0(h_x)=\frac{|S_x|}{16}.
\tag{4.2}
\]

*Proof.* Distinct plaquettes containing `e` share only `e`; their other three links are pairwise disjoint (the six plaquettes around an edge have disjoint other-link sets in the hypercubic lattice). Each product of three independent Haar links is Haar (convolution of Haar with any independent distribution is Haar). In (2.3), the `q=p` term is the constant `1/2`. Each `q in S_x` term `Y_q=(1/4)ReTr(A B_q^{-1})` has mean zero because `A` and `B_q` are independent Haar with zero fundamental mean. For `q=r`, `A B_q^{-1}` is Haar, so `E[Y_q^2]=(1/16)E[(ReTr U)^2]=1/16`. For `q!=r`, `E[(ReTr(A B_q^{-1}))(ReTr(A B_r^{-1}))]=(1/2)E[Tr(B_q B_r^{-1})]=0` because `B_q,B_r` are independent Haar with zero mean in the fundamental representation (integrating either one kills the trace). Hence the terms are orthogonal and (4.2) follows. ∎

**Theorem (`PROVED`).** For every fixed finite legal torus (`L` even, `L>=2n+4`) and every `n>=2`,
\[
\frac{E_n^{\beta_W}(f_p)}{\operatorname{Var}_{\beta_W}(f_p)}
=1+\frac2n-\frac{\beta_W^2}{4n^2}+O(\beta_W^3)\qquad(\beta_W\to0^+).
\tag{4.3}
\]
*Proof.* By (2.1), `P_x^\beta f_p = beta_W h_x + O(beta_W^2)`; since `O` has finitely many links on the finite torus and `P_x^\beta f_p` is real analytic near `beta=0` (the density is bounded above and below for `|beta_W|` small on the fixed torus), `Var_beta(P_x^\beta f_p) = beta_W^2 Var_0(h_x)+O(beta_W^3)`. By Lemma 1 only cubes with `|V_x cap p|=1` contribute to `Var_0(h_x)`; by Lemma 4 and (3.1),
\[
\sum_{x:\,V_x\cap p\neq\emptyset}\operatorname{Var}_0(h_x)
=\sum_{x:\,|V_x\cap p|=1}\frac{|S_x|}{16}
=\frac{4n^2}{16}=\frac{n^2}{4}.
\]
Also `Var_beta(f_p)=1+O(beta_W)` (indeed `E_beta f_p = (beta_W/2)+O(beta_W^2)` and `E_beta f_p^2=1+O(beta_W)` since `f_p` is bounded on `SU(2)`). Inserting into (1.1) with `N(p)/n^4=1+2/n` gives
`lambda = 1+2/n - (1/(n^4))(beta_W^2 n^2/4)(1+O(beta_W)) + O(beta_W^3) = 1+2/n - beta_W^2/(4n^2)+O(beta_W^3)`. ∎

## 5. Consequence for BP_loc margins and ledger status

The optimal `BP_loc(n,varpi)` and `BP(n,varpi)` constant on a fixed torus is
\[
\lambda_*(n;\beta_W):=\inf_{0\ne f\ \text{local gauge-inv.}}\frac{E_n^{\beta_W}(f)}{\operatorname{Var}_{\beta_W}(f)}
\ \le\ \lambda_{f_p}(n;\beta_W)
=1+\frac2n-\frac{\beta_W^2}{4n^2}+O(\beta_W^3).
\tag{5.1}
\]
Thus:

1. **Exact curvature of the positive-coupling margin deficit.** The deficit from the corrected zero-coupling constant `1+2/n` begins at second order with the exact universal coefficient `1/(4n^2)`, independent of torus side `L`. Earlier strict-inequality analysis proved only positivity of the deficit; (5.1) fixes its leading coefficient and rules out a nonzero linear or `L`-dependent leading term for the plaquette observable.
2. **No `BP_loc(n,1+2/n)` or `BP(n,1+2/n)` at any positive coupling.** (5.1) gives a second independent quantitative proof of this actual-Wilson positive-coupling obstruction near `beta_W=0`; it agrees with and sharpens the inherited strict bound.
3. **What remains open on `C08-L2`.** The result is a local fixed-torus small-coupling expansion. It does not prove a uniform-in-torus or weak-coupling lower bound `lambda_*(n;beta_W) >= varpi > 0`, it does not close actual-Wilson all-tori `(H1)` at positive coupling outside strong coupling, and it does not determine the exact positive-coupling `lambda_*(n;beta_W)` at finite `beta_W`. Those remain `OPEN`; the exact coefficient (5.1) is the sharp local obstruction to quoting the zero-coupling endpoint at positive coupling.

## 6. Reproducible exact checks

Run from this directory:
```
python3 checks.py
```
The script is pure Python 3 standard library with exact `Fraction`/integer arithmetic, writes `checks.log` and `results.json`, and exits 0. Final log: **58 PASS / 0 FAIL**.

- **Geometry audit (`n=2,3,4,5`, `L=2n+4`; plus `n=2,L=12`, `n=3,L=14`).** Exhaustively enumerates all `L^4` cube anchors for the unit plaquette, confirming `2n^3` single-link cubes, the two unique base/direction links `e_3,e_4`, the `|S_x|` histogram, `sum_x |S_x|=4n^2`, and `d2=1/(4n^2)` (`1/16,1/36,1/64,1/100`).
- **SU(2) Haar quaternion integration.** Exact polynomial arithmetic over rationals with uniform `S^3` moments verifies `E[(ReTr U)^2]=1`, `E[ReTr U]=0`, and `E[tr(UA)tr(UB)]=(1/2)tr(AB^{-1})` for 25 rational unit-quaternion pairs including noncommuting pairs.
- **Table check.** `d2(n)=1/(4n^2)` for `n=2..8`; positivity of `d2` implies the leading deficit `-d2 beta_W^2` is strictly negative.

## 7. Scope, credits, labels

- **Credits (internal inputs, read-only):** prior-wave corrected zero-coupling sharp-margin erratum (`1+2/n` and three-base-point anchor count), positive-coupling variance-deficit identity and strict upper-margin theorem for `f_p`, and pinned cube geometry conventions. No external code or unlicensed material was copied; all new proofs and computations here are self-contained.
- **Labels:** Theorem (4.3), Lemmas 1-4, exact geometry/Haar certificates, and consequence (5.1) are `PROVED` for the actual 4D SU(2) Wilson measure on finite legal tori in the stated small-coupling asymptotic. Actual-Wilson all-tori positive-coupling `(H1)`, uniform positive `BP_loc` margins, exact finite-coupling optima, `(H2)`, and mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
