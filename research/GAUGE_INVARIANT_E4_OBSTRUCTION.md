# Gauge-invariant obstruction to averaged-loop resampling lower bounds, and an exact Fourier boundary for shifted coarse pullbacks

## Integrator card

- **Exact claims / labels.**
  1. **Theorem 1 (Gauge-invariant E4 obstruction) - `PROVED`, abstract finite `Z_2` singular model only.** Fix even `k>=12`, `L_0=2^{k/2}`, `b=2^k`, `L=bL_0=2^{3k/2}`, `n_k=b n_0` (`n_0>=2` fixed; at `n_0=2` all even `k>=12`). On 4D `Z_2` link fields on `(Z/L)^4` there exists a translation-invariant and **gauge-invariant** probability measure `mu` with: (a) uniform product straight-path coarse block law, hence coarse `BP(n,1)` for every `n`; (b) for every real gauge-invariant `f in L^2(mu)` and every anchored cube side `1<=n<=n_k`, `E'_n(f)=0`; in particular `E'_{n_k}(bar W_{j,k})=0` for both averaged winding loops and `lambda_n^{gi}(mu)=0`; (c) `Var(bar W_{0,k})>0`, `Var(bar W_{1,k})>0`, with the inherited caps `Var(bar W_0)<=8n_0^2 2^{-k}`, `Var(bar W_1)<=8n_0 2^{-k/2}`, so `E'_{n_k}(bar W_{j,k})/Var=0`; (d) `mu` is singular (a mixture over translations of uniform measures on gauge-invariant linear subspaces), not a Gibbs or Wilson measure.
  2. **Consequence - `COUNTEREXAMPLE` to closure from existing hypotheses, abstract model only.** Coarse `BP(n_0,1/2)` (indeed `BP(n,1)`) + translation invariance + gauge invariance of the measure + exact coset decomposition + inherited variance/counting caps + all bounded gauge-invariant test functions do not imply a uniform positive lower bound `E'_{n_k}(bar W_{j,k})/Var >= c>0`.
  3. **Exact E4 operator form - `PROVED` (all finite measures).** `E'_n(f)/Var(f)=(L^4/n^4)(1-<f,Pbar_n f>/Var(f))`; along the UV wing `L_k^4/n_k^4=n_0^{-4}2^{2k}`. For `f=bar W_{j,k}` the open question is whether this ratio tends to `0` (a Wilson ratio witness) or stays bounded below.
  4. **Shifted coarse pullback `ell^2` Fourier boundary - `PROVED` algebraic (abstract stationary law).** On a finite cyclic shift group of size `M=b^s` with stationary covariance spectral measure `nu` (`nu(total)=V`), the Fourier weight `c_r=M^{-1/2}e^{-i theta_m r}` gives `Var(sum c_r g_r)=M nu({m})<=M V`, attaining `M V` for a rank-one pure Fourier mode; uniform convex weights satisfy `Var<=V`. Thus the `ell^1` Cauchy-Schwarz bound is sharp for `ell^2` weights even under exact stationarity; the boundary is spectral-mass concentration.
  5. **Sub-lane verdicts.** Averaged-loop variance lower-bound route: impossible conditional on quoted Cor. 166 (`Var(bar W_0)<=32*2^{-k}`, `Var(bar W_1)<=16*2^{-k/2}` at `n_0=2`). Averaged-loop E4 ratio route: `OPEN` for actual 4D SU(2) Wilson along the UV wing; abstract obstruction above. Shifted coarse pullback: bounded-`ell^1`/coset class conditional on quoted Cor. 166; `ell^2` Fourier boundary characterized algebraically. SPIN/character truncation: obstruction (strong-coupling radii far below `beta_k>=14`, negative `6j` symbols, fixed-spin weight loss). Random-walk signs: exact cancellation `P^2=(1/2)I_4`, `(P^k)_{AB}=0`, resolvent entry `0`; no termwise-positive lower bound.
  6. **Actual 4D SU(2) Wilson UV-wing `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`: `OPEN`.** No actual-Wilson proof or counterexample is claimed; new results are abstract finite models.
- **Scope:** Theorem 1 is an abstract finite abelian singular model; the Fourier boundary is an algebraic stationary-law statement. Neither is a 4D SU(2) Wilson theorem or counterexample. Complementary finite-group flat-sector results in the corpus are separate (flat measures do not have product coarse law).
- **Constants:** `M=4L^4`, `N=4L_0^4`, gauge dimension `L^4-1`, quotient `D=3L^4+1`, target quotient `N'=3L_0^4+1`, `K'=4L_0^4`, `d=4n_k^4=4n_0^4 2^{4k}`, `d/M=(n_0/L_0)^4=n_0^4 2^{-2k}`, `V(M,d)<=(d+1)(3M/d)^d<2^{d*s+bl(d+1)}`, `s=bit_length(ceil(3M/d))`. At `k=12,n_0=2`: `D=14167099448608935641089`, `K'=67108864`, `d=18014398509481984`; bad-event log2 bounds `E1=-14166703131841659928521`, `E2=-16777143`, `E3=-67108863`, `E4=-4721970166102369500983`; total bad probability `<4*2^{-5}=1/8<1`. Certified exact surrogate: 4D `L=2`, `b=2`, `L_0=1`, `M=64`, `dim G=15`, `K'=6`, cube side `1`, `d=4`; all 16 translates surjective, 679120 weight-`<=4` vectors checked, zero forbidden low-class hits.
- **Files / reproducibility:** pure Python 3 stdlib deterministic check suite (`checks.py` -> `checks.log`, `101 PASS / 0 FAIL`, exit 0): exact integer union-bound margins at `k=12,20,40,100`, `n_0=2,3,5,10` and all even `k=12..60`; exact `F_2` finite surrogate with negative controls; exact/float `ell^2` Fourier identities. One-line public summary: even with full gauge invariance and exact product coarse law, a singular finite `Z_2` model forces zero fine resampling variance for all gauge-invariant observables, so averaged-loop ratio lower bounds cannot follow from the inherited coarse/variance/coset hypotheses; actual 4D SU(2) Wilson remains open.
- **Opening exploited -> result -> ledger change.** Prior abstract obstruction for averaged winding loops (non-gauge-invariant random subspace) + operator identity + shifted-pullback boundary -> gauge-invariant strengthened obstruction with certified margins and exact `F_2` surrogate, exact operator form of the minimal missing lemma, and exact `ell^2` Fourier boundary characterization -> moved the averaged-loop sub-lane to a sharp model-level obstruction while keeping the actual-Wilson UV-wing target `OPEN`.

## 1. Quotient construction

Let `E=F_2^M` be fine links, `E_0=F_2^N` coarse block bits, and `B:E->E_0` the straight-path block map, `(BU)_{z,mu}=sum_{t=0}^{b-1}U_{bz+t e_mu,mu}`. Paths are disjoint, so `B` is surjective. Let `G={d alpha}` be the fine gauge-gradient subspace (`dim G=L^4-1`); `B(G)` is the coarse gradient space (`dim=L_0^4-1`). Let `Q=E/G` (`D=3L^4+1`), `Q_0=E_0/B(G)` (`N'=3L_0^4+1`); `Bbar:Q->Q_0` is surjective. Let `T_t` be translations; they preserve `G` and `Bbar T_t` is surjective.

Set `K'=4L_0^4` and pick a uniformly random `K'`-subspace `W subset Q`. Put `C=G+pi^{-1}(W)` (gauge-invariant subspace), `mu_C` uniform on `C`, and `mu=L^{-4}sum_t (T_t)_*mu_C`. Then `mu` is translation-invariant and gauge-invariant.

## 2. Bad events and exact margins

For fixed nonzero `q in Q`, `Pr[q in W]=(2^{K'}-1)/(2^D-1)<=2^{K'-D+1}`. For fixed nonzero functional `ell in Q^*`, `Pr[ell|_W=0]=(2^{D-K'}-1)/(2^D-1)<=2^{-K'}`. Define:

- **A1:** exists `v in C\G` with `wt(v)<=d`. Union over `<=V(M,d)` low-weight vectors: `Pr[A1]<=V(M,d)2^{K'-D+1}=2^{E1}`, `E1=log2 V+K'-D+1`.
- **A2:** some translate loses coarse surjectivity, `Bbar(T_tW)!=Q_0`. Union over `L^4` translates and `<=2^{N'}` functionals: `Pr[A2]<=L^4 2^{N'-K'}=2^{E2}`, `E2=6k+N'-K'`.
- **A3:** two fixed winding-loop functionals vanish on `W`: `Pr[A3]<=2^{1-K'}=2^{E3}`.
- **A4:** some low-weight vector `v notin G` has class in `T_tW+T_sW`. For fixed `t,s` and nonzero `q`, equation `R_t x+R_s y=q` in `Q` has `2^D` solutions. Independent pairs contribute `<=4*2^{2K'-D}`. Dependent solutions (`x=0`, `y=0`, `x=y`) number at most `2+dim ker(I-R)` for a nonidentity translation `R`; invariant functionals on `Q` inject into translation-invariant edge weights, so `dim ker(I-R|Q)<=M/2=2L^4`; their contribution is at most `2^{K'-L^4+1}`. Hence `Pr[q in R_tW+R_sW]<=4*2^{2K'-D}+3*2^{K'-L^4}`. Union over `L^8` pairs and `V(M,d)` vectors: `Pr[A4]<=2^{E4}`, `E4=12k+log2 V+max(2K'-D+3,K'-L^4+2)`.

Using `V(M,d)<=(d+1)(3M/d)^d<2^{d*s+bl(d+1)}`, `s=bit_length(ceil(3M/d))`, all `E1..E4<-5` at `k=12,20,40,100` and `n_0=2,3,5,10`, and for all legal even `k=12..60`; the elementary bounds `d*s=O(n_0^4 k 2^{4k})<D/6` for `k>=12` and `K'=4*2^{2k}<<D` extend negativity to all even `k>=12` (fixed `n_0`; at `n_0<=10` from `k=12`). Total bad probability `<1/8<1`, so a good `W` exists.

## 3. Properties of `mu`

**(a) Coarse law.** For every `t`, `B(T_tC)=B(G)+B(T_tW)=E_0` by `not A2`; pushforward of uniform on a subspace by a surjective linear map is uniform, so `B_*mu=Unif(E_0)` (iid fair coarse bits), giving `BP(n,1)` for every `n`.

**(b) Exterior determination of gauge-invariant observables.** If `U,U' in supp(mu)=union_t T_tC` agree outside an anchored cube of side `n<=n_k`, then `v=U-U'` is supported on the `<=4n^4<=d` anchored cube links. In `Q`, `[v] in T_tW+T_sW` for some `t,s`. By `not A4`, `[v]=0`, i.e. `v in G`, so `U,U'` are gauge-equivalent and every gauge-invariant `f` has equal values. Thus `E_mu Var_mu(f|F_{V_x^c})=0` for every anchor, and `E'_n(f)=0` for all `1<=n<=n_k`; in particular `lambda_n^{gi}(mu)=0`.

**(c) Averaged winding loops.** Loop characters vanish on `G` and are nonzero on `W` by `not A3`; choose `w in W` flipping one loop, and compare `U=0` (all loop characters `+1`) with `w` (average differs by at least `2/L^3` temporal or `2/L^2` spatial). Both lie in `C` with positive `mu`-mass, so both `Var(bar W_{j,k})>0`. Translation invariance and the coset decomposition of `bar W_{j,k}` as a convex average `b^{-s}sum_r g_r` of shifted coarse pullbacks with equal variance `V_j` give `Var(bar W_{j,k})<=V_j`. Shifted block maps are `B` composed with translations, so their coarse laws are also uniform product; for iid coarse bits, temporal loops at different transverse sites are disjoint (`Var(F_0^c)=1/L_0^3<=8n_0^2 2^{-k}`) and spatial fixed-time loops are disjoint (`Var(F_1^c)=1/L_0^2<=8n_0 2^{-k/2}`). Hence `Var(bar W_{j,k})<=V_j` and `E'_{n_k}(bar W_{j,k})/Var=0`.

## 4. Exact E4 operator form

For every finite measure, `E'_n(f)=(L^4/n^4)(<f,f>-<f,Pbar_n f>)` with `Pbar_n=L^{-4}sum_x P_x`. For centered `f=bar W_{j,k}`, `E'_{n_k}(f)/Var(f)=(n_0^{-4}2^{2k})(1-<f,Pbar_{n_k}f>/Var(f))`. The open actual-Wilson alternatives are: a uniform positive ratio lower bound (rules out averaged loops as a witness), or a ratio tending to `0` (a bounded gauge-invariant fine witness). The abstract model rules out deriving the lower bound from the inherited hypotheses even with gauge invariance of the measure; it does not decide actual Wilson.

## 5. Shifted coarse pullback `ell^2` Fourier boundary

For a stationary field `g_r` on a finite shift group of size `M=b^s`, with spectral measure `nu` of total mass `V=Var(g_0)`, the weight `c_r=M^{-1/2}e^{-i theta_m r}` gives `Var(sum_r c_r g_r)=M nu({m})<=M V`. Equality `M V` holds for a rank-one pure Fourier law `g_r=chi_m(r)X`; uniform convex weights have variance `<=V` (equal to `V` in the constant-correlation mode and `0` in a nonzero pure Fourier mode). Thus the bounded-`ell^1` Coset bound is sharp for `ell^2` weights under stationarity alone; the boundary is precisely Fourier spectral-mass concentration. This is an algebraic stationary-law statement, not a gauge-link/Wilson realization.

## 6. Sub-lane verdicts and open scope

- Averaged winding-loop variance lower-bound route: impossible conditional on quoted Cor. 166 (`32*2^{-k}`, `16*2^{-k/2}` at `n_0=2`).
- Averaged winding-loop E4 ratio route: `OPEN` for actual 4D SU(2) Wilson along the UV wing; abstract model obstruction above; minimal missing lemma asks for Wilson-specific non-degeneracy proving a uniform positive ratio lower bound or a genuine Wilson ratio witness.
- Shifted coarse pullback: bounded-`ell^1`/coset class conditional on quoted Cor. 166; `ell^2` Fourier boundary algebraically characterized.
- SPIN/character truncation: obstruction (`beta_k>=14` far above strong-coupling radii; negative `6j`; fixed-spin weight loss).
- Random-walk signs: exact cancellation (`P^2=(1/2)I_4`, `(P^k)_{AB}=0`, resolvent entry `0`); no termwise-positive lower bound.
- Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)`, mass gap, Clay: `OPEN`.

**Exact labels.** Gauge-invariant E4 obstruction theorem, exact union-bound margins, finite surrogate, operator identity, Fourier boundary identities: `PROVED` in abstract finite/switching-law scope. Closure obstruction from inherited hypotheses: `COUNTEREXAMPLE` in abstract model scope. Averaged-loop variance bounds: conditional on the quoted unrefereed Cor. 166. Actual Wilson targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
