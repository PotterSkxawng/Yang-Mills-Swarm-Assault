# Consumer Scope Contract: O4c/LOC2 outputs to E, mass gap, and H2

## Integrator card

- **Exact claims / labels:**
  1. **Updated scope-typed theorem sheet and machine-readable consumer contract (`PROVED` for labels/constants; conditional and model-class rows remain as labelled).** Ten rows (`SCOPE-O4C`, `SCOPE-COMPLEXB`, `SCOPE-WICK`, `SCOPE-C2`, `SCOPE-HIST`, `SCOPE-CFN`, `SCOPE-DET`, `SCOPE-TESTBED`, `BRIDGE-E-GATE`, `BRIDGE-H2`) strictly separate actual 4D SU(2) Wilson targets (all `OPEN`) from conditional, algebra/combinatorial, and finite/local-model statements. No row promotes a model, finite-box, adjacent-dimension, or conditional result to actual Wilson.
  2. **Sharp rate currency corrected (`PROVED-CONDITIONAL` on `(LOC2*)`, finite rate arithmetic `PROVED`).** The LOC2* kernel consequence is polynomial-exponential at rate `delta_0` and pure exponential at every `delta<delta_0`; the finite-torus comparison holds at every `kappa<min(kappa_0,delta_0/4)`. The previously exported fixed rate `kappa_V=min(kappa_0/2,3delta_0/16)` is valid but strictly dominated and is retired as a "sharp" claim; the stale `min(kappa_0/2,delta_0/16)` is also retired. At the fixed old rate `delta_0/2`, the older polynomial-free `C5_old` has the smaller constant than the absorbed formula at the same rate; the improvement is the rate ceiling, not equal-rate pointwise domination.
  3. **E-GATE to mass-gap interface re-certified (`PROVED` deterministic implication; `E-GATE` `OPEN`).** Exact constants: `C_*=1708/25`, `q=C_*(2/137)=3416/3425`, `1-q=9/3425`, `C_*^{-1}q=2/137`, gap floor `m >= ell0^{-1} log(3425/3416) = 0.002631195787.../ell0 > 9/(3425 ell0)`, with rational bounds `9/3425 < log(3425/3416) < 9/3425 + (9/3425)^2/(2(1-9/3425))`; `delta_j <= (25/1708) q^{2^j}`; one-cutoff split `3/274+1/274=2/137` with `C_*(3/274)=2562/3425`, `C_*(1/274)=854/3425`.
  4. **E-GATE separation (`COUNTEREXAMPLE` in stated model class).** A constant spectator factor `g>1` gives `D_N=15 log g` for every `N,S`. With `g=2`, `D_N=15 log2=10.3972077...>2/137`; with `g=1`, `D_N=0<=2/137`, while all coupling-recursion, `B_eff`, CFN, and `(O4c)` data are unchanged. Thus C11 outputs do not imply E-GATE and E-GATE does not determine tuning; mass gap alone does not imply E (`D_inf=3log2>2/137` in 2D low-T Ising scaling).
  5. **H2 exact feasible boundary corrected (`PROVED` algebra; `H2-GATE` `OPEN`).** For `alpha=1/C_A in (0,lambda_perp)`, with `S_H(alpha)=L_HH-L_HV(L_VV-alpha I)^{-1}L_VH`, H2 holds for some `C_B` iff `S_H(alpha)` is positive semidefinite (with kernel condition on `T_c`); when `S_H(alpha)>0`, `C_B >= lambda_max(S_H(alpha)^{-1/2} T_c S_H(alpha)^{-1/2})`. The unqualified claim `C_A^{min}=1/lambda_perp` is false in general: exact counterexample `L'=[[1,1],[1,1]]`, `T_c=diag(3,0)` has `lambda_perp=1` but is infeasible for all finite `C_A,C_B`. The exact threshold is `C_A^*=1/alpha_*`, `alpha_*=sup{alpha in (0,lambda_perp): S_H(alpha)>0}`; for `L'=[[2,1],[1,2]]`, `T_c=diag(3,0)`, `alpha_*=3/2` and `C_A^*=2/3>1/2`. On the feasible frontier `C_B^{min}(C_A)` is nonincreasing in `C_A` (values `6,3,9/4` at `C_A=3/4,1,2`). Tower criterion: uniform `alpha_*>0` (equivalently uniform finite `C_A`) and `sum_j log^+ C_{B,j}^{min}<infinity`.
  6. **Residual logic correction consumed from sibling work (`PROVED` algebra; model-class `COUNTEREXAMPLE`).** `B_eff-B_L=Delta0+Delta_fb` with `Delta0=c_2^0-B_L`, `Delta_fb=L(V_inf)+Q(V_inf,V_inf)`. Equality is the single scalar condition `(M0) Delta0+Delta_fb=0`; containment is `(M<=) Delta0+Delta_fb<=0`. `(R1)&(R3)` is a sufficient split, not necessary; if `(R1)` is independently known, equality is equivalent to `(R3)` and conversely. Pinned single-plaquette/Gaussian-determinant cancellation roots and the two-plaquette determinant-tail computation remain finite/local model statements only; actual Wilson remains `OPEN`.
- **Scope:** actual 4D SU(2) Wilson theory; every actual-Wilson target (`(O4c)` unconditional, `(LOC2*)`, `(SI+)`, `(M0)/(M<=)`, actual `M_0,R_G`, history independence, `B_eff<=B_L`/`=B_L`, `E-GATE`, `H2-GATE`, mass gap, Clay) remains `OPEN`. No top-tier/a candidate result or continuum claim.
- **Constants:** `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma2=51/121`, `B_L/A_L=17/(11pi^2)`, `A_L(13)=0.952906917895...`, `B_L(13)=0.149213105997...` with `149/1000<B_L(13)<3/20`; `M(3)=20`, `M(6)=32`; `C_*=1708/25`, `q=3416/3425`, `1-q=9/3425`, `C_*^{-1}=25/1708`, `delta_1` bound `6832/469225=0.0145601790...`; `log(3425/3416)=0.002631195787...`; `15log2=10.397207708...`; `3log2=2.079441542...`; sharp rate ceiling `min(kappa_0,delta_0/4)`; H2 example `alpha_*=3/2`, `C_A^*=2/3`; model tail `L_G=-6155/12288`, `Q_G=361/2048` (right-trivialized single plaquette), `L_G^ord=-4015/9216`, `Q_G^ord=625/4608` (ordinary-coordinate Hessian, different object).
- **Files:** `REPORT.md`; `consumer_checks.py` (pure Python 3 stdlib, deterministic, no network) -> `consumer_checks_output.txt` (`SUMMARY PASS=47 FAIL=0 TOTAL=47`); `consumer_contract.json` (10-row machine-readable contract); `overclaim_audit.csv`.
- **One-line public summary:** The existence-side renormalization chain supplies conditional tuning and sharpened O4c constants but no logical path to E, the mass gap, or H2; the E-gate implies an explicit gap floor `ell0^{-1}log(3425/3416)` while a spectator model separates E from all C11 outputs, and the H2 feasible boundary is corrected to the exact Schur-complement threshold.
- **Opening exploited:** prior consumer scope sheet (37-node DAG, E-gate constants, H2 Schur formula, spectator/Ising separations), sharpened LOC2* to O4c kernel/torus rates, residual-logic compensation audit, determinant-tail discrepancy/ladder computation, and the pinned single-plaquette/Gaussian-determinant model tests.
- **Ledger item moved:** C11-L8 (bridge to downstream consumers), with consumer-facing constant/scope corrections touching C11-L1 (`delta_1`, `kappa_V`), C11-L4 (`M0`/`M<=` residual condition and history-independence levels), and C11-L6 (model-class determinant table).

---

## 1. Bottom line

1. **No C11 result reaches E, mass gap, or H2.** In the scope DAG (38 nodes, 38 edges, acyclic), no C11 node reaches `E_GATE`, `MASS_GAP`, `H2_GATE`, `H2_FEASIBLE`, `H2_SCHUR_FRONTIER`, `UV_OS_TRANSFER`, `WALL2_ALPHA`, or `OPE_WARD`. The only path into `MASS_GAP` is `E_GATE -> E_LEMMA_1075 -> E_PROP_1076 -> MASS_GAP`, and `E_GATE` has no path back to `BEFF_EQ_BL`/`BEFF_LE_BL`.
2. **The three consumer gates remain independent.** Closing the actual-Wilson existence-and-gap architecture through this route needs (i) the C11 tuning package through `(O4c)`, `(SI+)`, `(M0)` or `(M<=)`, and tail capacity contraction/weighted Dini, (ii) the fixed-box free-energy defect `E-GATE`, and (iii) the Wall-II conditional-expectation inequality `H2-GATE`. The consumer statements below state each gate with exact constants and all open leaves named.
3. **E-GATE supplies an explicit gap floor but is not implied by tuning.** `D_N(h;ell0)<=2/137` for all `N>=K` gives `q=3416/3425`, `delta_j<=C_*^{-1}q^{2^j}`, and `gap >= ell0^{-1}log(3425/3416)=0.002631195787.../ell0`. The spectator construction keeps every C11 scalar conclusion fixed while changing `D_N` by `15log g`; with `g=2` it exceeds `2/137` by a factor `712.209...`, while `g=1` gives `D_N=0`.
4. **H2 needs its own uniform estimate and the naive threshold is insufficient.** The exact condition involves both `lambda_perp=lambda_min(L_VV)` and positivity of the Schur complement `S_H(alpha)`; `C_A` must exceed `1/alpha_*` with `alpha_* = sup{alpha<lambda_perp: S_H(alpha)>0}`, which can be strictly larger than `1/lambda_perp` or infinite (counterexample `L'=[[1,1],[1,1]]`). On the feasible frontier larger `C_A` lowers the required `C_B`; tower uniformity requires `sup_j 1/alpha_*(j)<infinity` and `sum_j log^+ C_B,j^min<infinity`.
5. **All actual-Wilson statuses remain `OPEN`.** Model-class exact computations (single/two-plaquette determinant tails, pinned cancellation roots, affine compensation rows) are labelled `PROVED`/`COUNTEREXAMPLE` only in their stated finite/local classes.

---

## 2. Consumer-ready theorem sheet

| ID | Statement (exact consumer form) | Label | Actual-Wilson status | Consumer edge |
|---|---|---|---|---|
| `SCOPE-O4C` | Assume `(LOC2*)` uniform on `D_{r0/2}` with constants `A0,Gamma0,delta0,kappa0`. Then for `D=abs(x)_1`, `B(x)=prod_mu[min(0,x_mu),max(0,x_mu)] cap Z^4`, `S4(gamma)=((1+e^{-gamma})/(1-e^{-gamma}))^4`: `abs(Pi^{(2)}_{mu nu}(x;A)) <= [c2 abs(B(x))^2 S4(delta0/2)^2 + c4 abs(B(x))^4 S4(delta0/4)^4 + c6 abs(B(x))^6 S4(delta0/6)^6] e^{-delta0 D}`, with `c2=4A0^2+9A0^3`, `c4=27A0^3+48A0^4`, `c6=375A0^5`; equivalently for every `0<delta<delta0`, `abs(Pi) <= C5(delta)e^{-delta D}` with `C5(delta)=sum_{n in {2,4,6}} c_n S4(delta0/n)^n K_n(delta0-delta)`, `K_n(eps)=max(1,e^{4eps}(n/(e eps))^{4n})`. For every `kappa<min(kappa0,delta0/4)`, `abs(Pi^{T_ell,2}-Pi^{(2)}) <= C_V(kappa)e^{-kappa ell}` for `abs(x)_infty<=ell/4`. `c2^{(k)}` is absolutely convergent and uniform in step/history/torus. The older fixed rate `kappa_V=min(kappa0/2,3delta0/16)` is valid but dominated, not sharp. | `PROVED-CONDITIONAL` | `OPEN` at `(W),(H),(A),(TL),(B5')`, print lock `(A1-C)` | C12-L1/L2, mass-gap route tuning |
| `SCOPE-COMPLEXB` | Joint holomorphy in complex `B` on `{abs(B)<eps1 g_k^{-1}}` from RG2 Lemmas 1-2 at OCR/printed-text level; real-analytic complexification fallback on half-radius; strict page-image line lock of `(A1-C)` remains open. | `PROVED-CONDITIONAL` (text reading); print-only `OPEN` | `OPEN` at page-image lock | C12/C13 print lanes; all Cauchy/tree steps |
| `SCOPE-WICK` | 23 connected Wick pairings (`1+3+1+3+15`), 463 ordered monomials (`4+27+9+48+375`), 271 Wick-weighted, at most 6 legs, fixed-rate exponent `p0=24` sharp; polydisc `N_b` with `C0` factor-2 slack; row sums `abs(z2)<=15A0^5 D`, `abs(F2)<=30A0^5 D`, `D=d_G N_b`; log exponent `M(3)=4*3+8=20`. | `PROVED` | algebra/combinatorics (any `(LOC2*)`-class model) | C11-L1/L3, C19 OPE log powers |
| `SCOPE-C2` | Under `(LOC2*)` chain + linear-source tail `V_{j+1}=M0 V_j+R_G+O(g_j^2)` + capacity contraction `norm(M0^a)<=rho<1` (or weighted-Dini decay) + `(SI+)`: `V_inf=(I-M0)^{-1}R_G`, `B_eff=c2^inf=c2^loc(V_inf)`, history-independent; `B_eff-B_L=Delta0+Delta_fb`, `Delta0=c2^0-B_L`, `Delta_fb=L(V_inf)+Q(V_inf,V_inf)`. Equality iff single scalar `(M0) Delta0+Delta_fb=0`; containment iff `(M<=) Delta0+Delta_fb<=0`. `(R1)&(R3)` is sufficient but not necessary; if `(R1)` is independently known, equality is equivalent to `(R3)`, and conversely. | `PROVED-CONDITIONAL`; residual algebra `PROVED` | `OPEN`: actual `M0,R_G,(SI+)`, tail contraction/Dini, `(M0)`/`(M<=)` | C12-L3/L5, mass-gap route tuning, C17 |
| `SCOPE-HIST` | Scalar/observable class: history-independent logarithmic slope iff `sum c_j=infinity`; `c_j=gamma/u_j^q` threshold at `q=1`; semisimple unit-circle harmless to slope, visible `+1`/Jordan fatal. Infinite-dimensional `ell^2` cascades: repaired CE-1 gives `-Theta((log N)^{1-alpha})`; CE-2 is step-homogeneous with `B_eff=B_L` and `c2(j)->B_L` pointwise yet gives `+Theta(log N/log log N)` residual without capacity contraction or weighted-Dini decay. Three levels: pointwise limit H1, slope/ratio H2, strong history-uniform `O_h(1)` H3. | `PROVED` (finite-dim); `COUNTEREXAMPLE` (abstract `ell^2` class) | `OPEN`: actual Wilson contraction/neutral exclusion | C12-L1/L7, C08 separators |
| `SCOPE-CFN` | Under `(O4c)` + `(SI+)` + fixed-`F` contraction + `(M0)` or `(M<=)`: CFN `v_{k+1}=v_k-A_L-B_eff/v_k+e_k`, `abs(e_k)<=C v_k^{-2}(1+log v_k)^{20}`; `B_eff<,=,>B_L` gives forward containment / two-sided window / exit; literal `(E1)` additionally needs transient centering `(T)`. Averaged coboundary `abs(sum_{j<N}(c2(j)-B_eff)/u_j)<=C_avg/U_*`. | `PROVED-CONDITIONAL` | `OPEN`: actual `(SI+)`, `L`, `(M0)/(M<=)`, `(T)` | C12-L2/L3/L4, mass-gap route T1/T2/T3 |
| `SCOPE-DET` | Actual 4D Balaban Gaussian-determinant `B_eff`: `OPEN`. Finite/local model table: right-trivialized single plaquette `L_G=-6155/12288`, `Q_G=361/2048`; ordinary-coordinate Hessian `L_G^ord=-4015/9216`, `Q_G^ord=625/4608` is a different object, not an erratum; exact two-plaquette ladder tail is nonzero (shared-link interaction, not additive); pinned local straddles and two cancellation roots occur with `(R1),(R3)` both false while `B_eff=B_L`. | `OPEN` (actual); `PROVED`/`COUNTEREXAMPLE` finite/local model only | `OPEN` | C11-L6 lane, C12-L6 |
| `SCOPE-TESTBED` | 2D low-T Ising scaling is gapped yet `D_inf=3log2=2.07944...>2/137=0.0145985...`; spectator `g=2` gives `D_N=15log2=10.3972...>2/137` with C11 outputs unchanged; single-plaquette and pinned model values are separators/testbeds only. | `PROVED`/`COUNTEREXAMPLE` (stated classes) | not 4D Wilson | C11-L7, C08 separators |
| `BRIDGE-E-GATE` | Assume `D_N(h;ell0)<=2/137` for all `N>=K` and Smith exact-shooting setup. Then `q=3416/3425<1`, `1-q=9/3425`, `delta_0<=2/137`, `delta_j<=C_*^{-1}q^{2^j}`, and `gap(H_Tj)>=ell0^{-1}log(3425/3416)=0.002631195787.../ell0` for every dyadic torus; continuum limit gives `m >= ell0^{-1}log(3425/3416)`. One-cutoff form: `D_K<=3/274` and `C_B e^{-dK}<=1/274`. C11 outputs do not imply E-GATE; E-GATE does not imply C11 tuning; mass gap alone does not imply E-GATE. | `PROVED` deterministic implication; `E-GATE` `OPEN` | `OPEN`: `E-GATE` | C13-L8, Smith E/mass-gap chain |
| `BRIDGE-H2` | On a dyadic pair with coarse space `H=Ran U`, `V=H^perp`, `P=diag(0,I_V)`, `T_c=U L_c U^*` supported on `H`, and `L_VV>0`, `lambda_perp=lambda_min(L_VV)`: for `alpha=1/C_A in (0,lambda_perp)`, set `S_H(alpha)=L_HH-L_HV(L_VV-alpha I)^{-1}L_VH`. Then H2 holds for some `C_B` iff `S_H(alpha)` is PSD (and its kernel lies in `ker T_c` in the singular case); if `S_H(alpha)>0`, feasible `C_B` iff `C_B>=lambda_max(S_H(alpha)^{-1/2}T_cS_H(alpha)^{-1/2})`. Exact `C_A` threshold is `C_A^*=1/alpha_*`, `alpha_*=sup{alpha in (0,lambda_perp):S_H(alpha)>0}`, not `1/lambda_perp` in general. `C_B^min(C_A)` is nonincreasing in `C_A` on the feasible frontier. Along a dyadic tower, diagonal H2 requires uniform `alpha_*(j)>=alpha_0>0` and `sum_j log^+ C_{B,j}^min<infinity`. | `PROVED` algebra; `H2-GATE` `OPEN` | `OPEN`: uniform `alpha_*>0`, summable `log^+ C_B^min` | mass-gap routeI, C08 H2 |

**No promotion rule.** A `PROVED-CONDITIONAL` row becomes an actual-Wilson theorem only when every named reading/hypothesis is discharged line-by-line on printed sources. A model-class witness never proves or refutes actual 4D SU(2) Wilson.

---

## 3. Rate and constant adjudication (C11-L1 consumer currency)

### 3.1 Kernel rate (`delta_1`) and torus rate (`kappa_V`)

From the `(LOC2*)` factor-union bound, each monomial with `m` base factors and `n<=6` internal fluctuation indices satisfies
`sum_internal |monomial| <= A0^m |B(x)|^n S4(delta0/n)^n e^{-delta0 D}`,
because the union of factor spanning trees connects `{0,x}` and all fluctuation vertices, so its length is at least the Steiner length `T({0,x} union F) >= D + sum_i dist(v_i,B(x))/n`. Summing over the exact 463 monomials gives the polynomial-exponential bound at rate `delta0`:
- `delta1 = delta0` for the polynomial form; for every `0<delta<delta0`, a pure exponential holds with explicit `K_n(delta0-delta)` (AM-GM `|B(x)|<=((D+4)/4)^4` and `max_{s>=1} s^{4n}e^{-4 eps(s-1)} = max(1,e^{4eps}(n/(e eps))^{4n})`).
- Sharpness: the diagonal `qC` monomial with both derivatives on the covariance and `i=j in B(x)` gives `Theta(|B(x)|e^{-delta0 D})`, so no rate `>delta0` holds uniformly in the abstract `(L2*)` factor class.
- The old polynomial-free constant at rate `delta0/2` is `C5_old=c2 S4(delta0/2)^2+c4 S4(delta0/2)^4+c6 S4(delta0/2)^6 <= 463 A0^5 S4(delta0/2)^6`; it remains valid and has a smaller constant at that same rate than the absorbed `C5(delta0/2)`. The upgrade is the rate ceiling, not equal-rate pointwise domination.

For the finite torus:
- Inside the `ell/4` ball: exact enumeration over all `2183 = sum m*channel_count` `(monomial,error-factor)` pairs gives `c0<=2` (histogram `0:1524,1:622,2:37`), hence inside error `O(ell^8 e^{-kappa0 ell})`, so every `kappa<kappa0` with polynomial absorption.
- Outside the `ell/4` ball: at least one fluctuation leg at torus distance `>=ell/4`; splitting `e^{-delta0 Sigma}` with `alpha in (0,1)` gives rate `(1-alpha)delta0/4`; letting `alpha downarrow 0` gives every `kappa<delta0/4`.
- Combining: every `kappa<min(kappa0,delta0/4)` is attained with finite `C_V(kappa)`. The ceiling `min(kappa0,delta0/4)` strictly dominates `min(kappa0/2,3delta0/16)` for all positive `kappa0,delta0`: if `kappa0<=3delta0/8`, old rate `=kappa0/2<kappa0`; otherwise old rate `=3delta0/16<delta0/4`. Hence `min(kappa0/2,3delta0/16)` may be quoted only as a conservative fixed rate (if a consumer needs no rate specification), never as the sharp value.

### 3.2 Consumer rule

Use `delta1<delta0` (or the polynomial rate `delta0`) and `kappa_V=(1-eps)min(kappa0,delta0/4)` for any `0<eps<=1`, with explicit `C_V(eps)`; do not mix the old `delta1=delta0/2` constant with a claimed rate `delta0`, and do not call `min(kappa0/2,3delta0/16)` sharp. The row-sum exponent `M=20` and `|z2|<=15A0^5D`, `|F2|<=30A0^5D` are unchanged.

---

## 4. E-GATE to mass gap: theorem, constants, and model-class separations

### 4.1 Deterministic implication (`PROVED`)

Fix compact connected simple Lie group (here SU(2) fundamental), odd block factor `L>=13`, terminal `h>=e^{20}`, and Smith exact-shooting bare coupling `beta_N(h)`. Let `Z_N(S)` be the periodic 4-torus Wilson partition function at spacing `a_N=L^{-N}`, side `S`, coupling `beta_N(h)`, and `D_N(h;S)=16 log Z_N(S)-log Z_N(2S)`. Assume **E-GATE**: there exist admissible `ell0` and `K>=1` with `D_N(h;ell0)<=2/137` for all `N>=K`. Then with `C_*=1708/25`:
- `q=C_*(2/137)=3416/3425`, `1-q=9/3425`;
- `delta_0<=C_*^{-1}q=2/137`, `delta_{j+1}<=C_* delta_j^2`, hence `delta_j<=C_*^{-1}q^{2^j}=(25/1708)q^{2^j}`;
- `gap(H_{T^{(j)}})>=ell0^{-1}log(1/q)=ell0^{-1}log(3425/3416)`, and for dyadic `ell_N=2^{j_N}ell0` with `N2^{-j_N}->0`, the uniform gap and `ker H=C Omega`, `Delta_perp>=ell0^{-1}log(3425/3416)>0` follow;
- equivalently one-cutoff form `D_K<=3/274` and `C_B(ell0,h)e^{-dK}<=1/274`, since `3/274+1/274=2/137` and `C_*(3/274)=2562/3425`, `C_*(1/274)=854/3425`, summing to `q=3416/3425`.

Exact rational bounds on the floor: with `x=9/3425`, `-log(1-x)=sum_{k>=1}x^k/k`, so
`9/3425 = 0.002627737226... < log(3425/3416)=0.002631195787... < 9/3425 + (9/3425)^2/(2(1-9/3425)) = 0.002631198823...`.
Thus the floor exceeds `9/(3425 ell0)` with a certified gap of `<4e-9/ell0` between upper and lower rational bounds.

### 4.2 Separation witnesses (`PROVED` in stated model class)

1. **C11 outputs do not imply E-GATE.** Let `Z_N(S)=g exp((S/a_N)^4 f_N(S))` with any positive `f_N` and constant `g>1`. Then
   `D_N=16 log(g exp((S/a_N)^4 f_N(S))) - log(g exp((2S/a_N)^4 f_N(2S)))`.
   When `f_N(S)=f_N(2S)` the bulk terms cancel exactly, leaving `D_N=15 log g` for every `N,S`. For `g=2`, `D_N=15log2=10.397207708...`, exceeding `2/137=0.014598540...` by a factor `712.209...`; for `g=1`, `D_N=0<=2/137`. Since multiplying `Z_N` by a constant `g` independent of the coupling and of `S` (in the constant spectator case) leaves coupling derivatives, local expectations, `(O4c)` kernels, `B_eff`, CFN recursion, and scalar tuning conclusions unchanged, the same C11 data are compatible with E-GATE holding (`g=1`) or failing (`g=2`) in this model class. The threshold is `g>exp(2/(15*137))=exp(2/2055)=1.000973...`.
2. **E-GATE does not determine C11 tuning.** E-GATE is a single fixed-box, fixed-`ell0` partition-function defect bound; it contains no equation for `c2^0`, `L(V_inf)`, `Q(V_inf,V_inf)`, or `B_eff`, and has no path to `BEFF_EQ_BL`/`BEFF_LE_BL` in the consumer DAG.
3. **Mass gap alone does not imply E-GATE.** The 2D low-temperature Ising scaling limit is gapped with exponential clustering yet its degenerate-sector free-energy defect tends to `D_inf=3log2=2.0794415...>2/137`; the 2D `Z_2` flat gauge fixed point is gapped/topological with `D_inf=3log2`. Thus E is a distinct 4D fixed-box defect condition, not a consequence of a gap.

**Consumer statement.** Conditional on E-GATE and the Smith/QE setup, `ker H=C Omega` and `Delta_perp>=ell0^{-1}log(3425/3416)>0`. The C11 tuning package contributes no gap by itself; combining C11 tuning with E-GATE yields the normal-form window plus this gap, with both hypotheses still `OPEN` for actual Wilson.

---

## 5. H2 interface: corrected exact boundary and tower criterion

### 5.1 Setup and exact Schur reduction (`PROVED` algebra)

On a fine/coarse torus pair, let `Q` be the orthogonal conditional-expectation projection onto the coarse-observable subspace `H=Ran U`, `P=I-Q` the orthogonal projection onto `V=H^perp`, `L'` the fine Dirichlet operator (symmetric positive semidefinite), `T_c=U L_c U^*` the coarse Dirichlet operator transported to `H`, and assume `L_VV>0` with `lambda_perp=lambda_min(L_VV)>0`. H2 with constants `(C_A,C_B)` is
`alpha P + beta T_c <= L'`, `alpha=1/C_A>0`, `beta=1/C_B>0`.
In the block decomposition `H schur V`, `P=diag(0,I_V)` and `T_c` is supported on `H`; hence the matrix is
`M(alpha,beta)=[[L_HH-beta T_c, L_HV],[L_VH, L_VV-alpha I]]`.
For `0<alpha<lambda_perp`, the `V` block `L_VV-alpha I` is positive definite, so by the Schur complement criterion
`M(alpha,beta)>=0` iff `S_H(alpha)-beta T_c>=0`, where `S_H(alpha):=L_HH-L_HV(L_VV-alpha I)^{-1}L_VH`.
Consequences:
- **Necessary condition `S_H(alpha)>=0`.** Since `beta T_c>=0`, `S_H(alpha)-beta T_c>=0` forces `S_H(alpha)>=0`. If `S_H(alpha)` has a negative eigenvalue, no finite or infinite `C_B` can satisfy H2 at this `alpha`; because `S_H` is monotone in `alpha` (below), the feasible `alpha` set is an initial interval `(0,alpha_*)` (or `(0,alpha_*)` with endpoint handling) where `alpha_*:=sup{alpha in (0,lambda_perp): S_H(alpha)>=0 and the kernel condition holds}`.
- **Sufficient condition and `C_B` boundary.** If `S_H(alpha)>0` (and `T_c != 0`; if `T_c=0`, any `C_B` works), then `beta T_c <= S_H(alpha)` iff
  `beta <= 1/lambda_max(S_H(alpha)^{-1/2} T_c S_H(alpha)^{-1/2})`, i.e. `C_B >= C_B^{min}(alpha) := lambda_max(S_H(alpha)^{-1/2} T_c S_H(alpha)^{-1/2})`; equality gives the boundary (one generalized eigenvalue saturates).
- **Corrected `C_A` threshold.** The exact threshold is `C_A^*=1/alpha_*` (or `+infinity` if `alpha_*=0`), not `1/lambda_perp` in general. `1/lambda_perp` is only the threshold forced by testing vectors in `V` alone; off-diagonal `L_HV` can require a strictly larger `C_A` or make H2 infeasible for all finite `C_A`.
- **Monotone frontier.** For `0<alpha1<alpha2<lambda_perp`, `(L_VV-alpha I)^{-1}` increases in the Loewner order as `alpha` increases, so `S_H(alpha2)<=S_H(alpha1)`. On the feasible interval, `C_B^{min}(alpha)` is nondecreasing in `alpha`; equivalently `C_B^{min}(C_A)` is nonincreasing in `C_A`. Larger `C_A` relaxes the `C_B` requirement, giving the exact trade-off frontier `{(C_A,C_B): C_A>1/alpha_*, C_B>=C_B^{min}(1/C_A)}`.
- **Singular endpoint/kernel condition.** If `S_H(alpha)` is positive semidefinite but singular, feasibility additionally requires `h^T S_H(alpha) h=0` directions to lie in `ker T_c`; otherwise choose `C_B` large and observe the negative direction appears in `S_H-beta T_c` on `range T_c` only if `S_H` vanishes on a vector with `T_c h != 0`.

### 5.2 Exact rational checks and the counterexample to the naive threshold

All entries below are exact `Fraction` checks in `consumer_checks.py` (section D):
- **Main example `L'=[[2,1],[1,2]]`, `T_c=diag(3,0)`.** `lambda_perp=2`, naive `1/lambda_perp=1/2`. `S_H(alpha)=2-1/(2-alpha)`, zero at `alpha_*=3/2`; exact `C_A^*=1/alpha_*=2/3>1/2`. Values: `S_H(1)=1`, `S_H(4/3)=1/2`, `S_H(1/2)=4/3`. At `alpha=1` (`C_A=1`), `C_B^{min}=3`; boundary `beta=1/3` has `det M=0`, `beta=1/4` is PSD, `beta=1/2` is not PSD. At `alpha=4/3` (`C_A=3/4`), `C_B^{min}=6`, boundary `beta=1/6` has determinant `0`, `beta=1/5` fails. At `alpha=1/2` (`C_A=2`), `C_B^{min}=9/4`. Frontier decreases as `C_A` grows `3/4 -> 1 -> 2`: `6 -> 3 -> 9/4`. At `C_A=1/2` (`alpha=2=lambda_perp`), the matrix is infeasible for every `C_B` (`det=-1`), explicitly refuting the naive sufficiency of `C_A>=1/lambda_perp`.
- **Strictly singular counterexample `L'=[[1,1],[1,1]]`, `T_c=diag(3,0)`.** `lambda_perp=1`, so naive threshold says `C_A>=1`; but `S_H(alpha)=1-1/(1-alpha)=-alpha/(1-alpha)<0` for all `alpha in (0,1)`, and at `alpha=1` the determinant is `-1`; hence H2 is infeasible for all finite `C_A,C_B`. This disproves the unqualified exact-boundary claim of the prior scope sheet.
- **Inherited scalar sample `L'=[[5,1],[1,2]]`, `T_c=3`.** `S_H(alpha)=5-1/(2-alpha)>0` for `alpha<9/5`; boundary `C_B^{min}=3/S_H(alpha)` gives `57/85, 21/31, 9/13, 5/7` at `alpha=1/10,1/4,1/2,3/4`, with determinant identity `(5-beta*3)(2-alpha)-1=0` at `beta=1/C_B`.
- **Tower product criterion.** For diagonal H2 along a dyadic tower, choose finite `C_A,j` uniformly bounded above (`alpha_*(j)>=alpha_0>0`) and summable `log^+ C_B,j^min`; then `prod_{j<J} C_B,j^min` is bounded iff `sum_j log^+ C_B,j^min<infinity`. Checks verify the convergent model `C_B,j=1+2^{-j}` has partial product `prod_{j<=24}(1+2^{-j})=2.38423088...<4`, while `C_B,j=1+1/j` gives `prod_{j<=100}(1+1/j)=101` and diverges.

**Minimal missing input (`H2-GATE`).** For actual Wilson one needs a torus-uniform positive lower bound `alpha_*(j)>=alpha_0>0` (equivalently uniform finite `C_A,j`, stronger than the naive `lambda_perp` bound) and summable `log^+ C_B,j^min` (or an equivalent uniform `(C_A,C_B)` certificate). `(O4c)` bounds the second-moment kernel of `log Z` at a single coupling; it contains no bound on the averaging-map Dirichlet operator `L'` or its Schur complement, and the scope DAG has no C11 edge to `H2_GATE`/`H2_FEASIBLE`/`H2_SCHUR_FRONTIER`. The constrained linearized Maxwell second-chaos model class shows `C_A^{min}` can grow like `0.624 L^4` at fixed cube, so an all-tori uniform bound can fail in a class retaining free massless transverse modes; actual Wilson remains `OPEN`.

---

## 6. Residual and history-independence corrections consumed by the bridge

- **Corrected residual logic (`PROVED`, exact algebra; residual-logic erratum).** With the conditional bundle `(O4c)` + localized Lipschitz `c2^loc` + TAIL (`(A-cap)` or `(A-W)`) + `(SI+)`, `B_eff-B_L=Delta0+Delta_fb`, `Delta0=c2^0-B_L`, `Delta_fb=L(V_inf)+Q(V_inf,V_inf)`. Equality is the single scalar `(M0) Delta0+Delta_fb=0`; containment is `(M<=) Delta0+Delta_fb<=0`. `(R1)&(R3)` is a sufficient split but not necessary: affine compensation witnesses give equality with `Delta0=-1/40`, `Delta_fb=+1/40`, and the pinned single-plaquette/Gaussian-determinant testbed has two positive cancellation roots with `(R1),(R3)` both false while `B_eff=B_L`. If `(R1)` is independently known, equality is equivalent to `(R3)`; if `(R3)` is known, equivalence to `(R1)` holds. The consumer contract uses `(M0)`/`(M<=)`, not a conjunction of independent zero lemmas.
- **History-independence hierarchy.** H1 pointwise coefficient limit follows from TAIL plus localized Lipschitz `c2^loc`; H2 logarithmic slope/ratio independence follows from `(SI+)` plus total contraction `sum c_j=infinity` (not from `(SI+)` alone); H3 strong history-uniform `O_h(1)` shooting residual needs capacity contraction `||M0^a||<=rho<1` or weighted-Dini decay. Repaired CE-1 gives `-Theta((log N)^{1-alpha})`; CE-2 is step-homogeneous with fixed linear `L`, has `B_eff=B_L` and `c2(j)->B_L` pointwise, yet its weighted residual diverges `+Theta(log N/log log N)`. The `(SI+)` attribution erratum is enforced: `(SI+)` alone never implies history independence.
- **Model-class determinant table (`PROVED`/`COUNTEREXAMPLE` finite/local only).** The single-plaquette mismatch between two computation routes is resolved: right-trivialized Hessian gives `L_G=-6155/12288`, `Q_G=361/2048`; ordinary-coordinate Hessian gives `L_G^ord=-4015/9216`, `Q_G^ord=625/4608`; they are different objects. The exact two-plaquette ladder determinant tail is nonzero (`L_G^(2) ~ -0.03499854`, `Q_G^(2) ~ -0.00476474`), so the determinant tail is not additive across plaquettes. Both pinned local straddle testbeds remain model-class separators only and never determine actual 4D `B_eff`.

---

## 7. Consumer wiring and no-circularity

| Target | Edge from C11? | Exact supplied object / missing lemma |
|---|---|---|
| C12-L1 actual `(SI+)/(SI+)_as` | No | Must be proved independently; C11 cannot supply step-homogeneity `c_{2,k}=c2`, `G_k=G`, `b_k=b`. |
| C12-L2 literal L10/(E1)/moving CFN | Conditional | `(O4c)` + 23/463 + row sums gives `M=20` remainder `C_r u^{-2}(1+log u)^{20}`; needs `(SI+)`, fixed-`F` contraction, `(M0)`/`(M<=)`, and `(T)` for pointwise `(E1)`. |
| C12-L3 scalar `b_k=c_{2,k}(R_*^G)`; forcing frontiers | Conditional | `B_eff-B_L=Delta0+Delta_fb`; monotone forcing sandwich and spike counterexample remain abstract/seed statements; actual `(M0)` is open. |
| C12-L4 moving CFN / weighted forcing | Partial | `|sum_{j<N}(c2(j)-B_eff)/u_j|<=C_avg/U_*`; no path to E or UV-OS. |
| C13-L1/L7 UV-OS, `E_pm`, Balaban/Smith locks | No | C11 is conditional on printed readings and gives no OS positivity, UV transfer, or continuum measure. |
| C13-L8 bridge to existence/mass gap | Gate interface | `C11-CFN + E-GATE => normal-form window + gap floor ell0^{-1}log(3425/3416)`; E-GATE `OPEN`. |
| C14-L1 weighted `(I1)/(I2)` density floor | No | `(O4c)` yields no weighted `L^p` or conditional-expectation density floor. |
| C14-L2/L3/L4 OPE subtraction, Ward/F3, Wightman | No path | Row-sum `M=20` is a quantitative import only. |
| C10-L1/L2 constructive RG/spin networks | No | Independent positivity/terminal-landing inputs; no edge in DAG. |
| E / mass gap | Gate only | `E-GATE => m >= ell0^{-1}log(3425/3416)`; C11 has no edge into E-GATE; spectator separation `15log2>2/137`; actual E-GATE `OPEN`. |
| H2 / Wall-II | No | Exact Schur frontier and threshold `alpha_*` above; uniform `alpha_*>0` and summable `log^+ C_B^min` missing; actual H2-GATE `OPEN`. |

**No circularity.** The 38-node/38-edge scope DAG is acyclic. `O4C` does not reach `BEFF_ID`, `BEFF_EQ_BL`, or `BEFF_LE_BL`; `LOC2_STAR` reaches them only via the independent tail node `BEFF_ID`, `(A-cap)`/`(A-W)`, `(SI+)`, and `(M0)`/`(M<=)`; `E_GATE` has no path to `BEFF_*`; `BEFF_*`, `T1/T2/T3/AVG_COBOUND` have no path to `E_GATE`, `MASS_GAP`, `H2_GATE`, `H2_FEASIBLE`, `H2_SCHUR_FRONTIER`, `UV_OS_TRANSFER`, `WALL2_ALPHA`, or `OPE_WARD`.

---

## 8. Overclaim audit and corrections

| Inherited/seed statement | Verdict | Corrected scope/statement |
|---|---|---|
| "Sharpened torus split `kappa_V=min(kappa0/2,3delta0/16)`" | **Stale as sharp** (`PROVED` conditional dominance) | Use every `kappa<min(kappa0,delta0/4)` with explicit `C_V(kappa)`; `min(kappa0/2,3delta0/16)` is conservative only. Stale `min(kappa0/2,delta0/16)` withdrawn. |
| "Kernel rate `delta1=delta0/2` with `C5_old`" | **Valid but not sharp** | Polynomial bound at rate `delta0`; pure exponential at every `delta<delta0` with explicit `C5(delta)`. At equal rate `delta0/2`, `C5_old` has the smaller constant; do not claim equal-rate domination. |
| "`B_eff=B_L` iff `(R1)&(R3)`" | **False as equivalence** (`PROVED` counterexample model class; exact correction) | Equality iff single scalar `(M0) Delta0+Delta_fb=0`; `(R1)&(R3)` sufficient but not necessary. If `(R1)` known, equality iff `(R3)`; if `(R3)` known, equality iff `(R1)`. Containment iff `(M<=)`. |
| "`(SI+)` implies history independence" | **False** (`COUNTEREXAMPLE` CE-2 abstract class) | `(SI+)` is step homogeneity; history independence needs capacity contraction/weighted-Dini decay or total contraction for slope only. |
| "`B_eff` and `B_eff=B_L` are scheme-free" | **Overclaim for `B_eff` alone** | `B_eff-B_L` is invariant under admissible Laurent changes (with transported target); `B_eff` alone needs pinned normalization `u=g^{-2}=4x`. Scheme covariance is `C'=C+Bc0-Ac1`, `A'=A,B'=B`. |
| "Master remainder exponent `M=32`" | **Superseded under row sums** | Use `M(3)=4*3+8=20`; `M=32` only non-row-sum fallback; do not mix constants. |
| "Pointwise `p0=6` fixed-rate six-leg bound" | **False at fixed rate** | Fixed-rate optimum `p0=24`; `(1+abs(x))^6` fails on 4D boxes; `p0=0` only if rate is allowed to drop. |
| "`N_b^{3/2}`/`N_b^3` kills polydisc O4AB" | **Adjudicated: polydisc bound true** | On Smith per-bond polydisc `abs(W_{A,n})` bound holds with `C0` factor-2 slack; `N_b^{3/2}` sharp only in Euclidean-ball class; row-sum expectation `15A0^5 D` is linear in `D=d_G N_b`. |
| "H2 exact boundary `C_A>=1/lambda_perp`, `C_B>=lambda_max(...)`" | **Incomplete/false as unqualified boundary** (`PROVED` counterexample) | Need `S_H(alpha)>=0`; exact `C_A^*=1/alpha_*`, `alpha_*=sup{alpha<lambda_perp:S_H(alpha)>0}`, can be `>1/lambda_perp` or infinite; `C_B^min` defined only when `S_H(alpha)>0`. |
| "C11 outputs imply E / E follows from mass gap / H2 follows from O4c" | **False** (`COUNTEREXAMPLE` spectator + 2D Ising; DAG audit) | C11 has no edge to E, mass gap, or H2; spectator `D_N=15log g` leaves C11 data unchanged while flipping E (`g=1` vs `g=2`); 2D low-T Ising gapped with `D_inf=3log2>2/137`; H2 requires independent `alpha_*`/`C_B` bound. |
| "T1/T5 numeric thresholds are physical Wilson bounds" | **Overclaim** (`NUMERICAL` route constants) | They solve normalized proof-route conditions with `C_r=C_F=1`; they are not lower bounds on actual Wilson couplings. |
| Finite/model determinant tails or cancellation roots as 4D `B_eff` | **Toy/model-to-Wilson overclaim if promoted** | Single/two-plaquette determinant values, pinned straddles, and cancellation roots are finite/local model statements only; actual 4D `B_eff`, Balaban determinant, `(R1)/(R3)` evaluation remain `OPEN`. |

---

## 9. Certified checks and reproducibility

Run from this report directory:
```
python3 consumer_checks.py
```
Pure Python 3 standard library (`fractions`, `decimal`, `json`, `sys`), deterministic, no network or external reads. Output: `consumer_checks_output.txt` **SUMMARY PASS=47 FAIL=0 TOTAL=47**; generated `consumer_contract.json` (10 theorem rows, every actual-Wilson row `OPEN` or `NOT_CLAIMED`).

Section coverage:
- **A (8 checks):** 50-digit Machin `pi`; `c_G`, `c_*`, exact `gamma2=51/121`, `A_L/B_L(13)` brackets and `149/1000<B_L(13)<3/20`, `B_L/A_L=17/(11pi^2)`, `M(3)=20/M(6)=32`, row-sum coefficient sum `15`, 23/463/2183/histogram arithmetic.
- **B (9 checks):** `C_*=1708/25`, `q=3416/3425`, `1-q=9/3425`, `C_*^{-1}q=2/137`, `delta_1` bound, one-cutoff split exact rationals, rational bounds `9/3425 < log(3425/3416) < 9/3425+(9/3425)^2/(2(1-9/3425))`, floor bracket, spectator identity `D_N(2)=15log2>2/137`, threshold `g*=exp(2/2055)`, 2D Ising `3log2>2/137`.
- **C (7 checks):** rate dominance on 25 rational pairs and symbolic strict inequalities; exact `S4(6ln2)=(65/63)^4`, `S4(3ln2)=(9/7)^4`, `S4(2ln2)=(5/3)^4`; `C5_old` grouping and `<=463 A0^5 S^6`; polynomial-at-`delta0` bracket; exact AM-GM `|B(x)|<=((D+4)/4)^4` on 2401 boxes; `K_n(eps)` absorption illustration for `n=2,4,6`.
- **D (13 checks):** exact H2 Schur checks including main `[[2,1],[1,2]]` frontier and `C_A^*=2/3>1/2`, naive-bound failure at `C_A=1/2`, singular counterexample `[[1,1],[1,1]]` infeasible for all finite constants, boundary determinant identity, inherited `[[5,1],[1,2]]` values `57/85,21/31,9/13,5/7`, monotonicity, and tower product `prod(1+2^{-j})<4` versus diverging `prod(1+1/j)=101`.
- **E (8 checks):** 38-node/38-edge DAG acyclic; no C11 node reaches E, mass gap, H2, UV-OS, Wall-II, or OPE-Ward; `E_GATE -> E_LEMMA_1075 -> E_PROP_1076 -> MASS_GAP`; no `E_GATE <-> BEFF_*` path; no `O4C -> BEFF_*` path; every actual-Wilson node marked `ACTUAL_OPEN`.
- **F (2 checks):** `consumer_contract.json` schema/rows and no promotion of model/testbed rows to actual-Wilson `PROVED`.

**Limits.** The proofs here are finite algebra, exact rational/combinatorial arithmetic, deterministic implications from named open gates, or explicit model-class witnesses. Actual 4D SU(2) Wilson `(O4c)` unconditional, `(LOC2*)`, complex-`B` page lock, `(SI+)`, tail contraction/Dini, `(M0)/(M<=)`, `B_eff<=B_L`/`=B_L`, `E-GATE`, `H2-GATE`, mass gap, and Clay remain `OPEN`; no toy, finite-model, conditional, or adjacent-dimension result is presented as an actual Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
