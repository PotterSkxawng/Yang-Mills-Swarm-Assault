# Consumer Scope Bridge: existence-side outputs to E, mass gap, H2, and the three-gate factorization

## Integrator card

- **Exact claims/labels:** (i) Three-gate factorization: the conditional C11 tuning package and the independent gates `E-GATE` and `H2-GATE` are logically separate; no C11 node reaches E, mass gap, or H2 (`PROVED` graph audit over the stated dependency DAG). (ii) `E-GATE ⇒ mass gap` with exact constants `C_*=1708/25`, `q=3416/3425`, `m≥ell0^{-1}log(3425/3416)=0.0026311957.../ell0` (`PROVED`, deterministic Smith chain rechecked; `E-GATE` itself `OPEN` for actual Wilson). (iii) Spectator separation `D_N=15 log g` with `g=2` gives `15 log 2=10.3972...>2/137`, so C11 conclusions do not imply E (`PROVED` in the stated model class; `COUNTEREXAMPLE` to that bridge implication). (iv) H2 interface exact feasible set `C_A^{min}=1/λ_⊥`, `C_B^{min}(C_A)` via Schur complement `S_H(α)` (`PROVED` algebra); no C11 edge to H2; actual-Wilson H2 `OPEN`. (v) Scope-typed theorem sheet and overclaim corrections: unified exponent `M=20` supersedes `M=32`; torus-split rate is `κ_V=min(κ0/2,3δ0/16)` with `ℓ^8` absorption (stale `δ0/16` withdrawn); `T1/T5` threshold brackets re-certified (`NUMERICAL` with 60-digit Decimal sign brackets); witness/forcing/plaquette results remain model-class only.
- **Scope:** actual 4D SU(2) Wilson theory; all actual-Wilson targets remain `OPEN`; every non-`OPEN` statement is algebra, exact rational arithmetic, a conditional theorem with named hypotheses, or an explicit model/abstract-class witness. No top-tier/a candidate result, Clay, or mass-gap theorem is claimed.
- **Constants:** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ2=51/121`, `c_Gγ2=B_L/A_L=17/(11π²)`, `A_L(13)=0.952906917895...`, `B_L(13)=0.149213105997...` (`149/1000<B_L(13)<3/20`), `A_L(3)=0.408146557323...`, `B_L(3)=0.063910560808...`; `C_*=1708/25`, `q=3416/3425`, `1−q=9/3425`, `log(3425/3416)=0.0026311957...`; E threshold `2/137=4/274=3/274+1/274`; `15 log2=10.397207708...`; `M(3)=20`, `M(6)=32`; `463=4+27+9+48+375`, `2183=4·2+27·3+9·3+48·4+375·5`; `κ_V=min(κ0/2,3δ0/16)`; `κ0=δ0=1` sample `old κ=1/16`, `new κ=3/16`; `T1(20,L=13)=10^{16.1237...}`, `T1(20,L=3)=10^{16.3726...}`, `T1(32,L=13)=10^{29.7934...}`, `T5(20)=10^{39.2073...}`, `T5(32)=10^{70.8955...}`.
- **Files:** `REPORT.md`; `scope_checks.py` (pure Python 3 stdlib, deterministic, no network) → `scope_checks_output.txt` (**SUMMARY PASS=37 FAIL=0 TOTAL=37**).
- **One-line public summary:** The existence-side renormalization chain yields conditional tuning and normal-form control, but it has no logical path to Smith's defect E, to the mass gap, or to H2; those require independent gates, with E supplying an explicit gap floor `ell0^{-1}log(3425/3416)` and a model-class spectator showing C11 outputs alone cannot force E.
- **Opening exploited:** wave-38 consumer DAG and master conditional theorem (`M=20` exponent transfer, five-way `B_eff` residual, no-edge audit), exact constants/errata (row-sum `15D`, fixed-rate `p0=24`, monotone forcing frontier, infinite-dimensional tail obstructions CE-1/CE-2), and Smith's E-route constants.
- **Ledger item moved:** C11-L8 (bridge to C10/C12/C13/C14/E), Bridge/Consumer 2 scope lane: opened at `OPEN`; moved to **bridged with explicit gates** (`PROVED` graph/constant checks, E→mass-gap interface certified, separation witnesses, overclaims corrected); actual-Wilson E/H2/mass-gap components remain `OPEN`.

---

## 1. Bottom line

1. **Three-gate factorization.** Closing actual 4D SU(2) Wilson existence + mass gap through this architecture requires three independent inputs: the existence-side tuning package (conditional C11 chain through `(O4c)/(LOC2*)`, `(SI+)`, and the coefficient clauses `R1,R3` giving `B_eff≤B_L` or `B_eff=B_L`), Smith's defect bound `E-GATE`, and the Wall-II conditional-expectation inequality `H2-GATE`. In the certified dependency DAG (37 nodes, 37 edges, acyclic), no C11 node reaches `E_GATE`, `MASS_GAP`, `H2_GATE`, `UV_OS_TRANSFER`, `OPE_WARD`, or `WALL2_ALPHA`.
2. **Exact E→mass-gap interface (`PROVED` deterministic implication; `E-GATE` `OPEN`).** Under Smith's exact-shooting sequence at fixed `L≥13`, `h≥e^{20}`, if `D_N(h;ell0)≤2/137` for all `N≥K`, then `q=C_*·2/137=1708/25·2/137=3416/3425<1`, `1−q=9/3425`, `δ_j≤C_*^{-1}q^{2^j}`, and on every dyadic torus `gap(H_{T^{(j)}})≥ell0^{-1}log(3425/3416)=0.0026311957.../ell0>0`; with the dyadic family `ell_N=2^{j_N}ell0`, `N2^{-j_N}→0`, the thermal condition and Hypothesis 10.16 follow, giving a mass gap with exactly that floor. Equivalently the one-cutoff form uses `D_K≤3/274` and `C_B e^{-dK}≤1/274` (`3/274+1/274=2/137`).
3. **C11 outputs do not imply E (`COUNTEREXAMPLE`, model class).** A spectator factor `g>1` multiplies every torus partition function: `Z_N(S)=g·exp((S/a_N)^4 f_N(S))`. Bulk cancels in `D_N=16 log Z_N(S)−log Z_N(2S)`, leaving `D_N=15 log g` for every `N,ell0`. With `g=2`, `D_N=15 log2=10.3972...>2/137=0.0145985...`: E fails in the strongest possible way while the coupling recursion, coefficient value `B_eff=B_L`, normal form, and all C11 scalar conclusions are untouched. Hence `B_eff=B_L`, `(O4c)`, CFN/T1/T2/T3 cannot supply E; E is a genuinely new gate. Also mass gap alone does not imply E: the 2D low-temperature Ising scaling limit is gapped yet has `D^{(2)}_∞→3 log2>2/137`.
4. **H2 is a separate gate (`PROVED` algebraic interface; actual Wilson `OPEN`).** On a finite torus, H2 with constants `(C_A,C_B)` is equivalent to `C_A^{-1}P+C_B^{-1}T_c≼L'`; the exact feasible boundary is `C_A≥1/λ_⊥` and `C_B≥λ_max(S_H(1/C_A)^{-1/2}T_cS_H(1/C_A)^{-1/2})`, `S_H(α)=L'_{HH}−L'_{HV}(L'_{VV}−αI)^{-1}L'_{VH}`. Diagonal H2 along a dyadic tower needs a torus-uniform lower bound on `λ_⊥` (uniform `C_A`) and summable `log^+ C_{B,j}^{min}`. C11's `(O4c)` bounds the second-moment kernel of `log Z`; it contains no bound on the averaging-map Dirichlet operator `L'`. In the constrained linearised Maxwell second-chaos class, `C_A^{min}` grows like `0.624 L^4` at fixed cube, showing uniformity can fail in a model class; actual Wilson H2 remains `OPEN` with `C_A^{min}=1/λ_⊥` as the exact missing estimate.
5. **Unified consumer constants (`PROVED` arithmetic; `NUMERICAL` thresholds).** The row-sum chain gives `a=3`, `M(a)=4a+8=20`, so the normal-form remainder is `|r_k|≤C_r u_k^{-2}(1+log u_k)^{20}` (not `M=32`). The sharpened torus split has `κ_V=min(κ0/2,3δ0/16)` with polynomial `ℓ^8` absorbed into `e^{−κ0ℓ/2}`; the stale `κ_V=½min(κ0,δ0/8)=min(κ0/2,δ0/16)` from one seed summary is withdrawn. `T1/T5` threshold roots at `M=20` and `M=32` are re-certified to the displayed brackets; these are normalized proof-route thresholds, not physical Wilson dynamical bounds.

---

## 2. Scope-typed theorem sheet for C11 outputs

| ID | Statement (exact, consumer-ready form) | Label | Actual-Wilson status | Consumer edge |
|---|---|---|---|---|
| `SCOPE-O4C` | Assume printed `(B1)-(B3)(d),(B5')` + RG2 complex-`B` reading `(A1-C)` + readings `(W),(H),(A),(TL)`. Then `(LOC2*)⇒(O4c)`: `|Π^{(2)}_{μν}(x)|≤C_5^{(2)}e^{−(δ0/2)|x|_1}`, `C_5^{(2)}≤(4A_0^2+9A_0^3)S^2+(27A_0^3+48A_0^4)S^4+375A_0^5S^6`, `S=S_4(δ0/2)`; torus split for `|x|_∞≤ℓ/4`: `|Π^{(Tℓ),2}−Π^{(2)}|≤C_V^{(2)}e^{−κ_Vℓ}`, `κ_V=min(κ0/2,3δ0/16)`, inside-ball `O(ℓ^8)`; `c₂^{(k)}` absolutely convergent and uniform. | `PROVED-CONDITIONAL` | `OPEN` (readings `(W),(H),(A),(TL)` unprinted line-by-line) | C12-L1/L2, mass-gap route L1; feeds tuning only |
| `SCOPE-COMPLEXB` | Joint holomorphy in complex `B` on `{|B|<ε1 g_k^{-1}}` from RG2 Lemmas 1-2 (printed/OCR level); real-analytic complexification on half-radius as fallback; strict print-only marker `(A1-C)` residual. | `PROVED-CONDITIONAL` (OCR reading); print-only `OPEN` | `OPEN` at page-image print lock | C12, C13 print-lock lanes; all Cauchy/tree steps |
| `SCOPE-WICK` | 23 connected Wick pairings (`1+3+1+3+15`), 463 ordered `D_0D_x` monomials (`4+27+9+48+375`), Wick-weighted 271, at most 6 internal legs, fixed-rate six-leg tree sum exponent `p0=24` sharp (not 6); polydisc `N_b` bound with `C0` factor-2 slack; row-sum `|z₂|≤15A_0^5D`, `|F₂|≤30A_0^5D`, `D=d_GN_b`. | `PROVED` | algebra/combinatorics (applies to any `(LOC2*)`-class model) | C11-L1/L3, C19 OPE log powers |
| `SCOPE-C2` | Under the `(LOC2*)` chain + linear-source tail `V_{j+1}=M_0V_j+R_G+O(g_j^2)` + capacity contraction `||M_0^a||≤ρ<1` (or weighted-Dini decay) + `(SI+)`: `V_∞=(I−M_0)^{-1}R_G`, `B_eff=c₂^∞=c₂^{loc}(V_∞)`, history-independent; `B_eff−B_L=(c₂^0−B_L)+L(V_∞)+Q(V_∞,V_∞)`, equality iff `(R1)` pure matching `c₂^0=B_L` and `(R3)` feedback cancellation `L(V_∞)+Q(V_∞,V_∞)=0`. | `PROVED-CONDITIONAL`; residual algebra `PROVED` | `OPEN`: actual `M_0,R_G,(SI+),(R1),(R3)` | C12-L3/L5, mass-gap route tuning, C17 |
| `SCOPE-HIST` | Scalar/observable class: history-independent log slope iff `Σc_j=∞`; `c_j=γ/u_j^q` threshold at `q=1`; semisimple unit-circle harmless to log slope, `+1`/Jordan visible fatal. Infinite-dimensional `ℓ²` cascade `M e_n=(1−2^{-n})e_n` has no eigenvalue 1 yet CE-1 gives `−Θ((log N)^{1−α})`, CE-2 (with `B_eff=B_L`, `c₂(j)↓B_L`) gives `+Θ(log N/log log N)` residuals. | `PROVED` (finite-dim); `COUNTEREXAMPLE` (abstract `ℓ²` class) | `OPEN`: actual Wilson contraction/neutral exclusion | C12-L1/L7, C08 separators |
| `SCOPE-CFN` | Under `(O4c)` + `(SI+)` + fixed-`F` contraction + `R1,R3` (`B_eff≤B_L` or `=B_L`): CFN `v_{k+1}=v_k−A_L−B_eff/v_k+e_k`, `|e_k|≤C v_k^{-2}(1+log v_k)^{20}`; `B_eff<,=,>B_L` gives T1 containment / T2 two-sided window / exit; literal T3 `(E1)` additionally needs transient centering `(T)`; `|Σ_{j<N}(c₂(j)−B_eff)/u_j|≤C_avg/U_*`. | `PROVED-CONDITIONAL` | `OPEN`: actual `(SI+)`, `L`, `(R1),(R3)`, `(T)` | C12-L2/L3/L4, mass-gap route T1/T2/T3 |
| `SCOPE-DET` | Pinned Balaban Gaussian-determinant `B_eff` exact value: no actual-Wilson computation exists in this bridge; 0D Gaussian determinant toy gives `c₂^∞−c₂^0=5/4≠0` only as a model witness that `(R3)` is not identically zero. | `OPEN` (actual); toy `PROVED` | `OPEN` | C11-L6 lane, C12-L6 |
| `SCOPE-TESTBED` | 2D Ising low-T scaling: gapped yet `D^{(2)}_∞∈[1.9197,2.0813]→3log2>2/137` (E fails); 2D high-T massive scaling satisfies E once `x<x_c≈−1.6016`; exact single-plaquette `c₂^{pure}=1507/6144`, `L_{S_W}=−167/384`, `Q_{S_W}=1/8`, `L_{S_W²}=5/8`, `Q_{S_W²}=0`; exact contraction model `B_eff=1/8` vs `9/40` straddles `B_L(13)`. | `PROVED`/`COUNTEREXAMPLE` (stated classes) | not 4D Wilson; separators only | C11-L7, C12-L7, C08-C11 separators |

**No promotion rule.** A row labelled `PROVED-CONDITIONAL` becomes an actual-Wilson theorem only when every named reading is discharged line-by-line on the printed source; a model-class witness never refutes or proves actual Wilson.

---

## 3. E-GATE → mass gap: consumer theorem and exact constants

**Theorem E-GATE→GAP (`PROVED` deterministic chain; hypothesis `OPEN` for actual Wilson).** Fix compact connected `G` with simple Lie algebra (here `G=SU(2)` fundamental), faithful unitary representation, odd block factor `L≥13`, `M_B` the odd cube side, terminal `h≥h_F≥h_1≥e^{20}`, and Smith's exact-shooting bare coupling `β_N(h)`. Let `Z_N(S)` be the periodic 4-torus Wilson partition function at spacing `a_N=L^{-N}`, physical side `S`, coupling `β_N(h)`, and define
`D_N(h;S)=16 log Z_N(S)−log Z_N(2S)`.
Assume **E-GATE**: there exist admissible `ell0∈2M_Bℕ` and `K≥1` such that `D_N(h;ell0)≤2/137` for all `N≥K`. Then with `C_*=1708/25`:
1. `q:=C_*·(2/137)=3416/3425<1`, `1−q=9/3425`;
2. `δ_0≤q/C_*=q·25/1708=0.014560...` and `δ_{j+1}≤C_*δ_j²`, so `0<δ_j≤C_*^{-1}q^{2^j}` for every `j≥0`;
3. `gap(H_{T^{(j)}})≥ell0^{-1}log(1/q)=ell0^{-1}log(3425/3416)`, with `log(3425/3416)=0.0026311957...`;
4. `ϑ(2^{j−1}ell0/a_N)≤2δ_{j−1}≤(100/1708)q^{2^{j−1}}` for `j≥1`; for any dyadic family `ell_N=2^{j_N}ell0` with `N2^{-j_N}→0`, `a_N^{-p}ϑ_N(⌊M_N/2⌋)→0` for every `p≥0` and the uniform gap condition holds, so Hypothesis 10.16, `ker H=ℂΩ`, and `Δ_⊥≥m_{ell0}=ell0^{-1}log(3425/3416)>0` follow.
5. Equivalently one may verify the one-cutoff split `D_K≤3/274` and `C_B(ell0,h)e^{−dK}≤1/274`, since `3/274+1/274=4/274=2/137`; or the continuum limit `D_∞<2/137`.
This is Smith's deterministic finite-size bootstrap (Lemma 10.75, Proposition 10.76; constants re-verified in §6). **No C11 hypothesis is used.** E-GATE is a fixed-box, fixed-`ell0`, all-`N` partition-function defect bound; it is `OPEN` for actual Wilson and is exactly the mass-gap seed consumed by the existence proof.

**Separation: C11 outputs do not imply E-GATE (`PROVED` in the stated class).** Let `Z_N(S)=g·exp((S/a_N)^4 f_N(S))` with any positive free-energy density `f_N` and constant `g>1`. Then `16 log Z_N(S)−log Z_N(2S) = 16 log g − log g = 15 log g` for all `N,S`; for `g=2`, `D_N=15log2=10.397207708...`, which exceeds `2/137=0.014598540...` by a factor `>700`. The bulk factor can carry any analytic coupling recursion, coefficient flow with `B_eff=B_L`, CFN normal form, or `(O4c)` kernel; none of those axioms constrains `g`. Thus E-GATE is logically independent of the entire C11 chain. Conversely a mass gap does not imply E-GATE: the 2D Ising low-temperature scaling limit is gapped with exponential clustering yet has `D^{(2)}_∞∈[1.9197,2.0813]>2/137` (degenerate symmetry-broken torus sectors), and the 2D `Z₂` flat gauge fixed point is gapped/topological with `D^{(2)}→∞=3log2`. So E is neither implied by nor equivalent to the mass gap in general; in Smith's 4D architecture E is a sufficient supplier, not a consequence.

**Consumer statement for mass gap.** Conditional on E-GATE and the Smith/QE setup, the Hamiltonian `H` on the spatial torus has `ker H=ℂΩ` and `Δ_⊥≥ell0^{-1}log(3425/3416)>0`. Combined with the C11 tuning package, one obtains the normal-form window for the exact-shooting coupling plus this gap; the tuning package contributes no gap by itself.

---

## 4. H2 interface: exact criterion, non-entry, and minimal missing input

On the fine/coarse torus pair `(n',n)` with block map `c`, let `Qf=E[f|c]`, `P=I−Q`, `L'=n'^{-4}Σ_x(I−P'_x)`, `T_c=UL_cU*`. H2 with constants `(C_A,C_B)` is the quadratic-form inequality
`C_A^{-1}P+C_B^{-1}T_c≼L'` (for all real gauge-invariant `f`, equivalently `C_A^{-1}μ'(Var(f|c))+C_B^{-1}E^c_n(F_f)≤E'_{n'}(f)`).

**Proposition H2-FEAS (`PROVED` algebra).** Decompose `H'=Ran U⊕V` with `U` unitary, write `L'_{HH},L'_{HV},L'_{VV}` and `λ_⊥=λ_min(L'|_V)`. For `α=1/C_A∈(0,λ_⊥)`,
`S_H(α)=L'_{HH}−L'_{HV}(L'_{VV}−αI)^{-1}L'_{VH}`, and the feasible set is
`C_A≥C_A^{min}=1/λ_⊥`, `C_B≥C_B^{min}(C_A)=λ_max(S_H(α)^{-1/2}T_cS_H(α)^{-1/2})`.
Proof: Schur complement in the `V` block of `L'−C_A^{-1}P−C_B^{-1}T_c`; equality gives the boundary. For a scalar `2×2` sample `L'=[[5,1],[1,2]]`, `T_c=3`, and `α∈{1/10,1/4,1/2,3/4}`, the boundary `C_B=3/S_H(α)` satisfies the exact rational determinant identity (checks §6). Along a dyadic tower, diagonal H2 requires `sup_j C_A^{min,(j)}<∞` and `Σ_j log^+ C_{B,j}^{min}<∞` (bounded product `∏C_{B,j}` under the uniform `C_A` choice).

**Non-entry from C11.** `(O4c)` bounds the second-moment kernel `Π^{(2)}` of `∂²log Z` at one coupling; H2 is a positivity inequality for the block-averaging Dirichlet operator on every dyadic torus with uniform constants. No derivation in the C11 corpus produces `λ_⊥`, `S_H`, or `C_B`; the certified scope graph has no edge from any C11 node to `H2_GATE` or `H2_FEASIBLE`. The constrained linearised 4D Maxwell second-chaos class already realises `C_A^{min}` growing like `(29/(24π²C_n))²L^4=0.624046...L^4` at fixed cube (`C_n=0.154981...`), so an all-tori uniform `C_A` can fail in a class retaining free massless transverse modes; actual 4D SU(2) Wilson remains `OPEN` because confinement/UV completion removes the free massless tangent, but that input is precisely the missing lemma. **Minimal missing input (`H2-GATE`):** a torus-uniform lower bound `λ_⊥^{(j)}≥λ_0>0` (and summable `log^+ C_{B,j}^{min}`) for the actual Wilson transfer/block-averaging operator, or the equivalent `C_A,C_B` certificate. Flat/toroid/holonomy sectors and centre-flux weights cannot supply the loss (flat holonomies are horizontal and sector weights drop out of the sectorwise maximum); a genuine non-horizontal second-chaos mode or UV collective mode is required.

---

## 5. Interface map to C10/C12/C13/C14 and consumer wiring

| Target campaign ledger item | Edge from C11? | Exact supplied object / missing lemma |
|---|---|---|
| C12-L1 actual `(SI+)/(SI+)_as` | No | Must be proved independently; C11 cannot supply step-homogeneity `c_{2,k}≡c₂`, `G_k≡G`, `b_k≡b`. |
| C12-L2 literal L10/(E1)/moving CFN | Conditional | `(O4c)` + 23/463 + row-sum `15D` ⇒ `M=20` remainder `C_r u^{-2}(1+log u)^{20}`; needs `(SI+)`, fixed-`F` contraction, `R1,R3`, and `(T)` for literal pointwise `(E1)`. |
| C12-L3 scalar `b_k=c_{2,k}(R_*^G)`; forcing frontiers | Yes (conditional) | `B_eff−B_L=(c₂^0−B_L)+L(V_∞)+Q(V_∞,V_∞)`; monotone forcing sandwich sharp at `δ_j=c/(log(j+2))^q` (`q=1` bounded nonzero, `q<1` diverges, `q>1`→0); sparse-spike counterexample shows monotonicity/Dini is essential. |
| C12-L4 two-scale moving CFN / weighted forcing | Partial | Averaged coboundary bound `|Σ_{j<N}(c₂(j)−B_eff)/u_j|≤C_avg/U_*`, `C_avg=3C_a+(2/A_L)Lip(a)C_ψ`; no edge to `E_GATE`/`UV_OS`. |
| C13-L1/L7 UV-OS, `E_±`, Balaban/Smith locks | No | C11 outputs are conditional on printed readings and say nothing about OS positivity, UV transfer, step invariance, or continuum measure. |
| C13-L8 bridge to existence/mass gap | Gate interface | Composition `C11-CFN + E-GATE ⇒ normal-form window + mass gap`; E-GATE `OPEN`. |
| C14-L1 weighted `(I1)/(I2)` density floor | No | C11's `(O4c)` gives no weighted `L^p`/conditional-expectation density floor; C14 needs its own estimate. |
| C14-L2/L3/L4 OPE subtraction, Ward/F3, Wightman reconstruction | No | No path; external internal OPE log-power constants can import row-sum `M=20` only quantitatively. |
| C10-L1/L2 CF_SN, spin-network positivity, terminal landing | No | Constructive RG/spin-network positivity independent of C11; no edge in DAG. |
| E / mass gap (Smith seed) | Only via E-GATE | E-GATE ⇒ `m≥ell0^{-1}log(3425/3416)`; no C11 edge into E-GATE; separation witness §3. |
| H2 / Wall-II (`(H2)_diag`, BP_loc, SDPI) | No | H2-GATE criterion §4; exact finite-torus feasible set; no C11 edge. |

**No circularity.** The graph checks confirm: `O4c` and `BEFF_EQ_BL` have no path to `E_GATE`, `MASS_GAP`, or `H2_GATE`; `E_GATE` has no path back to `BEFF_EQ_BL`/`BEFF_LE_BL`; all C11→mass-gap route tuning edges pass only through `CFN`/`LMIN` and explicitly require independent `SI_PLUS`, `R1`, `R3`. The conditional tuning conclusion is not a mass-gap proof, and the mass-gap gate is not a coefficient-matching proof.

---

## 6. Overclaim audit and corrections

| Inherited/seed statement | Verdict | Correction / exact scope |
|---|---|---|
| Torus-split rate `κ_V=½min(κ0,δ0/8)=min(κ0/2,δ0/16)` with `ℓ^{24}` polynomial | **Stale** (`PROVED` sharper value; seed arithmetic inconsistent) | Use `κ_V=min(κ0/2,3δ0/16)` with inside-ball polynomial `O(ℓ^8)` (`θ=1/4` outside tail gives `(1−θ)δ0/4=3δ0/16`; histogram `0:1524,1:622,2:37`, sum `2183`; `c0≤2` ⇒ `ℓ^8`). Tail-rate gain `1.5×`; when `κ0/2` is not limiting the combined `κ` ratio is `3` (`1/16→3/16` at `κ0=δ0=1`). |
| Master normal-form remainder `M=32` in the wave-39 master statement | **Superseded under row-sum** | Row-sum `O4b+` gives `a=3`, `M(a)=4a+8=20`; use `|r_k|≤C_r u_k^{-2}(1+log u_k)^{20}`. `M=32` remains the non-row-sum/no-`N_b` fallback; do not mix constants. |
| “`B_eff=B_L` follows from `(O4c)`/contraction/`c₂(j)→B_eff`” | **False as a logical implication** (`COUNTEREXAMPLE` model class; residual algebra `PROVED`) | `(O4c)` gives quantitative control of `L,Q,c₂^{loc}` only; `B_eff=B_L` iff independent `R1` and `R3`. Exact contraction model `λ=1/2,μ=1/50,ℓ=5/8` gives `B_eff=1/8` or `9/40` straddling `B_L(13)`; CE-1/CE-2 show convergence/`B_eff=B_L` alone does not give the `O_h(1)` window without capacity contraction/weighted Dini. |
| “`p0=6` fixed-rate six-leg attachment bound” | **False at fixed rate** (`PROVED`) | Fixed-rate optimum is `p0=24` (`(1+|x|_1)^{24}e^{−δ|x|_1}`); `p0=0` suffices only if the exponential rate is allowed to drop (`δ'<δ`). `(1+|x|)^6` fails on 4D boxes. |
| “Pointwise `N_b^{3/2}`/`N_b^3` kills the O4AB polydisc bound” | **Adjudicated: polydisc bound true** (`PROVED`) | On Smith's per-bond polydisc `|B(b)|<ε1`, `|W_{A,n}|≤(a'+½a)N_b max_n ε1^{-n}(Ξ^n+Ξ^{n+2})` with `C0` factor-2 slack; `N_b^{3/2}` is sharp only in the Euclidean-ball class. Row-sum expectation is `|z₂|≤15A_0^5D`, `|F₂|≤30A_0^5D` (sharp linear `D`), improving `N_b³→N_b` and `M:32→20`. |
| “E follows from the mass gap” / “E follows from CFN/T1/T2” | **False** (`COUNTEREXAMPLE` 2D Ising + spectator §3) | E is a separate fixed-box free-energy defect; low-T 2D Ising is gapped with `D∞→3log2`; spectator degeneracy `D_N=15log2` leaves C11 outputs unchanged. |
| “H2 follows from O4c / row sums / contraction” | **No edge; false as a derivation claim** (`PROVED` graph audit) | H2 needs uniform `λ_⊥` and `C_B` bound; C11 outputs contain neither. Constrained Maxwell second-chaos class shows uniformity can fail; actual Wilson H2 `OPEN`. |
| “`B_eff` and `B_eff=B_L` are scheme-free” | **Overclaim if stated for `B_eff` alone** | `B_eff−B_L` is invariant under tangent-to-identity Laurent changes `u→u+c0+c1/u+...`; log changes shift both by `sA_L`; `B_eff` alone needs pinned normalization `u=g^{-2}=4x`. Corrected scheme covariance `C'=C+Bc0−Ac1`, `A'=A,B'=B`. |
| `T1/T5/T2` numeric thresholds | **Not physical Wilson dynamical bounds** (`NUMERICAL`, normalized proof-route constants) | They solve normalized conditions with `C_r=C_F=1` and exact rational/Decimal enclosures; they set proof-route scale requirements, not lower bounds on the actual Wilson coupling. |

---

## 7. Certified checks (37 PASS / 0 FAIL)

Run from the report directory: `python3 scope_checks.py` → `scope_checks_output.txt` **SUMMARY PASS=37 FAIL=0 TOTAL=37** (pure Python 3 stdlib; 60-digit Decimal constants; exact `Fraction` algebra; deterministic; no file/network reads).
- **A (10 checks):** 60-digit `π` encloses 50 digits; `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ2=51/121` exact; `A_L(3),B_L(3),A_L(13),B_L(13)` brackets; `149/1000<B_L(13)<3/20`; `B_L/A_L=17/(11π²)` independent of `L`.
- **B (4):** `M(3)=20`, `M(6)=32`; 23 pairings, 463 monomials, `2183=4·2+27·3+9·3+48·4+375·5`; histogram counts `1524+622+37=2183`; exhaustive ordered-composition check `j=6..12`, `k≤6` (`2478` compositions) gives `max(E−j)=−1≤0`, certifying `g^jN_b^E≤N_b³g⁴` for `j≥6`.
- **C (3):** old tail exponent `min(κ0/2,δ0/8)=1/8` vs new `3/16` (ratio `3/2`); `θ=1/4` outside-ball rate `3δ0/16`; `θ=1/2` old value and old min identity.
- **D (5):** `C_*=1708/25`, `q=3416/3425<1`, `1−q=9/3425`; `log(3425/3416)=0.0026311957...∈[0.002631,0.002632]`; `3/274+1/274=2/137`; `C_*^{-1}=25/1708`; `15log2=10.397207708...>2/137`.
- **E (6):** Decimal bisection + sign check: `T1(20,13)=10^{16.12375}`, `T1(20,3)=10^{16.37267}`, `T1(32,13)=10^{29.79345}`, `T5(20)=10^{39.20735}`, `T5(32)=10^{70.89559}`, all inside the displayed brackets; strict sign change at rational decimal brackets for `T1(20,13)`.
- **F (7):** 37-node/37-edge scope DAG acyclic; no C11 node reaches `E_GATE`, `MASS_GAP`, `H2_GATE`, `H2_FEASIBLE`, `UV_OS_TRANSFER`, `WALL2_ALPHA`, or `OPE_WARD`; `E_GATE→E_LEMMA_1075→E_PROP_1076→MASS_GAP` path; `E_GATE` has no path to `BEFF_EQ_BL/BEFF_LE_BL`; `BEFF_*` have no path to E/mass gap/H2.
- **G (2):** exact rational scalar Schur-complement boundary for four `α`; H2 feasible-set formula checked as algebraic equivalence (no analytic input asserted).

**Sources and credits (public-safe).** Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (9 Nov 2026, Zenodo 24094978; CC-BY-4.0) for exact-shooting, `E`, Lemma 10.75, Proposition 10.76, and constants `C_*=1708/25`, `2/137`; Balaban, *Renormalization group approach to lattice gauge field theories* (CMP 116, 1988, RG2 Lemmas 1-2) for complex-`B` analyticity; predecessor campaign derivations (wave-38 consumer/DAG, row-sum `N_b`, `p0=24`, forcing/tail obstructions) are internal read-only inputs used with credit; no external files copied, no network used. Limits: all statements labelled `PROVED` are exact algebra/combinatorics, deterministic implications from named open gates, or model/abstract-class witnesses; actual 4D SU(2) Wilson `(O4c)` unconditional, `(SI+)`, `R1/R3`, `E-GATE`, `H2-GATE`, mass gap, and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
