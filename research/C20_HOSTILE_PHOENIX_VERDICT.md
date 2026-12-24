# Hostile Phoenix: Independent Proof/Refutation Verdict, Obstruction List, and Finite-Box SU(2) Wilson Constants

**Scope labels (once):** this report collects exact model-class theorems, exact finite-torus and finite-volume actual 4D SU(2) Wilson results, certified computations, a conditional proof blueprint, and an obstruction list. **Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, and the Clay problem remain OPEN; no result below is a continuum or mass-gap theorem or a Clay proof.** Labels `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` apply per row, with actual-Wilson versus model scope stated explicitly.

## 1. Final verdict and conditional blueprint

**Verdict.** The hostile campaign did not find a complete proof or an actual-Wilson counterexample to the Clay statement. It reduced the shortest constructive-QFT proof chain to two named `OPEN` inputs and produced a decisive obstruction list plus killed-route map.

**Conditional constructive-QFT chain (`PROVED` abstract; `PROVED-CONDITIONAL` on the two OPEN inputs).**

1. Finite-volume Wilson Gibbs measure on a finite torus exists for every `beta > 0`, is reflection-positive and positivity-improving (standard).
2. Normalized positive transfer operator `T_{N,s}` has simple Perron eigenvalue `1` and gap `gamma_{N,s} = -log r_1 > 0`; physical finite-box excitation energy is `Delta_{N,s} = N gamma_{N,s}` with lattice spacing `a_N = 1/N`.
3. Lemma 1 (`PROVED`): connected correlations satisfy `|corr(f,g;tau)| <= ||f||_infty ||g||_infty exp(-Delta_{N,s} tau)`; exact constant, no volume factor.
4. Lemma 2 (`PROVED`): uniform exponential decay `<= C_f exp(-m tau)` on a dense local subspace forces the OS Hamiltonian spectral measure to have no support in `[0,m)`.
5. Theorem 1 (`PROVED` abstract): uniform rescaled gap `(UG-W)` plus a continuum/thermodynamic reflection-positive limit `(E-OS)` implies an OS mass gap `>= c`.
6. `(UG-W)` (`OPEN`, failing lemma): along principal tuning `a_N = 1/N`, spatial side `2 floor(Ns)`, there exist `c>0, N0, s0` with `-N log(lambda_1/lambda_0) >= c` for all `N>=N0, s>=s0` (equivalently lattice gap `gamma_{N,s} >= c/N`).
7. `(E-OS)` (`OPEN`): existence/tightness of the continuum thermodynamic limit and OS reconstruction.
8. Five weaker quantifier routes are killed by exact free-scalar/rational-transfer counterexamples (Table 1).

**Consumer cut-set (`PROVED` conditional contract; six OPEN actual-Wilson leaves).** A machine-checked acyclic dependency graph has six OPEN leaves that block every path to the continuum mass gap: (i) finite-volume estimate class `E` / `(B_*(x))` / FVC; (ii) `(H2)_diag` split inequality along the straight-path dyadic tower with uniform constants; (iii) `Def.-44` diagonal limit/nontriviality `H != C Omega`; (iv) uniform `Z`/AC regularity; (v) Smith existence stack (Balaban `(B1)-(B3)`, `(I1)` OPE, `(I2)` increment-birth/stress, `(SP)`/UV transfer, literal L10 containment); (vi) Smith OS/Wightman extras (covariance, clustering, stress tensor/OPE short-distance law, reconstruction).

Exact consumer constants: `D_* = 2/137`, `C_* = 1708/25`, `q_max = 3416/3425`, `delta_10^max = (25/1708)(3416/3425)^1024 = 9.8926626483e-4`, `x_* = 0.002711571818...` (unique root of `Phi_*(x)=2/137`), `s_* = e^{x_*}-1 = 0.002715251454...`. `E <=> (B_*(x))` on `[delta_10^max, x_*]` is a finite-volume equivalence only, not mass-gap equivalence. For the block-spin route, `(H1)+(H2)_diag => BP(n_k,varpi)` with `varpi=min(1/2,1/C_A)/Gamma`; baseline continuum gap `m_* = 16 varpi/(625 e^2 ell)`, improved `m_*^{imp} = varpi/(16 e^2 ell)` only if `n_k -> infinity` (ratio `625/256`).

## 2. Obstruction list: proved no-go and counterexample results

### 2.1 Exact finite-torus no-go to 4D Wilson-only exact RG closure

On the actual periodic 4D SU(2) Wilson torus of side `L>=4`, weight `exp((beta/2) sum_P chi_{1/2}(U_P))`, integrating out one link gives a marginal weight that is **not** single-plaquette Wilson form `C(beta) + sum_{P not containing g} b_P(beta) chi_{1/2}(U_P)` for any real per-plaquette couplings, for every sufficiently small nonzero `beta` (`PROVED` local no-go; `COUNTEREXAMPLE` to the 4D single-link Wilson-closure bridge).

Proof: each link lies in `2(d-1)=6` plaquettes (at L=4: 1536 total, 6 incident, 1530 remaining); the `C(6,2)=15` unordered pairs generate 15 distinct six-link loops `gamma_pq = B_p B_q^{-1}`, each with six distinct links avoiding `g`; every remaining plaquette meets a loop in at most 2 links. With `x=beta/2` and character coefficients `c_j(x) = d_j I_{d_j}(2x)/x`, Schur orthogonality gives `log Z_g = 6 log c_0(x) + (c_{1/2}/c_0)^2 (1/2) sum_{p<q} chi_{1/2}(gamma_pq) + O(x^4)`, and `(c_{1/2}/c_0)^2/2 = x^2/2 - x^4/6 + ... = beta^2/8 - beta^4/96 + ...`. The Fourier projector onto a six-link fundamental mode vanishes on constants and on all four-link plaquette characters but is nonzero on the six-link loop character, so the nonzero `beta^2` coefficient persists. Scope: actual 4D SU(2) Wilson finite-torus local marginal only; general-action constructive RG is unaffected; no continuum, thermodynamic or mass-gap claim.

### 2.2 Finite-volume curvature ceiling on actual 4D SU(2) Wilson

On any finite 4D hypercubic box with canonical product metric (`SU(2)=S^3` unit round), `Ric = 2g` (`PROVED`). Each plaquette Hessian satisfies `Hess V_p >= -5 beta sum_{e in p} |X_e|^2` (envelope constant `5 = sqrt(4^2+3^2)` exact at the abstract extremal corner). Summing over 6 plaquettes per link gives `Hess V_beta >= -30 beta g`, so `Ric + Hess V_beta >= (2 - 30 beta) g` and `CD(2 - 30 beta, infinity)` holds for `0 <= beta < 1/15`, with Poincare lower bound `2 - 30 beta`. Linkwise, `(Ric + Hess V_beta)(X,X) >= (2 - 6 beta)|X|^2` with exact minimum `2 - 6 beta`, attained at one link `-I` and all others `I`: threshold `beta = 1/3`. For every `beta > 1/3`, `CD(rho, infinity)` fails for every `rho > 0` on every torus `L>=2` (eigenvalue `2 - 6 beta`, e.g. `-4` at `beta=1`); the exact full-CD threshold satisfies `1/15 <= beta_CD <= 1/3`. At the witness configuration the Wilson action has Hessian eigenvalue `-6 beta` for every `beta>0`, so it is not geodically convex/strongly log-concave at any positive coupling. Scope: finite-volume actual SU(2) Wilson, method-class curvature obstruction for canonical-metric Bakry-Emery routes; quotient/gauge-fixed metrics and non-curvature stochastic localization are outside this ceiling; continuum/mass gap remain OPEN.

### 2.3 Sharp finite-data boundaries (model class)

- **Trace dimension (`PROVED`).** For PSD symmetric matrices with at most `K` nonzero eigenvalues, traces `p_1,...,p_K` determine the nonzero spectrum and gap by Newton identities. At dimension `K+1`, `K` traces leave the gap undetermined: two strictly positive rational symmetric `(K+1)x(K+1)` matrices share `p_1..p_K` and have different gaps for every `K>=1` (explicit rational pairs for `K=1,2,3`). The seed Thue-Morse construction uses dimension `2^K`, not `2^(K+1)` (erratum below); the sharp minimal dimension is `K+1` (`2,3,4`), tying at `K=1`. Escape hatch: a priori state-space bound `d<=K` or the `(K+1)`-th trace.
- **Loop moments (`PROVED`/`COUNTEREXAMPLE`).** In the single-plaquette SU(2) model at zero coupling, minimal atoms to match `W_1..W_N` is `r_N = ceil((N+1)/2)`. The `r`-point Gauss measure of the semicircle law matches `W_1..W_{2r-1}` and differs at `W_{2r}` by exactly `-1`. Explicit minimal 3-atom measure `nu_3 = (1/4)(delta_{sqrt2}+delta_{-sqrt2}) + (1/2) delta_0` has moments `1,1,2,4,8`, matches Haar `W_1..W_5 = 0,-1,0,0,0` and gives `W_6 = -1` against Haar `0`. Matching all windings determines Haar uniquely by polynomial density. Scope: single-plaquette `x=0` moments only; not a full Schwinger-Dyson solution.
- Both finite-data obstructions are logically independent, are not actual-Wilson no-go theorems, and are each removable by explicit hypotheses; they are removed from the load-bearing actual-Wilson bottleneck list.

### 2.4 Refutation of naive Schur-complement / DtN gap persistence (`COUNTEREXAMPLE`/`PROVED`)

For every `epsilon in (0,1)` and every `delta_S in (0,1]`, the infimum of the relative spectral gap `Delta(T)=1-lambda_2/lambda_1` over PSD block matrices `T=[[A,B^T],[B,D]]` with `D>0`, Schur complement `S=A-B^T D^{-1}B`, `Delta(S)=delta_S`, and `0 <= C:=B^T D^{-1}B <= (1-epsilon)S` is exactly `0`. Explicit 2x2 rational witness `S=[1], D=[1], B=[1/10]`, `T=[[101/100,1/10],[1/10,1]]`: `det T=1`, `Delta(T)=0.181201093... < 1/5 < 99/100 = epsilon delta_S` (exact certificate `p(111/100)=1/1000>0`, `(111/100)^2<5/4`). Family `T_m=[[1+1/m^2,1/m],[1/m,1]]` has `Delta(T_m)<5/m` (`p_m(1+2/m)=(3m-2)/m^3>0`), and a 3x3 rational witness covers every `delta_S in (0,1]`. The simplicity clause fails independently for `T=I_2`. Sharp scalar 2x2 bound: `Delta(T) >= rho_min(c) = 2 sqrt(c(1+c)) - 2c`, attained iff `d=s(1+c)`; the claimed `(1-c)` bound holds in the scalar class iff `c >= 1/3` (equality at `c=1/3`, `T=[[4/3,2/3],[2/3,4/3]]`, eigenvalues `2,2/3`). Scope: pure finite-dimensional linear algebra; Wilson-specific DtN cone/transfer lemmas remain OPEN; no actual-Wilson bridge status changes.

### 2.5 Finite Z_2 stochastic/optimization testbeds (model class)

Exact enumeration on 2D tori `L=2,3,4` and 3D torus `L=2` (up to 131072 gauge orbits). In 2D the single-link minimax barrier equals the starting unsatisfied-plaquette count, so non-ground local minima are flat plateaus with no activation barrier above their own energy; in 3D `L=2`, exactly 48 states at energy 4 have barrier 6 and no state has larger excess. At `tanh(beta)=1/2` (`r=3`, `beta=log 3/2`), the exact local single-link heat-bath gap on 2D `L=2` lies in the certified rational bracket `(0.07278, 0.07279981378169509)` (width below `2e-5`), the numerical `L=3` gap is `0.058068395185` (Ritz residual `1.3e-12`), and the single-plaquette local gap is `1/2`; single-plaquette gaps are not volume-uniform even in this Z_2 toy class. No 4D SU(2) barrier, phase transition or mass-gap conclusion follows.

## 3. Independent finite-box actual 4D SU(2) Wilson computation

**Convention.** Links are SU(2) quaternions; `chi_f(U)=(1/2) tr U in [-1,1]`, Haar `E[chi_f^2]=1/4`; action `S = beta sum_p (1 - chi_f(U_p))`, Boltzmann weight proportional to `exp(beta sum_p chi_f(U_p))`. In the trace convention `exp(x tr U_p)`, `x=beta/2`. Periodic `L^4` boxes, `6 L^4` plaquettes.

### 3.1 Exact low-order coefficients (`PROVED`, exact rational)

Write `<chi_f>(beta) = N/Z`, `N = int chi_0 exp(beta sum_p chi_p)`, `Z = int exp(beta sum_p chi_p)` over Haar links. Because each link occurrence must be even:
- `n1 = int chi_0 sum_p chi_p = int chi_0^2 = 1/4`;
- `z2 = int (sum chi)^2 = N_p/4` (cross terms vanish: a distinct plaquette leaves an unpaired link);
- `n3 = int chi_0 (sum chi)^3`: contributions are `chi_0^4` (`1/8`), `3 sum_{j!=0} chi_0^2 chi_j^2`, and four-distinct-face closed surfaces; three-plaquette and odd terms vanish.
- Hence `c3(L) = -1/96 + (1/2) sum_{j!=0}[I(0,j)-1/16] + sum_{closed 4-face sets containing 0} I_4`.

For any two distinct plaquettes `p != q`, `I(p,q) = int chi_p^2 chi_q^2 = 1/16`: if disjoint, this factorizes as `(1/4)(1/4)`; if they share links, the exclusive product of `p` contains at least one independent Haar link (product of independent Haar links is Haar), so conditional on all `q` links `E[chi_p^2]=1/4`, and `E[chi_q^2]=1/4`. Thus the pair sum vanishes identically on every `L>=2`. Exact link-parity enumeration shows the only closed 4-face set containing a fixed face is the unique 2x2 parallel slice on `L=2`, with exact Haar integral `I_closed = 1/256`; on `L>=3` no closed 4-face set exists.

**Exact results:** `I2 = int chi_0^2 = 1/4`, `I4 = int chi_0^4 = 1/8`; `<chi_f>(beta) = beta/4 + c3(L) beta^3 + O(beta^4)` with
- `c3(L=2) = -5/768` (equivalently `-1/96 + 1/256`),
- `c3(L>=3) = -1/96`,
- finite-volume shift `c3(2^4) - c3(3^4) = 1/256`.

The `1/256` shift is a genuine finite-volume winding contribution of the smallest torus; `2^4` is not in the thermodynamic strong-coupling class at order `beta^3`.

### 3.2 Heat-bath Monte Carlo (`NUMERICAL`, finite box only)

Exact conditional SU(2) heat-bath per link: given staple vector `S` (sum of six staple quaternions), sample `q in S^3` with density proportional to `sqrt(1-x^2) exp(kappa x)`, `x = q·S/|S|`, `kappa = beta |S|`, using exact truncated-exponential proposal and `sqrt(1-x^2)` rejection; direction uniform in the 3-space perpendicular to `S`. Deterministic seeds; 10-batch error bars; integrated autocorrelation estimated by blocking. Sampler validated at `kappa=2`: sample mean `0.43277` vs exact `0.43313` (error `0.00036`), second moment `0.35020` vs exact `0.35031`. The staple identity `sum_{p containing link} chi_f(U_p) = q_link · S` is checked separately.

Finite-box results:

| `L` | `beta` | therm | sweeps | `<chi_f>` | batch error | `<chi_f^2>` | `tau_int` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 0.2 | 20 | 120 | 0.044721 | 0.005553 | 0.251600 | 0.257 |
| 2 | 1.0 | 20 | 160 | 0.242760 | 0.002104 | 0.280210 | 0.000 |
| 3 | 1.0 | 8 | 24 | 0.240766 | 0.006589 | 0.280155 | 0.232 |
| 4 | 1.0 | 2 | 6 | 0.233051 | 0.006728 | 0.275007 | 0.000 |

At `beta=0.2`, `L=2`, the Monte Carlo value `0.044721 +/- 0.005553` is consistent with the truncated exact series `0.05 - (5/768)(0.008) = 0.049948` within the finite-sweep error. At `beta=1.0` the three boxes give `0.242760 +/- 0.002104` (`L=2`), `0.240766 +/- 0.006589` (`L=3`), `0.233051 +/- 0.006728` (`L=4`, only 6 sweeps); all are consistent within errors, with finite-volume spread below `0.01` and a decreasing trend from `0.243` toward `0.24`. Errors are 10-batch errors; `tau_int=0` means blocking did not resolve positive autocorrelation at this sweep count. Because the `L=3,4` runs are short exploratory benchmarks, these values are not precision measurements. This is a finite-box computation only: no transfer gap, toron effective potential, thermodynamic limit, continuum limit or mass gap is computed here.

## 4. Killed false routes (quick reference)

| Route | Exact kill / correction |
|---|---|
| Trace-only transfer data determine the gap | Sharp dimension `K+1`; seed dimension `2^K` not `2^(K+1)`; escape `d<=K` or `(K+1)`-th trace |
| Four-atom loop measure minimal, finite moments structural | Minimal atoms `ceil((N+1)/2)`; 3-atom `nu_3` gives `W_6=-1`; Gauss mismatch `-1` at `W_{2r}`; infinite data determines Haar |
| 4D Wilson-only exact RG closure | 15 six-link loops at `beta^2/8`, Fourier support obstruction on finite torus `L>=4` |
| Single-plaquette / global heat-bath gap gives volume-uniform gap | Single-plaquette only; Z_2 local gap `0.07280 -> 0.05807` vs `0.5`; actual Wilson CD fails for `beta>1/3` |
| Convex action / PSD Hessian | Witness `L=-I` Hessian eigenvalue `-6 beta` for every `beta>0` |
| Bakry-Emery CD at `beta~1` | Linkwise threshold `beta=1/3`, failure `2-6 beta<0` for `beta>1/3` |
| Schur-complement/DtN `Delta(T)>=epsilon delta_S` | 2x2/3x3 rational witnesses, inf gap 0; sharp scalar bound `2 sqrt(c(1+c))-2c`, `(1-c)` iff `c>=1/3` |
| Finite-box gap implies volume-uniform gap | Massless free scalar `Delta_s=pi/s -> 0` |
| Uniform lattice-unit gap implies finite mass | 2x2 stochastic family `gamma=log 2`, physical correlations `2^{-N tau}->0` (ultralocal) |
| Fixed-beta strong-coupling bound implies principal tuning | Wrong quantifier `beta_N`; beta-uniform implies ultralocal limit |
| One-box trace bound `X<=c` implies mass gap | Gives only `E_1>=a_*/s -> 0` |
| Nonabelian Griffiths / beta-monotonicity | Finite-volume SU(3) counterexample on `M>=63` (62-link loop, leading `-beta^56/(9*18^56)`); kills general nonabelian use |
| Axial real-trace plaquette rate implies weak-coupling gap | Claimed external rate `M_mu->0`; observable-specific, unrefereed, not a Wilson theorem |
| Z_2 Knabe rectangle positivity lifts to SU(2) | `K_rect<0` on `[1/4,1)`, `gamma_cube<=0.663727<2/3`; Z_2 heat-bath is not OS gap |
| `E <=> mass gap`, mass-gap iff `B_*`, `S1_5` weakest, improved H2 constant without `n_k->infty`, factor-7 flux gap, CB1 X-form all `epsilon` | Corrected: finite-volume `E` equivalence only; `S1_5` counterexample `D=0.01459676<2/137` while false; factor-7 `8.9435/8.9444` withdrawn (generic `log(1/q_*)=6.998509...`, orbit-3 `8.097121...`, sevenfold `8.944419...`); improved `m_*^{imp}` needs `n_k->infty` |
| 4Y-M v5 unconditional finite-tori Clay proof | README/Crossref v4: orbit bound `(A)` proved only up to `beta=0.3484` (base box `0.3626`); `D^rest` unbounded; first strip beyond `0.3626` not proved; v5 DOI unregistered at fetch |
| SO(3)/adjoint log 8 plateau as SU(2) counterexample or ignored | Physical plateau MODEL; finite GF(2) count `2k1-k2=3` bits (4D; 0 in 2D, 1 in 3D); insert `q=8` slack |
| C25 model results as actual-Wilson progress | Trace pair, 2D RG mismatch, loop-moment measure and single-plaquette heat-bath gap are model-class facts only |
| Exact gap brackets printed as identical 12-dp closed endpoints | Rounded display only: exact `gap(1)=0.56687257327768824...`, `gap(1/2)=0.75980627612991026...`; outward 12-dp brackets `[0.566872573277,0.566872573278]`, `[0.759806276129,0.759806276130]` |

## 5. Errata, constants and scope guards

- **Trace dimension erratum:** `|A_m|=|B_m|=2^(m-1)=2^K` for `m=K+1`; dimensions `2,4,8` for `K=1,2,3`; explicit `K=2` pair is `4x4=2^2`; remedies in the seed report/dossier and one comparison are corrected.
- **Monotonicity erratum:** `g(X)=2X-log(1+(e^X-1)^2)` is increasing only on `[0,ln 2]`, with `g'(1) = -0.3634576607`; all main thresholds use `X<=x_M=1.2204796621e-4` and are unaffected.
- **Thresholds:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4`; `a_*=log(1/delta)=9.0108523115...`; `epsilon_c=log(1+delta^2)=1.49029802017...e-8`; `2c-1/4097=1/16781312>0`; displayed `(CB1)` in X form is false for `0<=epsilon_*<epsilon_c`; use terminal `psi<=1/4097-C` or `2 delta-C>=epsilon_c`; `B`-pattern does not imply `M`-pattern at the same box.
- **Display erratum:** outward 12-dp brackets for the single-plaquette heat-bath gap at `x=1` and `x=1/2` are `[0.566872573277, 0.566872573278]` and `[0.759806276129, 0.759806276130]`; certified widths are far below `1e-70`.
- **Continuity clarification:** the abstract cutoff-scaling theorem requires strong continuity of OS time translations (automatic for `e^{-tau H}`, `H>=0`) to pass from integer lattice times to arbitrary physical `tau`.
- **Adversarial audit outcome:** all load-bearing claims in the wave survive independent exact recomputation; the only substantive mathematical-text erratum is the trace-bootstrap dimension; no audited report promotes a model, 2D, single-plaquette, finite-torus local, finite-volume, or conditional result to actual 4D SU(2) Wilson continuum existence or mass gap.

## 6. Files and reproducibility

- `c20_wilson_box.py` (companion script, pure Python 3 standard library, deterministic, no network/file reads): exact tensor contraction for `c3(2^4)=-5/768`, `c3(3^4)=-1/96`, closed 4-face integral `1/256`, heat-bath sampler moments, and finite-box heat-bath Monte Carlo; prints PASS/FAIL summary.
- `c20_wilson_box_output.txt`: captured output of the run.
- `c20_hostile_checks.py`: pure-stdlib deterministic check script (`SUMMARY PASS=29 FAIL=0`) for Thue-Morse m=1..8 and dimension erratum, decimation `q2=1/2`, `q4=-1/6`, `beta^2/8`, Haar loop moments `W_1..W_6`, 3-atom `nu_3` with `W_6=-1`, `P_6`, scaling family `N=1..120`, `2c-1/4097=1/16781312`, Schur witness `p(111/100)=1/1000` and threshold `c>=1/3`, `g'(1)<0`, torus incidence 1536/6/15/1530, and curvature thresholds.
- `c20_hostile_checks_output.txt`: captured output of the check script.

**Final status line:** conditional constructive-QFT blueprint with failing lemma `(UG-W)` `OPEN`; exact finite-torus no-go to 4D single-link Wilson closure `PROVED` (local only); finite-volume actual-Wilson curvature ceiling `PROVED`; sharp finite-data boundaries and Schur-complement refutation `PROVED`; exact `<chi_f>` coefficients `c3(2^4)=-5/768`, `c3(3^4)=-1/96` and finite-box Monte Carlo values reported; actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, and the Clay problem remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
