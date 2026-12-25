# earlier report - Actual-Wilson `(H2)_diag`: exact finite-tower theorem, corrected single-link constants, and the uniform tower-radius obstruction

## Integrator card

- **Exact claims / labels:**
  1. **Exact `beta_W=0` dyadic `(H2)_diag` theorem (`PROVED`, actual 4D SU(2) Wilson at `beta_W=0`, all legal dyadic towers).** Product Haar is fixed by every straight-path block pushforward. On every rung `j` with fine cube `n_j=2^j n_0>=4`, the gauge-invariant split inequality holds with `C_{A,j}=n_j/(n_j+2)<1`, `C_{B,j}=1`; hence `(H2)_diag` holds with `C_A=1`, `Gamma=1` (all `k`, all legal `L_0,n_0`). Full-space H2 at `beta_W=0` holds at `C_A=C_B=1`.
  2. **Finite-tower small-coupling actual-Wilson `(H2)_diag` (`PROVED`, actual 4D SU(2) Wilson).** For every fixed finite legal tower of depth `k` (finest torus, cube sizes, `n_0,L_0,k` fixed), there is `beta_1(k,L_0,n_0)>0` such that for `0<beta_W<beta_1`: every rung satisfies the gauge-invariant split inequality with `C_A=1`, `C_B=2`, and the full-space split inequality with `C_A=2`, `C_B=2`. Hence actual-Wilson gauge-invariant `(H2)_diag` holds with `C_A=1`, `Gamma=2^k` (full space with `C_A=2`, `Gamma=2^k`) on every fixed finite tower for sufficiently small positive coupling. Uniformity in tower depth `k` is not claimed.
  3. **Bounded-density radius obstruction (`PROVED`, explicit constant).** For `w_beta=Z^{-1}exp((beta_W/2)sum_p chi_{1/2}(U_p))` (`chi_{1/2} in [-2,2]`) on a torus of side `M`, the number of plaquettes is `N_p=6M^4`, and `1<=Z<=e^{beta_W N_p}`, giving `e^{-2beta_W N_p}<=rho_beta<=e^{beta_W N_p}` and `||rho_beta-1||_infty<=e^{2beta_W N_p}-1`. Every blocked law has density `E_Haar[rho_beta|sigma(c^j)]` with the same bound. Along a dyadic tower of depth `k` with `M_k=2^{k+1}L_0`, `N_p=96*16^k L_0^4`; keeping the bounded-density perturbation below any fixed `delta>0` forces `beta_W<=log(1+delta)/(192*16^k L_0^4)`. Thus the bounded-density continuity route cannot produce a positive tower-uniform small-coupling radius.
  4. **Inherited-constant audit (`PROVED` exact arithmetic / erratum).** The displayed single-link Rayleigh coefficient `3/(4n'^4)` in earlier report is a non-sharp upper bound; the exact fixed-trial coefficient is `3/(16 n')` (incidence count `3n'^3` only-`e`-inside cubes/hyperplanes; `earlier report`). The optimized eigenvalue coefficient is `3/(8n')` (`earlier report`); `earlier report`'s wording "sharp identity / strongest lower bound `1+3beta_W^2/(16n')`" is inaccurate for the optimized eigenvalue floor, while the fixed-trial quotient and the optimized eigenvalue are distinct exact quantities (as adjudicated in the report ledger). earlier report's strict separation conclusion survives.
  5. **Exact remaining failing lemma (`OPEN`).** Actual-Wilson `(H2)` for all `beta_W>0`/all tori and tower-uniform `(H2)_diag` remain `OPEN`. The precise missing input is a tower-uniform split estimate with summable `C_B`-excess at every intermediate blocked law, uniform in tower depth and coupling range; neither the bounded-density small-coupling route (radius decays like `16^{-k}`) nor the Wilson-only strong-coupling top-step bound (`C_B-1=O(beta_W)` scale-independent) supplies it.
- **Scope:** actual 4D SU(2) Wilson lattice measure on finite periodic tori, finite-volume small coupling and exact `beta_W=0`; no all-beta proof, no continuum/Clay/mass-gap claim. No finite-group/2D toy is used as an actual-Wilson theorem.
- **Constants:** `C_{A,j}=n_j/(n_j+2)` (`n_j=2^j n_0`, values `2/3,4/6,8/9,...`); `Beta=0` tower `C_A=1,Gamma=1`; finite-tower `(C_A,C_B,Gamma)=(1,2,2^k)` gauge-invariant and `(2,2,2^k)` full-space; `N_p=6M^4`; `||rho-1||_infty<=e^{2beta_W N_p}-1`; `N_p^{(k)}=96*16^k L_0^4`; single-link trial coefficient `3/(16n')`; optimized eigenvalue coefficient `3/(8n')`; superseded `3/(4n'^4)`; pair-star `(1+1/(2n'-1))/(64n'^2)`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib; exact integers/Fractions; `PASS=247 FAIL=0`).
- **One-line public summary:** Every fixed finite dyadic tower of the actual 4D SU(2) Wilson measure satisfies `(H2)_diag` at zero coupling exactly and at sufficiently small positive coupling, while the bounded-density radius shrinks like `16^{-k}` and leaves the tower-uniform all-coupling target precisely isolated.
- **Opening exploited:** earlier report fixed-torus small-beta theorem and its all-rung uniform failing lemma; earlier report optimized `lambda_min^perp` expansion; earlier report trial coefficient and single-link incidence count; report ledger update (small-coupling fixed torus done; attack all-beta/all-tori or isolate exact failing tower lemma).
- **Ledger item moved:** C08-L1 - actual-Wilson `(H2)_diag`: moved from only fixed-torus single-rung small-beta PROVED to (i) exact all-tower `beta_W=0` theorem, (ii) finite-tower positive-beta small-coupling theorem on both gauge-invariant and full space with explicit constants, and (iii) precise uniform-in-tower radius obstruction / failing lemma; all-beta/all-tori/uniform remaining `OPEN`.

---

## 1. Setting and inherited objects

Use the conventions of earlier report/earlier report. Let `Lambda_M=(Z/MZ)^4`, `M=2L`, straight-path block map `c_{y,mu}(U)=U_{2y,mu}U_{2y+e_mu,mu}` (`b=2`). Fine cube side `n'=2n>=4`, coarse cube `n`, legal torus `L>=2n+4`, `M=2L`. For a gauge-invariant fine law `mu'` on `G^{E'}` (`G=SU(2)`), `mu^c=c_*mu'`, `U F=F o c`, `Q=UU^*`, `P=I-Q`, `L'=n'^{-4}sum_x(I-P'_x)`, `L_c=n^{-4}sum_y(I-Q_y^c)`, `T_c=U L_c U^*`, `A'=L^2(mu')^{G^{V'}}`.

Gauge-invariant H2 (`S(n',n;C_A,C_B)`) is `L' >= C_A^{-1}P + C_B^{-1}T_c` on mean-zero `A'`; full-space H2 is the same on all mean-zero `L^2(mu')`. The Wilson measure is
```
dmu_beta(U) = Z(beta)^{-1} exp((beta_W/2) sum_p chi_{1/2}(U_p)) dHaar(U),
```
with `chi_{1/2}(U)=Tr U in [-2,2]` (so exponent per plaquette lies in `[-beta_W,beta_W]`). At `beta_W=0`, `mu_0` is product Haar.

A dyadic tower of depth `k` is a finite sequence of straight-path block pushforwards `mu^{(0)}=mu_beta`, `mu^{(j+1)}=c_*mu^{(j)}` (`j=0,...,k-1`) on a fixed legal finest torus, with rung `j` comparing cube side `n_j=2^j n_0` to its half `n_{j-1}`. The split inequality at rung `j` is `S(n_j,n_{j-1};C_{A,j},C_{B,j})` for the level-`j` law. `(H2)_diag` with constants `(C_A,Gamma)` means `C_{A,j}<=C_A` for all `j` and `prod_{i=j}^k C_{B,i}<=Gamma` uniformly in `j,k`.

## 2. Theorem 1 - exact `beta_W=0` dyadic `(H2)_diag` (`PROVED`)

**Theorem 1.** For every legal dyadic tower (`n_0>=2`, even `L_0>=2n_0+4`, any depth `k>=1`), the actual Wilson measure at `beta_W=0` satisfies:
1. at every rung `j`, the gauge-invariant split inequality holds with `C_{A,j}=n_j/(n_j+2)<1` and `C_{B,j}=1`;
2. `(H2)_diag` holds with `C_A=1` and `Gamma=1`;
3. full-space H2 at every rung holds with `C_A=C_B=1`.

*Proof.* Product Haar is the unique invariant probability measure on a compact product group; `c` is a surjective group homomorphism, hence `c_*Haar=Haar` and every iterated block pushforward `mu^{(j)}` at `beta_W=0` is product Haar on its torus. At product Haar earlier report Theorem 2 (proof of the `beta_W=0` gaps) gives `L'=T_c` on the coarse-measurable Range `U` for gauge-invariant modes and `L'>=(1+2/n')I` on `H_perp`; hence on `A'`:
```
L' >= (n'/(n'+2))^{-1} P + 1^{-1} T_c .
```
Indeed on `H_perp`, `P=I`, `T_c=0`, and `L'>=(1+2/n')I=(n'+2)/n' I`; on `U A'^c` gauge-invariant mean-zero, `P=0` and `L'>=T_c`. This is the exact rational value `C_A^{min,gi}(0)=n'/(n'+2)` (`n'>=4` gives `<=2/3<1`). At rung `j`, `C_{A,j}=n_j/(n_j+2)` increases to `1` from below, so `sup_j C_{A,j}=n_k/(n_k+2)<1<=1`; `C_{B,j}=1` gives product `Gamma=1`. For full space, the four blocks of earlier report Theorem 1 satisfy at product Haar `L'>=(1+2/n')I` on `H_perp`, `L'>=T_c` on Range `U`, `L'>=T_c>=I` on `W`, and `L'>=I` on `K_g`; hence `C_A=C_B=1` is feasible (all inequalities hold, with equality possible on `K_g`/`W`). QED.

## 3. Theorem 2 - finite-tower positive-coupling `(H2)_diag` (`PROVED`)

**Theorem 2.** Fix any finite legal dyadic tower: depth `k`, initial cube `n_0>=2`, even `L_0>=2n_0+4`, finest torus side `M_k=2^{k+1}L_0`. Then there exists `beta_1(k,L_0,n_0)>0` such that for every `0<=beta_W<beta_1`:
1. every rung `j=1,...,k` satisfies the gauge-invariant split inequality with `C_A=1, C_B=2`; consequently gauge-invariant `(H2)_diag` holds with `C_A=1`, `Gamma=2^k`;
2. every rung satisfies the full-space split inequality with `C_A=2, C_B=2`; consequently full-space `(H2)_diag` holds with `C_A=2`, `Gamma=2^k`.

*Proof.* (a) **Strict `beta_W=0` gaps at these constants.** Gauge-invariant: on `A'=U A'^c_0 oplus H_perp`, at `beta_W=0`, `H_perp` gives `(1+2/n')-1/C_A = 2/n'>0` at `C_A=1`; `U A'^c_0` gives `(1-1/2)T_c >= (1/2)(1+2/n)I>0`. This is earlier report's `beta_W=0` gauge-invariant formula with `C_A=1`, `C_B=2`. Full-space: earlier report's explicit full-space `beta_W=0` gap at `C_A=C_B=2` is
```
eps_2 = min(1+2/n' - 1/2, (1-1/2)(1+2/n), 1-1/2, 1-1/2) = min(1/2+2/n', (1+2/n)/2)>0.
```
(b) **Continuity of every blocked law.** For `rho_beta=dmu_beta/dHaar`, `rho_beta -> 1` in `L^infty` as `beta_W->0` on the finite torus. For each `j`, `c_*^j` is a surjective equivariant homomorphism and `c_*^j Haar=Haar`, so
```
dmu^{(j)}/dHaar = E_Haar[rho_beta | sigma(c^j)] =: rho_beta^{(j)}
```
and conditional expectation is an `L^infty` contraction: `||rho_beta^{(j)}-1||_infty <= ||rho_beta-1||_infty -> 0`. Repeating the bounded-density conjugation argument of earlier report Theorem 2 (with `rho_beta^{(j)}` in place of `rho_beta` on the level-`j` lattice) gives operator-norm convergence of each fine/coarse cube conditional expectation and of `L'_j`, `T_{c,j}` to their `beta_W=0` values. There are finitely many rungs `j=1,...,k` and finitely many cubes; each rung's positive gap from (a) persists for `beta_W<beta_1^{(j)}`. Set `beta_1=min_j beta_1^{(j)}>0`. Since `C_B=2` is uniform, `prod_{i=j}^k 2 = 2^{k-j+1} <= 2^k=:Gamma` for all `j`. QED.

*Finite-volume caveat.* The theorem is a statement about each fixed finite tower: `beta_1` may depend on `k,L_0,n_0`. It does not assert a uniform `beta_1>0` across `k` nor any result for the tuned weak-coupling regime.

## 4. Bounded-density radius - explicit constants and tower non-uniformity (`PROVED`)

Let `M` be the finest torus side, `N_p` the number of unit plaquettes. Each site carries `binom(4,2)=6` positively oriented plaquettes, so `N_p=6M^4`. With `S=(beta_W/2)sum_p chi_{1/2}(U_p)`, `chi_{1/2} in [-2,2]`, one has `|S|<=beta_W N_p`. By Jensen `Z=E_0[e^S]>=1`, and trivially `Z<=e^{beta_W N_p}`. Hence
```
rho_beta = e^S/Z in [e^{-2beta_W N_p}, e^{beta_W N_p}],
   ||rho_beta-1||_infty <= e^{2beta_W N_p}-1,
   ||sqrt(rho_beta)-1||_infty <= e^{beta_W N_p}-1.
```
The same bound holds for every blocked density `rho_beta^{(j)}` by the conditional-expectation contraction. Along the dyadic tower of Theorem 2, `M_k=2L_k=2^{k+1}L_0`, so
```
N_p^{(k)} = 6 M_k^4 = 96*16^k L_0^4,  N_p^{(k)}/N_p^{(k-1)}=16.
```
If a bounded-density argument requires `||rho_beta-1||_infty <= delta` (with `delta>0` fixed, e.g. `delta` small compared with the smallest `beta_W=0` gap), then necessarily
```
beta_W <= log(1+delta)/(2 N_p^{(k)}) = log(1+delta)/(192*16^k L_0^4).
```
This is the exact quantitative reason the `L^infty`-density conjugation method cannot prove a tower-uniform small-coupling `(H2)_diag`: its sufficient radius decays like `16^{-k}` in the tower depth and like `L_0^{-4}` in the aspect. This is a route obstruction, not a no-go for actual-Wilson `(H2)_diag` itself.

## 5. Inherited-claim audit and exact constants

1. **Single-link coefficient (erratum to earlier report).** For `f=a_0(U_e)=1/2 Re Tr U_e`, `E_0[f^2]=1/4`. A plaquette contributes to `P'_x f` at first order in `beta_W` only when `e` is the unique link of the plaquette inside cube `V_x`. Brute-force exact enumeration over all `n'^4` anchors containing `e` gives `3 n'^3` such incidences (`24,81,192` for `n'=2,3,4`). Each contributes `E[(1/4 a_0(A))^2]=1/64` to `||P'_x f||^2`, hence
```
<R_beta f,f>/||f||^2 = 1 - (3 n'^3/n'^4)(1/16) beta_W^2 + O(beta_W^3)
                      = 1 - 3 beta_W^2/(16 n') + O(beta_W^3).
```
earlier report's displayed `3 beta_W^2/(4n'^4)` (and its old source) is not the asymptotic equality: since `3/(16n') / (3/(4n'^4)) = n'^3/4 >= 2` for `n'>=2`, it is a weaker non-sharp upper bound on the trial quotient. The qualitative conclusion `<1` and the strict separation `C_A^{min,gi}<1<...` survive.
2. **Trial vs optimized eigenvalue.** earlier report's variational minimization gives the optimized complement eigenvalue `lambda_min^perp=1 - 3 beta_W^2/(8n') + O(beta_W^4)` and `1/lambda_min^perp=1+3 beta_W^2/(8n')+O(beta_W^4)`, exactly twice the fixed single-link trial coefficient `3/(16n')`. `earlier report`'s "sharp identity / strongest lower bound `1+3beta_W^2/(16n')`" is accurate only for the fixed single-link trial; the optimized floor is stronger. The pair-star coefficient `(1+1/(2n'-1))/(64n'^2)` is strictly smaller than `3/(8n')` for every `n'>=2`, confirming single-star dominance.
3. **Full-space reduction.** The four-block criterion `A'^perp=W oplus K_g` with coupled `W-K_g` Schur condition (earlier report/152) is used as inherited; the old two-block floor `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)` is not used. Only the `K_g` single-link/optimized spectral floor statements are quoted with their correct scope.
4. **Small-coupling fixed torus (earlier report Theorem 2).** The `beta_W=0` gaps, the bounded-density operator-norm continuity proof, and the existence of `beta_1>0` for each fixed legal torus are correct; the only constant erratum is the single-link coefficient above. Our Theorem 2 extends the same mechanism from one rung/fixed torus to every fixed finite tower, and gives the explicit `L^infty` bound controlling the radius.

## 6. Exact failing lemma for `C08-L1` (`OPEN`)

The remaining target is: **actual-Wilson `(H2)` for all `beta_W>0` and all legal tori, and `(H2)_diag` with constants uniform in tower depth/coupling range**. In the shortest proof chain (compression + per-rung split + dyadic product) the exact failing input is:

> **Uniform tower split lemma (`OPEN`).** There exist constants `0<C_A<infty`, `Gamma<infty` and `beta_*` such that for every legal dyadic tower (`k,L_0,n_0`) and every coupling range of interest there are `C_{B,j}=1+delta_j` with `sum_j delta_j<log Gamma`, `C_{A,j}<=C_A`, and
> `S(n_j,n_{j-1};C_{A,j},C_{B,j})` holds for every intermediate law `mu^{(j)}`, `j=1,...,k`.

What is proved: Theorem 1 (`beta_W=0`, all towers, `C_A=1,Gamma=1`); Theorem 2 (each fixed finite tower, some `beta_1(k)>0`, `C_A=1,Gamma=2^k` gi and `C_A=2,Gamma=2^k` full); earlier report fixed-torus single-rung small-beta; top-step Wilson strong-coupling (`C_A,C_B=1+O(beta_W)`, scale-independent, non-summable and not for intermediate laws). What is missing: a tower-uniform `beta_1>0` or a weak-coupling mechanism controlling intermediate blocked laws. The bounded-density route's radius `<= log(1+delta)/(192*16^k L_0^4)` formally obstructs only that route; it does not refute `(H2)_diag`. The constrained pure-link layered counterexamples (`C_A=infinity`) remain outside actual Wilson and do not transfer.

## 7. Reproducible checks

`checks.py` (pure stdlib; exact `Fraction`/integers) verifies, with `PASS=247 FAIL=0` (see `checks.log`):
- **A:** brute-force 4D only-`e`-inside plaquette incidence counts `3n'^3` for `n'=2,3,4`; exact ordering `3/(4n'^4) < 3/(16n') < 3/(8n')` and ratios `n'^3/4` for `n'=2..32`; pair-channel dominance `3/(8n') > (1+1/(2n'-1))/(64n'^2)`.
- **B:** legal dyadic tower tables for `(n_0,L_0)=(2,8),(3,10),(2,16),(4,12)` and `k=1,2,4,8,12`: `C_{A,j}=n_j/(n_j+2)<1`, monotone in `j`, `C_{B,j}=1`, `Gamma=1`, `C_A=1` feasible, legal torus geometry.
- **C:** plaquette counts `N_p=6M^4` for `M=4,8,16,32`; exact `N_p(j)=96*16^j L_0^4` and ratio `16` per tower level; radius bound `log(2)/(192*16^j L_0^4)` for `L_0=8,10,16`, `j=1,4,8,12`.
- **D:** finite-tower product bookkeeping `(1+1/k)^k<=3` for `k=1..32`, `Gamma=2^k` finite.
- **E:** inherited coefficient ordering and positivity across `n'=2..32`.

*Reproduce from `the working archive report/`:* `python3 checks.py > checks.log` (exit 0).

## 8. Ledger status and credits

- **C08-L1:** moved - `(H2)_diag` at `beta_W=0` is now `PROVED` exactly for all dyadic towers; every fixed finite tower is `PROVED` at sufficiently small positive coupling on both gauge-invariant and full space with explicit constants; the tower-uniform radius obstruction and exact uniform split failing lemma are isolated with explicit constants. All-beta/all-tori `(H2)` and tower-uniform `(H2)_diag` remain `OPEN`.
- **Internal read-only credits:** earlier report (fixed-torus small-beta theorem, four-block reduction, failing lemma), earlier report (optimized `lambda_min^perp` expansion), earlier report (single-link incidence/coefficient audit), earlier report/earlier report (adjudicated ledger constants), earlier report/earlier report/earlier report (inherited compression/product-Haar baselines). No external material copied; no unlicensed source used; no toy or finite-group result is claimed as actual 4D SU(2) Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
