# R2 holonomy replication

**Slot:** report (R2 Referee/Replication, Opening 2) · **Wave:** report · **Date:** 2026-12-23
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]` only.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM`/`VERIFIED` are ancillary audit flags. Every statement below is about the reduced continuum one-loop / free-toron model unless explicitly marked; no actual 4D SU(2) Wilson theorem is claimed.

---

## 0. Verdict card at a glance

| # | Item (source) | Verdict | Replication / finding |
|---:|---|---|---|
| 1 | Exact global extrema of the continuum one-loop SU(2) holonomy potential on the principal torus, `0=U(0) <= U(d) <= U(1/2,1/2,1/2)=Omega_1l` (report Theorem 1.1; earlier working reports values) | **`PROVED`; VERIFIED** | Independent `t^{-3/2}` Ewald implementation (different representation from earlier working reports) gives `Omega_1l = 2.0664941509415575` (certified report interval `[2.0664941509415617423521, ...523]`, agreement `< 5e-15`), `Z_3(2)=16.5323159597617`, `Z_3(2)/pi^2=1.675073821392`, all seven high-symmetry point values to `<=2e-9`, cusp ratio `0.9999054 -> 1`, split-independence at `a=0.7,1.3,2` to `2e-14`. Proof ingredients re-verified: Jacobi triple-product factors positive and strictly decreasing on `[0,1/2]`, `K_t(0)>=K_t(d)>=K_t(1/2)^3`, `U(1,1,1)=0`, `U(0.5,0,0)=1.60524` (period 1 in `d`, i.e. `pi`-periodic in `alpha`). |
| 2 | Threshold window `9.84-12.09` at `beta_eff=1`, factor-4 identity, roots, oscillator constants (earlier working reports/report) | **`NUMERICAL`/`PROVED` algebra; VERIFIED** | `Omega_crit(1)=12.09153731`, `Omega_crit^0(1)=9.83723064`; full table `0.05..10` reproduced to `1e-5`; exact identity `Omega_crit^0(beta)=Omega_crit(beta/4)` verified; `x*=10.109545977619`, `beta_all*=0.0247291026277`, `beta_0*=0.0989164105108=4 beta_all*`; wrong `theta=c` root shifts `x` by `6.103e-5`; `omega_F=5.401331322258`, `omega_G=10.109545980929`, `k_F/beta=58.348760106`, `k_G/beta=204.405839881`; `12.12` occurs at `beta=1.018728` (the window `9.84-12.09` is specific to `beta=1`). |
| 3 | Anisotropic one-loop holonomy extrema for every rectangular shape; scale law `Omega_1l(lambda L; lambda T)=Omega_1l(L;T)`; cube-aspect law `Omega_1l(rho)=(2/rho) Omega_1l(2)` (report draft; report homogeneity; new independent derivation here) | **`PROVED`** | For `r_j=2 pi s/L_j` (`rho_j=L_j/T`), `U_1l(d;rho) = 2 rho_1 rho_2 rho_3 / pi^2 * sum_{m!=0}(1-cos 2 pi m.d)/(sum rho_j^2 m_j^2)^2 = (2TV/pi^2) sum_{m!=0}(1-cos 2 pi m.d)/(sum L_j^2 m_j^2)^2`. Heat kernel factors `K_t(d)=prod_j k_{t r_j^2}(d_j)`, each factor positive and strictly decreasing on `[0,1/2]`, so for **all** positive shapes `0 <= U_1l(d) <= U_1l(1/2,1/2,1/2)`, with equality only at centre copies / corner. Verified: homogeneity `U(2rho)=U(rho)/2` to `1e-15`, cube-aspect `Omega_1l=(2/rho) Ucorner` for `rho=0.5,1,2,4,8`, corner max on grids for `(2,2,2),(1,2,4),(0.5,2,8),(1,1,8)`, split independence for anisotropic `(1,2,4)`. |
| 4 | Free-trace anisotropic convexity: `x_j=T L_j^2/(2 beta V)` fixed product; `theta_free=1/2(prod theta_3(x_j)-1)`; cube minimizes `theta_free` and `Omega_crit`; flux gaps `x_j, x_j+x_k, sum x_j`, `4 min x_j`; cube maximizes lightest gap (report Lemma 2.2, §4.3) | **`PROVED` (free-trace part); VERIFIED** | Audited proof of `f''(u)>0` for `f(u)=log theta_3(e^u)` (large-`x` variance bound plus Poisson mirror) and checked convexity numerically on `[-6,6]` (`min second difference -4.4e-10`, roundoff); 4000 random fixed-product shapes all satisfy `prod theta_3 >= theta_3(xbar)^3`; AM-GM `min x_j <= xbar` verified. |
| 5 | report §4.3 aspect-scaling table (`one-loop cross`, `envelope cross` rows scaled as `(2/rho) beta_crit(2)`) | **`ERRATUM` (substantive, non-load-bearing for the principal `rho=2` results)** | Only x-only thresholds (`beta_free`, free-rotor roots/towers) scale as `(2/rho)`. The one-loop crossing `Omega_crit(x)=Omega_1l(rho)=(2/rho) Ucorner` and the `beta`-dependent envelope crossing do **not**. Corrected one-loop crossings: `rho=0.5: 0.479757` (not `0.124322`); `1: 0.083591` (not `0.062161`); `2: 0.031081` (matches); `4: 0.013772` (not `0.015540`); `8: 0.006515` (not `0.007770`). Corrected envelope crossings (ratio `2.09` as in their table): `rho=0.5: 16.81922` (not `0.243892`); `1: 0.115030` (not `0.121946`); `2: 0.060973` matches; `4: 0.038696` (not `0.030486`); `8: 0.026433` (not `0.015243`). For `rho=0.5` the reduced-model envelope leaves essentially no failure window below `beta~16.8`; their `0.244` figure is an artifact of holding `U_1l=2.066` fixed. |
| 6 | report §0/§4.3 claim "cube is most favourable shape for a lift; anisotropy only strengthens the total-trace obstruction" | **`COUNTEREXAMPLE` to the combined claim; `PROVED` only for `theta_free` alone** | At fixed `V,T,beta=1` and product `rho_1 rho_2 rho_3=8`: cube `(2,2,2)` has `Omega_crit=12.091537`, `Omega_1l=2.066494`, residual `10.025043`; `(1,2,4)` has `Omega_crit=12.091643`, `Omega_1l=7.885973`, residual `4.205670`; `(1,1,8)` has `Omega_1l=14.917249 > Omega_crit=12.251622` (residual `-2.6656`); `(0.5,2,8)` has `Omega_1l=107.068 > 12.251622` (residual `-94.82`). In a 120-random-shape scan, none had residual above the cube's `10.025043` and 47/120 had negative residual (one-loop alone exceeds `Omega_crit`). Anisotropy raises the one-loop Casimir oscillation faster than `Omega_crit`; the cube maximizes the required nonperturbative residual among sampled shapes, i.e. it is the *hardest* shape for a one-loop-assisted lift, not "most favourable" once `U_1l` is included. Large needle shapes (`L_1 << L_2,L_3`) have `Omega_1l ~ L_2 L_3/L_1^3` and can satisfy the necessary oscillation threshold from one-loop alone at `beta=1`. |
| 7 | Flux/vacuum sector budgets: `theta_w^exc=(2.285028,2.575307,3.589836,4.892246)`; `tau_w=(9.83723,9.95682,10.28896,10.59850)` at `beta=1`; zero-flux vacuum cheapest; twist ratios `0.0220567/0.0219555/0.0219555` vs `r_min=0.999755874276`; Walsh identity; gaps `L+log3=10.1094646`, free gaps `0.25,0.5,0.75` (short by `40.4x`); per-sector residual targets `tau_w-Omega_1l=(7.7707,7.8903,8.2225,8.5320)` (report, report, report) | **`PROVED` in reduced scalar-sector model; `NUMERICAL` tables VERIFIED** | All values reproduced independently from exact theta formulas; sum of sectors `=1+theta_free=22.773312`; sector traces `(3.285028,2.784452,2.783876,2.783300)`; `tau_0=Omega_crit^0(1)`; zero-flux threshold `<=` every nonzero-flux threshold on `beta in [0.01,1.6]` (minimum gap `0.2876`); `r_k` match and `3(1-r_1)+3(1-r_2)+(1-r_3)=8(1-p_0)=6.846007774`; free rotor crosses `r_min` first in `r_{(111)}` at `beta=0.0247293` and `r_{(100)}` at `0.0277436`. Sector theorem (2.3) of report uses sector-specific scalar oscillations `Omega_e`; it is `PROVED` only in that sector-scalar model and `PROVED-CONDITIONAL` for actual Wilson. |
| 8 | Weyl-cell adjudication: `sqrt(3)pi=5.441398` periodic cell vs `2 sqrt(3)pi=10.882796` chart double-count; crossings `0.053345/0.213381` vs old `0.462289/1.849156`; Gaussian upper at `beta=1` `5.45818` vs `10.88701` (report/036/321 vs earlier working reports) | **`PROVED` geometry / `NUMERICAL` crossings; ADJUDICATION UPHELD** | Voronoi radius `sqrt(3)pi/2=2.720699046`; centre copies at `alpha=pi Z^3` (so `alpha=(pi,pi,pi)` is the same torus point as `alpha=0`, where periodic `U_1l` has its minimum, not a maximum); benchmark `2|alpha|` oscillation on Weyl cell `=2*radius=sqrt(3)pi`; all four crossings reproduced. `U_1l max=2.0665` sits at `alpha=(pi/2,pi/2,pi/2)` (Voronoi corner) and is far below both harmonic benchmarks. earlier working reports factor-2 chart value is rejected. |
| 9 | report draft asymptotic constant for `L=(1,1,r), T=1/2`, `Omega_1l(r)=pi^2/(24 r^3)+C+o(1)` | **`ERRATUM` (draft, affects only subleading constant; leading term VERIFIED)** | Leading `pi^2/(24 r^3)` verified. The quoted `C=Z_2(3/2)/(2 pi)=1.43475` ignores the corner parity constraint: for `m_3` odd the condition `m_1+m_2+m_3` odd forces `m_1+m_2` **even**. Correct `C=(1/(2 pi)) sum_{(m1,m2)!=0, m1+m2 even} (m1^2+m2^2)^{-3/2} = 0.508320...` (not `1.435`; numerical check with analytic odd-lattice sum gives `Omega(r)-pi^2/(24r^3) -> 0.5046+tail -> 0.50832`; leading-mode expansion and exact finite-`R` sum in `explore_w37021b.log`/`explore_ceven.log`). |
| 10 | Prior errata propagation (report glueball ratio, budget sums, rigorous residual, `theta=c` root) | **`ERRATUM` already known; arithmetic VERIFIED** | `3.8/0.55=6.909091` not `2.09`; corrected `Omega_glue=(0.0541,2.3522,5.6311)` at `beta=0.4,1,2` vs old `(1.444,4.520,5.886)`; corrected budget sums `(2.127,4.419,7.698)` vs old `(3.517,6.586,7.952)`; all below `Omega_crit`; residuals `(8.5804/5.7033, 10.0250/7.7707, 11.0795/8.9424)` at `beta=0.4,1,2` (all/zero); rigorous residual using `2Z_3(2)/pi^2=3.350147643` is `8.74139`, not `10.0250`. |
| 11 | Actual 4D SU(2) Wilson at a principal box (`(B^circ)`, `(B_tun)`, `E`, `P`, actual `V_eff`, actual twisted/flux spectra) | **`OPEN`** | No actual-Wilson theorem is proved or refuted. All replication is in the reduced continuum one-loop / free-rotor / scalar-sector model; transfer to actual Wilson remains `PROVED-CONDITIONAL` on the principal holonomy reduction (`PROOF SKETCH WITH GAPS`) and on the report model envelope. No breakthrough claim is made. |

---

## 1. What was independently replicated (detail)

All numbers below are printed by `python3 checks.py > checks.log` (**147 PASS / 0 FAIL**, pure stdlib, deterministic, no file reads; ~10 s).

### 1.1 Independent one-loop evaluator

The one-loop oscillation is evaluated from
\[
U(d)=\frac1{\sqrt\pi}\int_0^\infty t^{-3/2}\bigl[K_t(0)-K_t(d)\bigr]\,dt,\qquad
K_t(d)=\prod_{j=1}^3\sum_{n\in\mathbb Z}e^{-t r_j^2(n+d_j)^2},\quad r_j=\frac{2\pi s}{L_j},
\]
with an Ewald split at `t=split` (different from the split/representation used by earlier working reports):
\[
U=\frac{\pi}{r_1r_2r_3}\sum_{m\ne0}(1-\cos 2\pi m\cdot d)\frac{e^{-A/\text{split}}(A/\text{split}+1)}{A^2}
+\frac{1}{\sqrt{\pi\,\text{split}}}\sum_n\bigl[J(\text{split}\,Q(n))-J(\text{split}\,Q(n+d))\bigr],
\]
`A=pi^2 sum m_j^2/r_j^2`, `Q(x)=sum r_j^2 x_j^2`, `J(s)=2e^{-s}-2 sqrt(pi s) erfc(sqrt s)`. For the principal torus `r_j=pi`, `Z_3(2)` is evaluated independently as `pi^{3/2} sum_n J(pi^2|n|^2) + sum_{m!=0} e^{-|m|^2}(1/|m|^2+1/|m|^4) - 1/2 = 16.5323159597617`. Agreement with report's certified intervals and every report table entry confirms the core numerical package.

### 1.2 Anisotropic decomposition and shape dependence

- General rectangular shape: `U_1l(d;rho) = (2 rho_1 rho_2 rho_3/pi^2) sum_{m!=0}(1-cos 2 pi m.d)/(sum rho_j^2 m_j^2)^2`, `rho_j=L_j/T`, is homogeneous of degree `-1` in `rho`, positive, period-1 in each `d_j`, even, vanishes at `d in Z^3`, and is globally maximized at `d=(1/2,1/2,1/2)` for all positive shapes (heat-kernel product proof). This gives the `PROVED` anisotropic extrema theorem and the cube-aspect scaling `Omega_1l(rho)=(2/rho) Omega_1l(2)`. The same formula is the report draft's `K_t` representation (verified algebraically and numerically).
- Free-rotor anisotropic trace: with `x_j=T L_j^2/(2 beta V)` and fixed product `x_1x_2x_3=T^3/(8 beta^3 V)`, `theta_free=1/2(prod_j theta_3(x_j)-1)`. Convexity of `f(u)=log theta_3(e^u)` proves cube minimization of `theta_free` and `Omega_crit`. However `Omega_1l` is **not** cube-minimized at fixed `V,T,beta`: the shape residual table in §2.2 is the decisive correction to report's shape narrative.

### 1.3 Aspect-crossing erratum

report §4.3 asserts "all isotropic thresholds depend only on `beta_tilde=rho beta/2`, i.e. `beta_eff^crit(rho)=(2/rho) beta_eff^crit(rho=2)`". This holds only for thresholds that depend on `x=1/(2 rho beta)` alone (`beta_free`, free-rotor twist/trace roots). Thresholds involving `U_1l` or a `beta`-dependent envelope carry independent `rho` dependence:
- `Omega_1l(rho)=(2/rho) Ucorner`;
- `Omega_crit(x)` depends on `beta rho`;
- therefore `Omega_crit(x)=Omega_1l(rho)` depends on both `x` and `rho`, and the crossing coupling is not `(2/rho)`-scaled;
- the envelope terms (`6e^{-2 pi^2 beta}`, `6e^{-18 beta}`, `6e^{-2 e^{-beta/c_1} m_g}`) depend on `beta` directly.

Corrected numbers are in the verdict table and `checks.log` §S2. At `rho=2` the report numbers are unchanged; every other row of those two columns is wrong. The qualitative conclusion "principal box `rho=2` is generic after x-rescaling for x-only thresholds" survives; the scale-dependent comparisons do not.

---

## 2. Flux/vacuum sector budgets and labels

- `theta_w^exc` and `tau_w` formulas are exact free-rotor algebra (`PROVED` in the reduced model); our check reproduces all digits at `beta=1` and confirms `tau_0=Omega_crit(1/4)` and the ordering `tau_0 <= tau_w` on `beta in [0.01,1.6]`.
- Sector-resolved failure criterion (report (2.3)) uses sector-local scalar oscillations `Omega_e=osc V_e`: `theta(s) >= e^{-Omega_{e*}} theta_{e*}^{free,exc}` if `e*` is the vacuum sector, and `theta(s) >= e^{-Delta_e}(1+e^{-Omega_e}theta_e^{free,exc})` for `e != e*`. This is `PROVED` in the scalar-sector model and only `PROVED-CONDITIONAL` for actual Wilson. For a centre-invariant global bounded scalar potential `U`, Perron-Frobenius forces the ground state into the zero-flux sector (report), so the nonzero-flux vacuum alternatives are unreachable in that class; they remain valid benchmarks for non-sector-scalar or centre-symmetry-breaking models.
- Per-sector residual targets at `beta=1` (using exact `Omega_1l`): `(7.7707, 7.8903, 8.2225, 8.5320)`. Free twist ratios violate `r_min` by factor ~4006; free gaps are short by `40.4x` (`w=1`).
- Exact finite-`N` dictionary and flux-gap bounds `L+log3`, `L+log6`, `L+log9` are reproduced. `log(7/t_i)` remains withdrawn as a universal `E` consequence (report C5).

---

## 3. Weyl cell / chart adjudication

- `T^3` holonomy torus `alpha in [0,2pi)^3` has centre fixed points `alpha in pi Z^3`; the Voronoi cell around `0` has radius `sqrt(3)pi/2 = 2.720699046`. The periodic function `U_1l` has period `pi` in `alpha`, so its oscillation is `U(max)-U(min)=2.066494151`; the harmonic `2|alpha|` benchmark has oscillation `2*(sqrt(3)pi/2)=sqrt(3)pi=5.441398093`, not `2 sqrt(3)pi=10.882796185`.
- Chart-error crossing values `0.462289` / `1.849156` are correctly rejected; corrected `0.053345290` (all) / `0.213381159` (zero) hold. `alpha=(pi,pi,pi)` is a centre copy with `U_1l=0`, not a maximum. earlier working reports/report upheld.

---

## 4. External integration (report)

- report's survey (snapshot through 2026-12-23 04:25Z) finds **no external theorem or estimate usable for Opening 2**: no external 4D pure-YM weak-coupling result; Clay remains unsolved; the KITP 4th statement says the formal theorem was initially too weak and is not an endorsement; OpenAI October/Alpöge-Sussman are existence-only (no uniqueness, no gap).
- Available external items are adjacent or claimed-only and do **not** change any Opening-2 number: rStation #2/#4/#10/#11 strong-coupling LSI/purity/Dobrushin windows (`CLAIMED`, unrefereed, fixed spacing); OpenAI Haldane + Grover arXiv:2611.07400 purity bootstrap; Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (`CLAIMED`, 3D); Misumi arXiv:2612.00849 (`R^2 x T^2` with 't Hooft flux, not `R^4`); Shen arXiv:2611.39042 (anisotropic semi-strong couplings, 3D+); Piazza-Shen arXiv:2610.35286 (2D LSI all couplings); Goldstein-Guevara 3D abelian Higgs/scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0, 396 Lean files, Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0; not pure 4D YM); Yi Yu Zenodo 25530047 (SU(3) fixed-spacing plaquette certificate; no continuum/gap; no licence).
- External credit lines (as required by report README): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); KITP statements 3/4; rStation (cite only, no explicit licence, AI-generated); arhancanli/yang-mills-mass-gap (no licence, cite only); all other credits in `[internal archive]` §7 and `PUBLIC_SURVEY.md`.
- Label discipline from report adopted: `CLAIMED`/`UNREFEREED` for external items, no unverified external result treated as a 4D Wilson input.

---

## 5. OPEN items / blockers

1. **Actual 4D SU(2) Wilson**: the nonperturbative holonomy potential `V_eff^(s)` at `beta_eff=O(1)`, its oscillation/curvature along the principal tuning, actual flux/twist spectra and flux gaps, `(B^circ)`, `(B_tun)`, `E`, `P`, and the Clay mass gap all remain `OPEN`. This report proves/replicates only reduced-model algebra and numerical tables.
2. **Anisotropic actual Wilson**: the shape scaling of the exact one-loop continuum determinant is `PROVED`; shape dependence of the nonperturbative remainders (`V_inst`, `V_vort`, `V_glue`, higher loops) and of the principal tuning is not controlled. For needle-like shapes one-loop already exceeds the reduced-model threshold at `beta=1`; whether this survives finite-`N`/nonperturbative corrections is `OPEN`.
3. **report §4.3 erratum** must be propagated before public export of anisotropic tables; its principal `rho=2` numbers are unaffected. **report draft** should replace `C=Z_2(3/2)/(2 pi)` by the parity-restricted constant `0.50832...` and cite the parity condition. **earlier working reports** glueball-ratio correction (`2.09 -> 6.9091`, `Omega_glue(1) 4.520 -> 2.352`) should continue to be propagated.
4. **Sector-scalar model**: report's sector theorem (2.3) is not a theorem for arbitrary non-scalar sector blocks; any actual-Wilson use needs the sector-block reduction hypothesis stated explicitly (`PROVED-CONDITIONAL`).
5. **report sibling reports** report/014/015/016/017/018/019 were still at skeleton/draft snapshot when this report was finalized; report/017 check logs pass their own local checks (103/51 PASS) and report draft has the asymptotic-constant erratum above. No sibling claim was used as an input; the R2 replication here is independent.

---

## 6. Files and reproducibility

```
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log       # 147 PASS / 0 FAIL, exit 0, pure stdlib, ~10 s
python3 explore_shape.py > explore_shape.log
python3 explore_w37021b.py > explore_w37021b.log
python3 explore_ceven.py > explore_ceven.log
python3 trace_env.py > trace_env.log
```

`checks.py` sections: S0 constants/thresholds/window/roots/oscillators; S1 one-loop Ewald (principal values, `Z_3(2)`, cusp, triple-product/monotonicity identities, grid max, residuals, crossings); S2 anisotropic convexity/gap/one-loop homogeneity/corner max/fixed-product residual table/corrected crossings/envelope crossings; S3 sector budgets (traces, `theta_w^exc`, `tau_w`, ordering, twists, Walsh, gaps, crossings); S4 Weyl-cell adjudication; S5 prior-errata arithmetic.

---

## 7. Bottom line

- **Strongest verified result for Opening 2:** the exact continuum one-loop holonomy extrema theorem (`PROVED`, including the all-shape anisotropic version) and the exact certified `Omega_1l=2.06649415094156...`, threshold window `9.83723-12.09154` at `beta_eff=1`, sector budgets, and Weyl-cell repair are independently replicated with 147 stdlib checks.
- **New referee corrections:** report §4.3 aspect-crossing scaling is wrong for scale-dependent thresholds (corrected table supplied); the associated shape narrative flips once `Omega_1l` is included (anisotropy can make one-loop alone exceed `Omega_crit`; cube maximizes residual among sampled shapes); report draft asymptotic constant `C` misses the `m_1+m_2` parity restriction (`0.50832...`, not `1.43475`).
- **Status:** actual 4D SU(2) Wilson remains `OPEN`; no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
