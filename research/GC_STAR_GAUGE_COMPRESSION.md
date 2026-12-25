# Gauge-invariant compression in the UV-wing resampling reduction: exact correction of the unrestricted operator criterion, the beta=0 Wilson girth theorem, and a finite-gauge strict gap

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (any probability measure on a finite product, gauge-invariant under a compact group action): the exact gauge-invariant resampling identity is
     \[
     \lambda_n^{gi}(\mu)=\frac{L^4}{n^4}\bigl(1-\|\Pi_A \bar P_n \Pi_A\|_{A_0}\bigr),\qquad
     \bar P_n=L^{-4}\sum_x P_x,\quad P_x=\mathbb E_\mu[\cdot\mid\mathcal F_{V_x^c}],
     \]
     where `Pi_A` is orthogonal projection (gauge averaging) onto the gauge-invariant subspace `A`, and `A_0=A intersect L^2_0(mu)`.
  2. `PROVED` (erratum to earlier report Theorem 1 / Corollary 2.1): the unrestricted identity `lambda_n^{all}=(L^4/n^4)(1-||Pbar_n||_{L^2_0})` is valid for the infimum over **all** mean-zero functions, but `lambda_n^{gi} >= lambda_n^{all}` in general and the two infima need not coincide. earlier report's sentence "the infimum may be taken over bounded gauge-invariant f" is false; `P_x` does not preserve gauge invariance. Consequently the claimed equivalence `(GC*_1) <=> ||Pbar_k|| = 1-o(n_0^4 2^{-2k})` is replaced by the exact gauge-invariant criterion `(GC*_1) <=> ||T_k||_{A_0}=1-o(n_0^4 2^{-2k})`, `T_k=Pi_A Pbar_k Pi_A`; only the one-sided implication `(W_gi) => ||Pbar_k||=1-o(n_0^4 2^{-2k})` survives.
  3. `PROVED` + exact rational certificate: in the 2D Z2 L=2 lattice gauge model at beta=0, `lambda_1^{gi}=2` while `lambda_1^{all}=1`; exact PSD congruence `Q-2C >= 0` on the 31-dimensional gauge-invariant mean-zero space, winding-loop witness ratio 2, unrestricted ANOVA/Pbar spectrum with `||Pbar_1||=3/4`, and compression norms `||T_1||=1/2 < 3/4=||Pbar_1||`.
  4. `PROVED` (actual 4D SU(2) Wilson measure on a finite torus at beta=0, product Haar): `lambda_1^{gi}(mu_{L,0})=min(L,3)` for every `L>=2` (so `2` at `L=2`, `3` for `L>=3`), whereas `lambda_1^{all}(mu_{L,0})=1`. The proof uses product-Haar ANOVA, the gauge-leaf lemma (every nonzero gauge-invariant ANOVA component has support containing a lattice cycle), and the exact base-vertex count `min(L,3)`.
  5. `OPEN` (actual 4D SU(2) Wilson UV-wing C16-L1): corrected failing determination lemma with exact constants, no actual-Wilson UV-wing witness or no-go claimed. The fixed-torus flat-limit results of earlier report Theorem 3 are untouched; earlier report's conditional `(ND_flat)` upgrade is not needed here.
  6. `VERIFIED` (inherited-claim audit, exact arithmetic in `checks.py`): UV-wing arithmetic and rate identity; 2-bit tilted-parity `lambda_1=1-eps` (the ledger correction, superseding earlier report's erroneous `(3-sqrt(1+8eps^2))/2`); Gaussian two-site ratios; earlier report ratios; earlier report density gate and Wilson constant-link `S_max` bound.
- **Scope:** (1)-(3) finite product measures / finite-gauge exact models; (4) actual 4D SU(2) Wilson at infinite temperature beta=0 on a finite torus, not the UV wing; (5)-(6) actual Wilson along the UV-wing sequence `beta_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0` is only reduced to the corrected open criterion. No toy, finite-model or beta=0 statement is presented as a UV-wing Wilson theorem.
- **Constants:** `T_n=Pi_A Pbar_n Pi_A`; `lambda_n^{gi}=(L^4/n^4)(1-||T_n||_{A_0})`; UV-wing `L_k^4/n_k^4=2^{2k}/n_0^4`; exact gap values `lambda_1^{gi}=2`, `lambda_1^{all}=1`, `||T_1||=1/2`, `||Pbar_1||=3/4` (2D Z2 L=2 beta=0); `g_L=min(L,3)` (4D SU(2) beta=0); `6 L^4 <= S_max <= 12 L^4`; density gate `a/b >= exp(-12 beta L^4)`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (pure Python 3 stdlib, deterministic, 33 PASS / 0 FAIL, exit 0).
- **One-line public summary:** The gauge-invariant resampling constant is governed by the compression of the averaged conditional-expectation operator onto gauge-invariant functions, not by its unrestricted norm; the corrected criterion is certified by an exact finite-gauge strict gap and by the exact beta=0 SU(2) Wilson value `min(L,3)`, and the UV-wing failing lemma is restated with the correct gauge-invariant operator.
- **Opening exploited:** earlier report exact operator reduction and its isolated failing lemma; new opening: `P_x` does not preserve the gauge-invariant subspace, so the unrestricted norm identity is only a lower bound and Corollary 2.1 needs gauge compression.
- **Ledger item moved:** C16-L1: inherited operator reduction corrected (erratum + exact compression theorem), actual-Wilson beta=0 gauge-invariant constant proved, and the precise UV-wing failing lemma sharpened/corrected; actual-Wilson UV-wing status remains `OPEN`.

---

## 1. Setting and the gauge-invariant quantity

Let `Lambda_L=(Z/LZ)^4`, `E_L` its `4L^4` oriented links, `G=SU(2)` (or any compact group for the general theorem), and let `mu` be a probability measure on `G^{E_L}` invariant under the gauge group `K=G^{V_L}` acting by
`U_mu(x) -> g_x U_mu(x) g_{x+mu}^{-1}` (left/right order immaterial for invariance). For `1<=n<=L` and anchor `x`, `V_x` is the link set of the side-`n` cube anchored at `x`; each link lies in exactly `n^4` sets `V_x`. Let `F_{V_x^c}=sigma(U_e:e notin V_x)` and `P_x=E_mu[. | F_{V_x^c}]`.

Define the gauge-invariant subspace and its mean-zero part
\[
A=\{f\in L^2(\mu): f \text{ gauge-invariant}\},\qquad A_0=A\cap L^2_0(\mu),
\]
and the resampling functional
\[
E_n(f)=\frac1{n^4}\sum_x \mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid \mathcal F_{V_x^c})\right]
=\frac1{n^4}\sum_x\|(I-P_x)f\|^2,
\qquad
\lambda_n^{gi}(\mu)=\inf_{\substack{f\in A\ \mathrm{bounded}\\ \mathrm{nonconstant}}}\frac{E_n(f)}{\operatorname{Var}_\mu(f)}.
\]
Let `Pi_A:L^2(mu)->A` be the orthogonal projection (gauge averaging `(Pi_A f)(U)=∫_K dk f(k·U)`, which is an orthogonal projection because `mu` is `K`-invariant). Let `Pbar_n=L^{-4} sum_x P_x` (with `M=L^4` anchors). Also define the unrestricted constant `lambda_n^{all}(mu)=inf_{f∈L²_0(mu), f bounded nonconstant} E_n(f)/Var(f)`.

## 2. Theorem 1: exact gauge-invariant compression identity (`PROVED`)

**Theorem 1.** For every gauge-invariant probability measure `mu` on a finite product of compact-group links and every cube family `{V_x}` with normalizing weight `m=n^4` (on the torus `M=L^4` anchors),
\[
E_n(f)=\frac{M}{n^4}\bigl(\|f\|^2-\langle f,\bar P_n f\rangle\bigr)\qquad(f\in A_0),
\tag{2.1}
\]
and since `Pi_A f=f` and `Pi_A` is self-adjoint,
\[
\boxed{\ \lambda_n^{gi}(\mu)=\frac{M}{n^4}\Bigl(1-\|\Pi_A\bar P_n\Pi_A\|_{A_0}\Bigr)\ }
\tag{2.2}
\]
where the norm is the operator norm on `A_0`. In particular,
\[
\lambda_n^{gi}(\mu)\ \ge\ \lambda_n^{all}(\mu)=\frac{M}{n^4}\bigl(1-\|\bar P_n\|_{L^2_0(\mu)}\bigr)\ \ge\ 0.
\tag{2.3}
\]

**Proof.** For each anchor `x`, `P_x` is the orthogonal projection in `L^2(mu)` onto `L^2(F_{V_x^c})`. Hence for `f in L^2`,
`E_mu Var(f|F_{V_x^c})=||f-P_x f||^2=||f||^2-||P_x f||^2=<f,(I-P_x)f>`. Averaging over `x`:
\[
E_n(f)=\frac1{n^4}\sum_x\langle f,(I-P_x)f\rangle
=\frac1{n^4}\Bigl(M\|f\|^2-\Bigl\langle f,\sum_x P_x f\Bigr\rangle\Bigr)
=\frac{M}{n^4}\bigl(\|f\|^2-\langle f,\bar P_n f\rangle\bigr).
\]
This proves (2.1). For `f in A_0`, `Pi_A f=f`, and `Pi_A` is self-adjoint because `mu` is gauge-invariant, so
`<f,Pbar_n f>=<Pi_A f,Pbar_n Pi_A f>=<f,Pi_A Pbar_n Pi_A f>`. The operator `T_n:=Pi_A Pbar_n Pi_A` maps `A` into `A_0` (it maps into `A`; `T_n 1=1` and self-adjointness imply `<1,T_n f>=<T_n 1,f>=<1,f>=0` for `f in A_0`), is self-adjoint and a contraction (`||Pi_A||<=1`, `||Pbar_n||<=1`). Centering gives
\[
\lambda_n^{gi}(\mu)=\frac{M}{n^4}\Bigl(1-\sup_{\substack{f\in A_0\\ \|f\|=1,\ f\ \mathrm{bounded}}}\langle f,T_n f\rangle\Bigr).
\]
Bounded `A_0` functions are dense in `A_0` in the graph norm of the bounded operator `I-T_n` (truncate `f` by `clip(f,-k,k)` and center; dominated convergence applies, gauge invariance is preserved), so the supremum is `||T_n||_{A_0}`, proving (2.2). For (2.3), `A_0 subset L^2_0(mu)` implies `||T_n||_{A_0}<=||Pbar_n||_{L^2_0}`, hence `lambda_n^{gi}>=lambda_n^{all}`. `square`

**Remark 2.1 (non-preservation of gauge invariance).** A conditional expectation `P_x f=E_mu[f|F_{V_x^c}]` is not gauge-invariant even when `f` is: `F_{V_x^c}` is not preserved by gauge transformations at boundary vertices of `V_x`. Thus `Pbar_n` does not leave `A` invariant and `<f,Pbar_n f>` is genuinely a compressed quadratic form `Pi_A Pbar_n Pi_A`, not the full-space norm. In general `lambda_n^{gi}>lambda_n^{all}`; Theorem 3/4 give certified strict examples.

**Corollary 2.2 (corrected UV-wing criterion; `PROVED`).** Along `beta_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0` (`k` even; `L_k^4/n_k^4=2^{2k}/n_0^4`),
\[
(GC^*_1)\iff \|\Pi_A \bar P_{n_k}\Pi_A\|_{A_0}=1-o(n_0^4 2^{-2k})
\tag{2.4}
\]
equivalently there exist bounded gauge-invariant mean-zero `f_k` with
\[
\langle f_k,T_{n_k} f_k\rangle_{\mu_k}\ge \bigl(1-o(n_0^4 2^{-2k})\bigr)\|f_k\|^2.
\tag{2.5}
\]
In particular `(GC*_1)` implies the unrestricted norm condition `||Pbar_{n_k}||_{L²_0}=1-o(n_0^4 2^{-2k})` (since `||T||<=||Pbar||`), but the converse does not follow from Theorem 1; earlier report Corollary 2.1's claim that the two infima coincide is false and its reverse implication is withdrawn.

**Erratum to earlier report.** earlier report §2 stated: "Bounded mean-zero functions are dense in `L^2_0` in the graph norm ... so the infimum may be taken over bounded gauge-invariant `f`." The density statement is true without gauge invariance; the conclusion is not justified and is refuted by the exact strict gap below. The unrestricted identity in earlier report Theorem 1 remains correct as the definition of `lambda_n^{all}`; its Corollary 2.1 equivalence must be replaced by (2.4)-(2.5). The one-sided necessary condition `(W_gi) => ||Pbar||=1-o(...)` remains valid and is the only part inherited into the corrected failing lemma.

## 3. Theorem 2: exact finite-gauge strict gap (2D Z2, L=2, beta=0; `PROVED` + certificate)

Take the 2D torus `L=2`, Z2 gauge group, `8` links and uniform product Haar measure (`beta=0`, `256` equally weighted configurations). Gauge transformations `s_v in {+-1}` act by `U_e -> s_x U_e s_{x+mu}`; the global flip acts trivially, the effective group has order `8` and acts freely, giving exactly `32` gauge orbits of size `8`. For `n=1` there are `M=4` anchors, each cube `V_x` consists of the two links based at `x`, and each link lies in exactly `m=1` cube.

On the 31-dimensional space `A_0`, choose the mean-zero orbit basis `h_i=e_{O_i}/w_i-1`, `w_i=8/256=1/32`, so `h_i=31` on orbit `O_i` and `h_i=-1` elsewhere. Its Gram matrix is `C_ij=<h_i,h_j>=32 delta_ij-1`. Form the exact resampling matrix `Q_ij=<h_i,(I-Pbar_1)h_j>` (since `n^2=1`; `Q=sum_x (I-P_x)`), rational with denominator `4096`. Exact rational congruence elimination (fraction-free symmetric Bareiss, `checks.py`) gives:
- `Q-2C >= 0` (PSD), so `lambda_1^{gi}>=2`;
- the winding loop `f(U)=U_0(0,0)U_0(1,0)` (values `+-1`, gauge-invariant) has `E_1(f)/Var(f)=2`, so `lambda_1^{gi}=2` exactly.
- For the unrestricted space, product-Haar ANOVA characters `chi_A(x)=prod_{e in A} x_e` (`A` nonempty subset of the 8 links) diagonalize `Pbar_1` with eigenvalue `1-N(A)/4`, where `N(A)=#{anchors x: V_x cap A != empty}`. Since `N(A)>=1`, `||Pbar_1||_{L²_0}=3/4` attained on a single-link character, and `lambda_1^{all}=4(1-3/4)=1`. Explicitly the single-link character has `E_1/Var=1` but is not gauge-invariant.
- Hence `T_1=<h_i, T_1 h_j>` has norm `1-lambda_1^{gi}/M=1-2/4=1/2 < 3/4=||Pbar_1||`.

Thus the unrestricted formula gives `1` while the true gauge-invariant constant is `2`; this is a certified counterexample to the claimed equality of infima. (Equivalently `E_1(f)/Var(f)>=2` for all gauge-invariant mean-zero `f` on this model.)

## 4. Theorem 3: actual 4D SU(2) Wilson at beta=0 (`PROVED`, finite torus)

**Theorem 3.** Let `mu_{L,0}` be the actual 4D SU(2) Wilson measure on `Lambda_L` at `beta=0` (product Haar on all links), `L>=2`, and `n=1`. Then
\[
\lambda_1^{gi}(\mu_{L,0})=g_L:=\min(L,3),\qquad \lambda_1^{all}(\mu_{L,0})=1.
\tag{4.1}
\]
Equality in the gauge-invariant infimum is attained by a straight winding Wilson loop for `L=2` (ratio `2`) and by a single plaquette Wilson loop for `L>=3` (ratio `3`).

**Proof.** For any compact group `G` with product Haar, `L^2(G^{E_L})=⊕_{A subset E_L} H_A` is the orthogonal ANOVA decomposition, where `H_A` is the closed span of products `prod_{e in A} phi_e(U_e)` with `∫ phi_e dU_e=0` for every `e in A` and trivial dependence outside `A`. Conditional expectation onto `F_{V_x^c}` is the orthogonal projection killing all `H_A` with `A cap V_x = empty`; hence for every real `f`,
\[
E_1^\mu(f)=\sum_x\sum_{A:\,A\cap V_x\neq\emptyset}\|f_A\|^2
=\sum_{A\neq\emptyset}N(A)\|f_A\|^2,\qquad
N(A)=\#\{x:V_x\cap A\neq\emptyset\}.
\tag{4.2}
\]
For `n=1`, the cubes `V_x` partition the links by base vertex (`V_x` = the 4 positive-direction links based at `x`), so `N(A)` equals the number of distinct base vertices of the links in `A`.

Gauge transformations act on `L^2` by measure-preserving unitary maps that commute with all ANOVA projections (left/right translations preserve Haar and preserve the zero-mean subspace on each link), hence preserve every `H_A`. If `f` is gauge-invariant, each component `f_A` is gauge-invariant. Suppose `f_A != 0`. If the undirected graph with edge set `A` were a forest, it would have a leaf vertex `v` incident to exactly one link `e in A`. The gauge subgroup at `v` would then act only on the link variable `U_e` (by left or right multiplication, transitively), so invariance of `f_A` under it would force `f_A` to be constant in `U_e`. But `f_A in H_A` has zero conditional mean in `U_e`, forcing `f_A=0`, contradiction. Therefore the support `A` of every nonzero gauge-invariant ANOVA component contains a lattice cycle.

For `L>=3`, any nonempty lattice cycle must use at least `3` distinct base vertices: a support with base vertices contained in at most two cubes `V_x cup V_y` consists of links based only at `x` and `y`; an undirected cycle using only these links would need a closed walk among `x,y` using steps `x -> x+e_mu` and `y -> y+e_nu`; since `e_mu !=0` and `2e_mu !=0` in `(Z/LZ)^4` for `L>=3`, no such closed walk exists (equivalently brute `L=3` check in `checks.py`). The plaquette at `x` in the `(0,1)` plane has base vertices `{x, x+e_0, x+e_1}` (three distinct vertices) and achieves `N=3`. For `L=2`, a straight winding loop in direction `0` consists of two links based at `x` and `x+e_0` (distinct), achieving `N=2`, and every cycle has `N>=2` because a cycle needs at least two distinct base vertices (no loop at one base since link endpoints differ). Thus for every cycle `A`, `N(A)>=min(L,3)`, and (4.2) gives
`E_1(f)=sum_A N(A)||f_A||² >= min(L,3) Var(f)` for every gauge-invariant `f`. Equality is attained by the stated Wilson loops: under product Haar their ANOVA expansion has a single nonzero component on the support of the loop (Haar integration of any link variable against a nontrivial product is zero), so the ratio is exactly `N(A)`: `2` for the `L=2` winding loop and `3` for the plaquette when `L>=3`. This proves the first equality of (4.1). For arbitrary `f`, `N(A)>=1` for every nonempty `A` (each link lies in one cube), so `E_1(f)>=Var(f)` and `lambda_1^{all}>=1`; a single-link real matrix coefficient `Re Tr U_e` is mean-zero under Haar, has ANOVA support the singleton `{e}` with `N=1`, and attains ratio `1`, hence `lambda_1^{all}=1`. `square`

**Scope note.** Theorem 3 is an exact actual-4D-SU(2)-Wilson statement at `beta=0` on a finite torus (infinite temperature). It is not a weak-coupling or UV-wing statement; at `beta>0` only `lambda_1^{gi}>=lambda_1^{all}` is general from Theorem 1, and BOTH can tend to `0` in the fixed-torus flat limit of earlier report Theorem 3 / earlier report.

## 5. The corrected failing lemma for C16-L1 along the UV wing

**Failing lemma (gauge-invariant UV-wing determination lemma, `OPEN`).** For `mu_k=mu_{L_k,beta_k}` with `beta_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0` (`n_0>=2`), the following are equivalent and none is proved for actual Wilson:
- **(W_gi) Witness form.** There exist bounded real gauge-invariant `f_k` on `Lambda_{L_k}` and `eps_k->0` with `E_{n_k}(f_k)<=eps_k Var_{mu_k}(f_k)`.
- **(O_gi) Compressed operator-rate form.** `||T_k||_{A_0}=1-o(n_0^4 2^{-2k})`, `T_k=Pi_A Pbar_{n_k} Pi_A`; equivalently `<f_k,T_k f_k> >= (1-o(n_0^4 2^{-2k}))||f_k||²` for bounded gauge-invariant mean-zero `f_k`.

The equivalence `(W_gi)<=>(O_gi)` is Theorem 1 / Corollary 2.2, exact and unconditional. The previously stated unrestricted form `(O) ||Pbar_{n_k}||=1-o(n_0^4 2^{-2k})` is only a necessary condition for `(W_gi)` and cannot be used as a sufficient criterion without proving that the near-maximizing vectors of `Pbar_{n_k}` lie in the gauge-invariant subspace. The covariance form `(C)` of earlier report §6 and its implication `(C)=>(W)` to a gauge-invariant witness via the diagonal bounded-witness argument are unchanged conditionally on the quoted Theorem 64/Corollary 166; the reverse implication was not asserted there.

**What was checked and what remains open.** The present report does not prove `(W_gi)` and does not refute it for actual Wilson along the UV wing. The two surviving actual-Wilson facts proved here are: (i) at `beta=0` the gauge-invariant constant is `min(L,3)` and strictly exceeds the unrestricted `1`; (ii) for every finite torus `lambda_n^{gi}>=lambda_n^{all}`, with the exact correction that earlier report's operator norm must be compressed to gauge-invariant functions. The quantitative gates inherited from earlier report and earlier report/351 are unchanged; the bounded-density gate remains `lambda_{n_k}>=a/b>=exp(-12(k+2)2^{6k})`, vacuous at the required `o(2^{-2k})` scale; the Gaussian theorem (earlier report Theorem 2) is unaffected because Gaussian conditional projections and Wiener chaos arguments concern the unrestricted `L^2_0` and do not prove equality with `lambda_n^{gi}` without gauge invariance.

## 6. Audit of inherited claims

| Claim | Source | Verdict / evidence |
|---|---|---|
| `E_n(f)=(M/n^4)(||f||²-<f,Pbar_n f>)` for all `f` | earlier report Thm 1 (unrestricted part) | `PROVED`; proof rechecked line by line |
| `lambda_n=(M/n^4)(1-||Pbar_n||_{L²_0})` as inf over gauge-invariant `f` | earlier report Thm 1/Cor 2.1 | **ERRATUM**: computes `lambda_n^{all}`; gauge-invariant version is `lambda_n^{gi}=(M/n^4)(1-||Pi_A Pbar_n Pi_A||_{A_0})` (Theorem 1). Exact strict gap `2>1` on 2D Z2 L=2 beta=0 and `min(L,3)>1` on actual SU(2) Wilson beta=0 certify failure of equality |
| Cor 2.1 `(GC*_1)<=>||Pbar_k||=1-o(n_0^4 2^{-2k})` | earlier report Cor 2.1 | Corrected to `(GC*_1)<=>||T_k||_{A_0}=1-o(n_0^4 2^{-2k})`; only `=>` into unrestricted form holds |
| UV-wing arithmetic `L_k^4/n_k^4=2^{2k}/n_0^4`, legality, rate target | earlier report §0 | `VERIFIED` exact for k=12,16,20,40 |
| Tilted parity 2-bit `lambda_1=(3-sqrt(1+8eps^2))/2` | earlier report §1/§7 | **ERRATUM already in report ledger**; exact `lambda_1=1-eps` verified by witness `x1+x2` and exact PSD `Q-(1-eps)C` at eps=1/2,1/3,4/5 (`checks.log` §3) |
| Gaussian two-site ratios and all-chaos barrier | earlier report/351, earlier report Thm 2 | `VERIFIED` exact ratios `3/4, 1/2, 3/2`; unrestricted Gaussian equality unaffected by compression erratum |
| Smooth isotropic counterexample ratios `(3eps²+eps⁴)/(1+eps²)` | earlier report | `VERIFIED` eps=1/2 `13/20`, eps=1/10 `301/10100` |
| Bounded-density gate `a/b>=exp(-12 beta L^4)`, constant-link `S=6L^4`, `6L^4<=S_max<=12L^4` | earlier report, earlier report §5 | `VERIFIED` exact quaternion arithmetic; gates remain vacuous along UV wing |
| Actual SU(2) Wilson beta=0 gauge-invariant vs unrestricted | this report | `PROVED`: `lambda_1^{gi}=min(L,3)`, `lambda_1^{all}=1`; exact finite Z2 certificate strict gap `2>1` |

## 7. Reproducibility and files

- `the working archive report/CLAIM.md` - lane claim, overlap boundary, close criterion.
- `the working archive report/REPORT.md` - this report.
- `the working archive report/checks.py` -> `the working archive report/checks.log` - pure Python 3 stdlib, deterministic: §0 UV-wing arithmetic and density-gate exponent; §1 exact 2D Z2 L=2 beta=0 orbit enumeration (32 orbits of size 8), exact rational PSD congruence `Q-2C>=0`, winding-loop witness ratio 2, unrestricted ANOVA/Pbar spectrum (`||Pbar||=3/4`, `lambda_all=1`), strict gap `2>1`, compression norms `1/2<3/4`; §2 4D beta=0 base-vertex counts (plaquette 3, winding L, min `min(L,3)`) and L=3/L=2 cycle checks; §3 tilted-parity correction, Gaussian ratios, Wilson constant-link/plaquette, earlier report ratios. Exit 0, **33 PASS / 0 FAIL**.
- Run: `cd the working archive report && python3 checks.py > checks.log 2>&1; echo $?` (expected `0`).
- Public submission via `the release process/submit_public.py --wave report --slot earlier report`; no `the public repository` edits, no git, no `wave_integrator.py`.

## 8. Bottom line for the ledger

C16-L1 remains `OPEN` for actual 4D SU(2) Wilson along the UV wing. The wave moves the lane by correcting the inherited operator reduction: the exact gauge-invariant constant is the compressed operator norm `||Pi_A Pbar_n Pi_A||`, not `||Pbar_n||`; this is certified by an exact finite-gauge strict gap `2>1` and by the actual-Wilson beta=0 theorem `lambda_1^{gi}=min(L,3)>1=lambda_1^{all}`; the UV-wing failing lemma is restated in its correct gauge-invariant operator/witness form, and every inherited constant used in the chain is rechecked with exact arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
