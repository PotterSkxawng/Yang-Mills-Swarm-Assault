# Tensor-Network Cut-Rank Obstruction for the One-Step Blocked 4D SU(2) Wilson Marginal

## Integrator card

- **Exact claims/labels.**
  1. **Peter-Weyl Schmidt-rank lemma (`PROVED`, unconditional exact):** with characters `chi_n` normalized by `chi_n(I)=d_n=n+1` (spin `n/2`), the kernel `(A,B) -> chi_n(AB)` on `SU(2) x SU(2)` has exact flattening/Schmidt rank `d_n^2=(n+1)^2`; for a class function `W(V)=sum_n b_n chi_n(V)`, the rank across any bipartition of its four boundary links equals `sum_{n:b_n != 0} (n+1)^2`.
  2. **Coarse-plaquette tensor-network cut obstruction (`PROVED-CONDITIONAL` on the inherited leading-weight reduction):** for every `N >= 0`, any gauge-invariant class-function tensor-network/block-spin/MERA representation of the actual one-step blocked 4D SU(2) Wilson coarse-plaquette marginal whose total bond dimension across a bipartition of the four coarse boundary links is `D` and which reproduces the leading character coefficients at levels `n=0,...,N` must satisfy
     `D >= S_N := sum_{n=0}^N (n+1)^2 = (N+1)(N+2)(2N+3)/6`.
     If `D < S_N`, at least one of the first `N` leading character coefficients is wrong. Exact all-order matching requires `D = infinity`.
  3. **Inherited all-`N` exponential closure no-go (`PROVED`; independently rechecked):** no finite-`N` single-plaquette exponential law `exp(sum_{k=1}^N lambda_k chi_k)` reproduces the exact blocked marginal at leading weight beyond `t^{4N}`; first mismatch `-mu_{N+1} != 0` with `mu_n=[z^n] log _0F_3(;2,2,2;z)` alternating and nonzero (checked exactly for `n=1..40`).
  4. **Open scope (`OPEN`):** uniform-in-volume RG truncation-tail control, terminal landing at the crossover, actual 4D SU(2) Wilson existence, mass gap, and the Clay problem remain open.
- **Scope.** The theorem concerns the one-step blocked coarse-plaquette marginal as a gauge-invariant class function of the boundary holonomy in the weak-coupling character expansion `t`. It is not a mass-gap, existence, or continuum theorem and does not rule out approximate tensor networks with nonzero error at fixed `t`.
- **Constants.** `c_n = 1/[n!((n+1)!)^3]`; leading character coefficients `b_n(t)=m_n(t)/(n+1)=(c_n/(n+1)) t^{4n}+...`; `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, `c_4=1/41472000`; `b_1=1/16`, `b_2=1/1296`; `S_0..S_6 = 1,5,14,30,55,91,140`; `(N+1)^3/3 < S_N <= (N+1)^3`; `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`.
- **Files.** `REPORT.md`, `certify.py`, `certify.log` (`TOTAL PASS=38 FAIL=0`, pure Python 3 stdlib, exact `Fraction`, deterministic, no file/network reads).
- **One-line public summary.** A finite bond dimension `D` cannot match the first `N+1` character levels of the one-step blocked 4D SU(2) Wilson coarse-plaquette marginal unless `D >= (N+1)(N+2)(2N+3)/6`, and exact all-order closure needs infinite bond dimension.
- **Opening exploited.** Cross-thread synthesis of (i) the all-`N` single-plaquette exponential exact-RG closure no-go via nonvanishing cumulants of `_0F_3(;2,2,2;z)`, (ii) the leading-weight character coefficient theorem `m_n(t)=c_n t^{4n}+O(t^{4n+2})` with planar surface amplitude `A_n=(n+1)^{-3}` and leading-support uniqueness, (iii) the exact 2D SU(2) two-plaquette decimation non-closure (`-x^4/24`), and (iv) spin-network/tensor convention reports.
- **Ledger item moved.** Exact RG / tensor-network / MERA / block-spin certified approximation route: finite-cut tensor-network closure is now obstructed with an explicit sharp bond-dimension lower bound, complementing the finite-`N` exponential closure no-go; the remaining live leaf is uniform controlled truncation-tail control for growing-cutoff/nonlocal coarse actions.

---

## 1. Setting and inherited leading-weight input

Let `G=SU(2)` with normalized Haar measure. Irreducible characters are `chi_n`, `n=0,1,2,...`, normalized by `chi_n(I)=d_n=n+1` (spin `j=n/2`), with Peter-Weyl orthogonality
\[
\int_G \chi_n(g)\chi_m(g)\,dg=\delta_{nm}d_n,
\qquad
\int_G \overline{D^n_{ab}(g)}D^m_{cd}(g)\,dg=\delta_{nm}\delta_{ac}\delta_{bd}/d_n .
\]
A class function has the expansion `W(V)=sum_{n>=0} b_n chi_n(V)`, and if `W` is normalized (`int W=1`), its character moments are
\[
m_n:=\int_G W(V)\chi_n(V)\,dV=b_n d_n=b_n(n+1).
\]

Consider the standard `2 x 2` flat block of four fine Wilson plaquettes in a coordinate plane in 4D SU(2) lattice gauge theory, with single-plaquette character expansion `w(U)=sum_r t_r chi_r(U)`, `t_0=1`, `t_r=t^r/r!+O(t^{r+2})`. The **inherited leading-weight reduction** (proved by leading-support uniqueness and the 2D SU(2) surface identity; independently rechecked here for `n<=4` and for the associated cumulants through `n=40`) states
\[
m_n(t):=\mathbb E[\chi_n(V_P)]
 = c_n\,t^{4n}+O(t^{4n+2}),
 \qquad
 c_n=\frac{1}{n!\,((n+1)!)^3}=\frac{1}{(n!)^4(n+1)^3}>0
 \quad(n\ge1).
\]
The geometric input is: the unique minimal-`t`-weight configuration carrying boundary representation `n` is the flat `2 x 2` block with all four faces in representation `n`, contributing `(t^n/n!)^4` times the planar `2 x 2` amplitude. Capping the outer boundary of that block by a fifth face in representation `n` gives a sphere cell complex with `F=5` faces, `E=12` edges, `V=9` vertices; the 2D SU(2) surface integral gives amplitude `A_n=d_n^{V-E}=(n+1)^{-3}`. Hence `c_n=(n+1)^{-3}/(n!)^4`.

Consequently the normalized one-step blocked coarse-plaquette marginal `W_t(V)` has character coefficients
\[
b_n(t)=\frac{m_n(t)}{n+1}
 =\frac{c_n}{n+1}\,t^{4n}+O(t^{4n+2})\ne 0
 \qquad(n\ge1),
\]
with `b_0=1`. In particular **every character level `n>=0` is present with a nonzero leading coefficient**. This is the only inherited 4D Wilson input used below; all other steps are exact representation theory and linear algebra.

---

## 2. Exact Schmidt rank of `chi_n(AB)` (`PROVED`)

Let the four coarse boundary link variables of a coarse plaquette be `g_1,g_2,g_3,g_4`, and make any cyclic bipartition (after cyclic relabeling, `A=g_1...g_k` and `B=g_{k+1}...g_4` for some `k in {1,2,3}`), so `V=g_1g_2g_3g_4=AB`. For example, the cut `{g_1,g_2}|{g_3,g_4}` has `A=g_1g_2`, `B=g_3g_4`; a single-link cut `{g_1}|{g_2,g_3,g_4}` has `A=g_1`, `B=g_2g_3g_4`. A gauge-invariant class-function weight depends on the links only through `V`, so `W(g_1,...,g_4)=W(AB)`.

**Lemma 1 (rank of a character block).** On `L^2(G) x L^2(G)`, the integral kernel `K_n(A,B)=chi_n(AB)` has exact Schmidt/flattening rank `d_n^2=(n+1)^2`.

*Proof.* Let `D^n(g)` be the unitary `d_n x d_n` representation matrices. Since
\[
\chi_n(AB)=\operatorname{Tr}(D^n(A)D^n(B))
 =\sum_{a,b=0}^{d_n-1}D^n_{ab}(A)D^n_{ba}(B),
\]
and the functions `phi^n_{ab}(g):=sqrt(d_n) D^n_{ab}(g)` form an orthonormal system in `L^2(G)` by Peter-Weyl, we have
\[
K_n(A,B)=\frac1{d_n}\sum_{a,b=0}^{d_n-1}\phi^n_{ab}(A)\,\phi^n_{ba}(B).
\]
The `d_n^2` products `phi^n_{ab} \otimes phi^n_{ba}` are orthonormal in `L^2(G) x L^2(G)` and all have the same nonzero coefficient `1/d_n`. Hence the rank is exactly `d_n^2`. In the matrix-coefficient basis the coefficient matrix is the permutation `(a,b) -> (b,a)`, of size `d_n^2` and full rank `d_n^2`. ∎

**Corollary 1 (rank of a class function).** For `W(V)=sum_{n>=0} b_n chi_n(V)`, the flattening kernel `K_W(A,B)=W(AB)` has Schmidt rank
\[
\operatorname{rank} K_W=\sum_{n:\,b_n\ne0} d_n^2
 =\sum_{n:\,b_n\ne0}(n+1)^2,
\]
because matrix coefficients of inequivalent irreps are pairwise orthogonal in `L^2(G)` (pulled back along `(g_1,g_2)->A`, `(g_3,g_4)->B`, which preserves orthonormality). In particular, if `b_n != 0` for every `n=0,...,N`, then
\[
\operatorname{rank} K_W\ge S_N:=\sum_{n=0}^N(n+1)^2
 =\frac{(N+1)(N+2)(2N+3)}6.
\]

---

## 3. Tensor-network / block-spin cut obstruction (`PROVED-CONDITIONAL` on Section 1)

**Theorem 2 (bond-dimension lower bound).** Let `W_approx(g_1,g_2,g_3,g_4)=W_approx(g_1g_2g_3g_4)` be a gauge-invariant class-function coarse-plaquette weight represented by a tensor network whose contraction across any cyclic bipartition of the four boundary links has total cut bond dimension `D` (the product of dimensions of all virtual bonds crossing the cut). Suppose `W_approx` reproduces the leading character coefficients of the actual one-step blocked 4D SU(2) Wilson marginal at levels `n=0,...,N`, i.e. match of `m_n(t)` through its first nonzero term `t^{4n}` for every `n<=N`. Then
\[
D\ge S_N=\frac{(N+1)(N+2)(2N+3)}6.
\]
Equivalently, if `D<S_N`, at least one of the first `N` leading character coefficients is wrong; in particular exact agreement through order `t^{4N}` is impossible. Since `S_N -> infinity`, exact all-order matching of the marginal as a formal power series in `t` requires infinite cut bond dimension.

*Proof.* A tensor network with total cut bond dimension `D` factors across the cut as `K(A,B)=sum_{alpha=1}^D L_alpha(A)R_alpha(B)` (combine all crossing virtual indices into one multi-index of size `D`), so its flattening rank is at most `D`. By the inherited leading-weight theorem, the exact leading coefficient `b_n^{(lead)}=c_n/(n+1)` is nonzero for every `n>=0`; matching `m_n` at leading order for all `n<=N` forces the corresponding coefficients of `W_approx` to be nonzero as well. Corollary 1 then gives `rank K_Wapprox >= S_N`, hence `D>=S_N`. ∎

**Closed form and thresholds.** `S_N=(N+1)(N+2)(2N+3)/6`; the first values are
\[
S_0=1,\ S_1=5,\ S_2=14,\ S_3=30,\ S_4=55,\ S_5=91,\ S_6=140,\ S_7=204,\ S_8=285,\ S_9=385,\ S_{10}=506.
\]
The increment is `S_N-S_{N-1}=(N+1)^2`. Since `(N+1)^3/3 < S_N <= (N+1)^3` for `N>=0`, `D>=S_N` implies `N+1 <= (3D)^{1/3}`, so the largest level matchable at leading order with cut dimension `D` is at most `floor((3D)^{1/3}-1)` (exact integer threshold `S_N<=D`). Examples: `D<=4` matches only level `0`; `D=5..13` at most level `1`; `D=14..29` at most level `2`; `D=30..54` at most level `3`; `D=55..90` at most level `4`; `D=91..139` at most level `5`; matching through level `10` requires `D>=506`.

**Sharpness.** The bound is attained by character truncation `W_{<=N}(V)=sum_{n=0}^N b_n chi_n(V)` (with all `b_n !=0`), whose flattening rank is exactly `S_N`; an exact Schmidt tensor-network/MPS decomposition across the chosen bipartition therefore exists with cut rank `S_N`. Thus no better uniform lower bound is possible within the class-function class.

**Immediate corollaries.**
- *Tree tensor network / block-spin bond:* if a single virtual bond of dimension `chi` crosses the bipartition, `chi>=S_N`.
- *General MERA/tensor network:* the product of dimensions of all bonds crossing the cyclic cut must be `>=S_N`.
- *Finite character cutoff:* any class function supported only on `chi_0,...,chi_K` has `D<=S_K` and cannot match the nonzero leading coefficient at level `K+1` (already at order `t^{4(K+1)}`).
- *Sharp certified approximation lower bound:* matching the first `N` leading character coefficients is a finite-rank requirement of `S_N`; any claimed exact tensor-network representation with smaller cross-cut bond dimension is refuted without numerical approximation.

---

## 4. Cross-thread synthesis for the exact-RG / tensor-network route

Two complementary exact obstructions now meet at the one-step blocked marginal.

1. **Finite-`N` single-plaquette exponential class (inherited, `PROVED`).** For every finite `N>=1`, no positive law
   `q_lambda ∝ exp(sum_{k=1}^N lambda_k chi_k)` can reproduce the exact blocked marginal through order `t^{4(N+1)}`. At leading weight, matching `m_1,...,m_N` forces `[z^k]log C` for `k<=N` and leaves mismatch `-mu_{N+1}` at the next order, where
   `C(z)=_0F_3(;2,2,2;z)=sum_{k>=0} z^k/[k!((k+1)!)^3]` and `mu_n=[z^n]log C(z)`.
   The prior all-`N` analytic theorem proves `mu_n != 0` with sign `(-1)^{n+1}` for every `n>=1` (unique simple negative real zero of `C`, zero-count tail bound, Routh/Rouché exact certificate). Our certificate independently recomputes `mu_1..mu_40`, obtains exact alternating signs and `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000`, `mu_5=215857/89579520000`, `mu_6=-1106586611/5309413982208000`.
2. **Finite-cut tensor-network class (this report).** A gauge-invariant tensor network with total cut bond dimension `D` has flattening rank `<=D`; exact matching of character levels `0..N` requires `D>=S_N ~ (N+1)^3/3`. This is independent of the finite-`N` exponential obstruction: a finite-`N` exponential has infinitely many nonzero character coefficients (so it can evade the rank bound), while a finite-cut tensor network can be tuned to match some leading coefficients but necessarily fails finitely many levels unless its cut dimension grows cubically in the matched character level.
3. **Exact 2D decimation bridge (inherited, `PROVED` in 2D model).** In 2D SU(2), exact two-plaquette link integration produces `W_x(V)=sum_j b_j(x)chi_j(V)` with `b_j=c_j(x)^2/(2j+1)` and `c_j(x)=(2j+1)I_{2j+1}(2x)/x`; matching the fundamental coefficient forces a formal coupling `y(x)` and the adjoint coefficient disagrees first at `-x^4/24`. In particular exact RG generates the full character tower; a Wilson-only/fixed-character closure is already false in 2D, consistent with the all-level nonzero support used in 4D.
4. **What survives for the actual Wilson route.** Neither obstruction rules out a genuinely nonlocal, growing-cutoff, non-Wilson coarse action with `D_k -> infinity` at the crossover `beta_eff=O(1)`, nor an approximate tensor network with small nonzero error at fixed coupling. The surviving exact-RG/block-spin/tensor-network route is therefore the growing-cutoff/nonlocal class, and it still lacks a certified approximation theorem. The minimal missing lemma is:

   > **Uniform truncation-tail / terminal-landing lemma.** Exhibit a blocking schedule with cutoffs `D_k` growing at least as required by Theorem 2 (or an equivalent nonlocal multi-plaquette truncation) and a per-step error `eps_k` such that, uniformly in the lattice volume along a tuned sequence: (i) the truncated coarse action stays gauge-invariant and reflection-positive (or defines a positive Gibbs state); (ii) the accumulated truncation error is summable/controlled so the truncated states approximate the actual 4D SU(2) Wilson Gibbs state at the target coupling; and (iii) the limiting coarse dynamics satisfies the terminal-landing/`(UCM)` and downstream Wall-I/Wall-II hypotheses.

   No part of this lemma is established here or by the inherited seeds; actual 4D SU(2) Wilson existence, mass gap, and Clay remain `OPEN`.

---

## 5. Certified exact computation

`certify.py` is deterministic pure Python 3 standard library using exact `fractions.Fraction`; it reads no files and uses no network. Run `python3 certify.py > certify.log`, giving `TOTAL PASS=38 FAIL=0`. It checks:

- **A. Leading coefficients (`10` checks):** `c_0=1`, `c_n=1/[(n!)^4(n+1)^3]` and `c_n>0` for `n=0..40`; exact values `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, `c_4=1/41472000`; `b_n=c_n/(n+1)>0` for `n=0..40`, with `b_1=1/16`, `b_2=1/1296`.
- **B. Independent cumulant recomputation (`7` checks):** exact recurrence `mu_n=c_n-(1/n)sum_{k=1}^{n-1}k mu_k c_{n-k}` for `n=1..40`; exact `mu_1..mu_6` values; all `mu_n` nonzero with alternating sign `(-1)^{n+1}` for `n=1..40`.
- **C. Peter-Weyl character blocks (`14` checks):** for dimensions `d=n+1=1..30`, the `d^2 x d^2` coefficient matrix of `chi_n(AB)` (mapping `(a,b)->(b,a)`) is a permutation matrix; exact Fraction Gaussian elimination verifies rank `d^2` for `d=1..6`; explicit block-diagonal leading kernels for character levels `0..N` (`N=0..5`) have exact rank `S_N=1,5,14,30,55,91`.
- **D. Closed form and thresholds (`7` checks):** `S_N=(N+1)(N+2)(2N+3)/6` equals `sum_{n=0}^N(n+1)^2` for `N=0..60`; strictly increasing with increment `(N+2)^2`; `(N+1)^3/3 < S_N <= (N+1)^3` for `N=0..60`; exact table values `S_0..S_10`; threshold table `N_max(D)=max{N:S_N<=D}` at `D=1,4,5,13,14,29,30,54,55,90,91,505,506,3310,3311`; `D=S_N-1` matches only through level `N-1` and `D=S_N` through `N` for `N=1..30`; cube consequence `11^3<=3*S_10`.

The inherited all-`N` closure certificate was also rerun independently from the companion report: `TOTAL PASS=24 FAIL=0`, matching the logged values `mu_1..mu_6`, Routh/Rouché zero isolation and tail ratios. No inherited constant was contradicted.

---

## 6. Red-team / scope audit

1. **Gauge invariance is load-bearing.** A non-class, non-gauge-invariant function of `(g_1,...,g_4)` can have nonzero character moments with small flattening rank; the rank lemma and theorem are stated for gauge-invariant class functions of the coarse plaquette holonomy, which is the legitimate class for a single-plaquette coarse action. Gauge-fixing or adding non-class boundary data is outside the claim.
2. **Only leading coefficients are used.** The proof uses exact nonvanishing of the leading term `[t^{4n}]` only; it makes no assumption about higher-order coefficients and no non-perturbative positivity assumption. The inherited leading-weight theorem is a formal weak-coupling statement about the actual 4D SU(2) Wilson one-step marginal; the rank lemma itself is unconditional exact representation theory.
3. **Finite cut dimension means exact matching.** The theorem is a lower bound on `D` for exact matching of finitely many leading character data, not an error lower bound for arbitrary approximate networks; numerical TRG/tensor-network approximations with nonzero error at fixed `t` are not excluded.
4. **Index convention.** Characters are labelled by integer `n` with `chi_n(I)=n+1` (spin `n/2`); `S_N=sum_{n=0}^N(n+1)^2`. Conversion to half-integer spin `j=n/2` gives `d_j=2j+1` and the same sum. This convention is verified in the certificate by exact permutation blocks for `d=1..30`.
5. **No overclaim.** No statement here proves or refutes actual 4D SU(2) Wilson existence, mass gap, reflection positivity, or the Clay problem; the finite-cut closure route is obstructed at the one-step leading-weight level and the remaining uniform truncation-tail lemma is explicitly `OPEN`.

---

## 7. Files

- `REPORT.md` - this report (public candidate).
- `certify.py` - pure-stdlib exact certificate (`38 PASS / 0 FAIL`).
- `certify.log` - deterministic output from `python3 certify.py > certify.log`.
- Companion seed results credited in text without private paths: all-order `_0F_3(;2,2,2;z)` cumulant nonvanishing and leading-weight reduction; 2D exact-decimation non-closure; spin-network/tensor conventions. No external unlicensed material was used.

**Final labels:** Peter-Weyl rank lemma `PROVED`; tensor-network/character-cutoff bond-dimension obstruction `PROVED-CONDITIONAL` on the inherited leading-weight reduction; all-`N` single-plaquette exponential closure no-go `PROVED` (inherited, independently rechecked `mu_1..mu_40`); exact certificate `PROVED` by exact arithmetic (`38 PASS / 0 FAIL`); uniform truncation-tail/terminal-landing lemma and actual 4D SU(2) Wilson existence/mass gap/Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
