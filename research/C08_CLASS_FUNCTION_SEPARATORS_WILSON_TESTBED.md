# earlier report - Exact finite-group / SU(2)-class testbeds for layered separators and the finite-box isotropic-Wilson avoiding property

## Integrator card

- **Slot / wave:** earlier report (Campaign C08, Computation/Certification 3, E3) · report · 2026-12-24.
- **Ledger item moved:** C08-L3 - Nonabelian layered separators: extend to real class functions/SU(2) classes and state what actual-Wilson property avoids them; flag toy-to-Wilson overclaims.
- **Exact claims and labels:**
  1. `PROVED` (constrained deterministic common-mode layered pure-link class; exact finite certification): for every real class function `g` on `G∈{S3,Q8,A4,2T}` and on `SU(2)` classes with `E_Haar g=0`, `v=E_Haar g²>0`, the earlier report hidden mode `f_4=g(σ_1)` is gauge invariant, exterior-visible from every fine cube (`P_x f_4=f_4`), has `E'_{n'}(f_4)=0` and `Var(f_4)=v>0`, forcing `C_A=+∞`. Non-class functions fail exterior visibility (exact Q8 counterexample).
  2. `PROVED` (exact rational Weyl catalogue `TOY`/kinematics): SU(2) Haar moments `E[t^{2k}]=Catalan(k)`; exact variances for non-character polynomial class functions and a 60-digit certified indicator class function `1{|Tr|≤1}−p`.
  3. `PROVED` (exact finite-box / low-D finite-group `TOY`): 2D Wilson transfer kernel is rank 1 with zero temporal covariance at zero temporal coupling (`q=1`) and rank `k(G)` with strictly positive temporal covariance at nonzero coupling (`q=2,3`) for `Z2,S3,Q8,A4,2T`; 3D `2×2×2` `Z2` enumeration reproduces slice factorization at zero temporal coupling and its failure (plus positive temporal loop correlation) under isotropic coupling.
  4. `OPEN`: actual finite-β 4D `SU(2)` Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `E`, `SC-W*`, `FT-W*`, mass gap, Clay. No actual-Wilson estimate is proved or refuted.
- **Scope:** finite-group and SU(2) class-function kinematics plus finite 2D/3D testbeds; the separator statements are constrained pure-link layered statements, not finite-β 4D Wilson Gibbs measures.
- **Constants:** `E'_{n'}(f_4)=0`, `C_A=∞`; SU(2) variances `{1,2,42,6,5,1}`; indicator `p=1/3+√3/(2π)=0.60899778104422935809...`, variance `0.23811948372743423522...`; `2T` variances `1,1,3`; 2D `L_t=2` covariances `15/17, 103208/103041, 2040/2149, 13005/8836, 1140/1807`; 3D `Z2`: `Z_sp=996872=2^7(353/4)²`, `Z_iso=350715824122369/2097152`, temporal correlation `315597033511425/350715824122369`.
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log}`; `python3 checks.py > checks.log` gives **170 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, no file reads/network.
- **Opening exploited -> result -> ledger change:** earlier report Thm 1/Cor 5 (deterministic common-mode separator with `g=Re χ_fund`), earlier report Thm 2 (full-support nonabelian latent-`τ` separator), earlier report open item on general class functions -> exact finite-group/SU(2) testbed certification for arbitrary real class functions and exact finite-box certification of the rank-one/zero-temporal-coupling versus isotropic-Wilson dichotomy -> C08-L3 real-class/SU(2) scope certified in the constrained class, avoiding-property testbed supplied, actual-Wilson targets remain `OPEN`.
- **One-line public summary:** Exact finite-group and SU(2)-class testbeds certify the class-function extension of nonabelian layered separators (`E'=0`, `C_A=∞`) and show with exact low-dimensional finite-group Wilson computations that nonzero temporal plaquette coupling destroys the rank-one/decoupled-slice mechanism that the separators require.

---

## 0. Result summary

1. **Actual 4D SU(2) Wilson scope.** None of the computations below is an actual finite-β 4D SU(2) Wilson theorem. The separators are constrained pure-link/layered measures; the isotropic-Wilson computations are exact finite-group toys on 2D and 3D `2`-tori. Every toy-to-Wilson reading is explicitly rejected in §5.

2. **Class-function extension of the deterministic common-mode separator, certified exactly.** The earlier report deterministic common-mode layered measure uses a compact group `G`, a nontrivial class function `g` of mean zero and variance `v>0`, and hidden common holonomy `σ_t` on non-path direction-1 lines. The proof of exterior visibility uses only the class-function identity `g(xσx^{-1})=g(σ)` and the geometry `n'^2<|S|`; it therefore extends verbatim from `g=Re χ_fund` to every real class function `g` on `G`, including `SU(2)` classes (Weyl-integration catalogue in §2). Exact enumeration over all `(σ,g_1,g_2)∈G³` for `G=S3,Q8,A4,2T` and genuine non-±1 class functions (S3 standard `(2,0,−1)`, Q8 2D `(2,−2,0)`, A4 `Re ω` values `(1,−1/2)`, 2T fundamental trace `(2,−2,1,−1,0)`) certifies: class identity on all pairs; `E[f_4]=0`; `Var(f_4)=v>0`; and exterior-line determination (hence `P_x f_4=f_4` for every cube footprint meeting at most one of the two lines, and `E'_{n'}(f_4)=0`). The split inequality `Var(f_4)/C_A+0≤E'=0` forces `C_A=+∞`. For the non-class Q8 function `h=1_{U=i}`, the class identity fails on `8/64` conjugation pairs and `E_{σ,g}[(h(gσg^{-1})−h(σ))²]=1/8>0`, so the class-function hypothesis is essential (`PROVED` exact finite check).

3. **Exact SU(2) class-function catalogue.** On `SU(2)` classes with Weyl measure `(2/π)sin²θ dθ`, `t=Tr U=2cosθ`, exact moments are `E[t^{2k}]=C_k` (Catalan: `1,1,2,5,14,42,132` for `k=0..6`, odd moments zero). Exact rational variances (all mean zero):
   `t²−1: 1`; `t⁴−2t²: 2`; `t⁵: 42`; `t⁶−3t⁴+t²: 6`; `t⁴−t²−1: 5`; `t³−2t: 1`.
   The genuinely non-character class function `g=1{|Tr U|≤1}−p` has `p=1/3+√3/(2π)=0.60899778104422935809...` and variance `0.23811948372743423522...>0` (60-digit `Decimal` certified). These certify the class-function moment catalogues needed by any `SU(2)`-class instance of the separator; `2T⊂SU(2)` provides an exact finite-subgroup instance with the same trace class function (`Tr`, `Tr²−1`, `Tr³−Tr`, variances `1,1,3` over the 24 elements).

4. **Finite-box isotropic-Wilson avoiding testbed (`PROVED` exact finite computations, `TOY`).**
   - **2D torus `L_s=1`, `L_t=2`, finite group `G`.** With Wilson plaquette weight `w(U)=q^{χ(U)}` (`χ` the fundamental/standard real character, `q` rational), the slice-to-slice transfer kernel is `k(U,U')=Σ_V w(V^{-1}UVU'^{-1})`, represented exactly on the `k(G)` conjugacy classes by `B_{a,b}=k(a,b)|C_b|`. Results:
     | `G` | `k(G)` | `q=1` rank | `q=2` rank | `Cov_χ` (`q=2`) | `q=3` rank | `Cov_χ` (`q=3`) |
     |---|---:|---:|---:|---:|---:|---:|
     | `Z2` | 2 | 1 | 2 | `15/17` | 2 | `40/41` |
     | `S3` | 3 | 1 | 3 | `103208/103041` | 3 | `552929/396900` |
     | `Q8` | 5 | 1 | 5 | `2040/2149` | 5 | `820/581` |
     | `A4` | 4 | 1 | 4 | `13005/8836` | 4 | `6681240/3157729` |
     | `2T` | 7 | 1 | 7 | `1140/1807` | 7 | `2580/2797` |
     At `q=1` (zero temporal plaquette coupling) `rank(B)=1` and temporal covariance of `χ` is exactly `0`; at `q=2,3` (nonzero coupling) `rank(B)=k(G)>1` and `Cov_χ>0` exactly. Direct brute-force `L_t=2,L_s=1` sums over `G^4` configurations match `Z=Tr(B²)` for `Z2,S3,Q8`.
   - **3D `2×2×2` torus, `G=Z2`, `q=2`.** Enumerating all `2^17` gauge-fixed link configurations (spanning tree fixed) gives: spatial-only (zero temporal plaquette coupling) `Z_sp=996872=2^7(353/4)²` (exact factorization into two independent 2D `2×2` slices, with 7 free temporal links), and temporal loop correlation `E[g(L_{t=0})g(L_{t=1})]=0`; isotropic (temporal and spatial plaquettes weighted) `Z_iso=350715824122369/2097152 ≠ 2^7(353/4)²` and `E[g(L_{t=0})g(L_{t=1})]=315597033511425/350715824122369>0`.

5. **What actual-Wilson property avoids the separators.** Every separator of C08-L3 has at least one of two non-Wilson features:
   - deterministic common-mode earlier report/earlier report separators are **singular constrained pure-link measures** (fibre links are pure gauge except special links; no positive density relative to Haar on all links; no temporal plaquettes), giving an exterior-visible hidden mode `f_4=g(σ_1)` with `E'_{n'}(f_4)=0`;
   - full-support latent-`τ` earlier report/earlier report separators have strictly positive density but **zero temporal plaquette coupling / product-over-time rank-one transfer**, so a single-time-slice hidden mode remains exterior-visible enough to force `C_A→∞`.
   An actual finite-β 4D `SU(2)` Wilson measure at `β_W>0` has the finite-action Gibbs density `exp(−S_W)` with `S_W=−β_W Σ_p Re χ_fund(U_p)`, hence (i) **full support** on all link configurations (positive density w.r.t. Haar; no flat fibres), and (ii) **nonzero isotropic temporal-spatial plaquette coupling** (no product-over-time factorization; transfer matrix is not rank one, the finite-group toy exhibiting rank `>1` and positive temporal class-function covariance when temporal plaquettes are on). Therefore the C08-L3 separators lie outside the finite-β isotropic Wilson class, and the rank-one/exterior-visible mechanism cannot be instantiated by an actual Wilson measure. This is a statement about the separator hypothesis, **not** a proof of actual-Wilson `(H2)_diag` or any bridge input.

---

## 1. Exact finite-group class functions and the two-line common-mode toy (`PROVED` finite checks)

Groups are built explicitly in `checks.py`: `Z2`, `S3` (permutations), `Q8` (unit quaternions), `A4` (even permutations), `2T⊂SU(2)` (24 scaled unit quaternions `q=2u`, exact integer product `q·q'/2`). Conjugacy classes, class-function constancy, means and variances are exact `Fraction`/`int` arithmetic.

For each `G` the tested mean-zero real class functions are:
- `S3`: `sign`, standard `χ_std` (`2,0,−1`), `χ_std+sign`; variances `1,1,2`.
- `Q8`: 2D character (`2,−2,0`), 1D `χ_i`, sum; variances `1,1,2`.
- `A4`: 3D character `#fix−1`, `Re ω` (`1` on `V4`, `−1/2` on 3-cycles), sum; variances `1,1/2,3/2`.
- `2T`: fundamental `SU(2)` trace `Tr=2Re u` (`2,−2,1,−1,0`), `Tr²−1`, `Tr³−Tr`; variances `1,1,3`.
- `Z2`: sign; variance `1`.

The two-line common-mode toy enumerates all `(σ,g_1,g_2)∈G³`: hidden `σ` uniform, exterior gauge `g_1,g_2` uniform, line holonomies `P_y=g_yσg_y^{-1}`, `f_4=g(σ)`. Exact checks verify for the full catalogue above: `g(g_yσg_y^{-1})=g(σ)` for all pairs, `E[f_4]=0`, `Var(f_4)=v`, and exterior-line determination. A cube footprint of side `n'=1` meets at most one of the two lines, so the other exterior line yields `P_y` and hence `f_4`; therefore `P_xf_4=f_4` pointwise and `E'_{n'}(f_4)=0`. Legal geometry rows `(n0,L0,b)∈{(2,8,2),(2,8,4),(2,8,8),(3,10,4),(2,16,2),(2,8,16)}` are checked exact: `n'^2<|S|` (`16<192`, `64<960`, `256<4032`, `144<1500`, `16<768`, `1024<16320`).

Non-class counterexample: `Q8`, `h=1_{U=i}`. The class identity fails on `8/64=1/8` pairs `(σ,g)` and `E[(h(gσg^{-1})−h(σ))²]=1/8>0`; exterior line data do not determine `h(σ)`. Hence arbitrary real class functions extend the separator mechanism, non-class functions do not.

## 2. SU(2) Weyl-integration catalogue (`PROVED` exact rational + 60-digit certification)

Haar probability on `SU(2)` classes is `(2/π)sin²θ dθ`, `θ∈[0,π]`, `t=2cosθ`; moments satisfy `E[t^{2k}]=C_k=binom(2k,k)/(k+1)` and odd moments vanish. `checks.py` recomputes `C_0..C_6=1,1,2,5,14,42,132` and evaluates `mean = Σa_m E[t^m]`, `Var=E[g²]−E[g]²` in exact `Fraction` arithmetic for the catalogue in §0.3. The indicator class function has exact `p=(2/π)∫_{π/3}^{2π/3}sin²θ dθ=1/3+√3/(2π)`; `p` and `v=p(1−p)` are evaluated with 60-digit Decimal (`π` by Machin's formula) and certified in rational brackets.

## 3. Finite-box isotropic-Wilson computations (`PROVED` exact finite sums, `TOY`)

**2D transfer kernel.** On `Λ_{L_t}×Λ_{L_s}` with `L_s=1` (one spatial link `U_t` and one temporal link `V_t` per time slice), each plaquette is `P_t=U_tV_tU_{t+1}^{-1}V_t^{-1}`. For a class-function weight `w`, summing `V_t` gives `k(U_t,U_{t+1})=Σ_{V}w(V^{-1}U_tVU_{t+1}^{-1})` and `Z_{L_t}=Σ_{U_0..U_{L_t-1}}∏_t k(U_t,U_{t+1})=Tr(B^{L_t})` with `B_{a,b}=k(U_a,U_b)|C_b|` on conjugacy classes. `checks.py` verifies `Z=Tr(B²)` directly from the group sum, computes exact ranks by `Fraction` Gaussian elimination and exact class covariance for `q=1,2,3`. At `q=1` (weight `1`, zero temporal coupling, infinite-temperature/decoupled slices) `B` is the rank-one matrix `|G||C_b|`; at `q=2,3` (strictly positive temporal plaquette weight) `B` has full class-space rank `k(G)` and positive temporal correlation.

**3D `2×2×2` `Z2` enumeration.** 24 links, 8 vertices, tree gauge fixing on 7 edges leaves 17 free bits (`131072` configurations). Plaquettes are 8 spatial (`x-y`) and 16 temporal (`t-x`, `t-y`) counting positions, with weights `q^{χ(U_p)}` (`q=2`). Exact integer/Fraction sums over all configurations verify the slice-factorization identity at zero temporal coupling (`Z_sp=2^7Z_slice²`) and its violation at nonzero temporal coupling, plus zero versus positive temporal Wilson-loop correlation. Because the spatial torus side is `2`, each plane's translated plaquettes coincide as edge sets; the enumeration is a finite-box mechanism testbed, not a thermodynamic-limit statement.

## 4. Reproducibility and files

Run from `the working archive report/`: `python3 checks.py > checks.log` (`170 PASS / 0 FAIL`, exit 0; pure Python 3 stdlib `fractions`, `decimal`, `itertools`, `sys`; no file reads, no network). Files: `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.

## 5. Toy-to-Wilson overclaim audit and scope flags

- **Do not cite earlier report/earlier report/earlier report or this report as an actual-Wilson counterexample.** All `E'=0`, `C_A=∞` separator statements are constrained pure-link layered model statements; actual 4D SU(2) Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `E`, `SC-W*`, `FT-W*`, continuum mass gap and Clay remain `OPEN`.
- **Do not read "finite-group nonabelian links with `2T⊂SU(2)`" as SU(2)-valued 4D Wilson.** `2T` is a finite subgroup used for exact trace/class-function arithmetic; no Haar integration over the continuous SU(2) link group or 4D plaquette dynamics is performed in the separator testbeds.
- **Do not read the SU(2) Weyl catalogue as a dynamical SU(2) theorem.** It certifies class-function kinematics (means/variances of explicit class functions); the separator extension itself is an exact deterministic layered construction, not a Wilson Gibbs measure.
- **Do not read the 2D/3D finite-group isotropic-Wilson toys as proving actual-Wilson `(H2)` or any bridge estimate.** They certify a mechanism dichotomy only: zero temporal plaquette coupling gives rank-one/decoupled slices and zero temporal class-function correlation; nonzero temporal plaquette coupling gives non-rank-one transfer and positive correlation. The statement "actual Wilson avoids the separator class" follows from its finite-β full support and nonzero isotropic temporal-spatial plaquette coupling, and does not supply the missing `SC-W*`/`FT-W*` Wilson estimates.
- **No `ϖ(g,m)` or `1−m^4` claim is made here.** Those computations belong to sibling C08 lanes (earlier report/earlier report/earlier report/earlier report); this report uses only the deterministic common-mode class-function extension and the exact avoiding-property testbeds.

## 6. Final labels

- **PROVED:** two-line common-mode class-function certification (`E'=0`, `Var=v>0`, `C_A=∞`, non-class counterexample); exact SU(2) class-function Weyl variance catalogue (rational entries + certified Decimal indicator); exact finite-group rank/covariance table and 3D Z2 slice-factorization dichotomy (finite-box `TOY` statements; exact arithmetic).
- **OPEN:** actual finite-β 4D SU(2) Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `E`, `SC-W*`, `FT-W*`, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
