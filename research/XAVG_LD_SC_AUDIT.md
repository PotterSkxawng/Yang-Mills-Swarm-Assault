# report - E3 Exploit-Computation: Opening 16 (Direct `X_avg` via `(LD)+(SC)`)

**Slot:** report · **Wave:** report · **Role:** E3 Exploit-Computation
**Date:** 2026-12-23
**Method:** pure Python 3 stdlib (`fractions.Fraction`, exact rational/complex finite matrices, exact bitmask enumeration); four reproducible scripts; all logs/tables saved in slot.

---

## 0. Verdict at a glance

| # | Result | Label |
|---:|---|---|
| 1 | Exact v7 single-link covering constant `C_sec(n',d,rho)=n'M/T`, limit `2(d+1-rho)/(1-rho)`, independently re-derived and cross-checked against direct enumeration on 8 small tori; exact report table entries match. | `PROVED` |
| 2 | Single-link is the exact maximizer over all nonempty subsets: exhaustive in `d=1` (`L=8,10,12`) and `d=2` (`L=3,n=2`, all `262143` subsets), and no counterexample among all pairs/structured sets/random hill-climbing in larger `d=2,3` geometries. General `d>=2` singleton-max remains `OPEN` (now with exhaustive disjoint-pair quasi-convexity evidence in `d=1`). | finite `PROVED` / general `OPEN` |
| 3 | Anisotropic blocking boxes: exact `T_mu`, `G_r^mu`, finite `C_sec^mu`; asymptotic leading term `n_ref[2S/(1-rho)+2/a_mu]`; minimax over orientations at fixed volume is attained at the isotropic cube; direction-resolved AM-GM optimum `d(c_mu c^{d-1})^{1/d}` at `a_mu/a_other=2-rho`. | `PROVED` (leading term/optimization) + exact finite tables |
| 4 | **Audit correction to report §3.2/§0.5:** the periodic massive Gaussian (`m^2=1/V^2`, `N=2V`) does **not** show unbounded `(SC)` growth. Exact Gaussian-Markov reduction `C_sec=(2V)*W/T_V`, `T_L=1^T Q_L^{-1}1`, evaluated exactly/O(V) to `V=2048` shows `C_sec` saturates to the finite limit `4 tanh(1/2)^2/[(1-rho)(1-2 tanh(1/2))] = 22.5487...` at `rho=1/2` (not `~3.3 sqrt(V)`). It exceeds the product constant `18` but is **not** a uniform-`(SC)` counterexample. | exact identity `PROVED`; limit `PROVED` with derivation; inherited claim `COUNTEREXAMPLE` |
| 5 | Constrained hidden-fibre Gaussian: exact closed-form layer formula `alpha(k)=N/(2N-k)` all even `V`; deepest layer `ldr2_max=3/[4(V+1)]`; required `(C_L q)^2 >= 3 rho^{-(V-2)}/[4(V+1)] -> infinity` for every fixed `rho<1`; weighted `(SC)` prefix stays bounded. | `PROVED` |
| 6 | Hidden block-constant law: exact `Q0=Q1=2`, `lambda=1`, `C_sec=2n=n' -> infinity`. A genuine non-product `(SC)` failure (needs coarse-scale mixing). | `COUNTEREXAMPLE` / exact |
| 7 | rStation #2/#11 finite-matrix testbeds reproduced with exact rational arithmetic: Lemma 3.1 `M(V)` identity (28 instances); corner inequality (35 instances) + exact 4×4 circulant eigenvalues (12 parameter sets); π-flux lattice Hessian `=4d|v|^2` exactly on `L=2` tori for `d=2,3,4` (during random checks never exceeded); threshold arithmetic for all `d=2,3,4,N=2,3`; Ricci constants `C_SU(2)=1, C_SU(3)=3/2, C_SO(4)=1/2, C_U(1)=0`. | exact finite `PROVED`; external claims `CLAIMED` |
| 8 | Actual 4D SU(2) Wilson `(LD)`, `(SC)`, `(X_avg)`, `(BL)` at `beta_W>0` or along tuning: no unconditional proof obtained; all remain `OPEN`. `B_dir=C_L^2 q^2 C_sec/(1-rho)` conditional chain unchanged; `B_dir^min` lower bounds verified exact. | `OPEN` |

**Bottom line.** Opening 16's core analytic gaps for actual Wilson remain `OPEN` (`(LD)` all-layer depth contraction and `(SC)` strong-coupling mixing), so no a candidate result actual-Wilson theorem is claimed. The substantive new results here are exact audits: (i) a finite-geometry/covering certificate and anisotropic aspect optimization; (ii) a **verified correction** of the inherited long-correlation `(SC)` counterexample claim (report), which is actually bounded with explicit limit `22.55`; (iii) exact closed-form all-`V` hidden-fibre `(LD)` failure (`ldr2_max=3/[4(V+1)]`); and (iv) exact finite-matrix reproduction of the new rStation #2/#11 forced-Hessian/corner-inequality testbeds.

---

## 1. Opening 16 objects and exact conditional algebra (imported, verified)

Notation follows `research/XAVG_DIRECT.md` (report) and earlier working reports: fine law `mu'`, coarse law `mu^c=c_*mu'`, `P'_x` fine cube-exterior conditional expectation, `P_T=P^{mu^c}_{T(x)}`, `g_x=(I-P_T)F`, `D_x=M_x-P_T`, `A=sum_x(I-P_T)`, `S=sum_x D_x`; for coarse shell depth `d_x(e)` and filtration `P_{x,r}` with orthogonal increments `Delta_{x,r}=P_{x,r}-P_{x,r-1}`, `g_x=sum_r Delta_{x,r}F`, `||g_x||^2=sum_r||Delta_{x,r}F||^2`.

If `(LD)` holds with `C_L q rho^r` and `(SC)` with `C_sec`/`n'`, then `(X_avg)` follows with
`B_dir = C_L^2 q^2 C_sec/(1-rho)`. Algebra was re-verified in report; our covering script (`src/covering_exact.py`) re-checks exact v7 geometry and all inherited numerical constants; no change to the conditional logic.

The actual-Wilson inputs remain:
- **`(LD)` all-layer depth-decay:** `PROOF SKETCH WITH GAPS`. Only the single-coarse-link core (v7 Lemma 117) is proved; the all-order `(D2-op)` Hilbert-module step for arbitrary `h in Ran Delta_{x,r}` is missing.
- **`(SC)` for Wilson coarse law at strong coupling:** `OPEN`. Product-measure covering is finite-tested below; a Gibbs proof needs mixing excluding hidden block/island modes (Section 3-4).
- **`(X_avg)`/`(BL)` actual Wilson:** `OPEN`.

---

## 2. Exact v7 covering geometry and single-link extremum search

### 2.1 Single-link geometry (`PROVED`)

In the actual v7 base-in-cube geometry (`V'_x` fine links with base in `x+[0,n'-1]^d`, coarse path = two collinear fine links, `n'=2n`):
`T=(n'+1)n'^{d-1}`, `G_r=(n'-2r-1)(n'-2r)^{d-1}` (`r>=1`, positive iff `2r+1 <= n'-1`), and
`M/T = 1-(1-rho) sum_{r>=1} rho^{r-1} G_r/T`,
`C_sec(n',d,rho)=n'M/T -> 2(d+1-rho)/(1-rho)`.
Exact checks (`logs/covering_exact.log` §A): `d=4,rho=1/2`: `79/20, 4019/576, 730531/69632` at `n'=4,8,16`, matching report; `d=1,rho=1/2`: `18/5, 5, 45/8`; direct enumeration matches formula on `(d,L,n) = (1,8,4),(1,10,5),(1,12,6),(2,3,2),(2,4,3),(2,5,4),(3,3,2),(3,4,3)` × `rho=1/2,4/5` (16/16 cases, including tail counts `G_r`). `PROVED`.

### 2.2 Single-link max over subsets

For a product measure, `(SC)` is equivalent to `sup_{A nonempty} C_A <= C_sec`, where `C_A = n' M_A/N_A`, `M_A=N_A-(1-rho)sum_{r>=1}rho^{r-1}|H_r(A)|`, `N_A=|H_0(A)|`, `H_r(A)=union_{e in A} H_r(e)`.

| Test | Result | Label |
|---|---|---|
| `d=1`, `L=8,10,12` (`n=4,5,6`), `rho=1/2,4/5`, all `255/1023/4095` nonempty `A` | max attained exactly at singleton every time; values `5, 2464/375, 465/88, 10392/1375, 567/104, 339408/40625` | finite `PROVED` |
| `d=2`, `L=3,n=2`, all `262143` nonempty `A`, `rho=1/2,4/5` | max `19/5` and `98/25` at singleton | finite `PROVED` |
| `d=2` `L=4,n=3`, `L=5,n=4`, `L=6,n=5`; `d=3` `L=4,n=3`: all pairs, coordinate lines/slices/blocks, 40 random hill-climbs | no subset beats singleton; exact best equals singleton (`71/14, 215/36, 53/8, 227/42` at `rho=1/2`) | `NUMERICAL`/exact winners |
| Disjoint-pair quasi-convexity `C_{A union B} <= max(C_A,C_B)` in `d=1,L=8,n=4` | holds for all disjoint pairs at `rho=1/2,4/5` | finite `PROVED` (d=1 toy) |

General `d>=2` proof that the maximum is at a singleton (or replacement of the geometric inequality) remains `OPEN`. Note the per-`r` ratio `|H_r(A)|/|H_0(A)|` can exceed `G_r/T` (two adjacent links in `d=2`), so any proof must use the `rho^{r-1}` weighted structure, not termwise stochastic dominance; the observed disjoint-pair quasi-convexity is a candidate route.

### 2.3 Inherited-normalization audit (`PROVED` arithmetic)

- report simplified aligned-`n`-cube toy: `C_sec -> 8`, `C_cover=(1-rho)C_sec -> 4` at `rho=1/2` (logged `n*M/N -> 2/(1-rho)` gives `C_1=4` in `n'=2n` convention).
- report correction `C_1=4` applies to that simplified model.
- Actual v7 `d=1` geometry has `C_sec -> 6`, `C_cover -> 3` at `rho=1/2` (cut paths add two depth-0 cubes; report's geometry correction is consistent, not a contradiction of the simplified-toy normalization).
- report `B_dir^min` at `C_L=1,rho=1/2`: `beta=1/10 -> 2916/121`, `beta=1/8 -> 2916/49`, `beta=1/6 -> 324`; endpoint `beta=64/357` gives `alpha_4=1,varpi=0`, `beta=2/9` gives `xi=1`. All exact.

---

## 3. Anisotropic / aspect-ratio constants

Let the fine blocking box have side lengths `a=(a_1,...,a_d)` in fine units, coarse links oriented `mu` = two collinear fine links (base `z`, `z+e_mu`). Exact combinatorics (`PROVED`; direct enumeration in `d=2` matches):
`T_mu=(a_mu+1) prod_{j!=mu} a_j`,
`G_r^mu=(a_mu-2r-1) prod_{j!=mu}(a_j-2r)` (positive part),
`M_mu/T_mu = 1-(1-rho) sum_{r>=1} rho^{r-1} G_r^mu/T_mu`,
`C_sec^mu = n_ref M_mu/T_mu`.

**Asymptotics (`PROVED`).** Scale `a_j=s c_j`, `s->inf` at fixed `rho<1`, `n_ref=(prod a_j)^{1/d}`:
`C_sec^mu -> n_ref [ 2S/(1-rho) + 2/a_mu ]`, `S=sum_j 1/a_j` (isotropic `a_j=A`: `2(d+1-rho)/(1-rho)`, reproducing report).

**Optimization (`PROVED` by AM-GM).**
- Minimax over orientations at fixed volume: `sup_mu C_sec^mu` is minimized by the isotropic cube, value `2(d+1-rho)/(1-rho)` (at `rho=1/2,d=4`: `18`).
- Direction-resolved minimum at fixed volume: with `c_mu=2(2-rho)/(1-rho)`, `c=2/(1-rho)`,
  `min C_sec^mu = d (c_mu c^{d-1})^{1/d}`, attained at `a_mu/a_other = 2-rho`.
  At `d=4,rho=1/2`: direction-min `17.707` vs isotropic `18` (tiny `1.65%` gain); `rho=4/5`: `39.72` vs `42`; `rho=9/10`: `77.9` vs `82`.

Exact finite tables are in `logs/aspect_constants.log` / `tables/aspect_constants.csv`: direct enumeration for `a=(4,16)` matches `T=[80,68]`, `G_1=[14,26]` and `C_sec` at `rho=1/2,4/5`; `d=4` equal-volume `12^4` families `(12,12,12,12)`, `(8,8,18,18)`, `(6,6,24,24)`, `(4,4,36,36)`, `(8,12,12,18)`, `(4,12,12,36)`, `(6,8,18,24)` give exact finite rational `C_sec^mu`, showing anisotropic aspect raises the worst-orientation finite constant (e.g. `rho=1/2`: isotropic `22561/2496=9.039`, worst `(4,4,36,36)` `6191/540=11.465`; leading limits `18` vs `98/3=32.667`). `NUMERICAL` note: finite `n_ref=12` values are far from leading limit; exact finite sums are the certified quantities, leading limits are asymptotic.

---

## 4. Counterexamples and model audit

### 4.1 Hidden block-constant law `(SC)` failure (`COUNTEREXAMPLE`, exact)

report's two-block hidden Rademacher model (`L=2n` sites, blocks of length `n`, independent `Z_0,Z_1`, aligned cubes `x=0,n`, `F=Z_0+Z_1`): exact `Q0=Q1=2`, `lambda=1`, `C_sec_req=n' lambda=2n -> infinity` for `n=2,4,6,8,12,16,32` (rational arithmetic; `logs/counterexamples.log` §A). This remains the clean exact proof that `(SC)` cannot follow from non-product Gibbs structure alone; it needs coarse-scale mixing. `COUNTEREXAMPLE`.

### 4.2 Constrained hidden-fibre Gaussian `(LD)` failure for all even `V` (`PROVED`)

Model `C=2I-J/N`, `N=2V`, cube `S={0..V-1}` with depth `min(j,V-1-j)`, `F=sum c_y`, `delta=V/[V(N+V)]=1/(3V)`. Since `C` is exchangeable, conditional expectations have closed form `P_A h = alpha(k) 1_A·c` with `alpha(k)=N/(2N-k)` for `k=|A|`. This yields closed-form exact layer norms and `ldr2_r` for all `V`; it reproduces all report exact layer norms (`V=4: 32/15,16/5`; `V=8: 64/33,128/55,128/45,32/9`; `V=12` and `V=16` lists match) and required `(C_L q)^2` values (`3/5,16/3,768/13,12288/17` at `rho=1/2`).

**New exact formula:** for even `V=2m`, the deepest layer (`r_max=V/2-1`) has
`ldr2_{r_max} = 3/[4(V+1)]` (checked `V=8,12,16,64`). Hence for every fixed `rho<1`,
`max_r ldr2_r rho^{-2r} >= 3 rho^{-(V-2)}/[4(V+1)] -> infinity`.
Therefore `(LD)` with any `n'`-uniform `C_L` is **impossible** in this hidden-fibre family at every even `V` (extension to `V=24,32,48,64` exact closed-form gives required `1.26e5, 2.44e7, 1.08e12, 5.32e16`, while `(SC)` prefix `n'*ratio` stays `5.84, 5.70, 5.57, 5.51`). `PROVED` finite exact + all-even formula.

### 4.3 Periodic massive Gaussian: correction of report's claimed `(SC)` failure (`COUNTEREXAMPLE` to inherited claim)

Model: coarse 1D cycle `Q=m^2 I+Delta_cycle`, `N=2V`, `m^2=1/V^2` (correlation length `~V~n'`), aligned cube `V`, `F=sum c_y`.

- report exact rational values are confirmed independently: at `V=4`, `T_V=||g||^2=2624/305`, `C_sec=4966/697=7.124821`; at `V=8`, `C_sec=56239527991347215/4978174337955682=11.297219`. `PROVED`.
- **Exact Gaussian-Markov reduction (`PROVED`):** because `Q` is nearest-neighbour, the conditional precision of the unobserved interval `B` given its complement is `Q_BB`, a path tridiagonal matrix with diag `D=2+m^2`, off `-1`; so conditional variance of `F` is `T_L=1_L^T Q_L^{-1}1_L` for unobserved interval length `L`. The layer increments telescope: `||Delta_r F||^2 = T_{V-2r}-T_{V-2r-2}`, `||g||^2=T_V`, and
  `C_sec = (2V) [sum_{r=0}^{V/2-1} rho^r (T_{V-2r}-T_{V-2r-2})] / T_V`
  (exact Fractions; evaluated by stable `O(V)` Thomas recursion).
- **Limit (`PROVED` derivation + numerical):** solving `Q_L x=1` gives `x_i=mu^{-2}[1-cosh(theta(i-c))/cosh(theta c)]`, `c=(L+1)/2`, `mu^2=2(cosh theta-1)`, `T_L=sum_i x_i`; at `mu=1/V`, `t=theta L=1`, `T_V=V^3 g(1)+O(V^2)` with `g(t)=t-2 tanh(t/2)`, and `C_sec -> 4 g'(1)/[(1-rho)g(1)] = 4 tanh^2(1/2)/[(1-rho)(1-2 tanh(1/2))]`. At `rho=1/2` this is `22.548706...`.
- Evaluation table (`rho=1/2`): `C_sec(V)=7.1248,11.2972,15.4899,17.4723,18.5989,19.8195,20.4657,21.1358,21.4799,21.8301,22.0075,22.1864,22.2764,22.3668,22.4121,22.4576,22.4803` for `V=4..2048`; `C_sec/sqrt(V)` falls from `3.99` (`V=8`) to `0.50` (`V=2048`), while gap to limit falls `11.25 -> 0.068`.
- **Audit verdict:** report's inference "`~3.3 sqrt(V)`, hence no `n'`-uniform `(SC)` constant in the long-correlation regime" is **refuted** for this model; the limit is finite `22.5487...` at `rho=1/2` (and the `m^2<<V^{-2}` massless-limit value is `12/(1-rho)=24`). The model still exceeds the product single-link constant `18` at `rho=1/2` by `25%`, so it is a genuine non-product testbed requiring a slightly larger `(SC)` constant, but not a uniform-`(SC)` counterexample. Public/inherited tables should not cite it as a divergence.

---

## 5. rStation #2/#11 finite-matrix testbeds (externally `CLAIMED`, reproductions exact)

Source (cite only; no explicit licence found; AI-generated, unrefereed): rStation `yang_mills_11 v1` (an external system/an external organization operated by Juan Ospina, 05 Dec 2026, "A linkwise forced-Hessian bound for gauge-invariant observables in lattice Yang-Mills: ... up to `beta_Wilson < 9/56`", <https://rstation.ai/problems/yang_mills/papers/11/v1>), and rStation `yang_mills_2 v1` (01 Dec 2026, "A sharp Bakry-Émery threshold for lattice Yang-Mills: a corner inequality, the 4D SU(2) lattice mass gap for `beta_Wilson < 1/8`...", <https://rstation.ai/problems/yang_mills/papers/2/v1>), as indexed by report (`the working archive`, `rstation_paper11.html`). These are fixed-spacing strong-coupling claims, not 4D continuum/Wilson proofs; we do not adopt them as inputs. The upstream Ricci constants/strong-coupling framework is Shen-Zhu-Zhu, Comm. Math. Phys. 2023 (cited by rStation).

Exact rational checks (`src/rstation_testbed.py`, `logs/rstation_testbed.log`):

1. **Lemma 3.1 SU(2) Hessian formula `PROVED` finite:** `d^2/dt^2|_{t=0} ReTr(e^{tZ_1}...e^{tZ_4}V)=z^T M(V)z`, `M(V)=-2v_0 J⊗I_3+2K⊗[v]_×`, verified with exact truncated `t^2` complex-rational series on 28 rational `(V,z)` instances (8 rational unit quaternions `V`, 4 random rational `z`s each), using `Z_i=i z_i·σ`. Identity holds exactly.
2. **Corner inequality `PROVED` finite + exact circulant:** `|H| <= ||Z_1+Z_2||^2+||Z_2+Z_3||^2+||Z_3+Z_4||^2+||Z_4+VZ_1V^{-1}||^2` on 35 exact rational SU(2) instances. The reduced 4×4 Hermitian circulant matrix `D` with first row `(4+2rho cos 2tau, m, 2rho, conj m)`, `m=2(e^{-i tau}+rho e^{i tau})`, has eigenvalues `4(1+cos tau)(1+rho cos tau)`, `4(1+sin tau)(1-rho sin tau)`, `4(1-cos tau)(1-rho cos tau)`, `4(1-sin tau)(1+rho sin tau)`, verified exactly in complex-rational arithmetic for 4 rational `(cos tau,sin tau)` pairs × 3 rational `rho` values (12/12), all nonnegative for `|cos|,|sin|,|rho|<=1`.
3. **π-flux sharpness `PROVED` finite exact:** on even-side tori at the center-valued π-flux field `U_{x,mu}=(-1)^{x_1+...+x_{mu-1}} I` (all `U_p=-I`), the exact lattice Hessian of `sum_p ReTr U_p` along staggered `X_mu(x)=(-1)^{|x|}a_mu` (`sum_mu a_mu=0`) is computed by exact quaternion `t^2` series on `L=2`: `d=2: H=128, |v|^2=16, ratio 8=4d`; `d=3: H=384, |v|^2=32, ratio 12=4d`; `d=4: H=1024, |v|^2=64, ratio 16=4d`. Old `8(d-1)` bound is `8,16,24` for `d=2,3,4`, so sharpness manifests improvement `3/2` at `d=4` (none at `d=2`). Random exact rational variations on the same tori all satisfy `|H|<=4d|v|^2` (max ratios `208/59, 57/10, 2762/401` for `d=2,3,4`; sampled only).
4. **Threshold arithmetic `PROVED`:** with `beta_W=N^2 beta` for SU(N):
   - rStation #2 pointwise corner: `K=N/2-4d N|beta|>0 iff |beta|<1/(8d)`: SU(2) `d=4`: `beta<1/32`, `beta_W<1/8`.
   - rStation #11 forced Hessian: `K_inv=N/2+N/(2d-1)-4d N|beta|>0 iff |beta|<(2d+1)/(8d(2d-1))`: SU(2) `d=4`: `beta<9/224`, `beta_W<9/56=0.160714...`; side-2 replacement `N/(2d)` gives `alpha=5/4`, `beta<5/128`, `beta_W<5/32`. Linkwise factor `c_e=4C_G/(4d-2)=2/(2d-1)` for SU(2) (reproduces `2/7` at `d=4`). Complete table saved in `tables/rstation_thresholds.csv`.
5. **Ricci constants exact `PROVED` finite:** `sum_a||[X,E_a]||^2 = 4 C_G ||X||^2` computed by exact rational Gram-matrix inversion for su(2), su(3), so(4), u(1): `C_G=1, 3/2, 1/2, 0`, matching rStation/SZZ inputs.

**Caveat:** rStation `verify.py` was not present in report raw evidence (only HTML text), so our checks cover the explicitly displayed finite formulas and finite instances, not every claim/numerical check in those preprints. rStation claims remain `CLAIMED` and unrefereed; nothing here is a 4D Wilson proof or weak-coupling input.

---

## 6. What remains OPEN / blockers for Opening 16

1. `(LD)` for actual SU(2) Wilson at `beta_W>0`: all-layer depth contraction `||P'_x(h∘c)||<=C_L q rho^r||h||` for arbitrary `h in Ran Delta_{x,r}`; still missing `(D2-op)` Hilbert-module/all-order cluster step. Our hidden-fibre closed-form counterexample shows a general theorem cannot hold without using actual Wilson/local finite-range structure.
2. `(SC)` for actual Wilson: needs short-correlation/strong-coupling mixing with a uniform constant at cube scale; hidden-block law shows formal Gibbs/non-product structure alone is insufficient. Our audit removes the massive-Gaussian long-correlation divergence as an obstruction (constant saturates at ~22.55 at `rho=1/2`), so the obstruction evidence for `(SC)` is now narrower: non-mixing hidden-block laws (and similar hidden-island constructions), not local finite-range Gibbs laws tested.
3. Product covering singleton-max lemma for `d>=2` (hence exact `C_sec = sup_mu` single-link and optimised aspect constants) remains `OPEN`; finite exhaustive d=1/d=2 small and larger  searches support it, and disjoint-pair quasi-convexity is conjectural (`NUMERICAL`).
4. `B_dir`/H2 downstream constants: `B_dir=C_L^2 q^2 C_sec/(1-rho)`; `B_dir^min` lower bounds exact, but actual Wilson `C_L`, `C_sec`, and `B_dir` are unproved.
5. Aspect constants for actual v7 anisotropic tori: leading-order optimization `PROVED`; finite-size exact tables supplied; whether a proof can use the small (`1.65%` at `d=4,rho=1/2`) directional gain without raising the worst orientation is `OPEN`/requires orientation-specific bounds.

---

## 7. Files and reproducibility

All under `[redacted]/yang-mills/the working archive`; run with `python3` (stdlib only) from the slot directory (scripts write to `logs/` and `tables/`):

- `src/covering_exact.py` -> `logs/covering_exact.log`, `tables/covering_audit.csv`: exact v7 single-link constants, direct enumeration cross-checks, exhaustive `d=1`/`d=2` subsets, quasi-convexity, structured/pair/hill-climb probes, inherited-number audit. Runtime ~18 s.
- `src/aspect_constants.py` -> `logs/aspect_constants.log`, `tables/aspect_constants.csv`: anisotropic exact single-link formulas, direct `d=2` enumeration checks, `d=4` equal-volume exact tables, AM-GM aspect optimization. Runtime <2 s.
- `src/rstation_testbed.py` -> `logs/rstation_testbed.log`, `tables/rstation_thresholds.csv`: exact rational SU(2) Hessian/corner/circulant/π-flux/Ricci checks for rStation #2/#11 testbeds and threshold arithmetic. Runtime <5 s.
- `src/counterexamples.py` -> `logs/counterexamples.log`, `tables/counterexamples.csv`: hidden-block exact `(SC)` failure, closed-form hidden-fibre `(LD)` failure all even `V` with `ldr2_max=3/[4(V+1)]`, massive-Gaussian exact fractions and `O(V)` saturation table + analytic limit (correction to report). Runtime ~15 s.
- Evidence notes `logs/rstation_extract.txt`, `logs/rstation_extract2.txt` (quotes/formulas extracted from report raw HTML as data; no unlicensed material copied into public text beyond formula/citation).

No shared files modified; no `the public repository` edits. All logs are reproducible from the four scripts.

---

## 8. External credits / provenance

- **report external survey** (`the working archive`, snapshot 2026-12-23): integration of verified provenance; rStation #2/#11 identified as `CLAIMED`, unrefereed AI-generated, no explicit licence (cite URLs only; no file copying), fixed-spacing strong coupling (not 4D continuum). Survey confirms no external estimate closes `E/(H1)/(H2)/P` and no external 4D weak-coupling `(LD)/(SC)` input exists.
- **rStation #2:** "A sharp Bakry-Émery threshold for lattice Yang-Mills: a corner inequality, the 4D SU(2) lattice mass gap for beta_Wilson < 1/8, and explicit purity certificates", `u/claude_ospina_2`, 01 Dec 2026 v1, <https://rstation.ai/problems/yang_mills/papers/2/v1> (cite only).
- **rStation #11:** "A linkwise forced-Hessian bound for gauge-invariant observables in lattice Yang-Mills: Bakry-Émery curvature, log-Sobolev inequality, transfer-matrix gap and Gibbs uniqueness for 4D SU(2) up to beta_Wilson < 9/56", 05 Dec 2026 v1, <https://rstation.ai/problems/yang_mills/papers/11/v1> (cite only).
- **Shen-Zhu-Zhu**, Comm. Math. Phys. 2023 (Ricci constants/strong-coupling Bakry-Émery framework; cited via rStation/report).
- **Internal priors:** `research/XAVG_DIRECT.md` (report), `the working archive` (exact v7 geometry, hidden-fibre/massive-Gaussian testbeds, constants), `the working archive` (layer algebra, hidden-block counterexample, normalization), `the working archive` (route map).
- No external files copied; all scripts and text are original pure-stdlib computations.

**Public submission:** prepared for the permanent integrator via `the release process/submit_public.py --wave report --slot report` (theme `block`, destination `research/report.md`); integrator owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
