# Opening 26 scouting synthesis: exact gauge compression, toron/flux sectors, and finite testbeds

**Slot:** report (S Scout, Opening 26) · **Wave:** report · **Date:** 2026-12-23
**Scope:** exact `A'` compression; full-space vs gauge-invariant H2; physical low-K covariance; toron and flux sectors; gauge-invariant 1D/2D/3D testbeds.
**Companion reproducible checks:** `research/OPENING26_SCOUT_checks.py` (`the working archive`), 48 PASS / 0 FAIL, pure Python 3 stdlib.
**Labels:** `PROVED` = complete finite/exact statement under displayed hypotheses; `NUMERICAL`; `PROVED-CONDITIONAL`; `OPEN`. All finite/toy statements are separated from actual 4D SU(2) Wilson.

## Verdict

Actual 4D SU(2) Wilson targets remain **`OPEN`**: no proof or refutation of gauge-invariant `(H2)`, uniform `alpha_D^{gi}`, `kappa^{gi}`/`(W)`, `(BL)`, `(X_avg)`, physical low-K covariance at weak coupling, nonperturbative toron fluctuation control, or the mass gap. Opening 26 is a bookkeeping/constant-budget and finite-testbed opening: it fixes what the physical quotient is, what full-space formulations cost, and what exact lower-dimensional toys say.

## 1. Exact compression and full-space vs invariant H2

- **`PROVED` (report..208; report Lemma 1.1; report Thm 2.1(1)):** the gauge average `Pi` commutes with `P'_x, L', Q, T_c, P_T, M_x, D_x, S, A` for every compact `G`, finite torus/graph, gauge-invariant probability measure (including every finite Wilson `beta_W` and tower intermediate law), equivariant block map and legal cube. Thus `L^2(mu')=A' oplus A'^perp` (`A'=Ran Pi`) is reducing, `A'=U A^c oplus H_perp`, and H2/BL/X_avg on mean-zero `A'` are exact compressions. Full-space norm equality `||S||_{full}=||S_{gi}||` is not established (`OPEN`); full space has an extra `A'^perp` block.
- **`PROVED` penalty budget (report T1):** with `lambda_min^perp := inf sigma(L'|_{A'^perp})`,
  `C_A^{min,full}=max(C_A^{min,gi}, 1/lambda_min^perp)`,
  and for `C_A >= 1/lambda_min^perp`, `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)`; below that floor no `C_B` works. Schur data `epsilon_parallel=inf sigma(U*L'U)` and `ell=||P L' U||` are identical in full space and on `A'`. Full space costs a single additive floor in `C_A` only.
- **`PROVED` product-Haar floor (report T2, proper cubes `n'>=2`, `n'<M`):** `lambda_min^perp=1` (single-link matrix coefficient), `C_A^{min,gi}=n'/(n'+2)`, `C_B^{min,gi}=1`, hence `C_A^{min,full}=1` and sharp inflation `(n'+2)/n'=1+2/n'`. Degenerate `4x2->2x1` (`M_y=n'=2`) gives gauge-invariant `C_A^min=1, C_B^min=1` exactly (our checks §F); `2x2->1x1` has `n'=1` and is outside the formula.
- **`PROVED` finite-beta strict separation (new in this slot, finite toy):** on 2D Z2 `2x2->1x1` (`n'=n=1, M=2`), exact enumeration for a single non-path link character gives full-space floor `1/E'(f)` versus certified gauge-invariant upper bounds `CA_hi` from report (`z2_2d_results.json`):

  | `m=tanh beta` | exact `E'(f)` | exact full floor `1/E'` | gauge-invariant `CA_hi` | separation |
  |---:|---:|---:|---:|---|
  | `0` | `1` | `1` | `50001/100000` | floor `> CA_hi` |
  | `1/2` | `75/119` | `119/75 = 1.586667` | `75719/100000` | `1/E' > 1 > CA_hi` |
  | `4/5` | `45387/376187` | `376187/45387 = 8.288431` | `97329/100000` | `1/E' > 1 > CA_hi` |

  Hence for `m>0`, full-space H2 fails at `C_A=1` whenever gauge-invariant H2 holds with `C_A<=CA_hi<1`. This extends the `beta=0` inflation to finite coupling in an exact toy. Caveat: sub-legal `M=2` toy; only the full-space floor is computed here; `CA_hi` is report's certified exact rational bracket.
- **`PROVED` T3 dictionary (report):** Schur/fibre operators split `X=X_{gi} oplus X_perp`; `alpha_D=||D^{-1}||=max(alpha_D^{gi},alpha_D^perp)`, `kappa=max(kappa^{gi},kappa^perp)`. Only `A'` is physical; naive full-space `alpha_D`/`kappa` may be dominated or infinite from gauge-variant zero modes. Downstream R2/weighted targets must be stated on `A'`.

## 2. Gauge-invariant testbeds, toron and flux sectors

- **1D `PROVED` (report Thm 2.1; our §A):** straight-path coarse holonomy equals fine holonomy, so on `A'` `Q=I, P=0, S=0`; canonical `n'=2` Z2 `4->2` frontiers are gauge-invariant `(C_A=0, C_B=1)` and full-space `(1,1)`, with `E'(h)=E^c(h)=2`, `E'(f0)=1`. This confirms the report erratum to report (whose `1/4` normalization doubled forms).
- **2D Z2 exact toys:** `4x2->2x1` product-Haar Walsh frontier `gi C_A^min=1, C_B^min=1` (our §F); flat orbit fraction at `m=1/2` is `6561/32896=0.19944674` (report). Square `4x4->2x2` separates at `beta=0`: `gi C_A^min=1/2, C_B=1` vs full `C_A^min=1` (earlier working reports; finite-`m` full frontier `OPEN`). report `2x2->1x1` exact rational brackets: `m=0: CA=1/2, CB=1/2`; `m=1/2: CA≈0.757187, CB_inf≈1.03054`; `m=4/5: CA≈0.973284, CB_inf≈8.34845`. Distinct tori - do not merge constants.
- **3D Z2 `2x2x2` flux-sector table `PROVED` (report; leading order independently re-derived here):** 131072 gauge orbits, 8 flux classes `w in H^2(T^3,Z2)`, exact polynomials depending only on Hamming weight `|w|`, palindromic, `Z_w(0)=2^17`, first splitting at order `m^4`: `[m^4](Z_w-Z_0)=-4|w|2^17`. Derivation (our §C): exactly 6 closed 4-plaquette 2-cycles (the six coordinate 2-torus slices); each has `prod_A sigma=+1` identically; a representative cocycle `eta^w` has odd intersection with exactly `2|w|` slices, each contributing `-2*2^17`. At `m=1/2`: `Z_0=36737377/128`, `Z_1=22593825/128`, `Z_2=15667425/128`, `Z_3=11763873/128` (ratios `0.6150, 0.4265, 0.3202`). Twisted sectors are different measures `mu_{eta^w}`, not subspaces; uniform bounds require `sup_w`. No 3D H2 constants are computed; minimal `2x2x2` with `n'=2=M` is degenerate for product-Haar H2 (`L'=I`, `Q=L_c=0` on mean-zero), so a non-degenerate 3D H2 testbed (`4x4x2`/`4x4x4`) is `OPEN`.
- **Toron sectors `PROVED` Z2/abelian statement; SU(2) fluctuations `OPEN`:** physical flat torons are retained by compression; straight-path blocking preserves length-`2L` holonomy (`A_mu->2A_mu`); on the flat law `Q=I, P=0, S=0` (benign for H2). In Z2 torus Wilson models, closed 1-cochains translate configurations preserving plaquettes, so the `2^d` holonomy/toron classes have equal total weight `Z/2^d`; flat configuration count is `2^{V-1+d}` (`32` on 2D `2x2`, `1024` on 3D `2x2x2`). Our §D verifies 3D `2x2x2` at `m=1/2`: `Z=616350909202432`, flat config weight `289207845356544`, flat fraction `282429536481/601905184768≈0.4692`, each of 8 toron classes weight `Z/8`; 2D `2x2` flat fraction `81/136≈0.5956`. **Flat-config fraction ≠ toron-sector fraction.** Nonperturbative SU(2) toron fluctuation control remains the mass-gap route/principal-box `OPEN` problem; reduced-model toron obstructions (earlier working reports) are not compression results.

## 3. Physical low-K covariance

- **`PROVED` exact free-Gaussian corner; `NUMERICAL` free-Maxwell low-K:** report computes `C_c(K_*)=2/(2d+m^2)(I-J/d)` exactly for `d=1..4`, `m^2=0,1,10` (independently re-derived in our §G), and transverse projected `lambda_min(L)=L^2/(2^{d-2}pi^2)+O(1)` along `K=(2pi/L,0,...)` (`d=2,3,4`, `L=8..64`; e.g. `d=4,L=64: 104.075787` vs `103.805`). This is massless free-Maxwell `L^2` growth, **not** a massive/Wilson bound; physical low-K covariance does not supply a uniform low-K estimate or gap input.

## 4. External comparators (from earlier working reports; no 4D inputs)

- **No external estimate closes or directly bounds `E`, `(H1)`, `(H2)`, or `P`; all `OPEN`.** No external work on exact gauge compression/full-space-vs-invariant H2/toron H2 testbeds was found.
- **Francescato 3D SU(2) Wilson** (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, AI-generated, unrefereed): computer-certificate-assisted transfer gap, dyadic unique periodic limit, area law for `0<beta<=1.80`, conditional on arithmetic/implementation certificate hypotheses. 3D, not 4D; comparator only.
- **Misumi arXiv:2612.00849:** SU(2) Wilson on `R^2 x T^2` with unit magnetic `'t Hooft` flux, fixed compact `N`, weak `g0->0`: vacuum, clustering, area-law upper bound, gap `-> omega_0(N)` with `omega_0(N)=2 arcsinh(sin(pi/(2N))) -> 0` and `N omega_0 -> pi` (report audit). Adjacent regime only; not 4D `R^4`, not electric centre flux `e in Z2^3` or cubic twist ratios, not uniform in `N`.
- **Goldstein-Guevara 3D abelian Higgs/scalar QED3** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0): rigorous + Lean gap in 3D Higgs phase, not pure 4D YM; Lean/method infrastructure only.
- **Other comparators (`CLAIMED`, not weak-coupling 4D inputs):** Piazza-Shen arXiv:2610.35286 (2D SU(N) volume-uniform LSI all couplings), Shen arXiv:2611.39042 (anisotropic semi-strong), Nissim arXiv:2510.22788 (U(N) 't Hooft large-N), rStation AI strong-coupling papers (cite only; no explicit licence; `beta_W<1/8`, `<9/56`), an external public claim Haldane gap + Grover arXiv:2611.07400 (purity bootstrap templates), arhancanli/yang-mills-mass-gap (no licence; cite only; WIP conditional), Yi Yu Zenodo 25530047 (no licence; cite only; exact rational certificate packaging), Smith Zenodo 24094979, One Cube `2610.00341v7`, da Silva Jr, Rémondière, Maloney, George, Agience/Sessford, Cohen one-phase equivalences.

## 5. Credits

Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5). an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence from 4D Wilson lattice, no unique infinite-volume limit and no mass gap). L. Alpöge and E. Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence; do not copy). KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25). M. Goldstein and A. Guevara (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0); S. Armstrong `scottnarmstrong/balaban-lean` and `yang-mills-informalization` (Apache-2.0); M. Hairer et al. `hairer/humanise-yang-mills` (CC-BY-4.0); A. Francescato (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0); T. Misumi arXiv:2612.00849; J. Piazza & H. Shen arXiv:2610.35286; H. Shen arXiv:2611.39042; R. Nissim arXiv:2510.22788; T. Grover arXiv:2611.07400; rStation papers (AI-generated, cite only); arhancanli/yang-mills-mass-gap (no licence, cite only); Yi Yu Zenodo 25530047 (no licence, cite only); full credits in `the working archive` §7-§8. Internal neighbouring slots credited in the private report: report (T1-T3, 3D flux table), report (exact 2D Z2 brackets, toron weights, free-Maxwell covariance), report (product-Haar gauge-invariant fibre baseline), report (twist/flux audit), report..208/205 (compression).

## 6. Three concrete next attacks and OPEN items

1. **Finite-`beta` full-space vs invariant Pareto frontier and `lambda_min^perp`** on 2D Z2 `2x2->1x1` (full dim 256, exact rational) and `4x4->2x2` (gauge-invariant 131072 orbits + representation blocks): exact full-space `C_A^min,C_B^min` versus gauge-invariant values; rational witness and PSD certificate. Closes the finite-`m` gap left by T1/T2 and tests full-space failure at `C_A=1`.
2. **Twisted-measure H2 table and toron budget:** exact `(C_A^min,C_B^min)` per cocycle class `w in H^2(T^2,Z2)` on 2D Z2 `4x2->2x1` at `m=1/2` (and/or holonomy-sector restrictions), computing `sup_w`, and distinguishing toron-class weight `Z/2^d` from flat-config fraction; tests whether single-sector estimates can control twisted sectors and ties to the report `S_3` twist-blind counterexample.
3. **Physical low-K spectrum and `D_block`/`alpha_D` on `A' oplus A'^perp`** for 2D Z2 `4x2->2x1` at `m=0.2,0.5,0.8`: determine `lambda_min^perp`, locate slow modes (physical vs gauge-variant), and compute exact `alpha_D^{gi},lambda_min(D_block^{gi})` versus full-space values, extending report's `beta=0` baseline (`lambda_min(D_block^{gi}) >= (1+1/n')^2`, `alpha_D^{gi} <= (1+1/n')^{-2}`).

**OPEN:** actual 4D SU(2) Wilson `(H2)` on `A'`; uniform `alpha_D^{gi}`, `kappa^{gi}`, `(W)`, `(BL)`, `(X_avg)`, `(H1)`; uniform-in-`(L,n')` finite-`beta` `lambda_min^perp`; 3D/SU(2) sector-uniform H2 constants `sup_w`; nonperturbative toron fluctuation control; physical low-K covariance at weak coupling; mass gap. No finite/toy result in this note is a 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
