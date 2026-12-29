# Quantitative Cut-Rank and Approximation Lower Bounds for the One-Step Blocked 4D SU(2) Wilson Marginal

## Integrator card

- **Exact claims / labels.**
  1. **Character-normalization correction (`ERRATUM`, exact):** for SU(2) characters with `chi_n(I)=d_n=n+1` (spin `n/2`), orthogonality is `∫ chi_n chi_m dg = delta_nm`, not `delta_nm d_n`. For a normalized class density `W(V)=sum_n b_n chi_n(V)`, the character moment is `m_n=∫ W chi_n=b_n`, not `m_n/d_n`. Thus the leading coefficients are `b_n(t)=m_n(t)=c_n t^{4n}+O(t^{4n+2})` with `c_n=1/[n!((n+1)!)^3]`; the inherited legacy values `b_1=1/16`, `b_2=1/1296` must be corrected to `b_1=1/8`, `b_2=1/432`. The rank/vanishing conclusions are unchanged.
  2. **Peter-Weyl flattening ranks (`PROVED`, unconditional exact representation theory):** across every cyclic contiguous bipartition of the four coarse boundary links (including `1|3` and `2|2`), the kernel `K_n(A,B)=chi_n(AB)` has exact flattening rank `d_n^2=(n+1)^2`; across the crossing bipartition `{g_1,g_3}|{g_2,g_4}` it has exact rank `d_n^4=(n+1)^4`. For a class function `W=sum_n b_n chi_n`, the rank is `sum_{n:b_n != 0} d_n^2` (contiguous) or `sum_{n:b_n != 0} d_n^4` (crossing).
  3. **Exact-matching cut-rank theorem (`PROVED-CONDITIONAL` on the inherited leading-weight reduction):** any gauge-invariant class-function tensor network / block-spin / MERA representation of the one-step blocked 4D SU(2) Wilson coarse-plaquette marginal with total cut bond dimension `D` that matches the leading character coefficients at levels `n=0,...,N` must satisfy `D >= S_N := sum_{n=0}^N (n+1)^2 = (N+1)(N+2)(2N+3)/6` across a contiguous cut, and `D >= S_N^cross := sum_{n=0}^N (n+1)^4 = (N+1)(N+2)(2N+3)(3N^2+9N+5)/30` across the crossing cut. Exact all-order formal matching requires `D=infinity`. This repairs the earlier unrestricted "any bipartition = d_n^2" wording.
  4. **Quantitative finite-cut approximation lower bound (`PROVED-CONDITIONAL` on the inherited leading-weight reduction; the rank/omission step is unconditional):** for every `N>=0`, there is `t_0(N)>0` such that for `0<t<t_0(N)`, every gauge-invariant class function `W_net` of contiguous cut rank `<=D` with `D<S_{N+1}` has a character coefficient `b_n0^net=0` for some `n0<=N+1`, and hence each of the three errors
     `max_{0<=n<=N+1} |m_n(W_net)-m_n(W_t)|`, `||W_net-W_t||_{L2}`, and `||W_net-W_t||_{L∞}`
     is at least `|b_{N+1}(t)| = c_{N+1} t^{4(N+1)}(1+o(1))` (the `L∞` bound follows from `L∞ >= L2` on the probability space `G`). Equivalently, if `D in [S_N,S_{N+1}-1]` then no rank-`D` partition-function ansatz can approximate the exact blocked marginal in any of these metrics below `c_{N+1} t^{4(N+1)}(1+o(1))`. The bound is asymptotically sharp with constant `c_{N+1}`: truncation to levels `0..N` has rank `S_N<=D`, is a positive density for small `t`, and attains the exact finite-moment error `|b_{N+1}(t)|`; in the formal series its `L2` error is `|b_{N+1}(t)|(1+O(t^8))`.
  5. **Crossing-cut strengthening (`PROVED`):** if `D<S_N^cross` across the crossing cut, the same small-`t` error bound holds with `|b_N(t)|=c_N t^{4N}(1+o(1))` replacing `|b_{N+1}(t)|`. For `N=1`: `S_1^cross=17` versus `S_1=5`; for `N=2`: `S_2^cross=98` versus `S_2=14`.
  6. **Single-plaquette local calibration (`PROVED`, exact certificate):** for the bare SU(2) Wilson plaquette weight `w_beta(U)=exp(beta cos theta)`, the exact `2|2` Schmidt singular values are `s_j=2 I_{2j+1}(beta)/beta` with multiplicity `(2j+1)^2`; rank is infinite for every `beta>0`. At `beta=11/5`, exact rational interval arithmetic independently certifies that any rank `D<=77`, `D<=135`, `D<=201` has `L2` error `>1e-2`, `>1e-3`, `>1e-4` respectively.
  7. **Open scope (`OPEN`):** the surviving nonlocal/growing-cutoff/growing-rank class with per-step positivity/reflection-positivity and uniform-in-volume summability control at the crossover. The minimal missing input is isolated below as the uniform truncation-tail / terminal-landing lemma `UTL`. Actual 4D SU(2) Wilson existence, continuum limit, mass gap, and the Clay problem remain `OPEN`.
- **Scope.** All 4D statements concern the one-step `2x2` blocked coarse-plaquette marginal as a gauge-invariant class function of its boundary holonomy in the small-`t` character expansion, conditional on the inherited leading-weight theorem for the actual 4D SU(2) Wilson input. Single-plaquette, 2D, and general-block-factor statements are model-class results. No actual-Wilson existence, mass-gap, or continuum theorem is claimed.
- **Constants.** `c_n=1/[n!((n+1)!)^3]`; `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, `c_4=1/41472000`, `c_5=1/44789760000`, `c_6=1/92177326080000`; `S_0..S_10=1,5,14,30,55,91,140,204,285,385,506`; `S_0..S_5^cross=1,17,98,354,979,2275`; `mu_1=1/8`, `mu_2=-19/3456`, `mu_3=31/82944`, `mu_4=-43339/1492992000`, `mu_5=215857/89579520000`, `mu_6=-1106586611/5309413982208000`; tail-ratio bound `0.363413184592<1` at `n=3`; 2D mismatch `-x^4/24`; single-plaquette thresholds at `beta=11/5`: `Dmax=77,135,201`.
- **Files.** `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS=65 FAIL=0`, pure Python 3 standard library, exact `Fraction` assertions, deterministic, reads no files, uses no network).
- **One-line public summary.** Finite-cut gauge-invariant tensor networks cannot match the one-step blocked 4D SU(2) Wilson coarse-plaquette marginal beyond level `N` unless their cut bond dimension is at least `(N+1)(N+2)(2N+3)/6` (or quartic for crossing cuts), and any smaller finite cut has an explicit quantitative approximation-error lower bound with sharp leading constant `c_{N+1} t^{4(N+1)}`; all finite-dimensional truncation classes are obstructed, leaving only a uniform growing-cutoff tail lemma open.
- **Opening exploited.** Cross-thread synthesis of: the tensor-network cut-rank obstruction and its precision notes; the exact all-`N` single-plaquette exponential closure no-go via the nonzero cumulants of `_0F_3(;2,2,2;z)`; the exact 2D two-plaquette decimation non-closure; the finite-truncation positivity kill and all-block-factor trade-off; and the exact single-plaquette Wilson Schmidt spectrum with certified finite-rank error thresholds.
- **Ledger item moved.** Exact RG / tensor network / MERA / block-spin certified approximation route: the finite-cut exact-matching obstruction is repaired and strengthened to a quantitative finite-cut approximation lower bound (contiguous and crossing cuts), all finite-dimensional truncation classes are assembled into one obstruction map, and the minimal missing growing-cutoff/terminal-landing lemma `UTL` is isolated with its exact unproved sub-hypotheses.

---

## 1. Setting, normalization correction, and inherited leading-weight input

Let `G=SU(2)` with normalized Haar measure `dg` and irreducible characters `chi_n` indexed by `n=2j in Z_{>=0}` (spin `j=n/2`), normalized by `chi_n(I)=d_n=n+1`. For `g` conjugate to `diag(e^{i theta},e^{-i theta})`, `chi_n(g)=sin((n+1)theta)/sin theta`. Weyl's integration formula gives

`∫_G chi_n(g) chi_m(g) dg = (2/pi) ∫_0^pi sin((n+1)theta) sin((m+1)theta) dtheta = delta_nm`.

This corrects the inherited tensor-network report's line `∫ chi_n chi_m dg = delta_nm d_n` (which confused the normalization `chi_n(I)=d_n` with the orthonormal character basis). For a class function `W(V)=sum_{n>=0} b_n chi_n(V)`, its character moments are therefore

`m_n(W) := ∫_G W(V) chi_n(V) dV = b_n` (not `d_n b_n`).

Consequently, if `W_t(V)` is the normalized one-step blocked coarse-plaquette marginal (a probability density with respect to Haar, `b_0=1`), the leading-weight theorem gives

`b_n(t)=m_n(W_t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/[n!((n+1)!)^3]=1/[(n!)^4(n+1)^3]>0` for all `n>=1`.

The inherited legacy constants `b_1=1/16`, `b_2=1/1296` were computed as `c_n/(n+1)` and are off by the factor `(n+1)`; the correct values are `b_1=1/8`, `b_2=1/432`. The rank/vanishing proof only needs `b_n != 0`, so the bound is unaffected, but every constant in the corrected statements below uses `b_n=c_n+...`. Also, the expansion parameter `t=2I_2(2x)/I_1(2x)+...` is a small-`t` (high-temperature / strong-coupling) character expansion near `t=0`, not a weak-coupling expansion at large `beta`; the prior tensor-network report's phrase "weak-coupling character expansion `t`" is a terminology slip.

The only 4D Wilson input used in Sections 2-4 is the inherited leading-weight reduction: the unique minimal-`t` configuration carrying boundary representation `n` is the flat `2x2` block with all four faces in representation `n`, contributing `(t^n/n!)^4` times the planar `2x2` amplitude `A_n=(n+1)^{-3}`, so `c_n=A_n/(n!)^4=1/[n!((n+1)!)^3]`. The amplitude identity is the exact 2D SU(2) surface integral with `V=9,E=12,F=5`; it is `PROVED` in the companion all-`N` cumulant report and independently rechecked through the coefficients below.

## 2. Peter-Weyl flattening ranks

Let the four coarse boundary links be `g_1,g_2,g_3,g_4` in cyclic order, with coarse plaquette holonomy `V=g_1 g_2 g_3 g_4`. A gauge-invariant class-function weight depends only on `V`, so `W(g_1,...,g_4)=W(V)`. Choose a bipartition of `{g_1,g_2,g_3,g_4}`. Up to cyclic relabeling there are two cut types.

**(a) Contiguous cut** (e.g. `{g_1,g_2}|{g_3,g_4}`, or a `1|3` cut): write `A=g_1g_2`, `B=g_3g_4`, so `V=AB`. Let `D^n(g)` be the unitary `d_n x d_n` matrices and `phi^n_{ab}(g)=sqrt(d_n) D^n_{ab}(g)`. Then

`chi_n(AB)=Tr(D^n(A)D^n(B))=sum_{a,b=0}^{d_n-1} D^n_{ab}(A)D^n_{ba}(B) = (1/d_n) sum_{a,b} phi^n_{ab}(A) phi^n_{ba}(B)`.

By Schur orthogonality, `{phi^n_{ab}}` is orthonormal in `L2(G)` and the products `{phi^n_{ab} tensor phi^n_{ba}}` are orthonormal in `L2(G x G)`; all have the same nonzero coefficient `1/d_n`. Hence the kernel `K_n(A,B)=chi_n(AB)` has exact rank `d_n^2=(n+1)^2`. For `W(V)=sum_n b_n chi_n(V)`, inequivalent representation blocks are orthogonal, so the flattening rank is `sum_{n:b_n != 0} d_n^2` (and the Hilbert-Schmidt norm squared is `sum_n |b_n|^2`).

**(b) Crossing cut** `{g_1,g_3}|{g_2,g_4}`: expand `chi_n(g_1g_2g_3g_4)=sum_{a,b,c,d} D^n_{ab}(g_1)D^n_{bc}(g_2)D^n_{cd}(g_3)D^n_{da}(g_4)`. On the two copies of `G` in `A=(g_1,g_3)` use the orthonormal basis `{phi^n_{ab}(g_1) tensor phi^n_{cd}(g_3)}` indexed by tuples `(a,b,c,d)`, and on `B=(g_2,g_4)` use `{phi^n_{bc}(g_2) tensor phi^n_{da}(g_4)}`. The kernel becomes

`K_n((g_1,g_3),(g_2,g_4)) = (1/d_n^2) sum_{a,b,c,d} [phi^n_{ab}(g_1) tensor phi^n_{cd}(g_3)] [phi^n_{bc}(g_2) tensor phi^n_{da}(g_4)]`.

The pairing `(a,b,c,d) -> (b,c,d,a)` is a bijection on the `d_n^4` basis labels, with nonzero coefficient `1/d_n^2`. Hence the exact rank is `d_n^4=(n+1)^4`. The `1|3` and `2|2` cyclic cuts are contiguous (`d_n^2`); the only crossing pairing of four links is `{1,3}|{2,4}` (`d_n^4`). Therefore the minimum rank over all cuts is the contiguous one, `d_n^2`, while a tensor network whose crossing cut has size `D` must obey the stronger bound.

Exact certificate checks: contiguous permutation blocks for `d=1..30`, exact Fraction ranks `d^2` for `d=1..6`; crossing bijection for `d=1..15` and exact Fraction rank `16` for the `d=2` crossing block.

## 3. Exact-matching cut-rank theorem

**Theorem 1 (corrected and strengthened cut-rank bound).** Let `W_net` be a gauge-invariant class-function weight on one coarse plaquette whose tensor-network contraction across a contiguous bipartition of the four boundary links has total cut bond dimension `D`. If `W_net` has the same leading character coefficients as the one-step blocked 4D SU(2) Wilson marginal at levels `n=0,...,N`, i.e. `b_n(W_net)=c_n t^{4n}+O(t^{4n+2})` for `n=0,...,N` in the formal series, then

`D >= S_N = sum_{n=0}^N (n+1)^2 = (N+1)(N+2)(2N+3)/6`.

Across the crossing cut `{g_1,g_3}|{g_2,g_4}` with cut dimension `D_cross`, the condition implies

`D_cross >= S_N^cross = sum_{n=0}^N (n+1)^4 = (N+1)(N+2)(2N+3)(3N^2+9N+5)/30`.

If a tensor network has a uniform total cut dimension `D` bounding all four bipartitions, then `D >= S_N^cross` (a stronger condition than `D >= S_N`).

*Proof.* A tensor network with total cut dimension `D` factors across the chosen cut as `K(A,B)=sum_{alpha=1}^D L_alpha(A)R_alpha(B)` (combine all crossing virtual indices into one multi-index of size at most `D`), so its flattening rank is at most `D` (or at most `D_cross` across the crossing cut). For each `n<=N`, the leading coefficient `c_n>0` is nonzero in the formal series, so the corresponding block is present and forces rank `>=S_N` or `>=S_N^cross` by Section 2. Exact all-order formal matching has infinitely many nonzero levels `b_n(t)=c_n t^{4n}+...`, whose squared dimensions sum to infinity; hence it requires infinite cut dimension. ∎

The values `S_0..S_10=1,5,14,30,55,91,140,204,285,385,506` and `S_0..S_5^cross=1,17,98,354,979,2275` are exact. Note that `S_N-S_{N-1}=(N+1)^2` and `(N+1)^3/3 < S_N <= (N+1)^3`.

## 4. Quantitative finite-cut approximation lower bound

Theorem 1 only forbids exact matching. The following new result quantifies the unavoidable error of any finite-cut approximation.

**Theorem 2 (finite-cut approximation lower bound).** Fix an integer `N>=0` and let `t>0` be sufficiently small (there exists `t_0(N)>0`). Assume the inherited leading-weight expansion `b_n(t)=c_n t^{4n}+O(t^{4n+2})` for `n=0,...,N+1`; then for `0<t<t_0(N)`:
- `b_n(t) != 0` for `0<=n<=N+1`, and `|b_{N+1}(t)| = min_{0<=n<=N+1} |b_n(t)|`.
Let `W_net` be any gauge-invariant class function with contiguous flattening rank `<=D` where `D<S_{N+1}`. Then there is `n0 in {0,...,N+1}` with `b_{n0}(W_net)=0`, and

`max_{0<=n<=N+1} |m_n(W_net)-m_n(W_t)| >= |b_{N+1}(t)|`,

`||W_net-W_t||_{L2(G)} >= |b_{N+1}(t)|`, and `||W_net-W_t||_{L∞(G)} >= ||W_net-W_t||_{L2(G)} >= |b_{N+1}(t)|`. As `t -> 0+`,

`|b_{N+1}(t)| = c_{N+1} t^{4(N+1)}(1+o(1))`, `c_{N+1}=1/[(N+1)!((N+2)!)^3]`.

Hence if `D in [S_N, S_{N+1}-1]`, every rank-`D` gauge-invariant class-function ansatz has

`max_{0<=n<=N+1}|m_n(W_net)-m_n(W_t)|`, `||W_net-W_t||_{L2}`, and `||W_net-W_t||_{L∞}` all at least `c_{N+1} t^{4(N+1)}(1+o(1))`.

*Proof.* For each fixed `t>0`, a class-function kernel with finite flattening rank `D` has finite character support `S(W_net)={n:b_n(W_net) != 0}` satisfying `sum_{n in S} d_n^2 <= D` by Section 2. Since `sum_{n=0}^{N+1} d_n^2=S_{N+1}>D`, some `n0<=N+1` lies outside `S(W_net)`, i.e. `b_{n0}(W_net)=0`. Then:
- character moment error at `n0` is `|m_{n0}(W_net)-m_{n0}(W_t)|=|b_{n0}(t)| >= min_{0<=n<=N+1}|b_n(t)|`;
- by Parseval/Peter-Weyl, `||W_net-W_t||_{L2}^2 = sum_{n>=0}|b_n(W_net)-b_n(t)|^2 >= |b_{n0}(t)|^2`, giving the `L2` bound;
- on the probability space `(G,dg)`, `||f||_{L2} <= ||f||_{L∞}`, giving the `L∞` bound;
- `|b_{N+1}(t)|=c_{N+1}t^{4(N+1)}(1+o(1))` is the inherited leading-weight expansion at fixed `N+1`.

The ordering of `|b_n(t)|` and nonvanishing for sufficiently small `t>0` follow from `b_n(t)=c_n t^{4n}(1+o(1))`, `c_{n+1}/c_n=1/[(n+1)(n+2)^3]<1`, and `c_n t^{4n}` strictly decreasing in `n` for `0<t<1`. (There are only finitely many `n<=N+1`, so the `o(1)` constants can be dominated.) ∎

**Sharpness.** For `D in [S_N,S_{N+1}-1]`, the character truncation `W_{<=N}(V)=sum_{n=0}^N b_n(t) chi_n(V)` has rank `S_N<=D`, is a positive density for small `t` (since `sum_{n=1}^N |b_n(t)|(n+1)=O(t^4)<1` and `|chi_n|<=n+1`), matches the moments `m_0,...,m_N` exactly, and has moment error `|b_{N+1}(t)|` at level `N+1`. Thus the finite-moment lower bound is attained exactly for small `t`. In the formal series, its `L2` error squared is `sum_{n>=N+1}|b_n(t)|^2 = |b_{N+1}(t)|^2(1+O(t^8))` because the next term is `O(t^{4(N+2)})`; hence the leading constant `c_{N+1}` is sharp in the formal `L2`/`L∞` sense as well. Reflection positivity of the truncation is not asserted.

**Threshold table.** Let `N(D)=max{N:S_N<=D}` for `D>=1`. Then `D in [S_{N(D)},S_{N(D)+1}-1]` and every rank-`D` ansatz satisfies the lower bound with missing level `N(D)+1`:

| cut dimension `D` | `N(D)` | forced omitted level `<=` | error lower bound as `t->0+` |
|---:|---:|---:|---|
| `1..4` | `0` | `1` | `t^4/8` |
| `5..13` | `1` | `2` | `t^8/432` |
| `14..29` | `2` | `3` | `t^12/82944` |
| `30..54` | `3` | `4` | `t^16/41472000` |
| `55..90` | `4` | `5` | `t^20/44789760000` |
| `91..139` | `5` | `6` | `t^24/92177326080000` |

For the crossing cut, replacing `S_N` by `S_N^cross` strengthens every threshold: matching levels `0..N` requires `D_cross>=S_N^cross`, and `D_cross<S_N^cross` forces an error of at least `|b_N(t)|=c_N t^{4N}(1+o(1))`.

**Formal-series version.** In the ring `R[[t]]` / field `R((t))`, a finite-cut tensor-network family `W_net(t)` with cut rank `<=D` has character coefficients with finite support and `sum_{n in S}d_n^2<=D` over `R((t))`. If `D<S_{N+1}`, some `n0<=N+1` has `b_{n0}(W_net)=0` as a formal series, so the error coefficient at `n0` equals `-b_{n0}(t)=-c_{n0}t^{4n0}+O(t^{4n0+2})`. Hence the formal `L2` error squared has leading nonzero coefficient at least `c_{N+1}^2` at order at most `t^{8(N+1)}`; in particular no rank-`D` formal family can match the blocked marginal through order `t^{4(N+1)}` (and no rank-`D` with `D<S_N` can match through order `t^{4N}`). This is the precise formal replacement for the earlier report's over-broad fixed-`t` quantifier.

## 5. Cross-thread obstruction map for exact RG / tensor-network / block-spin

The companion results combine into a complete obstruction map for every finite-dimensional truncation class of the exact RG / tensor-network / block-spin route:

1. **Single-plaquette exponential class (`PROVED`, all `N`; companion cumulant report).** For `C(z)={}_0F_3(;2,2,2;z)=sum_k z^k/[k!((k+1)!)^3]` and `log C(z)=sum_{n>=1} mu_n z^n`, one has `mu_n!=0` with sign `(-1)^{n+1}` for every `n>=1`. For every finite `N>=1`, no positive single-plaquette exponential law `q ∝ exp(sum_{k=1}^N lambda_k chi_k)` reproduces the exact one-step blocked 4D SU(2) Wilson marginal through order `t^{4(N+1)}`; the leading mismatch is `-mu_{N+1}`. The first values `mu_1..mu_6` and alternating signs through `mu_40` are independently recomputed here, and the tail-ratio bound at `n=3` is `0.363413184592<1`.
2. **Single Wilson form and general block factor (`PROVED` leading germs; companion positivity/trade-off report).** In 2D exact two-plaquette decimation already leaves the single-coupling Wilson family at order `x^4` with mismatch `-x^4/24` (and `-x^6/72` at `j=3/2`); our exact power-series check reproduces `b_{1/2}/b_0=x^2/2-x^4/6+x^6/18-13x^8/720+...`, `y(x)=x^2/2-x^4/6+11x^6/144-7x^8/180+...`, and `b_1/b_0-c_1(y)/c_0(y)=-x^4/24+x^6/24-161x^8/5760+...`. In 4D, for block factor `b>=2` the leading exact/Wilson mismatch ratio is `(2/3)^{b^2-1}`, strictly decreasing in `b` (`b=2` gives `8/27` and mismatch factor `19/27`); enlarging `b` worsens the mismatch and increases the required UV coupling. Thus block-factor enlargement does not restore a finite-Wilson closure.
3. **Fixed character cutoff / positivity class (`PROVED` positivity kill; companion truncation-positivity report).** With `rho_N(theta;beta)=sum_{k=0}^N (k+1)r_k(beta) chi_k(theta)`, at `theta_N=2pi/(N+2)` the large-`beta` limit `q_N(cos theta_N)=sum_{k=0}^N (k+1)U_k(cos theta_N)=-(N+2)/[2(1-cos theta_N)]<0`; since `r_k(beta)->1` for fixed `k`, every fixed character cutoff `N>=1` becomes negative for sufficiently large `beta`. Thus no fixed finite character cutoff is positive uniformly along the `beta->infinity` tuning trajectory. Exact rational-angle checks confirm the identity at `N=1,2,4` (values `-1,-2,-6`). The numerical positivity rank grows as `N_pos(beta)~2.25 beta` and is unbounded; this is `NUMERICAL` scaling for the inherited threshold, while the negativity kill is `PROVED`.
4. **Finite-cut tensor network / block-spin / MERA class (this report).** Exact matching requires `D=infinity`; at finite `D` the error is bounded below by Theorem 2 (and more strongly across crossing cuts). A finite-cut class-function kernel has finite character support, so it cannot even represent the infinite character tower of the exact blocked marginal.
5. **Bare single-plaquette local tensor calibration (`PROVED`, exact certificate; companion single-plaquette Schmidt report).** For the local tensor `w_beta(U_1U_2U_3U_4)=exp(beta cos theta)` with `w_beta=sum_j a_j(beta) chi_j`, one has `a_j(beta)=2(2j+1)I_{2j+1}(beta)/beta`, and the exact `2|2` singular values are `s_j(beta)=a_j/d_j=2 I_{2j+1}(beta)/beta`, each with multiplicity `(2j+1)^2`. Since `I_n(beta)>0` for `beta>0`, every `beta>0` has infinite flattening rank. Exact rational Bessel interval bounds at `beta=11/5` reproduce the certified table: every rank `D<=77` has `L2` error `>10^-2`; every `D<=135` has error `>10^{-3}`; every `D<=201` has error `>10^{-4}`. Exact rank thresholds are `D>=78,136,202` respectively. This is a local single-plaquette calibration, not the 4D blocked marginal; it shows the same unbounded-rank phenomenon at finite coupling on the local tensor.

**What survives.** None of these results excludes a genuinely nonlocal, multi-plaquette, growing-cutoff/growing-bond-dimension coarse action with small nonzero error at each step and a controlled limit. The surviving class must allow `D_k -> infinity` (at least `S_{N_k}` contiguous or `S_{N_k}^cross` crossing for retained character levels `N_k`), must remain positive/reflection-positive per step, and must control the accumulated truncation error uniformly in volume at the crossover `beta_eff=O(1)`.

## 6. Minimal missing lemma (`UTL`) and why closure fails

The remaining live route from the exact RG / tensor-network / block-spin framework to actual 4D SU(2) Wilson requires the following uniform truncation-tail / terminal-landing statement.

> **Lemma `UTL` (`OPEN`).** There exist a blocking schedule (block factors `L_k>=2`, e.g. `L_k=2`), cutoffs/character levels `N_k -> infinity` with cut dimensions `D_k >= S_{N_k}` for contiguous cuts (or `>= S_{N_k}^cross` for crossing cuts), and a family of gauge-invariant class-function coarse actions `W_k^{trunc}` (each admitting a tensor-network/MERA representation of cut dimension at most `D_k`) such that, uniformly in the lattice volume and in the number of steps `k`:
> 1. **Per-step admissibility:** each `W_k^{trunc}` defines a positive normalized Gibbs weight on every finite torus in the chosen sequence and is reflection-positive (or yields a positive self-adjoint transfer operator adequate for OS reconstruction); the truncation is compatible with the exact `2x2` block-spin pushforward;
> 2. **Summable certified error:** the per-step truncation errors `eps_k` satisfy `sum_k eps_k < infinity` in a norm controlling local Wilson-loop/plaquette observables and finite-volume partition functions (or relative entropy in the thermodynamic limit), so that along the tuned coupling sequence the truncated finite-torus Gibbs states converge to the actual 4D SU(2) Wilson Gibbs state at the target coupling;
> 3. **Terminal landing:** the limiting coarse dynamics at the physical crossover `beta_eff=O(1)` satisfies the terminal-landing / `(UCM)` conditions needed by Wall-I/Wall-II (uniform gap/trace control and compatibility with the constructive existence consumer).

No part of `UTL` is established by the inherited results or by this report. The finite-dimensional no-go package above shows precisely what `UTL` must avoid: fixed finite character support (`D=infinity` required for exact matching), fixed character cutoff positivity failure at large `beta`, finite-`N` exponential closure failure, and the quantitative rank-`D` error lower bound (Theorem 2) that forces `D_k` to grow if the target accuracy is fixed at small `t`. Because `D_k -> infinity` is not obstructed by Theorem 1 or 2, and because no uniform-in-volume summability/positivity/terminal-landing estimate is proved for the actual 4D Wilson measure, the exact RG/tensor-network route remains `OPEN` for actual 4D SU(2) Wilson. The minimal missing lemma is `UTL`; in particular, a proof of any one of (1)-(3) alone would not suffice, and a counterexample to (1) or (2) inside the growing-cutoff class would refute the surviving route.

## 7. Certified exact computation

`checks.py` is deterministic pure Python 3 standard library using exact `fractions.Fraction` for all assertions; it reads no files and uses no network. Run from this directory:

```
python3 checks.py > checks.log
```

The log ends `TOTAL PASS=65 FAIL=0`. It verifies:

- **A. Leading coefficients / normalization (14 checks):** `c_0=1`; `c_n=1/[(n!)^4(n+1)^3]` for `n=0..40`; positivity; `c_1..c_6` exact; corrected `b_1=1/8`, `b_2=1/432` and legacy-factor mismatch; `c_{n+1}/c_n=1/[(n+1)(n+2)^3]<1`; decreasing leading terms at `t=1/10`; small-`t` positivity margin.
- **B. Cumulant recomputation (9 checks):** recurrence `mu_n=c_n-(1/n)sum_{k=1}^{n-1}k mu_k c_{n-k}`; exact `mu_1..mu_6`; alternating nonzero signs `n=1..40`; tail ratio at `n=3` equals `0.363413184592<1` and decreases for `n=3..15`.
- **C. Peter-Weyl ranks / cut thresholds (22 checks):** contiguous permutation blocks `d=1..30` and exact Fraction ranks `d^2` for `d=1..6`; crossing bijection for `d=1..15` and exact rank `16` for the `d=2` crossing block; `S_N` and `S_N^cross` closed forms for `N=0..100`; `S_N` increments and cube bounds; exact tables; exact Fraction ranks of contiguous leading kernels for `N=0..3`; `N_max(D)` threshold table and boundary checks.
- **D. Quantitative lower-bound constants (5 checks):** exact error-table coefficients `c_{N+1}` through `N=5`, omitted-level thresholds, `D=77<S_6=140`, `D=54<S_4=55`, leading-term ordering, sharp truncation ranks.
- **E. Single-plaquette Bessel calibration (3 checks + printed table):** exact rational interval bounds for `I_n(11/5)` with geometric majorants; strict decrease of singular-value intervals; reproduced certified rank thresholds `Dmax=77,135,201` for `eps=10^-2,10^-3,10^-4`; total Hilbert-Schmidt norm bracket.
- **F. 2D decimation series (6 checks):** exact `c_0,c_{1/2},c_1` coefficients; `b_{1/2}/b_0`; formal inverse `y(x)`; `j=1` mismatch `-x^4/24+x^6/24-161x^8/5760+...` through degree 8.
- **G. Positivity/trade-off constants (3 checks):** `(2/3)^{b^2-1}` strict decrease for `b=2..8`; `b=2` mismatch `19/27`; exact `q_N(cos theta_N)` values `-1,-2,-6` at `N=1,2,4`.
- **H. Negative / erratum controls (3 checks):** legacy `(2n+1)^2` sums `S_1=10,S_2=35` differ from corrected `5,14`; crossing bound strictly stronger; `D=13<S_2=14` forces an omitted level.

## 8. Red-team / scope audit

1. **Gauge invariance is load-bearing.** The theorem uses gauge-invariant class functions `W(V)` of the coarse plaquette holonomy. A non-gauge-invariant or non-class boundary kernel can have small flattening rank while carrying nonzero character moments; the result does not apply to gauge-fixed or non-class boundary data.
2. **Finite cut = finite character support.** A finite-rank class-function kernel on `SU(2)` has finite character support; this is stronger than merely saying the first `N` coefficients are wrong. It is the exact reason no finite-bond tensor network can match all orders of the blocked marginal in the formal series.
3. **Only leading coefficients are used in the 4D theorem.** Theorems 1-2 use exact nonvanishing of `[t^{4n}]m_n` from the inherited leading-weight reduction and exact representation theory. They make no assumption about higher-order coefficients, nonperturbative positivity, or reflection positivity of the blocked marginal. The lower bound at finite small `t` uses continuity/order of the first nonzero term for finitely many `n<=N+1`; it does not require uniform control of the infinite tail. The formal-series statement is unconditional at the level of formal character coefficients.
4. **No overclaim on sharpness or positivity.** Character truncation `W_{<=N}` is algebraically sharp for the finite-moment metric, is positive for sufficiently small `t`, but its reflection positivity and all-order positivity at finite `beta` are not claimed. The single-plaquette calibration at `beta=11/5` is a local model-class statement and is not a 4D blocked-marginal theorem.
5. **Errata and terminology.** Corrected from the inherited tensor-network report: character normalization (`b_n=m_n`, not `m_n/d_n`; `b_1=1/8`, `b_2=1/432` not `1/16,1/1296`); "any bipartition rank `d_n^2`" replaced by contiguous `d_n^2` and crossing `d_n^4`; formal-series quantifier made explicit; `t` is the small-`t` high-temperature/strong-coupling character parameter, not weak coupling. The rank bounds and qualitative obstruction survive all corrections.
6. **Actual 4D SU(2) Wilson / Clay remains `OPEN`.** No result here proves or refutes actual 4D SU(2) Wilson existence, continuum limit, or mass gap; the surviving growing-cutoff route is reduced to the explicit open lemma `UTL`.

## 9. Credits, files, and reproduction

- **Companion inputs credited (internal reports; read-only):** the tensor-network cut-rank obstruction and its precision audit; the exact all-`N` cumulant closure report; the exact 2D two-plaquette decimation report; the fixed-truncation positivity and block-factor trade-off report; and the single-plaquette exact Schmidt spectrum/interval certificate. No external data, network fetch, or unlicensed material was used.
- **Files:** `REPORT.md` (this report), `checks.py` (pure stdlib exact certificate), `checks.log` (`TOTAL PASS=65 FAIL=0`).
- **Reproduce:** `python3 checks.py > checks.log`.
- **Final labels:** character-normalization correction `ERRATUM` (rank bound survives); Peter-Weyl rank lemma and crossing-cut rank `PROVED`; exact-matching cut-rank theorem `PROVED-CONDITIONAL` on the inherited leading-weight reduction; quantitative finite-cut approximation lower bound `PROVED-CONDITIONAL` on the inherited leading-weight reduction (rank/omission step unconditional); single-plaquette Bessel calibration and inherited constants `PROVED` by exact rational certificate; uniform truncation-tail / terminal-landing lemma `UTL` and actual 4D SU(2) Wilson existence/mass gap/Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
