# report - Opening 24: Lindeberg/cumulant boundary budget (E3 Exploit-Computation)

**Slot:** report (E3 Exploit-Computation, Opening 24) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact rational weak-coupling series for the SU(2) single-plaquette Wilson law (`PROVED` formal series; independent of quadrature).** With `s=1/beta`, in Lie coordinates `theta` (`alpha=|theta|/2`),
   \[
   \frac{\kappa_4^{1111}}{\sigma^4}
   =s+\frac65 s^2+\frac{533}{360}s^3+\frac{3421}{2700}s^4-\frac{227567}{86400}s^5+\cdots,
   \tag{0.1}
   \]
   \[
   D(p_\beta\|g_\beta)
   =\frac{5}{48}s^2+\frac{53}{432}s^3+\frac{1261}{17280}s^4-\frac{10859}{51840}s^5-\frac{896681}{604800}s^6+\cdots,
   \tag{0.2}
   \]
   confirming report's exact `5/48` as the leading Gaussian-KL coefficient. For the variance- and fourth-cumulant-matched positive surrogate `q4=g(1+gamma4 h4)` of report, the exact series is
   \[
   D(p_\beta\|q_4)
   =\frac{679}{1280}s^4-\frac{1219}{288}s^5+\frac{29220641}{255150}s^6
   -\frac{457025024951}{130636800}s^7+\cdots,
   \tag{0.3}
   \]
   with exact asymptotic coefficient **`679/1280 = 0.53046875`**. **Audit correction:** report's quoted asymptotic `0.5220` is not the true coefficient; its `beta=1000` table entry `beta^4 D=0.522038` suffers double-precision cancellation (`D~5.3e-13`). Its `beta=200` entry `0.511802` agrees with the formal series `0.51180204` to 6 digits; `beta=100` `0.497049` agrees with the optimally truncated series `~0.4973`.

2. **`PROVED` generalized exact product-measure diagonalization (site-dependent rational probabilities).** For `N=2m` binary sites, blocks `{2y,2y+1}`, arbitrary rational `t_i=2p_i-1`, `m_y=t_{2y}t_{2y+1}`, the forms `A,B,C` are diagonal in the product centered basis `psi_S=prod_{i in S}(X_i-t_i)/sqrt(1-t_i^2)` with exact eigenvalues
   \[
   a_S=1-\lambda_S^2,\qquad b_S=\lambda_S^2\,\rho_{T(S)},\qquad c_S=\gamma_S,
   \tag{0.4}
   \]
   where
   \[
   u_{y,i}=\frac{t_{1-i}^2(1-t_i^2)}{1-m_y^2},\quad
   v_y=\frac{(1-t_{2y}^2)(1-t_{2y+1}^2)}{1-m_y^2},\quad
   \lambda_S^2=\prod_{y\in T(S)}\lambda_{y,S}^2,
   \]
   with `lambda_{y,S}^2=u_{y,i}` for a single occupied site, `v_y` for both. This extends report Theorem 1.1 (which is the `t_i=t` specialization) to **localized/boundary-supported tilts**. Brute-force exact `Fraction` verification over all `2^N` states for `N=4` (two distinct rational `t` vectors, `15/15` nonempty subsets each; `30/30` exact triples) passes; `product_toy.py [2]` reproduces **all 30 exact entries** of report's table for `tau=4/5,3/5,15/17`, `N=8,12,16`.

3. **`PROVED` localization invariance vs global tilt in the exact product toy.** In the same toy (`n=2`), if at least one block is Haar (`t=0`), then `C_A^{min}=N/(2n)` exactly: a single site in a Haar block attains `a_S=1`, `c_S=2n/N`, while every nonempty `S` has `a_S<=1` and `c_S>=2n/N`. Hence:
   - **localized tilts** (1 site, 1 block = 2 sites, or 2 blocks = 4 sites at `p=2/3`, rest Haar) keep `C_A^{min}/C_A^{min}(Haar)=1` for `N=8,12,16`;
   - **global** uniform tilt `p=2/3` gives ratio `1/(1+t^2)=9/10` exactly, independent of `N`;
   - `C_B^{min}` at `1.1 C_A^{min}`: Haar `=1`, 1-block local `=1`, 2-block local `=22/25,10/11,14/15` (`N*(1-C_B)=0.96,1.0909,1.0667`, i.e. **`1-O(1/N)`**), whereas global `=11/10` (and `16/21,144/193` at `1.25 C_A^{min}`);
   - exact density-ratio factor `kappa^3`: local 1-site/1-block/2-block gives `kappa^3=8,64,4096` (support-only, true ratio `1`); global gives `kappa^3=2^{3N}` (`1.68e7, 6.87e10, 2.81e14` for `N=8,12,16`) against true ratio `9/10`. This is an exact rational separation of **boundary/local vs global density-ratio budgets**.

4. **`PROVED` arithmetic / audits of inherited Opening-24 numbers.**
   - **4D boundary counts:** `b_4(n)=((2n+1)^4-(2n-1)^4)/(2n)^4 = 8/n'+8/n'^3` exact for all `n`; the boundary-cut constant in report(d) satisfies `C_d=12-6/n'+12/n'^2-1/n'^3 <=12` at `d=4` (values `95/8, 719/64, 2447/216, ...`; limit `12`). Note `b_4(1)=5, b_4(2)=17/8, b_4(4)=65/64` exceed `1`: `b_4` is an anchor-count ratio per block (`n'^4`), not a literal probability/“fraction” for small `n`; asymptotically `~8/n'`. Brute-force 4D count at `n=2`: `P_int=24=6n^2(n-1)^2`, `P_touch=216=6n^2(n+1)^2`; hence `P_bdry=24n^3`.
   - **Dyadic sums:** with `beta_j=c_tune*j`, `c_tune=11 ln2/(3 pi^2)=0.257511806833`, `c0=4/c_tune=15.533268354532`, `n_j=2^{j+1}` (`n_{j-1}=2^j`): `sum_j g_j^2 b_4(n_{j-1})=c0(4 ln2+ln(8/7))=45.1415436` (matches report `<45.14156`); `sum_j g_j^2/n_{j-1}=c0 ln2=10.76684116` - **report/177/181 quote `5.3834206`, exactly half** under the explicit `n_j=2^{j+1}` convention of report/177; flag this as a convention/factor-2 inconsistency (convergence status unchanged). Exact `sum_{j>=1} n_j^{-1}=1/2`, `sum (1+log n_j)/n_j=1/2+(3/2)ln2=1.53972077`; report's `1`, `2.386294` use `n_{j-1}=2^j` and match `1`, `1+2 ln2`.
   - **4D product boundary-layer model:** all four report rows `n=4,8,32,128` reproduce to printed digits (`B_n/N`, `nB_n/N`, `B_n log(1.1)`, normalized response; `sum_{j=1}^{60}` normalized response `0.552881`).
   - **SU(2) quadrature audit:** independent 512-node Gauss-Legendre reproduces earlier working reports's `sigma^2`, `kappa4/sigma^4`, `D_plaq`, `beta^2 D_plaq` rows at `beta=5,10,20,50,100,1000` to all printed digits; earlier working reports/report `D_plaq` values confirmed (scope: double precision, not interval-certified).
   - **Cumulant matching budget:** along the tower, matching cumulants through any fixed order `m` leaves local residual `~beta_j^{-(m+2)}`; bulk `P_j beta_j^{-(m+2)} ~ 16^j j^{-(m+2)}` diverges for every fixed `m`; raw boundary `B_j beta_j^{-(m+2)} ~ 8^j j^{-(m+2)}` diverges; only the **volume-normalized** boundary budget `(B_j/P_j)D~2^{-j}j^{-(m+2)}` is summable. For `m=2` (`beta^{-4}`, coefficient `679/1280`) partial normalized sums converge (`264.9033` at `j=40`). This is consistent with report/177's structural conclusion, now with exact coefficients.

5. **Operator `BC` / `G0` status for actual 4D SU(2) Wilson: `OPEN` (no proof, no Wilson counterexample here).** The exact product-toy localization invariance and the report boundary-cut algebra do not prove the non-product operators. Conditionally, `(G0)+(XS)+(BC)+(X)` still implies `C_{A,j}<=A_0+K_A g_*^2` and `C_{B,j}<=1+(K_0+K_B g_j^2) delta_{n_{j-1}}` (`delta_n=(1+log n)^p n^{-q}, q>0`), with exact summable arithmetic verified here. The literal global-L-infinity density-ratio route fails at one compact SU(2) plaquette (report: `ess inf r=0`, oscillation `Theta(beta)`), and the non-product patch counterexample/report B-step counterexample survive (report/179/181). No top-tier/a candidate result or Clay claim is made.

---

## 1. Exact cumulant-matching series (`PROVED` formal series)

**Method (`cumulant_exact.py`).** Scale `x=sqrt(beta) alpha` and `u=x^2`. In the radial class-angle variable, the Wilson density is proportional to
\[
\sin^2(\sqrt{s}x)\,\exp\!\left(\frac{\cos(\sqrt{s}x)-1}{s}\right)
=s\,x^2e^{-x^2/2}\exp F(u,s),
\]
where `F=log(sin^2(x sqrt(s))/(x^2 s))+((cos(x sqrt(s))-1)/s+u/2)` is a formal power series in `s` with rational coefficients (`F` starts at `s^1`). Gaussian radial moments satisfy `M(u^k)=(2k-1)!!`; every operation below is exact `fractions.Fraction` at order `s^14`.

**Normalized moments.** `E[alpha^2]=s(3+1/2 s-5/24 s^2-7/8 s^3+...)`, `A=sigma^2=(4/3)E[alpha^2]`, `kappa4=(16/5)E[alpha^4]-(16/3)(E[alpha^2])^2`; gives (0.1).

**KL series (0.2).** Write the Gaussian radial density as `q_g propto x^2 e^{-x^2/2} exp H(u,s)` with `H=u(1/2-2/B)`, `B=A/s`; then `D=M(u e^F(F-H))/M(u e^F)+log M(u e^H)-log M(u e^F)` in the Gaussian moment functional `M`. The leading coefficient is exactly `5/48` (`assert D[2]==5/48` in code), independently confirming report (0.3) without Wick/quadrature.

**Quartic-matched surrogate (0.3).** With `m2_g=E_g[alpha^2]=3A/4`, `z=alpha^2/m2_g=(4/3)u/B`, `h4(z)=z^2-(10/3)z+5/3`, `E_g[z^2 h4]=40/27`, `gamma4=(E_p[z^2]-5/3)/(40/27)=3/8 s+9/20 s^2+533/960 s^3+...`, and `D(p||q4)=D(p||g)-E_p[log(1+gamma4 h4)]`. Exact cancellation gives `D(p||q4)=O(s^4)` with coefficient `679/1280`. The asymptotic series is divergent (coefficients grow factorially), as expected for a Laplace/Edgeworth expansion; evaluations should be truncated at optimal order. This explains report's table: at `beta=200` through `beta=500` the series reproduces the printed values; at `beta=1000` double-precision cancellation in `D~5e-13` produced the low `0.522038`.

---

## 2. Generalized product-measure diagonalization and localization invariance

**Theorem 2.1 (`PROVED`).** Let `mu=otimes_i nu_{p_i}` on `{±1}^N`, `N=2m`, `p_i in (0,1)`, `t_i=2p_i-1`, blocks `B_y={2y,2y+1}`, `c_y=X_{2y}X_{2y+1}`, `m_y=t_{2y}t_{2y+1}`. Let `A,B,C` be as in report §1:
\[
A(f)=\mu(\operatorname{Var}(f\mid c)),\quad
B(f)=\frac1m\sum_y\mu^c((Qf-R_yQf)^2),\quad
C(f)=\frac1N\sum_x\mu((f-P_xf)^2),
\]
with `Qf=E[f|c]`, `R_y` coarse exterior conditioning and `P_x` fine window conditioning. In the orthonormal product basis `psi_S`, all three forms are diagonal with eigenvalues (0.4). **Proof.** On one block `span{1,e_c}` is one-dimensional centered; the projections of `psi_1,psi_2,psi_1psi_2` onto `e_c=(c-m_y)/sqrt(1-m_y^2)` have squared lengths `u_{y,i}`, `u_{y,j}`, `v_y`, summing to `1`. Tensoring blocks gives `||Q psi_S||^2=lambda_S^2`, so `a_S=1-lambda_S^2`. Conditional expectations `P_x,R_y` are coordinate projections in a product basis, hence `(I-P_x)psi_S=psi_S` iff `S cap W_x != empty`, and `(I-R_y)Qpsi_S=lambda_S e_{T(S)}` iff `T(S) cap Y_y != empty`; averaging gives `c_S=gamma_S` and `b_S=lambda_S^2 rho_{T(S)}`. ∎

**Exact verification.** `product_toy.py [1]`: for `N=4,n=1`, `t=(1/3,-1/5,1/7,2/5)` and `(0,0,1/3,1/3)`, direct summation over all `2^4=16` states and exact conditional averages reproduces all `15` nonempty `(a_S,b_S,c_S)` triples in both cases (`30/30`, exact `Fraction` equality).

**Localization invariance (`PROVED`).** If any block `y0` has `p=1/2` (`t=0`), then `u_{y0,i}=0` for single occupancy, so for `S={2y0}` (single site) `lambda_S^2=0`, `a_S=1`, `c_S=2n/N` (`=n'/N`), hence `C_A^{min}>=N/(2n)`. Conversely every nonempty `S` has `a_S=1-lambda_S^2<=1` and `c_S=gamma_S>=2n/N` (a nonempty subset is hit by at least the `2n` windows covering one of its sites), so `C_A^{min}=N/(2n)`. For uniform `t_i=t`, maximizing over single-site subsets gives `a_S=1/(1+t^2)` and `c_S=2n/N`, so `C_A^{min}=N/(1+t^2)/(2n)`; ratio to Haar is `1/(1+t^2)`. ∎

**Exact frontier table (from `product_toy.py`, all reduced `Fraction`s).**

| `N` | law (`n=2`) | `C_A^{min}` | ratio to Haar | `C_B^{min}(1.1 C_A^{min})` | `C_B^{min}(1.25 C_A^{min})` |
|---:|---|---:|---:|---:|---:|
| 8 | Haar | `2` | 1 | `1` | `1` |
| 8 | global `p=2/3` | `9/5` | `9/10` | `11/10` | `16/21` |
| 8 | 1-block local | `2` | 1 | `1` | `1` |
| 8 | 2-block local | `2` | 1 | `22/25` | `20/23` |
| 12 | Haar | `3` | 1 | `1` | `1` |
| 12 | global | `27/10` | `9/10` | `11/10` | `144/193` |
| 12 | 1-block local | `3` | 1 | `1` | `1` |
| 12 | 2-block local | `3` | 1 | `10/11` | `10/11` |
| 16 | Haar | `4` | 1 | `1` | `1` |
| 16 | global | `18/5` | `9/10` | `11/10` | `144/193` |
| 16 | 1-block local | `4` | 1 | `1` | `1` |
| 16 | 2-block local | `4` | 1 | `14/15` | `14/15` |

(`1-site p=2/3` is also exactly `C_A=Haar`, `C_B=1` at both `C_A` choices for `N=8,12,16`.)

**Density-ratio separation (`PROVED` rational arithmetic).** For `p=2/3` vs Haar, per tilted site `r_max/r_min=2` (or `kappa=2` for a single-site binary factor), so `kappa=2^{n_tilt}`, `kappa^3=8^{n_tilt}`. Table: local 1-site/1-block/2-block `kappa^3=8/64/4096` vs true `C_A` ratio `1` (loss factor `8,64,4096`); global `kappa=2^N`, `kappa^3=2^{3N}` vs true ratio `9/10` (loss factors `1.68e7*10/9`, `6.87e10*10/9`, `2.81e14*10/9`). Thus the global `L^infinity` density-ratio transfer is exponentially lossy in volume even when the true optimum shifts only `O(1)`, while a boundary-supported perturbation does not shift `C_A^{min}` at all; its `C_B` cost is `O(1/N)` for a 2-block support (and zero for 1-block at the tested `C_A`), exactly the normalized `delta_n~1/n` boundary-budget scaling.

---

## 3. 4D boundary localization counts and inherited-number audit

**4D boundary fraction and cut constant (`PROVED` elementary).** For a fixed block of `2^d=16` fine sites and a cube of side `n'=2n`, the number of anchor positions `x in Z^4` whose cube intersects the block is `(n'+1)^4`; those containing the whole block is `(n'-1)^4`; the clipping count difference over `n'^4` is
\[
b_4(n)=\frac{(2n+1)^4-(2n-1)^4}{(2n)^4}=\frac{4}{n}+\frac{1}{n^3}=\frac{8}{n'}+\frac{8}{n'^3}.
\]
The report cut constant (`d=4`)
\[
C_d=\frac{(n'+1)^4-(n'-1)^4+n'^4-(n'-1)^4}{n'^3}
=12-\frac{6}{n'}+\frac{12}{n'^2}-\frac{1}{n'^3}\le12.
\]
`audit_inherited.py [A]` verifies both formulas and brute-forces the 4D cube/block plaquette counts at `n=2` (`P_int=24`, `P_touch=216`).

**Audit of inherited Opening-24 numbers (`audit_inherited.py`, `product_toy.py`, `budget_ratios.py`).**

| Item (source) | Inherited | Recomputed here | Verdict |
|---|---|---|---|
| report uniform-tilt table (`p=2/3,3/4,5/8`, `N=8,12,16`) | 30 entries | identical exact fractions | **reproduced 30/30** |
| report `D_plaq` coefficient `5/48` | `5/48` | exact series `D[2]=5/48` | **confirmed** |
| report quartic-surrogate asymptotic `beta^4 D(p\|\|q)` | `0.5220` | `679/1280=0.53046875` | **corrected** (table beta=1000 roundoff; beta=200 matches) |
| earlier working reports `sigma^2,kappa4/sigma^4,D_plaq,beta^2D` at `beta=5..1000` | 6 rows | identical printed digits (512-node Gauss-Legendre) | **reproduced** |
| report `sum g_j^2 b_4(n_{j-1})` | `<45.14156` | `45.1415436147` | **reproduced** |
| report `sum n_{j-1}^{-1}`, `sum (1+log n_{j-1})/n_{j-1}` | `1`, `2.386294` | `1`, `1+2 ln2=2.386294` (with `n_{j-1}=2^j`) | **reproduced** |
| report/177/181 `sum g_j^2/n_{j-1}` | `5.3834206` | `c0 ln2=10.76684116` with `n_{j-1}=2^j` | **factor-2 mismatch** (quoted value is half; convergence unchanged) |
| report `C_d<=12`, earlier working reports `b_4` | `<=12`, formula | exact closed forms above | **proved/reproduced** |
| report exact product boundary-layer rows `n=4,8,32,128` | table | identical to printed digits; `sum=0.552881` | **reproduced** |
| report tuning table (`P_j D_plaq`, `B_j D_plaq`, normalized) | table/sums | `j=10,15,20` match printed digits; small-`beta` rows differ only by truncated Gaussian radial tail in our independent quadrature | **qualitative divergence confirmed** |
| report/181 `5.383421` boundary-form sum | `5.383421` | same half-convention value | flag as above |

**Boundary vs bulk vs normalized cumulant-matched budgets (`PROVED` arithmetic).** With any fixed local matching order `m` leaving `D_local ~ c_m beta^{-(m+2)}`, along `beta_j=c_tune j`, `n_j=2^{j+1}`:
- bulk sum `sum_j P_j beta_j^{-(m+2)} ~ sum_j 16^j j^{-(m+2)} = infinity` for every finite `m`;
- raw boundary sum `sum_j B_j beta_j^{-(m+2)} ~ sum_j 8^j j^{-(m+2)} = infinity` for every finite `m`;
- volume-normalized boundary sum `sum_j (B_j/P_j) beta_j^{-(m+2)} ~ sum_j 2^{-j} j^{-(m+2)} < infinity` (e.g. for `m=2` with exact `c_4=679/1280`, partial sum through `j=40` is `264.9033`).

Thus local cumulant matching is genuinely useful (`beta^{-2} -> beta^{-4}` locally) but cannot repair either global or raw-boundary density-ratio budgets; only operator-normalized `(BC)/(G0)`-type budgets of the `delta_n` form survive.

---

## 4. Operator BC/G0 conditional architecture and remaining `OPEN` inputs

Nothing in the exact product toy or single-plaquette series proves a non-product Wilson estimate. The surviving conditional chain (quoted/reconciled from report, report, report/177/178/179/180/181) is:

1. **Exact identity (arbitrary measure, `PROVED`):** `D_n(f)=C_{n'}(f)-A(f)-B_n(Qf)=Delta_B(Qf)-Delta_C(f)`; first variation `R_{1,1}=dot C-dot A-dot B`. Fixed-local cancellation under `Delta_B(Qf)-Delta_C(f)->0` only (`PROVED` fixed-local); uniform over active frontier extremizers is `(BC)` (`OPEN`).
2. **Literal global density-ratio transfer is obstructed for Wilson (`PROVED`/`COUNTEREXAMPLE`):** single-plaquette compact support gives `ess inf r=0` and `osc log r=Theta(beta)`; `B_1 <= (M^2/m) B_0` fails (4-atom counterexample; corrected transfer of report `(0.2)-(0.4)` with improved `m,M` constants), and product 1D toy shows `kappa^3` loss `2^{3N}` vs true `9/10` and localized ratio `1`.
3. **Boundary-localized product identities (`PROVED` toy):** report single-block trial bulk cancellation; our Theorem 2.1/site-dependent diagonalization and localization invariance (`C_A^{min}` exactly unchanged under a local tilt leaving one Haar block; 2-block `1-C_B=O(1/N)`), `1D` exact; `4D` boundary fraction `8/n'+8/n'^3`, `C_d<=12`. These are testbeds, not actual-Wilson `(BC)`/`(G0)`.
4. **Still `OPEN` for actual 4D SU(2) Wilson:** all-chaos Gaussian baseline `(G0)` with uniform `C_A^0` and summable `C_B^0-1` (straight-path free Maxwell has `C_A^{min}~L^2`; cube-average baseline unproved all-chaos); `(XS)` relative bounds; uniform boundary-source bound `(BC)` on scale-dependent extremizers at bounded aspect ratio; intermediate non-Wilson laws (patch latent-mode counterexample `R_patch=1.0305626106>1`, exact `1472/1457`); compact holonomies/Gribov sectors; and the `L`-uniform `(BC_K)`/`(Loc)` obstructions (earlier working reports). The exact summability arithmetic for `delta_n=(1+log n)^p n^{-q}, q>0` is confirmed (`sum n_j^{-1}=1/2`, `sum(1+log n_j)/n_j=1.53972077`, `sum 2^{-j/2}=1.70710678` for `q=1/2`); adding such a term to `C_{B,j}-1` or `3 log kappa_j` is summable, whereas any `c/j` or `c log n/n` term is not.

**No Wilson proof or top-tier/a breakthrough claim is made; Clay problem remains `OPEN`.**

---

## 5. Files and reproducibility

All in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib, no third-party packages.

- `REPORT.md` - this report.
- `cumulant_exact.py` → `cumulant_exact_output.txt` - exact `Fraction` weak-coupling series for SU(2) moments, `kappa4/sigma^4`, `D(p||g)`, `gamma4`, and quartic-matched `D(p||q4)` to `s^14`; verifies `5/48` and `679/1280`, evaluates against report table.
- `product_toy.py` → `product_toy_output.txt` - brute-force validation of generalized site-dependent product diagonalization (`30/30` exact triples on `N=4`), exact reproduction of report table, new global-vs-localized tilt frontiers for `N=8,12,16`.
- `audit_inherited.py` → `audit_inherited_output.txt` - 4D boundary/geometry counts, `C_d`, tuning constants and dyadic sums, 4D boundary-layer model, 512-node Gauss-Legendre single-plaquette table.
- `budget_ratios.py` → `budget_ratios_output.txt` - localization-invariance/global-ratio table, exact `kappa^3` loss factors, exact `C_B` table, tuning budget rows/sums, matched-cumulant budgets.

Reproduce (each script exits `0`, deterministic):
```sh
cd [redacted]/yang-mills/the working archive
python3 cumulant_exact.py > cumulant_exact_output.txt
python3 product_toy.py > product_toy_output.txt
python3 audit_inherited.py > audit_inherited_output.txt
python3 budget_ratios.py > budget_ratios_output.txt
```

**Limits.** All exact results are finite product-measure/toy statements or formal weak-coupling series; quadrature values are double precision, not interval-certified. The generalized product theorem is a 1D/block-product finite toy, not 4D gauge theory; the 4D boundary fraction/cut constant are combinatorial identities. Actual 4D SU(2) `(BC)`, `(G0)`, `(H2)_diag` remain `OPEN`.

---

## 6. Sources and credits

- Internal: report/174/175/176/177/178/179/180/181 (Opening 20); report `H2_LINDEBERG`; report `H2_NONGAUSSIAN_RG`; report external survey; report/291/294 referee/route-map reports. Independent reproduction/audit here; corrections flagged above.
- External survey sources (credit only, not used as proof inputs): Shoal `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; unlicensed, no files copied); rStation AI preprints (AI-generated, no explicit licence; Dobrushin/LSI/purity estimates cited as claimed comparators only); `shoal`/external verification protocol references as listed in `the working archive`; don't overclaim external fixed-spacing/AI-generated results as 4D SU(2) Wilson theorems.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
