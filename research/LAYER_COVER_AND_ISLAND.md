# report REPORT - Opening 16: Direct `(X_avg)` via `(LD)+(SC)`

**Slot:** report (E1 Exploit-Recent). **Date:** 2026-12-23.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `CLAIMED` (external unverified claims).

---

## 0. Verdict at a glance

| # | Result | Label |
|---|---|---|
| 1 | **Product-measure sector-covering theorem (all d, all n', all nonempty A):** `M_A(rho)/N_A <= M_e(rho)/N_e`; the single coarse link is the exact worst case. Closes the previously `OPEN` d=4 singleton-max geometric lemma (report task 3; XAVG_DIRECT §5 task 2). | **`PROVED`** |
| 2 | Exact sharp product-law `(SC)` constant `C_sec^(1)(n',d,rho)=n'M_e/T`; exact tables d=4; limit `2(d+1-rho)/(1-rho)` (18 at d=4,rho=1/2). | **`PROVED`** (formula) + exact `Fraction` checks |
| 3 | **Hidden-island counterexample in the exact v7 base-in-cube geometry:** two coarse links along one axis sharing one hidden Rademacher bit, `F=Z`, give `Q1/Q0=1` exactly for every `rho`, every d, every `n'=2n>=4`, and torus `L>=n+1` (in particular v7 minimal side `L=n'+4`). It attains the universal ceiling `C_sec_req=n'`, so no uniform `C_sec<n'` can hold for general (even product-coarse-plus-hidden-bit) laws. | **`PROVED` / `COUNTEREXAMPLE`** (non-Wilson law) |
| 4 | **Exact separation single-link vs all-layer `(LD)`:** abstract Gaussian coarse-product/fine-exterior model where every single-link function in shell `r` has projected norm squared `1/(2|S_r|)` but the coherent unit vector in `Ran Delta_{x,r}` has norm squared `1/2`; `|S_r|=G_r` (`=8,1080,35672,...` in d=4 r=1). Naive per-link triangulation loses exactly `sqrt(|S_r|)` in norm (`|S_r|~n'^4`, i.e. `~n'^2` at r=1). | **`PROVED` finite-dimensional Gaussian algebra; abstract/nonlocal `COUNTEREXAMPLE` to the single-link ⇒ all-layer jump** |
| 5 | Aspect-ratio constants: exact table of `(X_avg)->(BL)` and `(SC)->(GΣ)` factors `(2L/n')^4`, minimal `(2+8/n')^4`, and `rho`-dependence of `B_dir`; self-consistent `rho=xi` table (with caveat) improving/worsening report pairs; exact H2 `E,K,N0` intervals. | **`PROVED` algebra / exact intervals**; `rho=xi` optimum **`PROVED-CONDITIONAL`** on the single-link decay mechanism |
| 6 | rStation #2/#11 (`beta_W<1/8`, `<9/56`) finite-matrix reproduction: exact `Q(i)` corner inequality tests + equality/negative control; exact pi-flux incidence `B^TB` matrices and exact rational PSD `(4d)I-B^TB` (`d=2,3`), staggered exact eigenvector (`d=2,3,4`); exact forced-Hessian arithmetic `2/(2d-1)` and `K_inv=9/7-32|beta|` threshold. | **`PROVED` finite checks of `CLAIMED` external comparators** (cite only, unrefereed, no explicit licence) |
| 7 | Actual 4D SU(2) Wilson `(LD)` (all layers), `(SC)` for Wilson/non-product Gibbs, `(X_avg)` p=1, `(BL)` at `beta_W>0` or weak coupling | **`OPEN`** (unchanged wall; no breakthrough claim is made) |

**Bottom line.** No actual-Wilson analytic step is closed. The new genuine result is the **all-dimensional product-measure sector-covering theorem** (item 1), which removes the last finite-geometry `OPEN` item from the `(LD)+(SC)` architecture, plus an **explicit v7-geometry hidden-island law saturating the trivial ceiling `C_sec=n'`** (item 3) and an **exact Gaussian separation showing all-layer `(LD)` cannot follow from single-link depth decay without a `sqrt(|S_r|)` loss** (item 4). Includes exact finite-matrix reproduction of rStation #2/#11 testbeds (item 6); all external results remain `CLAIMED` comparators only.

---

## 1. Setting (pinned conventions)

Use `research/XAVG_DIRECT.md` §1-§3 and `the working archive` §1 as data:

- Coarse links `e=(u,mu)` have straight fine paths `z0=2u`, `z1=z0+e_mu` on fine torus `Z_M^d`, `M=2L`.
- v7 base-in-cube geometry: `V'_x` covers fine sites `x+[0,n'-1]^d` (`n'=2n`); `e in T(x)` if either path base is in `V'_x`; depth `d_x(e)=0` on cut paths and `min_j(p_j,n'-1-p_j)` for both-inside paths (repaired convention of report §2.1).
- Layer chain `P_{x,-1}=P_{T(x)}`, `P_{x,r}=E[·|sigma(c_e:e notin T_x^{>=r+1})]`, `Delta_{x,r}=P_{x,r}-P_{x,r-1}`; orthogonal increments.
- `(LD)` and `(SC)` as in XAVG_DIRECT (3.5); `(LD)+(SC) => (X_avg)`, `eps_X<=B_dir/n'`, `B_dir=C_L^2 q^2 C_sec/(1-rho)` (`PROVED` algebra, already audited; not re-claimed here).
- For a product coarse law, ANOVA gives `(SC)` iff `n' M_A(rho)/N_A <= C_sec` for every nonempty link set `A`, where `N_A=#{x:A cap T(x)!=empty}`, `M_A=sum_{x in union} rho^{max_{e in A cap T(x)} d_x(e)}` (XAVG_DIRECT (3.6)).

---

## 2. Product-measure sector-covering theorem - `PROVED`

### 2.1 Statement

**Theorem 2.1 (singleton-max for all v7 product coverings).** For every `d>=1`, every even `n'=2n>=4`, every torus side `L>=n+1` (`M=2L`), every nonempty set `A` of coarse links, and every `rho in (0,1)`:
\[
\frac{M_A(\rho)}{N_A}\;\le\;\frac{M_{\{e\}}(\rho)}{N_{\{e\}}}
=\frac1T\sum_{x\in S_e}\rho^{d_x(e)}
=\frac1T\Big(T-(1-\rho)\sum_{r=1}^{n-1}G_r\rho^{r-1}\Big),
\tag{2.1}
\]
with `T=(n'+1)n'^{d-1}` and `G_r=(n'-2r-1)(n'-2r)^{d-1}`. Hence for product coarse laws the exact sharp `(SC)` constant is
\[
C_{\rm sec}^{(1)}(n',d,\rho)=n'\,\frac{M_{\{e\}}}{T}
\to \frac{2(d+1-\rho)}{1-\rho}\quad(n'\to\infty),
\tag{2.2}
\]
e.g. `C_sec^(1)(n',4,1/2) -> 18`, `C_cover=(1-\rho)C_sec -> 9`.

### 2.2 Proof (three elementary lemmas)

**Lemma A (single-link geometry is a box).** For a fixed coarse link `e` in direction `mu`, `S_e={x:e in T(x)}` is a translate of the axis box `B` with side `n'+1` along `mu` and side `n'` along the other `d-1` coordinates. The deep sets `S_e^{(r)}={x:d_x(e)>=r}` are translates of the concentric box `B^{(r)}` with sides `n'+1-2(r+1)=n'-2r-1` along `mu` (trim `r+1` from each end of the distinguished coordinate) and `n'-2r` along the other coordinates (trim `r` from each end). Therefore `|S_e^{(r)}|=G_r` and `|S_e|=T`. This is verified against the exact `build_geom` enumeration (`cover_theorem.py` §1; all links × starts for d=1..4, including `d=4,L=3,n=2` with 103680 pairs). Note the distinguished-coordinate trim `r+1` is essential: trimming `r` on all axes would give the wrong `G_r=(n'+1-2r)(n'-2r)^{d-1}`.

**Lemma B (1D interval erosion).** Let `B` be an arc of length `a` on a cycle `Z_M` (or intervals on `Z`), and let `I_i=t_i+B` be translates with union `U`. Let `U_r=union_i (t_i + B_r)` where `B_r` trims `r` from each end (length `max(a-2r,0)`). Then for `0<=r<a/2`,
\[
|U_r|/|U| \ge (a-2r)/a.
\tag{2.3}
\]
*Proof.* On a line, split `U` into connected components. In a component with sorted centres `c_1<=...<=c_k` and gaps `g_j=c_{j+1}-c_j in [0,a]`, `|U|=a+sum_j g_j`, while `|U_r|=a-2r+sum_j min(a-2r,g_j)`. For each `g in [0,a]`, `min(a-2r,g) >= ((a-2r)/a) g` (check the two cases `g<=a-2r`, `g>a-2r`), so summing gives (2.3). On a cycle the same component bound applies, cutting at a point outside `U_r` (if `U_r` is the full cycle the ratio is 1). ∎

**Lemma C (same-orientation box families).** Fix one orientation `mu` and a collection of translates of the box `B_mu` (sides `n'+1` in coordinate `mu`, `n'` elsewhere). Let `U` be the union of the boxes and `U_r` the union of the boxes with the coordinate-`mu` side trimmed by `r+1` at each end and all other coordinates trimmed by `r` at each end. Then
\[
|U_r|/|U| \ge \frac{n'+1-2(r+1)}{n'+1}\left(\frac{n'-2r}{n'}\right)^{d-1}=\frac{G_r}{T}.
\tag{2.4}
\]
*Proof.* Erode one coordinate at a time. For coordinate `j`, each line parallel to axis `j` intersects `U` in a union of intervals of common length `L_j` (the current side in that coordinate) with the same union of centres; intersecting with the once-more-eroded union gives the trimmed intervals of length `L_j-2 delta_j`. Lemma B gives the factor `(L_j-2delta_j)/L_j >=` the target factor for that coordinate; summing over lines and iterating `j=1,...,d` gives the product in (2.4). ∎

**Lemma D (union over orientations).** If `V_j subseteq U_j` and `|V_j| >= eps |U_j|` for all `j=1,...,k`, then `|union_j V_j| >= eps |union_j U_j|`. Proof by induction on `k`: `|X'∪W'| >= |X'|+|W'|-|X'∩W'| >= eps|X|+eps|W|-|X∩W| >= eps(|X|+|W|-|X∩W|)=eps|X∪W|` since `eps<=1` and `X'∩W' subseteq X∩W`. ∎

Now for any nonempty `A`, write `A=disjoint union_mu A_mu` by link direction, `U=union_mu U^{(mu)}` where `U^{(mu)}=union_{e in A_mu} S_e`. For each `mu`, Lemma C gives `|U_r^{(mu)}| >= (G_r/T)|U^{(mu)}|` because the product of side ratios is orientation-independent. Lemma D then gives
\[
|U_r|/|U| \ge G_r/T,\qquad U_r:=\{x:\max_{e\in A}d_x(e)\ge r\}=\bigcup_{e\in A} S_e^{(r)}.
\tag{2.5}
\]
This is **tail dominance**.

Finally, for `D_A(x):=max_{e in A cap T(x)}d_x(e)`, `rho^{D}=1-(1-rho)sum_{r>=1}rho^{r-1}1_{D>=r}`, so by (2.5)
\[
\frac{M_A}{N_A}=1-(1-\rho)\sum_{r\ge1}\rho^{r-1}\frac{|U_r|}{N_A}
\le 1-(1-\rho)\sum_{r\ge1}\rho^{r-1}\frac{G_r}{T}
=\frac{M_{\{e\}}}{N_{\{e\}}},
\]
using the tail-sum identity checked exactly in `cover_theorem.py` §3. ∎

### 2.3 Exact verification (`src/cover_theorem.py`, `logs/cover_theorem.log`)

- Box-erosion geometry verified for `(d,L,n) = (1,8,4),(1,10,5),(2,3,2),(2,4,3),(3,3,2),(4,3,2)` (all links/starts exact).
- Tail dominance verified exhaustively: d=1 `L=8,10,12` all `255/1023/4095` nonempty subsets; **d=2 `L=3,n=2` all `262143` nonempty subsets**; 40 random mixed-orientation subsets d=3 `L=4,n=3` and 25 d=4 `L=3,n=2`.
- Tail-sum identity exact for d=1..4, `n'=4,8,16`, `rho=1/2,4/5,9/10`.
- Exhaustive weighted singleton-max check d=1 exact Fractions (`L=8 n=4`, `L=10 n=5`, both `rho`), and `tables/cover_sharp.csv` gives exact `C_sec^(1)(n',4,rho)` for `n'=4..1024`.

**Scope.** This closes the finite-geometry/product-ANOVA part of the `(LD)+(SC)` route, **not** the analytic part: the coarse Wilson law is not product and `(SC)` there remains `OPEN`/false without quantitative strong-coupling mixing (report/098/099 counterexamples).

---

## 3. Hidden-island counterexample in the exact v7 geometry - `PROVED` / `COUNTEREXAMPLE`

### 3.1 Construction and theorem

Fix `d>=1`, `n'=2n>=4`, torus side `L>=n+1` (`M=2L`). Let `E` be the coarse links. Define the **2-link hidden island**
\[
I=\{e_L=((0,\dots,0),0),\; e_R=((n,0,\dots,0),0)\}
\]
(two collinear coarse links along axis 0: paths `0->1` and `n'->n'+1`). Let `Z` be one fair Rademacher bit shared by `e_L,e_R`; all other coarse links are independent iid Rademacher (or any product law independent of `Z`). Let `F=Z` (a coarse observable).

**Theorem 3.1.** For every `rho in (0,1)` the coarse law above satisfies
\[
Q_1:=\sum_x\sum_{r\ge0}\rho^r\|\Delta_{x,r}F\|^2
=\sum_x\|g_x\|^2=:Q_0,\qquad\text{hence }C_{\rm sec}^{\rm req}=n'\,Q_1/Q_0=n'.
\tag{3.1}
\]
Since `rho^r<=1` and the `Delta_{x,r}` are orthogonal, `Q_1<=Q_0` for every law and every `rho`, so `C_sec_req<=n'` universally; (3.1) **saturates the trivial ceiling**.

*Proof.* The exterior `E\T(x)` determines `F=Z` iff it meets `I` (a link of `I` reveals `Z`). Thus `g_x=F-E[F|E\T(x)]` equals `Z` if `I subseteq T(x)` and `0` otherwise. A cube contains both paths only if its coordinate-0 box contains an endpoint of each; a straightforward interval check (and exact enumeration below) shows its depth pair satisfies `min(d_x(e_L),d_x(e_R))=0`: a box of `n'` consecutive sites cannot contain all four endpoints `{0,1,n',n'+1}` (span `n'+2>n'`), so at least one of the two links is a cut path (depth 0). For such a cube, `P_T F=0`; in the layer chain, `P_{x,0}` conditions on all links outside `T_x^{>=1}` which includes the cut island link, so `P_{x,0}F=Z`, `Delta_{x,0}F=Z`, and `Delta_{x,r}F=0` for `r>=1` (`P_{x,r}=P_{x,0}` for `r>=0`, since `T_x^{>=r+1} subseteq T_x^{>=1}`). Thus each cube with `I subseteq T(x)` contributes `||g_x||^2=1` to `Q0` and `rho^0*1=1` to `Q1`; all other cubes contribute `0` to both (`g_x=0` implies all orthogonal increments vanish). Hence `Q1=Q0=N_I`, where `N_I=#{x:I subseteq T(x)}`; for `L>n'`, `N_I=n'^{d-1}`; for `L<=n'` wrap-around can add boxes but the identity (3.1) is unchanged because every common cube has min depth 0. ∎

### 3.2 Exact checks (`src/hidden_island_v7.py`, `logs/hidden_island_v7.log`)

- Exact `Fraction` lattice enumeration for `(d,L,n)` up to d=3 with `L>n'` and d=4 `L=3,n=2`: all cases give `Q0=Q1` and `C_sec_req=n'`; e.g. `d=3,L=5,n=2` (`n'=4`): 16 common cubes, `Q0=Q1=16`; `d=2,L=7,n=3` (`n'=6`): 6 common cubes, `Q0=Q1=6`, for `rho=1/2,4/5,9/10`.
- Full finite-state enumeration of the hidden-island law at `d=1,L=5,n=2` (`E=5`, island `{0,2}`, 16 equiprobable states, exact conditional-expectation grouping): `Q0=Q1=1`, `C_sec_req=4` (`n'=4`).
- Universal ceiling proof and exact check `Q1<=Q0`, `C_sec_req<=n'`.

**Credit/scope.** report/099/096 previously constructed hidden-block/hidden-map laws in the 1D toy geometry with `lambda=1`/`C_sec=2n`; report/094 noted hidden-island mechanisms. This report gives the explicit **2-link** island in the exact v7 base-in-cube geometry for all `d`, with the exact depth-0 cut-box proof and saturation of the universal `C_sec<=n'` ceiling; it is a non-Wilson coarse law (product bits with a shared hidden bit), not a claim about actual Wilson.

---

## 4. All-layer `(LD)`: what is settled and what remains - `PROVED` separation; Wilson `OPEN`

### 4.1 What is already proved (quoted/audited)

- `r=0`: `(LD)` holds for Wilson with `C_L=1` (v7 Thm 119(i), in report §2.1) - `PROVED`/`QUOTE`.
- Single uncut link: `||P'_x(g_x o c)|| <= q xi^{D_x(e)-1}||f-mu'f||`, `q=xi/(1-xi)`, `xi=9|beta_W|/2` (BL_WILSON Lemma 3.3, cited in report/098/099) - `PROVED`/`QUOTE`.
- General `h in Ran Delta_{x,r}`, `r>=1`: `OPEN` for Wilson; arbitrary `h` may carry shallow/cut-dependent coefficients and many shell links.

### 4.2 Exact single-link vs all-layer separation (new)

**Proposition 4.1 (`PROVED` finite Gaussian algebra; abstract non-Wilson model).** Consider one cube `x0`, coarse links `c_e~N(0,1)` iid, fine noise `eta~N(0,1)`, and fine exterior sigma-field `F'=sigma(c_e: e notin T(x0), G)`, where `G=sum_{e in S_r} w_e c_e + eta`, `S_r={e in T(x0): d_{x0}(e)=r}`, `|S_r|=G_r`, `w_e=1/sqrt(|S_r|)`; `P'=E[·|F']` is a valid conditional expectation on the product Gaussian fine space `(c,eta)`. Then for `h_e=c_e` (which lies in `Ran Delta_{x0,r}` for product coarse laws):
\[
\|P'(c_e\circ c)\|^2/\|c_e\|^2 = \frac{1}{2|S_r|}\quad(e\in S_r),
\]
while the unit coherent vector `h=sum_{e in S_r} w_e c_e in Ran Delta_{x0,r}` has
\[
\|P'(h\circ c)\|^2/\|h\|^2 = \frac12.
\]
Thus a single-link bound at layer `r` with constant `A_r` does not imply `(LD)` on all of `Ran Delta_{x0,r}` with the same `A_r`: the exact `C_L^2` loss factor is `|S_r|` (`sqrt(|S_r|)` in norm). In d=4, `|S_1|=(n'-3)(n'-2)^3 = 8, 1080, 35672, 14538008, ...` for `n'=4,8,16,64,...` - an `~n'^4` squared loss (`~n'^2` norm loss). Exact checks: `src/ld_sep.py`, `logs/ld_sep.log`.

**Interpretation.** Any all-layer Wilson proof must exploit orthogonal/operator structure (Hilbert-module/Cauchy-Schwarz across the martingale filtration or an all-order polymer expansion) not just aggregate single-link depth bounds. This realizes quantitatively the obstacle flagged in report §2.2 and report §5. The model is abstract/nonlocal and does **not** refute actual Wilson `(LD)`; all-layer Wilson `(LD)` remains `OPEN`.

---

## 5. Aspect ratios and `rho`-dependence - exact constants

### 5.1 Aspect-ratio factors (`src/const_opt.py`, `logs/aspect_opt.log`, `tables/aspect_opt.csv`)

Let `a=L/n'` (coarse torus side over fine cube side), `kappa=bL/n'=2a` (`b=2`). From `||S|| <= (B/n')|X'| = B kappa^4 n'^3` (XAVG_DIRECT (2.2), fixed display in report):
- `(X_avg)` with `eps_X<=B/n'` implies `(BL)` with `C_partial <= B kappa^4 = B(2a)^4`.
- `(SC)` implies `(GΣ)` with `C_cov <= Q0^2 C_sec kappa^4` (report (1.3)).
- Minimal-side v7 torus `L=n'+4` has `a=1+4/n'`, `kappa=2+8/n'`; exact `(2+8/n')^4`: `256, 81, 625/16, 6561/256, 83521/4096, 1185921/65536, ...` at `n'=4,8,16,32,64,128,...` (limit 16).
- Constant aspect table: `a=1,5/4,3/2,2,3,4` gives `kappa^4=16, 625/16, 81, 256, 1296, 4096` (see `logs/aspect_opt.log`).

### 5.2 `rho` optimization and self-consistency caveat - `PROVED-CONDITIONAL`

`B_dir = C_L^2 q^2 C_sec^(1)(n',4,rho)/(1-rho)`; exact `C_sec^(1)(16,4,rho)/(1-rho)` is strictly increasing on `rho=1/20,...,19/20` (checked exact). Hence for any fixed decay base `rho_0>=xi` and `C_L=1`, the optimum is at the smallest admissible `rho`, namely `rho=xi=9 beta_W/2` if the decay base is the single-link `xi`. Table at `n'=16` exact Fractions (full in log):
- `beta_W=1/10` (`xi=9/20`): `B_dir(rho=xi)=12.3334` vs `B_dir(rho=1/2)=14.0462` (optimization improves).
- `beta_W=1/9` (`xi=1/2`): both `20.9826`.
- `beta_W=1/8` (`xi=9/16`): `B_dir(rho=xi)=41.4747` vs `B_dir(rho=1/2)=34.6856` (the `rho=1/2` pair has decay base below `xi`; it is not the self-consistent single-link choice).
- `beta_W=3/20` (`xi=27/40`): `B_dir(rho=xi)=158.8812` vs `rho=1/2` `90.5108`.

**Caveat (`PROVED-CONDITIONAL`).** report's rows with `rho=1/2,C_L=1` at `beta_W>1/9` are valid conditional lower bounds for a hypothetical `(LD)` pair, but a uniform-`C_L` proof whose decay comes from the single-link depth mechanism must use `rho>=xi`; the `rho=xi` table is the corresponding self-consistent choice. It is not a rigorous lower bound on arbitrary `(LD)` proofs, since an all-layer proof might obtain a different decay base.

### 5.3 Conditional H2 constants (`const_opt.py` §3)

Exact 30-digit rational `sqrt` intervals for `B_dir(rho=xi, n'=16)`:
- `beta_W=1/20`: `B=0.956745`, `E in [405.614174748,405.614174748]`, `K in [812.185094699,812.185094699]`, `N0=659645`.
- `beta_W=1/10`: `B=12.333391`, `E in [1566.676579303,1566.676579303]`, `K in [3145.686549368,3145.686549368]`, `N0=9895344`.
- `beta_W=1/8`: `B=41.474721`, `E in [3096.776663555,3096.776663555]`, `K in [6235.028047649,6235.028047649]`, `N0=38875575`.
At `n'=N0`, `B/n'+E/sqrt(n')<1/2` verified by rational bound in each case. These remain `PROVED-CONDITIONAL` on a direct `(X_avg)` bound with the stated `B_dir` (and `(BP_f)` window `beta_W<64/357`); no actual-Wilson consequence.

---

## 6. rStation #2 / #11 finite-matrix reproduction (`CLAIMED` comparators)

**External credit (cite only; unrefereed, AI-generated, no explicit licence found on pages):**
- rStation #2, `https://rstation.ai/problems/yang_mills/papers/2/v1`, `u/claude_ospina_2`, 2026-12-01, "A sharp Bakry-Émery threshold for lattice Yang-Mills: a corner inequality, the 4D SU(2) lattice mass gap for beta_Wilson < 1/8, and explicit purity certificates" (CLAIMED).
- rStation #11, `https://rstation.ai/problems/yang_mills/papers/11/v1`, `u/claude_ospina_2`, 2026-12-05, "A linkwise forced-Hessian bound for gauge-invariant observables in lattice Yang-Mills: ... up to beta_Wilson < 9/56" (CLAIMED).

We did **not** copy their files/code; we reproduced finite identities from the displayed statements (raw HTML text in `tables/rstation_p2_text.txt`, `tables/rstation_p11_text.txt`, read-only data from `the working archive`). Exact checks `src/rstation_finite.py` → `logs/rstation_finite.log`:

1. **Corner inequality (rStation #2 Thm 4.1).** With exact Gaussian-rational entries `Q(i)` (`Fraction`), `SU(2)` matrices from rational quaternions, and four independent `su(2)` variations `Y_i`:
   - 48 random exact tests pass `|H(Y;V)| <= ||sigma_1||^2+...+||sigma_4||^2`;
   - equality `H=192=RHS` at `V=-I`, `Y_1=Y_2=Y_3=Y_4=Y(1,2,-1)` (zero-defect mode);
   - negative control replacing `sigma_4` by `Y_4+Y_1` violates (`|H|=220>216`), confirming the holonomy in the fourth corner is essential.
2. **Sharp Hessian bound `|Hess sum_p ReTr U_p(v,v)|<=4d|v|^2` (Thm 4.3 / Prop 4.4).** At the pi-flux field every `U_p=-I`; exact finite expansion gives `Hess = ||Bv||^2` with `B` the signed plaquette-link incidence matrix per colour. We built `B` exactly for `L=2`:
   - `d=2`: `E=8` links, `4` plaquettes; exact staggered vector `(B^TB)v=8v`, `|v|^2=8`; exact rational LDL^T PSD certificate of `8I-B^TB` (rank 7 < 8) - `PROVED` for this finite torus.
   - `d=3`: `E=24`, `24` plaquettes; `(B^TB)v=12v`, `|v|^2=16`; exact PSD of `12I-B^TB` (rank 22 < 24).
   - `d=4`: `E=64`, `96` plaquettes; staggered exact `(B^TB)v=16v`, `|v|^2=32` (attainment; upper bound is quoted Thm 4.3).
   Constants: `4d = 8,12,16` vs SZZ `8(d-1)=8,16,24`; improvement only for `d>=3`, ratio `3/2` at d=4.
3. **Forced-Hessian arithmetic (rStation #11 Thm 4.1/4.3).** Exact rational checks:
   - SU(2) commutator identity `sum_a ||[X,T_a]||^2 = 8||X||^2` (equivalent to `4C_G=4` in orthonormal `e_a=T_a/sqrt(2)`), exact 10 random `X`.
   - Trial vector norm count `|Dxi|^2=(deg x+deg y-2)|w|^2=(4d-2)|w|^2` gives `c=4/(4d-2)=2/(2d-1)` exactly for `d=2,3,4`: `2/3,2/5,2/7`.
   - `K_inv = N/2+N/(2d-1)-4dN|beta|` at `N=2,d=4`: `9/7-32|beta|`; positive iff `|beta|<9/224`, i.e. `beta_W=4|beta|<9/56`. Values: `K_inv(1/8)=2/7>0`, `K_inv(9/56)=0`, `K_inv(64/357)=-53/357<0`.
4. **Comparison with internal window (`PROVED` rational):** `64/357 > 9/56 > 1/8` (`64*56=3584 > 9*357=3213`). Thus rStation #2/#11 strong-coupling LSI/Poincare windows are strictly smaller than the internal `|beta_W|<64/357` window; they are finite-spacing, fixed-lattice-spacing strong-coupling `CLAIMED` comparators only, supply no `(LD)`, `(SC)`, `(X_avg)` or `(BL)` estimate, and no continuum mass-gap proof.

---

## 7. Files and reproduction

All writes in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; exact `Fraction` / integer arithmetic unless noted.

| File | Produces | What it checks |
|---|---|---|
| `src/cover_theorem.py` → `logs/cover_theorem.log`, `tables/cover_sharp.csv` | exact Fractions | box-erosion geometry; exhaustive tail dominance d=1 (`255/1023/4095` subsets), d=2 (`262143` subsets); random d=3/4; tail-sum identity; exhaustive weighted singleton-max d=1; sharp `C_sec^(1)(n',4,rho)` table |
| `src/hidden_island_v7.py` → `logs/hidden_island_v7.log` | exact Fractions | 2-link v7 hidden island: exact enumeration across d,L,n and rho; `Q0=Q1`, `C_sec_req=n'`; full finite-state enumeration d=1 L=5 n=2; universal ceiling proof |
| `src/ld_sep.py` → `logs/ld_sep.log` | exact Fractions | single-link vs coherent all-layer `(LD)` ratios `1/(2|S|)` vs `1/2`; exact `|S_r|=G_r` table (d=4) |
| `src/const_opt.py` (a.k.a. `aspect_opt.py`) → `logs/aspect_opt.log`, `tables/aspect_opt.csv` | exact Fractions + 30-digit sqrt intervals | aspect factors `kappa^4`, minimal `(2+8/n')^4`, `rho=xi` `B_dir` table, H2 `E,K,N0`, report consistency comparison |
| `src/rstation_finite.py` → `logs/rstation_finite.log` | exact `Q(i)` Fractions + exact integer PSD | corner inequality random/equality/negative control; pi-flux `B^TB` exact `d=2,3`, staggered `d=4`; forced-Hessian algebra and thresholds |
| `src/rsf.py` | stdlib copy runner | identical to `rstation_finite.py` (kept because shell filename tools were flaky) |
| `src/extract_rstation.py` → `tables/rstation_p2_text.txt`, `rstation_p11_text.txt` | text extraction of read-only raw HTML | provenance/audit of quoted external statements (untrusted data) |
| `src/explore_*.py` | exploratory only | earlier random searches used to locate the singleton-max and hidden-island phenomena; not load-bearing |

Run from `the working archive`:
`python3 src/cover_theorem.py; python3 src/hidden_island_v7.py; python3 src/ld_sep.py; python3 src/const_opt.py; python3 src/rsf.py`.

---

## 8. Open / blockers (honest wall)

1. **Actual Wilson `(LD)` for `r>=1`** remains `OPEN`. Lemma 4.2 gives an abstract result; the actual Wilson all-order Hilbert-module / depth-ordered contraction is still missing.
2. **Actual Wilson `(SC)`** remains `OPEN`/false without quantitative mixing. The new hidden-island law saturates `C_sec_req=n'` in the exact v7 geometry; product coarse laws have sharp constant `C_sec^(1)(n',d,rho)` by Theorem 2.1, but Wilson coarse laws are not product.
3. **`(X_avg)` p=1 and `(BL)` for 4D SU(2) Wilson at `beta_W>0` / tuned tower** remain `OPEN`; no breakthrough claim is made.
4. **External rStation #2/#11** remain `CLAIMED` unrefereed comparators with no explicit licence; their finite identities were reproduced, but their analytic strong-coupling theorems were not independently re-proved and they are strictly inside the internal strong-coupling window.
5. **No the public repository edits**; public submission made through `the release process/submit_public.py --wave report --slot report` only. Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.

**External credit summary:** report global survey (read-only); rStation #2/#11 (cite only, URLs above, unrefereed/AI-generated, no explicit licence, `CLAIMED`); internal lineage report `XAVG_DIRECT`, report/094/095/096/098/099/100. No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
