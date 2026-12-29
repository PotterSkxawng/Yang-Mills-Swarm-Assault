# Constructive Chain Decision Board: Polymer, Transfer, BP_loc, and UV-OS Scope

## Summary card

- **Document type:** exact accept, reject and open-missing-lemma decision board for constructive-chain findings; no new actual 4D SU(2) Wilson theorem is claimed.
- **Accepted in true scope:**
  1. Strong-coupling Osterwalder-Seiler polymer/OS theorem for the actual 4D SU(2) Wilson lattice gauge theory at fixed `0 < beta <= 7/12500`, with multiplicity-safe activity norm `A(beta) = sum_{n>=2} n^5 I_n(beta)/I_1(beta) <= 1/(81e)`, conditional on the quoted Osterwalder-Seiler polymer representation and Kotecky-Preiss cluster expansion (`PROVED-CONDITIONAL` on quoted inputs).
  2. Exact linear-KP ceiling: any linear majorant `a(P)=a|P|` for literal Wilson polymers needs `w_{1/2}(beta)^6 <= 1/(24e)`, hence `beta_KP in (26/25, 21/20)` and failure for all `beta >= 2` (`PROVED` exact).
  3. Anisotropic 4D Gaussian local reflection-positive transfer family with all-direction nearest-neighbour spatial coupling, unique vacuum and uniform physical edge gap `N*omega_0 in [1/2,1]`, which still fails the tuned-box criterion `(B_tun)` for every `t0 > 0`; it is not a PSTS by an exact modular determinant witness (model-class separator).
  4. Repair of the product-family witness in the tuned-box separator: the displayed `T_0` omits `1/N`; the exact counterexample `N=10^6, q=2, gamma=14, T_0=5` gives claimed bound `N^3 e^{-70} < 10^{-12} < c` but actual `X_{N,5} > 500 >> c`; the statement survives with corrected witness `T_0 = floor(N t0)` when `gamma_N -> infinity`.
  5. Exact sign-character BP_loc phase factor: `||P_x phi||^2 = m^2 Lambda(g)^2 rho_K(g,m)` replaces the false `m^4`; at `K=2, m=1/2`, `m^2 rho_2 = 1/10 > 1/16 = m^4`; valid rate `1 - m^2 Lambda^2 rho_K`.
  6. All-group one-link smoothing: Doeblin minorization proves `GS1-small` for every compact simple group at `|beta_W| <= c k`, `c < (log 2)/12`; rank-one concentration proves `lim_{r->infinity} q_G(r) = 1`, so no coupling-uniform contraction exists; the global-lift atom is obstructed to uniform transfer and remains pointwise open.
- **Rejected overclaims:** UV/continuum use of strong-coupling polymer results; unconditional external mass-gap claims; any PCF-to-E or PCF-to-(H1) edge; actual-Wilson E4 or positive-beta BP_loc margins from singular-support or zero-coupling models; gap-only proofs of `(B_tun)`; insertion of the all-group lift into the SU(2) chain; unweighted spin-network positivity; promotion of restricted-flat defect testbeds to actual-Wilson defect bounds.
- **Scope lock:** all actual 4D SU(2) Wilson targets remain `OPEN`: `E`, `(B_tun)`, `(B0)`, `(P)`, `(H1)`, `(H2)_diag`, `BP_loc`, `(O4c)/LOC2`, `c2_infinity = B_L`, literal `L10/(E1)/(SI+)`, `UV-OS`, Wightman/OS reconstruction, OPE coincident subtraction, defect `(R_p)/(UPT)/(CB0)/(CB1)`, mass gap and Clay.
- **One-line summary:** The constructive chain has exact strong-coupling control and exact model-class obstructions, but every weak-coupling, UV-OS, E4, positive-beta BP_loc, OPE and defect target remains open with named missing leaves.

---

## 1. Decision board

| Item | Exact decision | Label / scope | Forbidden use |
|---|---|---|---|
| Polymer | Retain fixed-coupling actual-Wilson OS/polymer theorem at `beta <= 7/12500`; retain exact KP ceiling `beta_KP in (26/25,21/20)`; reject UV extension | `PROVED-CONDITIONAL` on quoted OS+KP at fixed `beta`; ceiling `PROVED` | Do not cite as weak-coupling O4c, L10, UV-OS or mass gap |
| RG | Hold open: weighted l2 KP bound, `(UCA*)`, `(CB0)/(CB1)` missing; unweighted spin-network positivity blocked by a finite Klein-bottle negative amplitude; strong-coupling route stops at `(SC->UV)` | `OPEN` for actual Wilson; finite lattice counterexample only | Do not use unweighted spin-network positivity or a lattice-unit gap as UV progress |
| O4c | Separate reflection positivity O4 from the weak-coupling Balaban-Smith O4c row-sum/LOC2 lock; neither strong coupling nor local-RP Gaussian models discharge O4c | O4c, `c2_infinity`, history, `B_eff` `OPEN`; old lemma (A) only conditional | Do not cite reflection positivity or polymer results as O4c closure |
| L10 | Hold open: literal `L10`, `(E1)`, `(SI+)`, `B_eff`; only `|beta(g)-b_k|/g^2 <= C(1+log(1/g))^20` with no limit or step normalization | `OPEN` actual Wilson; conditional algebra | Do not cite pigeonhole, strong coupling or `gamma_N -> infinity` as L10 proof |
| UV-OS | Hold open: `(E-OS)_sub + (UG-W)_sub(c) + (NT)` implies a nontrivial reflection-positive continuum theory with unique vacuum and gap `>= c` (abstract `PROVED`, actual conditional on three open leaves); OS base cut set `{B5_B6_READ, SMITH_4_5, SMITH_5_11, R47}`; external limiting moments are an average of OS components, not a single OS theory | `OPEN` actual Wilson; conditional chain named | Do not drop `(NT)`, uniform physical gap or any base leaf |
| OPE | Accept exact weight-6 dictionary `dim V_6 = 500`; exact `Hom(S_m,V_6) = (0,889,0,4413,0,12326,0)` for `m=0..6`; `Hom(R4 x V4,V6big)=0`, `Hom(...,V5)=53`; reject ambient `1373` and pre-Ricci `1048` as multiplicities; actual `(I1)/(I2)` and coincident subtraction open | `PROVED` finite representation arithmetic only | Do not substitute ambient counts or PCF for OPE subtraction |
| Defect | Hold open: mirrored `1027/1028` restricted-flat pair and two-sided `E^{+-}` window are finite restricted-flat testbeds only; `(R_p)`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)` missing | `OPEN` actual Wilson; restricted-flat `PROVED`/`CERTIFIED` | Do not promote restricted-flat bounds to actual-Wilson `(UPT)` or `E` |
| ALL_G_LIFT | Obstructed-to-uniform-transfer; pointwise open; `GS1-small` proved all-G Doeblin, `GS1-large` open; no exists-C-forall-G lift; atom has in-degree 0 and no support path to SU(2), E, gap, H2 or BP_loc | exact all-group analysis `PROVED`; actual all-G Wilson `OPEN` | Do not add it to the SU(2) bundle or claim uniform constants |
| PCF | Split PCF-A factorization from PCF-B `R_coh` bound (`A=>B`, not converse); canonical C-map first-order all-g open; `3n'^2/5n'^2` is S-map only; no PCF-to-E, PCF-to-(H1) or direct PCF-to-BP_loc edge | audit `PROVED`; all-order PCF `OPEN` | Do not treat PCF as a proved axiom or E-closure |
| E4 ratio | Accept abstract Z2 singular-support obstruction only; bounded-density/Gaussian references excluded; full-support finite-range Gibbs and actual-Wilson E4 open | abstract `COUNTEREXAMPLE`; actual Wilson `OPEN` | Do not call the singular-support model a Gibbs or Wilson counterexample |
| Local RP/PSTS | Accept anisotropic Gaussian all-direction spatial-coupling separator failing `(B_tun)` for every `t0 > 0` with `N*omega_0 in [1/2,1]`; not PSTS by determinant witness; accept corrected witness `T_0 = floor(N t0)`; slow `gamma_N = sqrt(log N)` fails every `t0`; PSTS-with-gap branch open | model-class `COUNTEREXAMPLE`/`PROVED`; actual Wilson `OPEN` | Do not claim locality + reflection positivity + gap + spatial coupling forces `(B_tun)` |
| Sign-character BP_loc | Accept valid rate `1 - m^2 Lambda^2 rho_K`; `m^2 rho_2 = 1/10 > 1/16`; gauge loop quotient `~2.14453125 > 1`; D8 `beta_2^2 = 1/8 < Lambda^2 = 1/4`; zero-coupling constant `1+2/n < (1+1/n)^2` by `1/n^2` | model-class exact `PROVED`; actual-Wilson BP_loc `OPEN` | Do not derive a positive-beta Wilson margin from zero-coupling data |
| External 4Y-M replay | External status only; pinned commit `3c9668e2`; Lean `v4.33.0` absent locally; conditional reduction; gap `beta > 0.3626 = 1813/5000` kills unconditional claims; `C*D* = 3416/3425 < 1` | external conditional; actual Wilson unaffected | Do not cite as unconditional 4D mass-gap proof |
| Constructive UV-OS | Hold open: accept fixed-coupling polymer theorem; exact two-state witness gives `gamma_N -> 0` while `N gamma_N -> 1`, so a lattice-unit gap is not a UV gap; `(SC->UV)` equals weak-coupling `(UG-W)_sub(c)+(E-OS)_sub` | abstract/conditional `PROVED`; actual Wilson `OPEN` | Do not use strong coupling as UV continuum or drop nondegeneracy |

---

## 2. Polymer: fixed-coupling control and exact KP ceiling

For SU(2) with Wilson coupling `x = beta/2`, normalized character coefficients are `w_j(beta) = (2j+1) I_{2j+1}(beta)/I_1(beta) > 0` (`w_0=1`), with `t_{1/2}(beta) = w_{1/2}(beta) = 2 I_2(beta)/I_1(beta) = beta/2 - beta^3/48 + O(beta^5)`. Define `W(beta) = sum_{j>0} w_j = sum_{n>=2} n I_n/I_1` and the multiplicity-safe norm `A(beta) = sum_{j>0} (2j+1)^4 w_j = sum_{n>=2} n^5 I_n/I_1`.

**Accepted theorem.** Under the quoted Osterwalder-Seiler polymer representation and Kotecky-Preiss expansion with linear majorant `a(P)=|P|`, every `0 < beta <= 7/12500` satisfies `A(beta) <= A(7/12500) = 0.00448317... < 1/(81e) = 0.00454172...` (root in `(7/12500, 57/100000)`). Hence the actual 4D SU(2) Wilson lattice gauge theory on every finite torus `L>=2` and in infinite volume has convergent polymer expansion, exponential clustering of local gauge-invariant observables at rate at least 1 in lattice units, and, via reflection positivity and the spectral argument, a transfer gap at least 1 in lattice units with a massive lattice OS theory. Label: `PROVED-CONDITIONAL` on quoted OS+KP. The reduced-norm window `beta <= 9/1000` is only for a multiplicity-dropped model, not literal Wilson.

**Accepted ceiling.** The six faces of a unit 3-cube form a closed spin-1/2 polymer of weight `w_{1/2}^6`; each plaquette is a face of exactly 4 unit cubes. A linear KP majorant requires `4 w_{1/2}^6 e^{6a} <= a` for some `a>0`. Since `max_{a>0} a e^{-6a} = 1/(6e)`, this forces `w_{1/2}^6 <= 1/(24e)`, i.e. `w_{1/2} <= w_* = (1/(24e))^{1/6} = 0.498404987...`, giving the exact root bracket `beta_KP in (26/25, 21/20) = (1.04, 1.05)`. For `beta >= 2`, `t_{1/2}(2) = 0.866255... > 0.82 > w_*` and `sqrt(8)-2 = 0.828427... > 0.82`, so the criterion fails for every `beta >= 2`; as `beta -> infinity`, `t_{1/2} -> 2` and `A(beta) >= 16 t_{1/2} -> 32`.

**Decision.** Retain the fixed-coupling theorem as genuine strong-coupling actual-Wilson control. Reject any weak-coupling, UV, O4c or L10 reading. The comparable finite polymer witness also survives all known `F<=18` shells: four-doubled aggregate `5223200/729`, shell `R_F18^(4) <= 8.664078e-13`, total `0.014998992373587`, margin `1.007626413185e-6 > 0` at `beta = 55615/100000`, `F_s = 3/200` (`PROVED` finite arithmetic, conditional on the inherited census).

---

## 3. RG, O4c, L10, UV-OS, OPE and defect decisions

### 3.1 RG

Use the constructive RG chain only with its named open leaves: weighted l2 KP bound, `(UCA*)`, `(CB0)/(CB1)` remain `OPEN`. A finite closed vertex-manifold Klein bottle (`F=50, E=100, V=50, chi=0`) has negative spin-network amplitude, so unweighted positivity is not available. Usable exact constants inside their conditional statements are `2/137`, `1/8192`, `1/8194`, `1/4097`; exact identities `2c = 1/4096 = 1/4097 + 1/16781312` and `C*D* = (1708/25)(2/137) = 3416/3425 < 1`. The strong-coupling route ends at leaf `(SC->UV)`, identical to weak-coupling `(UG-W)_sub(c)+(E-OS)_sub`.

### 3.2 O4c

Keep two notions strictly apart. Reflection positivity O4 is a quoted lattice input, exercised by the strong-coupling polymer theorem and by the Gaussian transfer family. The weak-coupling O4c row-sum/LOC2 lock on the block effective action (`(LOC2*) => (O4c)`, uniform-in-R ball) is untouched. The old failing lemma (A) is discharged only conditionally on named inputs; actual `(O4c)`, `c2_infinity = B_L`, history independence and uniform `B_eff` remain `OPEN`, with line proofs `(W),(H),(A),(TL),(B5'),(SI+)` missing. Forbid any consumer card claiming O4c closure from reflection positivity, strong coupling or a toy Gaussian.

### 3.3 L10

Literal L10, `(E1)`, `(SI+)` and `B_eff` remain `OPEN`. The quoted estimate gives only `|beta(g)-b_k|/g^2 <= C(1+log(1/g))^20`, with no limit or step normalization. The `M=32` threshold/step-bound erratum `U_* < e^{M/2-1}` stands; signed harmonic-forcing classes give an abstract frontier only. No strong-coupling, pigeonhole or `gamma_N -> infinity` argument closes L10. The required missing input is a bounded moving coboundary or actual-Wilson `(SI+)/(E1)`.

### 3.4 UV-OS

Actual 4D SU(2) Wilson UV-OS, continuum, Wightman reconstruction and mass gap remain `OPEN`. The repaired conditional chain is `(E-OS)_sub + (UG-W)_sub(c) + (NT) => nontrivial reflection-positive continuum theory with unique vacuum and mass gap >= c` (abstract `PROVED`, actual conditional on the three named open hypotheses). Exact constants: `c = 1/8192`, `delta = e^c - 1`, `a_* = log(1/delta) = 9.01085231...`, `2c = 1/4096 > 1/4097`. The UV-OS conditional chain cut set is `OS_BASE = {B5_B6_READ, SMITH_4_5, SMITH_5_11, R47}` with `UV_FEAS`; `E_HYP/E_SEED` is needed for the gap, `I2` for scalar E1/Wightman, `I1` only for OPE. External limiting moments are an average of OS components, not a single OS theory, and claim no uniqueness or mass gap.

The strong-coupling lattice-unit gap is quantifier-incompatible with a finite physical UV gap: the exact two-state reversible chain with `p = 1/(2N)` has `gamma_N in [1/N, 1/(N-1)] -> 0` while `N gamma_N in [1, N/(N-1)] -> 1`. Forbid citing fixed-beta strong coupling or a lattice-unit gap as UV-OS or mass-gap closure, and forbid dropping `(NT)` or any base leaf.

### 3.5 OPE

Retain exact representation arithmetic only: `V_6 = Lambda^3(L^2) + [L^2 (x) J_4] + Sym^2(DF)`, `dim V_6 = 500`; exact `Hom(S_m, V_6) = (0,889,0,4413,0,12326,0)` for `m = 0..6`; exact SO(4) `234`; `Hom(R4 x V4, V6big) = 0`, `Hom(..., V5) = 53`. Ambient `1373` and pre-Ricci `1048` are not actual multiplicities. Actual `(I1)/(I2)`, coincident subtraction/density floor and Wilson reconstruction remain `OPEN`; there is no PCF-to-OPE or PCF-to-Smith-E edge. Forbid citing ambient counts or PCF-B as an OPE subtraction.

### 3.6 Defect

The mirrored `1027/1028` pair, weighted flat-layer count and two-sided `E^{+-}` window remain exact restricted-flat finite testbeds (`PROVED+CERTIFIED`, ABS restricted-flat). The implication `(UPT_act) => (RR_diag)` remains conditional. Actual `(R_p)`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E` and mass gap remain `OPEN`. Forbid promoting restricted-flat defect bounds to actual-Wilson `(UPT)` or `E`.

---

## 4. Rapid-response decisions on current campaign results

### 4.1 All-group global lift

Accept the exact all-group analysis. The Doeblin minorization gives `q_G(r) <= 1 - e^{-2Dr}`, in Wilson variables `Dr = 6|beta_W|`, `2Dr = 12|beta_W|`, so `q_G <= 1 - e^{-12|beta_W|}` uniformly in dimension, torus and group; this proves `GS1-small` for every compact simple group whenever `|beta_W,k| <= c k`, `c < (log 2)/12 = 0.057762...`. Rank-one saturation gives `lim_{r->infinity} q_G(r) = 1` for every compact simple group and faithful representation, so no coupling-uniform contraction exists. The valid quantifier is pointwise `forall G exists C(G,rho)`; no uniform `exists C forall G` lift exists.

Exact obstructions: curvature threshold `(2/29)D kappa_G = N^2/29` on SU(N), unbounded; ratio `2D/kappa_G` equals 4 on SU(N), `16/3` on Sp(2), `1984` on E8, and `(4/3) j(j+1)(2j+1)^2` for SU(2) spin-j, unbounded; trivial-centre groups make the centre-twist bound identically 0, while `|Z|=2,3` give `8 log 2`, `8 log 3`. In Q(omega), six SU(3) staples sum to `6E_11`, and `S = 3I + 3 diag(1,omega,omega^2)` has `SS* = diag(36,9,9)`, not scalar. Graph counts: the SU(2) axiomatic existence bundle has 8 leaves; the all-group clay bundle has 9 leaves `B_ex union {ALL_G_LIFT}`; the all-group atom has in-degree 0 and no support path to SU(2), E, mass gap, H2 or BP_loc; `CLAY_SU2` is derivable without it. Record the prior all-group ratio erratum `2 -> 4` on the SU(3) row and the refinement of the blanket smoothing statement into `GS1-small` (proved) and `GS1-large` (open). **Decision:** obstructed-to-uniform-transfer, pointwise open; do not spend SU(2)-chain effort on it.

### 4.2 Plaquette-channel coherence

Accept the scope audit. The canonical C-map first-order all-g bound is open; the quoted `3n'^2/5n'^2` first-order estimate is S-map only. Split PCF-A (plaquette-channel factorization) from PCF-B (`R_coh <= C n'^2/3`); PCF-A implies PCF-B, not conversely. The kill test needs beta-independent geometric tags and analyticity, and shared-leading-plaquette wording needs cross-translation. Usable bridge edges are limited: PCF-B plus uniform `alpha <= A` gives `kappa <= (AC/4)/n^2` (O2 `n^-2` branch; `K1 = AC/4`) or `(AC/2)/n^2` (`n^-1` branch); Lemma O gives `(H2)_diag`; `(H1)` plus `(H2)_diag` gives `BP(n_k, varpi)` with `varpi = min(1/2, 1/C_A)/Gamma` and `m_* = varpi/(16 e^2 ell)`. There is no PCF-to-E, no PCF-to-(H1) and no direct PCF-to-BP_loc edge. **Decision:** reject any formally undefined all-order PCF theorem; first-order is S-map only; all-order is open.

### 4.3 E4 averaged winding-loop ratio

Accept the abstract Z2 singular-support obstruction only: a translation-invariant measure with uniform product coarse law (`BP(n,1)`), exterior-determining fine support (`E'=0`), positive averaged-loop variance and `E'/Var = 0`. Exact parameters: `d/M = 2^{4-2k}`, `4/b^4 < d/M`, `K = 4N`, loop variance bounds `2^{-3k/2} <= 32*2^{-k}` and `2^{-k} <= 16*2^{-k/2}`; union-bound probabilities sum below `1/2` for `k = 12,20,40,100`. Bounded-spectrum Gaussian and bounded-density reference laws are excluded, so any surviving witness must be density-degenerate (`a/b -> 0`). **Decision:** the full-support finite-range Gibbs version and actual-Wilson E4 remain open; reject calling the singular-support model a Gibbs or Wilson counterexample.

### 4.4 Local RP/PSTS and tuned-box criterion

Accept the anisotropic Gaussian transfer family: action with temporal `N^2/2`, spatial `1/2` in all three directions and mass `1/2`; exact trace `X_{N,T} = sum_k -log(1 - exp(-T omega_k))` with `omega_k = arccosh(1 + q_k/(2N^2))`, `q_k = 1 + 4 sum_i sin^2(k_i/2)`; exact bounds `1/(2N) <= omega_k <= 4/N`, hence `N omega_0 in [1/2,1]` and `N omega_0 -> 1`. It fails `(B_tun)` for every fixed `t0 > 0`: Case A gives `X >= 216 log 2 > 108 > c`; Case B gives `X >= (N/4)^3 q(t0)`, `q(t0) = -log(1 - e^{-4 t0}) > 0`. It is not a PSTS: phase-one fails by exact modular determinant witness modulo `1000000007`, `det(3,3,3,4) = 404466317`, `det(4,3,3,3) = det(3,4,3,3) = 803832171`.

Accept the seed erratum: the displayed product-family witness drops `1/N` because `r_N^{T_0} <= exp(-gamma_N T_0/N)`. Exact counterexample: `N = 10^6`, `q = 2`, `gamma = 14`, `T_0 = 5`; claimed bound `N^3 (q-1) e^{-70} < 10^{-12} < c`, while `(1 - 14/N)^5 > 0.9999` and actual `X_{N,5} = 1000 log(1 + (1 - 14e-6)^5) > 500 >> c`. The theorem survives with corrected witness `T_0 = floor(N t0)` when `gamma_N -> infinity`; slow `gamma_N = sqrt(log N)` fails every fixed `t0` since `T=3` gives `X_3 -> 216 log 2 > c`. For the ultralocal product family the sharp criterion is `liminf gamma_N / log N > 0`; the PSTS witness repair requires entries `>= 3`; the `N=2` corner and the exact liminf boundary are corrected. **Decision:** the spatial-coupling branch is separated in the model class; the PSTS-with-uniform-gap branch remains open; actual-Wilson `(B_tun)` is untouched and open.

### 4.5 Sign-character BP_loc quotient

Accept the exact phase-selection computation. The conditional projection norm is `||P_x phi||^2 <= m^2 Lambda(g)^2 rho_K(g,m)`, replacing the false `m^4`; `Lambda(g) = max_rho |c_rho|/d_rho`; `rho_K` is the exact rational posterior second moment. At `m=1/2`: `rho_1 = 1/4`, `rho_2 = 2/5`, `rho_3 = 29/56`, `rho_4 = 124/205`, `rho_6 = 10942/14965`, `rho_8 = 7990648/9820033`; `rho_240 = 1 - 1.47e-16` (exact 5577-digit fraction). Thus `m^2 rho_2 = 1/10 > 1/16 = m^4` refutes the inherited phase bound; valid BP_loc rate is `1 - m^2 Lambda^2 rho_K` (`9/10` at K=2, uniform `1 - m^2 Lambda^2 = 3/4` at m=1/2 sign). The gauge-invariant thin-rectangle loop has quotient `35/16 - (2(1/4)rho_240 + 3/16)/16 = 2.14453125... > 1`, so it does not refute global BP_loc. The D8 response check gives `beta_2^2 = 1/8 < Lambda^2 = 1/4`; the row with `m Gmax = 1` is outside the positive-density domain. Correct the zero-coupling BP_loc constant to `1 + 2/n`, which is strictly smaller than the claimed `(1 + 1/n)^2` by `1/n^2`. **Decision:** no positive-beta actual-Wilson H1/BP_loc margin follows from the zero-coupling quotient; actual-Wilson BP_loc remains open.

### 4.6 External full-claim replay

The local pinned tree is commit `3c9668e2` with README/figure-only update and toolchain requirement `v4.33.0` absent locally (installed `v4.32.2` and `v4.37.0-rc2`); no local kernel replay is possible in the disk/toolchain envelope, so the audit is static line-lock plus exact rational arithmetic. External status is conditional: any sorry/axiom/unmet hypothesis or gap `beta > 0.3626 = 1813/5000` kills unconditional claims. Exact identities: `2/137`, `1708/25`, `C*D* = 3416/3425 < 1`. **Decision:** external conditional-reduction verdict only; forbid citing it as an unconditional actual-Wilson mass-gap proof; line-lock the certificate, one-box and orbit-bound hypotheses before any consumer use.

---

## 5. Exact checks and corruption controls

Pure Python 3 standard library, deterministic, reads no files, no network. Command: `python3 checks.py > checks.log`; result `SUMMARY PASS=51 FAIL=0 TOTAL=51`, `ALL CHECKS PASS`.

Coverage: (A) exact e/ln2/ln3 brackets, `A(7/12500) < 1/(81e) < A(57/100000)`, `w_*` and `t_{1/2}` cube-ceiling bracket, `t_{1/2}(2) > 0.82`, `sqrt8 - 2 > 0.82`, sheet-shell bound and margin; (B) Doeblin small-slope threshold, linear-tuning failure for `k=1..200`, `N^2/29` unboundedness, `2D/kappa` table and spin-j formula, trivial-centre twist bounds, exact Q(omega) staple sum `6E_11` and `diag(36,9,9)`; (C) first-order incidence `3<5`, `K1 = AC/4`, E4 parameter and union-bound exponents; (D) exact 108x108 modular determinant witness, exact cosh bounds `N omega_0 in [1/2,1]` for `N=2..60`, `216 log 2 > 108 > c`, seed-erratum actual bound and claimed RHS, slow-divergence witness; (E) exact `rho_K` values, `1/10 > 1/16`, `rho_240` rate, loop quotient `549/256`, D8 comparison, zero-coupling correction; (F) `C*D* = 3416/3425`, beta threshold, `a_*` bracket, two-state gap flip, `2/137`, `1/4097` arithmetic; (G) seven corruption controls rejecting perturbed `rho_2`, reversed incidence, time-swap determinant equality, wrong 0.9 threshold, wrong quotient denominator, missing `1/4` factor, and extended KP window.

## 6. Open frontier

All actual 4D SU(2) Wilson targets remain `OPEN`. The shortest constructive frontier is the conjunction of a weak-coupling physical-scale gap bound along a scaling sequence, a reflection-positive continuum limit with nondegeneracy, and the named O4c/L10/OPE/defect leaves. Strong-coupling control, model-class separators, exact representation arithmetic and conditional reductions do not replace any of these leaves.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
