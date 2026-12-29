# Curvature pinning and hidden fibre modes: continuous-SU(2) near-flat rigidity and the uniform tube obstruction

## Integrator card

- **Claims and labels.**
  1. **Fixed-torus near-flat rigidity for continuous SU(2) (`PROVED`, exact finite-lattice theorem).** Let `M` be even, `Lambda_M = (Z/MZ)^4`, and let `c` be the straight-path block-2 map to `Lambda_{M/2}`. Let `U,V` be SU(2) connections on `Lambda_M` whose plaquette defects in the bi-invariant metric are at most `delta`, and suppose `c(U)=c(V)`. Then there is a gauge transformation `g: Lambda_M -> SU(2)` such that for every link `e=(x,mu)`,
     `d_bi(V_e, g_x U_e g_{x+e_mu}^{-1}) <= 162 M^2 delta`.
     This proves the fixed-torus form of the continuous-SU(2) near-flat rigidity modulus `(FR-mod)` with explicit constant `162`.
  2. **Almost-flat non-flat-liftable family and uniform obstruction (`PROVED`, exact finite-lattice SU(2) computation).** For even `M >= 2`, put `alpha = pi/(2M)`, `q0 = (cos alpha, sin alpha, 0, 0)`, `q1 = (cos alpha, 0, sin alpha, 0)`, and set every direction-0 link to `q0`, every direction-1 link to `q1`, and directions 2,3 to `1`. Then:
     - every plaquette defect is at most `pi^2/M^2`, so the family is `(pi^2/M^2)`-flat;
     - the total Wilson action is `S_M = 2 M^4 sin^4(pi/(2M))`, satisfying `8 <= S_M <= pi^4/8` and `S_M -> pi^4/8` as `M -> infinity`;
     - the four fine fundamental holonomies include `i` and `j` with commutator `-1`, and the coarse block field `c(U^(M))` has coarse holonomies `i` and `j` with commutator `-1`, hence has no flat lift;
     - for `M >= 4`, the coarse field itself has local plaquette defects at most `4 pi^2/M^2`.
     Consequently, for every `delta > 0` there is an even `M` and a non-flat-liftable coarse field whose fibre contains a configuration all of whose plaquette defects are at most `delta` while its total Wilson action stays between `8` and `pi^4/8`, uniformly in `M`.
  3. **Exact rational tube-fraction no-go (`PROVED`, algebraic conditional-expectation identity).** On a single coarse class with tube probability `p in (0,1)`: (a) a centered two-level function equal to `1` on the tube has tube mass fraction `1-p` and complement mass fraction `p`; (b) a centered function that oscillates `+1/-1` on two equal halves of the tube and vanishes outside has complement mass fraction `0`. Thus tube probability alone forces no positive mass onto the curved complement in a continuous tube, unlike the finite-state flat-set localization inequality where the function has a coarse-determined common value on the exact flat set.
  4. **Ledger verdict for the curvature-coupled hidden-mode item.** Exact flat-sector rigidity and finite-beta zero-mode exclusion rule out exact hidden and topological fibre modes on flat configurations and at finite beta (inherited structural results). The new quantitative near-flat rigidity theorem closes the fixed-torus continuous-SU(2) rigidity gap, while the almost-flat family and tube no-go give an exact obstruction to transferring the finite-state curvature-localization fraction to a continuous curvature tube. The uniform actual 4D SU(2) Wilson curvature-pinned block gap `(CP)` (`lambda_min(D_block) >= lambda_0 > 0` along the dyadic tower) remains `OPEN`; no actual-Wilson counterexample is asserted.

- **Scope.** Claims 1 and 2 are exact finite-lattice SU(2) theorems on `Lambda_M` with the standard straight-path block-2 map; they are not statements about the actual 4D SU(2) Wilson Gibbs measure, its dyadic tower, or about `lambda_min(D_block)`. Claim 3 is an exact algebraic statement about conditional expectations; its applications to tubes are structural obstructions, not actual-Wilson counterexamples. Uniform actual-Wilson fibre margin, the curvature-pinned estimate `(CP)`, a mass gap, and the continuum Yang-Mills problem remain `OPEN`.

- **Constants.** Block size `b=2`; fine torus side `M` even; coarse side `L=M/2`; near-flat rigidity constant `162 M^2 delta`; almost-flat family angle `alpha = pi/(2M)`; maximal plaquette defect `2 arcsin(sin^2 alpha) <= pi^2/M^2`; action `S_M = 2 M^4 sin^4(pi/(2M))` in `[8, pi^4/8]`, limit `pi^4/8 = 12.176136...`; coarse holonomy commutator `-1`; coarse local defect at most `4 pi^2/M^2` for `M >= 4`; finite-state localization fraction `p_0/(1+p_0)`.

- **Files.** `REPORT.md`; `checks.py`; `checks.log` (143 PASS / 0 FAIL, deterministic pure Python 3 standard library, exact rational/integer certificates plus labelled floating-point sanity tables).

- **One-line public summary.** Continuous SU(2) connections that are almost flat with the same block field are close up to a gauge transformation with an explicit `M^2` modulus, but a non-flat-liftable almost-flat family with uniformly bounded Wilson action blocks the transfer of finite-state curvature localization to the continuous SU(2) Wilson fibre-margin problem.

- **Opening exploited -> result -> ledger change.** Exploited the prior curvature-coupled fibre rigidity opening (flat-fibre rigidity, finite-beta zero-mode exclusion, finite-state localization inequality, forgetful-layer obstruction, and the unfinished prior-wave curvature-pinning program) and delivered: exact fixed-torus near-flat rigidity for continuous SU(2) with explicit constant `162 M^2 delta`; exact almost-flat non-liftable family with defect `O(M^{-2})` and action `Theta(1)`; exact rational tube-fraction no-go; and explicit scope/remaining-open verdict. Ledger change: curvature-coupled hidden/topological fibre modes are ruled out at exact flat and exact finite-beta zero-mode level and the continuous-SU(2) fixed-torus rigidity gate is now quantitative; the uniform actual-Wilson curvature-pinned estimate `(CP)` remains `OPEN` and the curvature-tube localization route is shown not to close it.

---

## 1. Setting and definitions

Let `Lambda_M = (Z/MZ)^4` with `M` even, and let `Lambda_L` with `L=M/2` be the coarse torus. An oriented link `(x,mu)` goes from `x` to `x+e_mu`; the reverse of `U_{x,mu}` is `U_{x+e_mu,mu}^{-1}`. Represent SU(2) elements by unit quaternions with multiplication
`(a0,a)(b0,b) = (a0 b0 - a.b, a0 b + b0 a + a x b)`.
The scalar part of a unit quaternion `q` equals `(1/2) Re tr` of the corresponding SU(2) matrix, and
`d_bi(q,r) = arccos( Re(q^{-1} r) )`
is the bi-invariant geodesic metric (`d_bi(exp(alpha i),1)=|alpha|` for small `alpha`). It is left- and right-invariant.

A plaquette `p=(x;mu,nu)`, `mu != nu`, has holonomy
`U_p = U_{x,mu} U_{x+e_mu,nu} U_{x+e_nu,mu}^{-1} U_{x,nu}^{-1}`
(with plaquette ordering chosen consistently; the defect is order-insensitive in the bi-invariant metric). Its defect is `d_p(U) = d_bi(U_p,1)`. A connection is `delta`-flat if `d_p(U) <= delta` for all plaquettes. It is flat if `d_p(U)=0` for all plaquettes.

The straight-path block-2 map `c(U)` on `Lambda_L` is
`c(U)_{y,mu} = U_{2y,mu} U_{2y+e_mu,mu}`, `y in Lambda_L`, `mu=0,1,2,3`.
The standard Wilson plaquette action used here is `S(U)= sum_p (1 - (1/2) Re tr U_p)`.

The curvature-coupled D-block operator from the fibre-margin campaign is
`T = n'^{-4} sum_x (I - P'_x) = [[A,C],[C*,D]]` on `H_c (+) H_v`, with `D=D_block=PTP|_{H_v}` and
`lambda_min(D_block) = inf_{0 != f in H_v} E'_{n'}(f)/||f||^2`.
The target `(CP)` is a uniform lower bound `lambda_min(D_block) >= lambda_0 > 0` along the actual 4D SU(2) Wilson dyadic tower. Nothing below claims `(CP)`.

---

## 2. Fixed-torus near-flat rigidity for continuous SU(2) (`PROVED`)

### 2.1 Auxiliary lemmas

**Lemma 1 (block holonomy lifts).** For any SU(2) connection `U` on `Lambda_M` and any loop `gamma` in the coarse graph `Lambda_L`, the holonomy `Hol_{c(U)}(gamma)` equals the fine holonomy along the loop obtained by replacing each coarse link `(y,mu)` with the two-link path `(2y,mu),(2y+e_mu,mu)` starting at the even vertex `2y`.

*Proof.* This is the definition `c(U)_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}` applied once per coarse link and telescoped along the coarse loop. In particular, for the four straight coarse loops `R_mu` based at the coarse origin, `Hol_{c(U)}(R_mu)` equals the fine holonomy around the even straight loop of length `M` in direction `mu`. Therefore `c(U)=c(V)` implies `Hol_U(R_mu)=Hol_V(R_mu)` for every `mu`. ∎

**Lemma 2 (cubical filling bound).** Let `gamma` be a closed edge-path of length `L` in `Z^4` (steps in `{+-e_0,...,+-e_3}`). Then `gamma` is the boundary of an integer sum of at most `L^2` elementary unit squares in `Z^4`.

*Proof.* Encode `gamma` as a word `s_1 ... s_L` in the step vectors, with `sum_i s_i = 0`. Order the six symbols `+e_0 < -e_0 < +e_1 < -e_1 < ... < -e_3`. Repeatedly swap adjacent steps belonging to different coordinate directions; each such swap changes the path by the boundary of the unit square spanned by those two steps. Bubble sorting uses at most `L(L-1)/2 <= L^2` swaps. In the sorted word all steps of each coordinate direction are consecutive; opposite steps within a direction cancel in adjacent pairs (`e_mu e_mu^{-1}=1`) until nothing remains, because the total sum in each coordinate is zero. Reversing the swaps expresses the original loop as the boundary of the added unit squares. ∎

Modulo `M`, each unit square in `Z^4` maps to an elementary plaquette of `Lambda_M`; if the lift of a null-homologous torus loop is closed in `Z^4`, the filling descends to a 2-chain on the torus.

**Lemma 3 (Cartesian spanning tree and fundamental cycles).** On `Lambda_M` define `T_M` to contain:
- direction 0 links `(x,0)` with `x0 = 0,...,M-2`, all `x1,x2,x3`;
- direction 1 links `(x,1)` with `x0=0`, `x1=0,...,M-2`, all `x2,x3`;
- direction 2 links `(x,2)` with `x0=x1=0`, `x2=0,...,M-2`, all `x3`;
- direction 3 links `(x,3)` with `x0=x1=x2=0`, `x3=0,...,M-2`.

Then `T_M` is a spanning tree. Its root-to-`x` path has length `depth(x)=x0+x1+x2+x3 <= 4(M-1)`. For a non-tree oriented link `e=(x,mu)` with `y=x+e_mu (mod M)`, let `C_e` be the fundamental cycle: root-to-`x` tree path, then `e`, then reverse root-to-`y` tree path. Then:
1. `|C_e| <= 8M-7`;
2. the lifted displacement of `C_e` is `0` if `x_mu <= M-2`, and is `M e_mu` if `x_mu=M-1` (the wrap link), so the torus homology is `0` or `+e_mu` respectively;
3. in the wrap case, concatenating `C_e` with the reverse of the even straight loop `R_mu` of length `M` gives a null-homologous loop whose lift has length at most `9M-7`.

*Proof.* The tree has `(M-1)(M^3+M^2+M+1)=M^4-1` edges and connects every vertex to the root by subtracting coordinates one at a time, so it is a spanning tree and `depth(x)` is the coordinate sum. Since `depth(x), depth(y) <= 4(M-1)`, `|C_e| <= 8(M-1)+1 = 8M-7`. The root-to-`x` tree path has lift displacement `(x0,x1,x2,x3)` by construction. For `e` directed in `+mu`, the displacement of the cycle is `x + e_mu - y_lift`; this is `0` when `x_mu <= M-2` and `M e_mu` when `x_mu=M-1`. In the wrap case, subtracting the reference loop displacement `M e_mu` gives zero, and the length bound follows. ∎

### 2.2 Theorem 1 and proof

**Theorem 1 (near-flat rigidity).** Let `M >= 2` be even, `0 <= delta`, and let `U,V` be SU(2) connections on `Lambda_M` with all plaquette defects at most `delta`. If `c(U)=c(V)`, then there exists `g: Lambda_M -> SU(2)` such that for every oriented link `e=(x,mu)`,
`d_bi(V_e, g_x U_e g_{x+e_mu}^{-1}) <= 162 M^2 delta`.

*Proof.* Use the tree `T_M` from Lemma 3. Let `E_T` be its edges and `E_nt` its non-tree oriented positive links. For a `delta`-flat connection `U`, filling a cycle `C` of area at most `A` plaquettes gives `d_bi(Hol_U(C),1) <= A delta`: the cycle holonomy is a product of conjugates of the plaquette holonomies inside the filling, and each has distance at most `delta` from `1`, so the triangle inequality gives the bound.

For every non-tree edge `e`:
- if `x_mu <= M-2`, then `C_e` is null-homologous, lifts to a closed path of length `L <= 8M-7 < 9M`, and by Lemma 2 has a filling with `A <= L^2 <= 81 M^2` plaquettes;
- if `x_mu=M-1`, then `C_e` has homology `+e_mu`. The straight even coarse loop `R_mu` has the same homology and length `M`. By Lemma 1, `c(U)=c(V)` gives `Hol_U(R_mu)=Hol_V(R_mu)`. The concatenation `C_e R_mu^{-1}` is null-homologous, lifts to a closed path of length `L <= 9M-7 < 9M`, and has a filling with `A <= L^2 <= 81 M^2` plaquettes. Hence both `Hol_U(C_e)` and `Hol_V(C_e)` are within `A delta` of the common element `Hol_U(R_mu)=Hol_V(R_mu)`, so
  `d_bi(Hol_U(C_e),Hol_V(C_e)) <= 2 A delta <= 162 M^2 delta`.

In both cases `d_bi(Hol_U(C_e),Hol_V(C_e)) <= 162 M^2 delta`.

Now gauge-fix separately: choose `h^U: Lambda_M -> SU(2)` with `h^U_root=1` such that `U'_e = h^U_x U_e (h^U_{x+e_mu})^{-1}=1` for every tree edge `e in E_T` (recursively along the unique root path); choose `h^V` analogously with `h^V_root=1` and `V'_e=1` on `E_T`. Based holonomies at the root are gauge invariant, so for every non-tree edge `e`, with tree edges equal to `1`,
`U'_e = Hol_{U'}(C_e) = Hol_U(C_e)` and `V'_e = Hol_{V'}(C_e) = Hol_V(C_e)`.
Thus `d_bi(U'_e,V'_e) <= 162 M^2 delta` for `e in E_nt`, and `U'_e=V'_e=1` for `e in E_T`. Setting `g_x=(h^V_x)^{-1} h^U_x` and using invariance of `d_bi` under left and right multiplication gives, for every link,
`d_bi(V_e, g_x U_e g_{x+e_mu}^{-1}) = d_bi(V'_e,U'_e) <= 162 M^2 delta`.
This proves the theorem. ∎

**Corollary 1.1.** If `U,V` are flat and `c(U)=c(V)`, then they are gauge-equivalent. More generally, if `c(U)=c(V)` and both are `delta`-flat, the distance from `V` to the gauge orbit of `U` is at most `162 M^2 delta`. The modulus is explicit in `M` and `delta`; no uniformity in `M` is claimed or used. For `delta=0` this recovers the exact flat-fibre rigidity theorem of the seed chain. ∎

**Remark 1.2.** Theorem 1 is a fixed-torus theorem for the full continuous group SU(2). It does not assert a uniform-in-`M` modulus, and it does not by itself give a lower bound on `lambda_min(D_block)`: the next sections show why no uniform curvature-tube pinning of coarse fields can be extracted from it.

---

## 3. Almost-flat non-liftable family and the uniform obstruction (`PROVED`)

For even `M >= 2`, let `alpha=pi/(2M)` and define the SU(2) connection `U^(M)` on `Lambda_M` by
`U^(M)_{x,0}=q0=(cos alpha, sin alpha, 0, 0)`, `U^(M)_{x,1}=q1=(cos alpha, 0, sin alpha, 0)`, `U^(M)_{x,2}=U^(M)_{x,3}=1`
for every vertex `x`.

### 3.1 Exact plaquette defects and action

Only plaquettes in the `(0,1)` plane can differ from the identity; all other planes contain pairs of constant links in the same direction and have holonomy `1`. Direct quaternion multiplication gives
`q0 q1 q0^{-1} q1^{-1} = (1-2s^4, 2cs^3, -2cs^3, 2c^2s^2)`, `c=cos alpha`, `s=sin alpha`
(the identity is checked exactly for rational Pythagorean `(c,s)` in `checks.log` section A). Hence the defect is
`d_p(U^(M)) = arccos(1-2s^4) = 2 arcsin(s^2)`.
For `M >= 2`, `alpha <= pi/4`, so `x=s^2 <= 1/2`. Since `arcsin x <= 2x` on `[0,1/2]` and `sin alpha <= alpha`,
`d_p(U^(M)) <= 4 sin^2 alpha <= 4 alpha^2 = pi^2/M^2`.
Thus `U^(M)` is `(pi^2/M^2)`-flat and the defect tends to `0` as `M -> infinity`.

There are `M^4` plaquettes in the `(0,1)` orientation on `Lambda_M`, each with `1 - (1/2) Re tr U_p = 2 s^4`. Therefore
`S_M = sum_p (1 - (1/2) Re tr U_p) = 2 M^4 sin^4(pi/(2M))`.
Using `sin alpha <= alpha`,
`S_M <= 2 M^4 alpha^4 = pi^4/8`.
For `M=2`, `sin(pi/4)^2=1/2` and `S_2 = 2 * 16 * (1/4) = 8` exactly. For `M >= 4`, `alpha <= pi/8` and `sin alpha >= alpha - alpha^3/6 = alpha(1-alpha^2/6)`, so
`S_M >= (pi^4/8)(1 - pi^2/(24 M^2))^4 >= (pi^4/8)(1 - pi^2/384)^4 > 8`.
Hence
`8 <= S_M <= pi^4/8` for every even `M >= 2`, and `S_M -> pi^4/8 = 12.176136...` as `M -> infinity`. In particular the total Wilson action of this family is `Theta(1)` and does not decay with `M`.

### 3.2 Holonomies and non-liftability

The fine holonomies around the straight direction-0 and direction-1 loops based at the origin are
`q0^M = (cos(M alpha), sin(M alpha), 0, 0) = (0,1,0,0) = i`,
`q1^M = (cos(M alpha), 0, sin(M alpha), 0) = (0,0,1,0) = j`,
because `M alpha = pi/2`. Their commutator is
`i j i^{-1} j^{-1} = -1`.

The coarse field `c(U^(M))` on `Lambda_L`, `L=M/2`, has coarse links `q0^2` in direction 0, `q1^2` in direction 1, and `1` in directions 2,3. Its coarse straight holonomies are
`(q0^2)^L = q0^M = i`, `(q1^2)^L = q1^M = j`,
again with commutator `-1`. If `c(U^(M))` had a flat lift `W` (a flat fine connection with `c(W)=c(U^(M))`), then Lemma 1 would give `Hol_W(R_0)=i`, `Hol_W(R_1)=j`; but for a flat connection the holonomy of the commutator loop `R_0 R_1 R_0^{-1} R_1^{-1}` is a product of plaquette holonomies inside its filling and equals `1`. Hence `i` and `j` would commute, a contradiction. Therefore `c(U^(M))` has no flat lift.

### 3.3 The uniform obstruction corollary

**Corollary 2.1 (no uniform curvature-tube characterization of flat-liftable coarse fields).** For every `delta > 0` there is an even `M >= 2` (choose `M >= pi/sqrt(delta)`) and a coarse field `c(U^(M))` with no flat lift such that:
- `c(U^(M))` has a fibre configuration `U^(M)` all of whose plaquette defects are at most `delta`;
- the total Wilson action of `U^(M)` is between `8` and `pi^4/8`;
- the coarse field itself has coarse plaquette defects at most `4 pi^2/M^2 <= 4 delta` (for `M >= 4`, since its nontrivial coarse plaquettes are commutators of `q0^2,q1^2` and `2 arcsin(sin^2(2 alpha)) <= 4 sin^2(2 alpha) <= 16 alpha^2 = 4 pi^2/M^2`).

In particular, no statement of the form "all coarse fields admitting a configuration with plaquette defects at most `delta` are flat-liftable" can hold uniformly in `M` for any fixed `delta > 0`. The finite-state proof of curvature localization used `p_0 = inf_c mu(global flatness | c) > 0` over flat-liftable coarse fields; in continuous SU(2) the almost-flat tube contains non-flat-liftable coarse fields with `Theta(1)` Wilson action, so the tube is not a small neighbourhood of the flat-liftable set. This is an exact obstruction to the transfer of the finite-state curvature-localization argument; it does not refute a uniform `D_block` lower bound for actual Wilson, whose `(CP)` remains `OPEN`. ∎

**Remark 2.2.** For any fixed finite `beta_W`, the Gibbs weight of `U^(M)` is bounded below by `exp(-beta_W pi^4/8)`, independent of `M`; the action barrier does not grow with the volume. The family is not offered as a counterexample to the actual-Wilson fibre margin, because `U^(M)` is one configuration in a non-liftable coarse class and no normalized hidden function in `H_v` is constructed from it.

---

## 4. Exact rational tube-fraction no-go (`PROVED`)

Fix a coarse-field class with tube event `A` of conditional probability `p in (0,1)`, and let `f` be centered: `E[f | c] = p E[f|A] + (1-p) E[f|A^c] = 0`.

**(a) Two-level centered family.** Let `f=1` on `A` and `f=b` on `A^c`, with `b=-p/(1-p)`. Then `E[f|c]=0` exactly,
`||f||^2 = p + (1-p) p^2/(1-p)^2 = p/(1-p)`,
tube mass `E[f^2 1_A]=p`, tube fraction `= (p)/(p/(1-p)) = 1-p`, and complement mass `E[f^2 1_{A^c}]=(1-p)b^2=p^2/(1-p)`, complement fraction `= p`. Thus the complement fraction tends to `0` as the tube probability `p` tends to `0`; it is not bounded below by any positive constant depending only on a uniform tube threshold.

**(b) Oscillating centred family.** Split `A=A_+ \cup A_-` with conditional probabilities `p/2` each, and set `f=+1` on `A_+`, `f=-1` on `A_-`, and `f=0` on `A^c`. Then `E[f|c]=0`, `||f||^2=p`, and `E[f^2 1_{A^c}]=0`; the complement mass fraction is exactly `0` for every `p>0`.

The finite-state localization inequality `E[f^2 1_{F^c}] >= (p_0/(1+p_0)) ||f||^2` uses, in an essential way, that on the exact flat set `F` a gauge-invariant `f` equals a coarse-determined common value `phi(c)` (so `f` is constant on flat lifts over `c`), together with `p(c)>=p_0`. In a continuous tube (and even over a fixed coarse class), an arbitrary `f in H_v` can oscillate inside the tube as in (b), and over non-flat-liftable coarse fields there is no `phi(c)` at all. Therefore the finite-state fraction argument does not transfer to the continuous SU(2) Wilson measure. Exact rational instances for `p=1/2, 1/100, 10^{-6}, 10^{-12}` are certified in `checks.log` section D. ∎

---

## 5. What this changes for the ledger item and what remains OPEN

1. **Hidden/topological fibre modes at exact flatness and at finite beta.** The flat-sector rigidity and finite-beta zero-mode exclusion inherited from the seed chain remain exact: no nonconstant gauge-invariant observable is supported on flat connections only, and at every finite torus and finite `beta_W`, `ker T = {constants}` so `D_block > 0` on `H_v`. The present Theorem 1 makes the flat-sector statement quantitative for continuous SU(2): same block field plus `delta`-flatness forces gauge distance `O(M^2 delta)`.
2. **Curvature-tube obstruction.** Theorem 1 is fixed-`M`. Corollary 2.1 proves that its `M`-dependence cannot be removed in the sense needed by the finite-state localization transfer: for every `delta>0`, non-flat-liftable coarse fields have `delta`-flat lifts with `Theta(1)` Wilson action, and the exact rational tube no-go of Section 4 shows arbitrary centered tube functions can put all their mass inside the tube. Hence the curvature-localization fraction proof cannot establish `(CP)` for continuous SU(2) Wilson.
3. **Remaining exact target.** To close the ledger item for actual 4D SU(2) Wilson one still needs a genuinely SU(2)-specific uniform estimate controlling curved, tube-supported fibre modes over non-flat-liftable coarse fields; equivalently a proof of `(CP)` / `lambda_min(D_block) >= lambda_0 > 0` uniformly along the dyadic tower (or a genuine actual-Wilson counterexample). Neither is provided by fixed-torus near-flat rigidity, by local curvature defects, or by a tube-probability fraction. The uniform actual-Wilson target stays `OPEN`.

---

## 6. Checks and reproducibility

`python3 checks.py` is pure Python 3 standard library, deterministic, reads no external files, writes `checks.log`, and exits `0` with **143 PASS / 0 FAIL**:

- **Section A (exact rational):** five Pythagorean unit quaternions verify the commutator formula `(1-2s^4, 2cs^3, -2cs^3, 2c^2s^2)`, unit norm, and the conjugation identity.
- **Section B (almost-flat family):** `M=2,4,8,16,32,64`; verifies the defect formula, `defect <= pi^2/M^2`, fine holonomies `i,j`, commutator `-1`, coarse holonomies `i,j` with noncommutativity, total action bounds `8 <= S_M <= pi^4/8`, monotone density decay, the exact `M=2` value `8`, and the coarse defect bound `4 pi^2/M^2` for `M >= 4`.
- **Section C (exact combinatorics):** for `M=2,4,6,8`, verifies the Cartesian spanning tree has `M^4-1` edges and is connected, `depth(x)=x0+x1+x2+x3`, the non-tree count `3M^4+1`, the complete classification of fundamental-cycle homology (`0` or `+e_mu`, exactly `4M^3` wrap cycles), `|C_e| <= 8M-7`, the lifted null-homologous loop length `<= 9M-7`, and `2 L^2 <= 162 M^2`.
- **Section D (exact rational fractions):** verifies the two-level identities (norm `p/(1-p)`, tube fraction `1-p`, complement fraction `p`) and the oscillating-tube example (mean `0`, norm `p`, complement fraction `0`) at `p=1/2, 1/100, 10^{-6}, 10^{-12}`.

All proofs use only standard SU(2) quaternion algebra, the bi-invariant metric triangle inequality, elementary cubical filling, and finite-dimensional gauge fixing. No external code or unlicensed material was copied. The floating-point table in Section B is labelled sanity evidence; the exact rational and integer certificates are Sections A, C, D.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
