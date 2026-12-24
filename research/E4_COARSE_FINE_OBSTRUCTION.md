# Coarse block Poincaré does not control fine averaged winding loops: an E4 ratio-witness obstruction

**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. Nothing here is a 4D SU(2) Wilson proof or a Wilson counterexample.

## 0. Result

1. **Abstract obstruction theorem (`PROVED`; finite `Z_2` link model, not Wilson).** For every even `k>=12`, with `n0=2`, `L0=2^{k/2}`, `b=2^k`, `L=b L0`, `n_k=b n0`, there exists a translation-invariant probability measure `mu` on 4D `Z_2` link configurations on the fine torus `Lambda_L=(Z/L)^4` with all the following properties:
   - the straight-path coarse block-variable law `c_*mu` is the uniform product law on the `N=4L0^4` coarse link bits; in particular `BP(n,1)` holds on `c_*mu` for every cube side `n` (stronger than coarse `BP(n0,1/2)`);
   - the exterior of every fine cube `V_x` of side `n_k` determines the entire fine configuration `mu`-a.s.; hence the fine cube Dirichlet form satisfies `E'_{n_k}(f)=0` for **every** real `f in L^2(mu)`;
   - both averaged winding-loop characters `bar W_{0,k}` (spatial average of temporal winding loops) and `bar W_{1,k}` (fixed-time average of spatial winding loops) have strictly positive variance, satisfy the inherited variance upper bounds `Var(bar W_{0,k})<=8 n0^2 2^{-k}`, `Var(bar W_{1,k})<=8 n0 2^{-k/2}` (indeed `Var_{mu^c}(F_0^c)=L0^{-3}`, `Var_{mu^c}(F_1^c)=L0^{-2}`), and obey
     `E'_{n_k}(bar W_{j,k}) / Var(bar W_{j,k}) = 0`, `j=0,1`.

2. **Consequence (`COUNTEREXAMPLE` to a closure route, not to Wilson).** Coarse block Poincaré (`BP(n0,1/2)` on the straight-path blocked law) together with translation invariance, the exact coset decomposition of averaged loops, and the variance/counting upper bounds does **not** imply any positive lower bound on `E'_{n_k}(bar W_{j,k})/Var(bar W_{j,k})`. Thus the averaged-winding-loop ratio-witness question cannot be closed from those inputs alone; it requires additional non-degeneracy.

3. **Scope and minimal missing lemma (`OPEN` for actual 4D SU(2) Wilson).** The model above is singular (supported on a finite union of linear subspaces over `F_2`), analogous to parity boundary examples for covariance-only or density-only barriers; it is not a Gibbs measure and not SU(2) Wilson. For actual Wilson the open step is a fine-scale non-degeneracy or lower bound: prove `E'_{n_k}(bar W_{j,k}) >= c Var(bar W_{j,k})` with uniform `c>0` (or construct an actual ratio witness), or exclude Theorem-1-type singular support using the full-support Gibbs structure. Bounded-spectrum Gaussian laws and bounded-density tilts already satisfy `E'_n(f) >= c Var(f)` with `c>0` for all `f` (Gaussian all-chaos barrier and bounded-density barrier), so any surviving Wilson witness must be density-degenerate (`a/b -> 0`); the UV-wing law meets that necessary condition, but it is not sufficient.

4. **Status of the companion sub-lanes (inherited).** Averaged winding-loop variance lower-bound route: impossible conditional on the quoted coarse `BP` theorem (`Var(bar W_0)<=32·2^{-k}`, `Var(bar W_1)<=16·2^{-k/2}` at `n0=2`; the required `Var>=c_k`, `c_k/2^{-k/2}->infinity` cannot hold). Shifted-origin/coset `l1` averages: excluded conditional on the same coarse `BP` via the coarse-oscillation master bound and Cauchy-Schwarz; the `l2/Fourier` boundary is not covered. SPIN/character truncation: strong-coupling windows (`beta<2/9`, `0.3637`, `0.539`) are far below `beta_k=k+2>=14`; fixed-spin fractions decay and exact negative `6j` symbols obstruct termwise-positive recoupling. Random-walk signs: exact SU(2) holonomy `-I` four-cycle cancels (`(P^{2m})_{AB}=0`), so no termwise-positive lower bound. These remain model/class obstructions, not Wilson counterexamples.

## 1. Precise setting

Fix even `k>=12`, `n0>=2`; write `b=2^k`, `L0=2^{k/2}`, `L=b L0=2^{3k/2}`, `n_k=b n0`. On the torus `Lambda_L=(Z/L)^4`, for a cube family `V_x` of side `n` anchored at `x`, define
`E'_n(f) = n^{-4} sum_{x in Lambda_L} E_mu Var_mu(f | F_{V_x^c})`.

The straight-path coarse block map `c` sends fine link fields to coarse link fields on `Lambda_0=(Z/L0)^4`: in the `Z_2` model below, coarse link `(z,mu)` is the XOR of the `b` fine links along the straight segment from `b z` in direction `mu`.

Quoted inputs from the companion corpus (used here only as context/credits): coarse `BP(n0,1/2)` for the actual Wilson blocked law is conditional on the unrefereed v7 preprint `Hexagon One Cube 2610.00341v7` (Cor. 166); averaged-loop variance upper bounds and the E4 ratio loophole are exact given that input; Gaussian all-chaos (`E_n(f)>=(m/M)Var(f)`) and bounded-density (`E_n^mu(f)>=(a/b)Var_mu(f)`) barriers are proved model theorems.

## 2. Proof of the obstruction theorem

### 2.1 Model and block map

Let coarse link bits be `X_{z,mu} in F_2` (`z in Lambda_0`, `mu=1..4`), `N=4L0^4` bits. Let fine link bits be `U_{x,mu} in F_2` (`x in Lambda`), `M=4L^4=4 b^4 L0^4=b^4 N` bits (each site carries four oriented link coordinates). Let `B:F_2^M -> F_2^N` be the linear straight-path block map
`(B U)_{z,mu} = sum_{t=0}^{b-1} U_{b z+t e_mu, mu} (mod 2)`.
The `N` block paths are pairwise disjoint sets of `b` fine links, so `B` is surjective and `dim ker B=M-N`. Let `T_t` (`t in Lambda`) be the fine-link translation permutation (`|Lambda|=L^4`). A cube of side `n_k` has `n_k^4` sites, hence at most `d:=4 n_k^4` fine link coordinates anchored in it; `d/M=(n_k/L)^4=(n0/L0)^4=n0^4 2^{-2k}`.

### 2.2 Existence of a good random subspace

Set `K:=4N`. Let `C` be a uniformly random `K`-dimensional subspace of `F_2^M` and `mu_C` the uniform law on `C`. Exclude four events:

- **A1 (low weight in `C`).** For `0!=v in F_2^M`, `Pr[v in C]=(2^K-1)/(2^M-1)<=2^{K-M}`. Union over `V(M,d)=sum_{i<=d} binom(M,i)` vectors gives `Pr[A1] <= V(M,d) 2^{K-M}`. Using `V(M,d)<=(d+1)(eM/d)^d`, at `k=12,n0=2` we have `d/M=2^{-20}` and `log_2 V <= log_2(d+1)+d log_2(eM/d) < 2.1e-5 M`, while `K/M=4/b^4=4·2^{-48}`; hence `Pr[A1]<2^{-3}` for all `k>=12` and all fixed `n0` (entropy decreases in `k` and increases in `n0`; explicit margins for `k=12..100`, `n0=2..10` are checked).
- **A2 (translation rank drop).** For fixed `t`, the probability that `B T_t|_C` is not surjective is at most `(2^N-1)(2^{M-K}-1)/(2^M-1) <= 2^{N-K}` (union over nonzero dual functionals, each requiring `C` inside a fixed hyperplane). Union over `t in Lambda` gives `Pr[exists t] <= L^4 2^{N-K}=2^{4 log_2 L-3N}<2^{-10}` for all `k>=12` (`log_2 L=3k/2`, so `4 log_2 L=6k`, while `3N=12·2^{2k}`).
- **A3 (loop characters vanish).** Fix one fine spatial winding loop and one fine temporal winding loop; their XOR-sum functionals `l_l in (F_2^M)^*` are nonzero. For one loop, `Pr[C subset ker l_l]=(2^{M-K}-1)/(2^M-1)<=2^{-K}`; union over the two loops is `<2^{-10}`.
- **A4 (small weight between translated copies).** For ordered translations `(t,s)` and fixed `0!=w` of weight `<=d`, `T_t c+T_s c'=w` is equivalent to `c+R c'=w'` with `R=T_t^{-1}T_s`, `w'=T_t^{-1}w !=0`. For uniform random `C`, the expected number of ordered pairs `(c,c') in C^2` satisfying this is at most `2^M·2^{2K-2M}` for `R!=I` (and `<=2^{K-M}` for `R=I`), so by Markov the probability is `<=2^{2K-M}`. Union over `L^8` translation pairs and `V(M,d)` low-weight `w'` gives probability at most `2^{8 log_2 L + 2K-M + log_2 V(M,d)} < 2^{-10}` since `log_2 V < 2.1e-5 M` and `8 log_2 L=O(k)`.

For all even `k>=12`, the union bound over A1-A4 is `<1/2`; hence a `K`-subspace `C` satisfying all complements exists. (All inequalities are logged for `k=12,20,40,100`, and `n0=2..10` at `k=12`.)

### 2.3 Translation-invariant measure and verification

Define `mu := (1/L^4) sum_{t in Lambda} (T_t)_* mu_C`; it is translation-invariant by construction.

**(a) Coarse product law.** For each `t`, `B T_t C=F_2^N` by A2, so `(B T_t)_* mu_C` is uniform on `F_2^N`. The mixture has the same uniform product law on all coarse link bits. In particular the product-measure theorem gives `E^c_n(F)>=Var(F)` for every `n` and every coarse `F` (`BP(n,1)`, hence `BP(n0,1/2)`), and all coarse variance/counting bounds hold.

**(b) Exterior determination and `E'_{n_k}=0`.** Let `U_supp = union_{t in Lambda} T_t C`. Suppose `U=T_t c`, `U'=T_s c'` in `U_supp` agree outside a cube `V_x` of side `n_k`. Then `U-U'` is supported on the `<=d` link coordinates anchored in `V_x`, so `wt(U-U')<=d`. If `U!=U'`, this contradicts A4 (for `t!=s`) or A1 (for `t=s`). Hence `U=U'`; the exterior projection `U -> U|_{V_x^c}` is injective on `U_supp` for every anchor `x`. Since `mu` is supported on `U_supp`, every fine observable `f` is measurable with respect to `F_{V_x^c}` once restricted to the support, so `E_mu Var_mu(f | F_{V_x^c})=0` for every cube `x`. Averaging gives `E'_{n_k}(f)=0` for every `f in L^2(mu)`; in particular `lambda_{n_k}(mu)=0`.

**(c) Averaged winding loops.** Define `bar W_{0,k}=L^{-3} sum_{x_perp} chi_{L_{x_perp}}` (temporal winding loops) and `bar W_{1,k}=L^{-2} sum_{x2,x3} chi_{L_{x2,x3}}` (spatial winding loops at time 0), where `chi_L(U)=(-1)^{sum_{e in L} U_e}`. By A3, a fixed loop functional is nonzero on `C`: at `0` all characters are `+1`, while at some `c in C` that loop has character `-1`, so `bar W_{j,k}` is nonconstant on `C`; hence its variance under `mu` is at least `L^{-4} Var_{mu_C}(bar W_{j,k})>0` (mixture variance dominates the averaged component variances).

For the upper bound, the exact coset identity gives `bar W_{j,k}=b^{-d'} sum_{r} g_r` where `r` runs over the `b^d'` transverse coset shifts (`d'=3` temporal, `d'=2` spatial), `g_r(U)=F_j^c(c(shift_r U))`, and `g_0=F_j^c circ c`. Translation invariance gives every `g_r` the same variance `V=Var_mu(g_0)=Var_{mu^c}(F_j^c)` (since `c_*mu` is product uniform). Since `Var(sum_r g_r / b^{d'}) <= (sum_r 1/b^{d'})^2 max_r Var(g_r)=V` by Cauchy-Schwarz applied to the covariance matrix (`Cov(g_r,g_s)<=V`), `Var_mu(bar W_{j,k})<=V`. Under iid uniform coarse links, distinct temporal loops use disjoint link sets, so `Var(F_0^c)=L0^{-3}<=8n0^2 2^{-k}`; distinct spatial loops use disjoint link sets, so `Var(F_1^c)=L0^{-2}<=8n0 2^{-k/2}`. Thus the inherited variance upper bounds hold with room to spare.

Combining (b) and (c): `E'_{n_k}(bar W_{j,k})/Var_mu(bar W_{j,k})=0` for `j=0,1`. `square`

## 3. Exact finite surrogate and reproducibility

A small exact surrogate realizes the same mechanism: `M=20,N=2,K=5,d=3`, cyclic shift group of order 20, `B(x)=(parity(x_0,x_1,x_2), parity(x_3,x_4,x_5))`. Deterministic seed search finds a 5-dimensional subspace `C` such that:
- for every one of the 20 shifts `t`, `B T_t C=F_2^2`, with each coarse output occurring exactly `2^{K-N}=8` times among the 32 codewords;
- the union `union_t T_t C` has minimum pairwise Hamming distance `4>3`;
- the exterior of the 3-coordinate cube `{0,1,2}` is injective on the union support (621 groups);
- the loop-character observable `f=(-1)^{parity on {0,1,2,3}}` has `Var(mu)=1>0` while `E'_Q(f)=0`.

The reproducible pure-stdlib script prints `56 PASS / 0 FAIL` and also checks the parametric union-bound margins for `k=12,20,40,100`, `n0=2..10` at `k=12`, the inherited variance constants, and the parity-boundary normalization.

## 4. Credits

Context and inherited class barriers (cite-only, no copying): companion notes on the UV-wing coarse block Poincaré theorem, averaged winding-loop variance bounds and the E4 ratio scope caveat; bounded-spectrum Gaussian all-chaos resampling-Poincaré barrier and smooth non-Gaussian counterexample; bounded-density resampling-Poincaré barrier. The quoted coarse `BP` theorem is from Hexagon One Cube `2610.00341v7` (Bhattacharjee, Bhattacharya, Lockwood, Romanov; AI-generated, unrefereed, CC-BY-4.0; v8/v9 absent) and all consequences relying on it remain conditional on that unrefereed input. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)`, mass gap and Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
