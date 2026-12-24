# Bridge/Consumer 1: C12 consumer contract for the mass-gap route, block-averaging route, and constructive existence

## Integrator card

- **Ledger item moved:** C12-L8 (Bridge to C11/C13/C14/E with exact dependency DAG), consumer side: map accepted C12 results to the mass-gap route / mass-gap routeI / constructive-existence consumer DAGs. Overlap with Bridge/Consumer 2 (E/mass-gap/H2 scope gate) and Scout/External S1 (external/attack routing) is recorded in `CLAIM.md`; this report owns the Wall-route and existence interface graph, not the E/H2 theorem table.
- **Exact claims and labels:** (1) Interface theorem `PROVED` (machine-checked graph): in the closure of all accepted C12/C17 seed results, no C12 conclusion reaches any mass-gap route node (`E`, `FVC`, `(B_tun)`, `(B_*)`, principal-box `X_cont`) or any mass-gap routeI node (`(H2)_diag`, `BP_loc`, SDPI M1-M4, `(BL)`, `(X_avg)`, `(GC*)`, wall bridges); the only outgoing consumer edge is to the constructive-existence Smith exact-shooting / Theorem T interface. The conditional OS mass-gap node is reachable only through independent open roots `E` (mass-gap route) and UV/OS; it is not in the C12-only AND-closure. (2) Consumer contract with exact constants and named cut-set `PROVED-CONDITIONAL` on the listed open roots; every actual-Wilson target remains `OPEN`. (3) New erratum `PROVED` (exact identity) + `COUNTEREXAMPLE` (model class): the averaged-bound constant `C_avg = 3C_a + 2C_theta/A_L` stated in the seed corpus omits the polylog factor `P_M(1+log U_*) = sum_{k=0}^M (M!/k!)(1+log U_*)^k`; corrected constant `C_avg^corr = 3C_a + C_theta(2/A_L + 1/U_*)P_M(1+log U_*)`. At `M=32`, `U_* = 10^{29.793447}`, the omitted factor is `> 10^{58}`. (4) Interface erratum: `L_min^C17` retains the lock `b_k = A_L`, but S4 Theorem 1 removes it for T1/T2 using Smith's cumulative bound `E < infinity`; canonical consumer package is lock-free T1/T2 with the raw `(E1)` lock retained only for T3.
- **Scope:** no actual 4D SU(2) Wilson theorem, top-tier/a candidate result, existence, or mass-gap claim is made; all actual-Wilson clauses remain `OPEN`; all model-class statements are labelled as such.
- **Exact constants:** `c_G=11/(3 pi^2)=0.3715110066885718`, `c_*=17/(3 pi^4)=0.0581738994432112`, `gamma_2=c_*/c_G^2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11 pi^2)`; `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `C_v` sharp `=(16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]`; `C_avg^corr` above; `P=exp(B/(U_* h)+B/A^2)`; Abel `2M`; saturated sum `4(1-2^{-N}) < 4` and averaged `4/h`; fixed-theta sum `(1/2)(1-2^{-N})`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (pure stdlib, deterministic, reads no files).
- **One-line public summary:** An interface contract showing which accepted L10/E1/CFN results the constructive existence and mass-gap consumers may use, with exact constants, a complete cut-set of missing hypotheses, and a corrected averaged-bound constant.
- **Opening exploited:** C17 seed corpus S1-S6 (reports and check suites; C17 dossier), `campaigns/report/LIVE_LEDGER.md` G11-G15, and the mass-gap route / mass-gap routeI / existence opening maps (`NEXTGEN_OPENINGS_V2.md`, `research/CIRCULARITY_REDTEAM.md`, `research/OS_TRANSFER_GAP.md`).
- **Ledger status change proposed:** C12-L8 `OPEN` -> contract delivered (`PROVED` interface theorem + `PROVED` erratum + named cut-set); all actual-Wilson bridge inputs remain `OPEN`; no mass-gap route or mass-gap routeI input is advanced.

## 0. Results in one screen

1. **Accepted C12 results only feed the constructive-existence shooting interface.** In the interface graph built from every accepted seed node (16 C12 source nodes, 22 open roots, 13 conditional outputs/consumers; 51 nodes, 75 edges; acyclic), the plain reachability set from the C12 sources contains all C12 outputs (`OUT_CFN`, `OUT_T1`, `OUT_T2`, `OUT_EXIT`, `OUT_T3`, `OUT_AVG`, `OUT_HET_AUTO`), `EX_SHOOTING`, `EX_EXISTENCE`, and the conditional node `EX_MASSGAP_COND`; it contains **no** open root, **no** mass-gap route node, **no** mass-gap routeI node, **no** C11/C13/C14 root, and **no** OPE node. The AND-closure from C12 sources alone contains none of the consumer nodes because every one has at least one open-root prerequisite. Exact output is logged in `checks.log`.
2. **mass-gap route and mass-gap routeI verdict:** zero C12 edges into either wall. C12 controls the coupling-shooting coordinate `u_k` (and its normal-form `v_k`) on the existence side; mass-gap route is the finite-box purity/gap complex `E`/`FVC`/`(B_tun)`/`(B_*)`; mass-gap routeI is the diagonal coarse-graining tower `(H2)_diag`/`(BP_loc)`/SDPI; no cross-wall implication `E <=> (H2)_diag` exists and nothing in C12 changes either wall. The only path to a conditional OS mass gap is `C12 -> EX_SHOOTING -> EX_EXISTENCE -> EX_MASSGAP_COND`, and `EX_MASSGAP_COND` additionally requires the independent open roots `MG_E` (Smith `E`) and `OPEN_UVOS`.
3. **Consumer-facing normal form.** The strongest unconditional algebra is the moving-coboundary CFN theorem with explicit `C_v`, the scalar reduction `b_k = c_{2,k}(R_*^G)`, the two-scale lock-free version, and the sharp Abel bound `2M`. For actual Wilson, every consumer must carry the named open roots of section 5; the cut-sets are nonempty for every output.
4. **New erratum (C_avg).** The constant `C_avg = 3C_a + 2C_theta/A_L` in S3 Corollary 2.1(iv) and S5 consumer table (Opening 29/32) is valid only when the `theta` remainder is log-free (`M=0`, e.g. the automatic state coboundary of S6 with `C_theta=L_A C_psi`). As stated for the general bound `|theta_k| <= C_theta u_k^{-1}(1+log u_k)^M` it is false for every `M >= 1`; the corrected constant is `C_avg^corr = 3C_a + C_theta(2/A_L + 1/U_*) P_M(1+log U_*)` with `P_M(t)=sum_{k=0}^M (M!/k!) t^k`. A concrete admissible orbit with `M=2, A=1, B=0, C_theta=1, C_a=0, U_*=100` violates the claimed `2/U_*=0.02` bound by a factor `>10` (`checks.py` S6).
5. **Interface erratum (lock minimality).** S5 `L_min^C17` and S1 `L_min` keep `b_k = A_L` as an (L1) clause; S4 Theorem 1 proves it is not needed for T1/T2 (Smith Thm 4.24 supplies a bounded primitive `alpha_k = B_k - A_L k`, `|alpha_k| <= E`), and only raw physical `(E1)` needs the lock. Consumers must use the lock-free T1/T2 contract and separately require the lock for T3.

## 1. Accepted C12 node inventory (what the consumer may cite)

Seed tags S1..S6 denote the six C17 seed reports in order: S1 synthesis (moving CFN, M1/M2, Abel, transients, DAG), S2 weighted forcing/coupling-rate/autonomy, S3 moving-coboundary characterization, S4 two-scale lock removal and drift frontiers, S5 bridge/consumer hierarchy, S6 scalar reduction.

| Node | Claim / exact content | Label (scope) | Source |
|---|---|---|---|
| `C12_CONST` | `c_G, c_*, gamma_2, A_L, B_L`, values at `L=3,13` | `PROVED` (algebra) / `NUMERICAL` values | S1 §0, §8; S3 §1; S5 §1 |
| `C12_M1` | Moving CFN: under M1-M2 and bounded un-normalized moving coboundary, `v=u+a/u` obeys `v_{k+1}=v_k-A-B/v_k+e_k`, `|e_k|<=C_v v_k^{-2}(1+log v_k)^M`; `B` unique | `PROVED` algebra, `PROVED-CONDITIONAL` Wilson | S1 Thm M1; S3 Thm 2; S5 Thm 1 |
| `C12_M2` | Scalar affine-quadratic exact classification: bounded moving coboundary iff centered partial sums of `b_k` bounded; `B=lim (1/N) sum b_k` | `PROVED` (abstract) | S1 Thm M2 |
| `C12_A` | Scalar reduction: state-dependent `c_k` is always an automatic bounded coboundary; only `b_k=c_{2,k}^0(R_*^G)` matters | `PROVED` (abstract) | S6 Thm A |
| `C12_CBC` | Moving-coboundary equivalence; exact identity (2.1); sharpened `C_v`; uniqueness | `PROVED` abstract / `PROVED-CONDITIONAL` Wilson | S5 Thm 1; S3 Thm 1-2 |
| `C12_WEIGHT` | Bounded accumulated forcing comparison; `P=exp(B/(U_*h)+B/A^2)`; log-log hierarchy `alpha>=1` vs `0<alpha<1` | `PROVED` abstract/model class | S2 Thm 1; S5 Thm 2-3 |
| `C12_RATE` | Coupling-rate threshold `integral^inf omega(v)/v dv < inf`; pointwise `omega(v)=O((log v)^M/v)`; tube-uniform `O(u^{-1}(1+log u)^M)` absorbed into `C_r'=C_r+C_0` | `PROVED` abstract | S2 Thm 2; S5 (H1); S1 Prop S |
| `C12_AUTO` | Autonomy reduction: if the pure-background functional is one autonomous step, `c_{2,k}=c_2` identically | `PROVED-CONDITIONAL` on line-check | S2 Thm 3 |
| `C12_TRANS` | Transient criterion `(T_center) c_k(F^k delta_0)=B` iff literal `(E1)`; saturated model `c_{2,k}=B_L-2^{1-k}`; generic scalar transient no-go; fixed-theta Gaussian model | `PROVED` / `COUNTEREXAMPLE` model class | S3 Thm 3; S5; S6 §2 |
| `C12_TWOSCALE` | Two-scale CFN with bounded leading primitive `alpha_k` (`|alpha_k|<=E`); lock `b_k=A_L` removed for T1/T2; `C_v=4[2|B|(K+Delta)+2K(C_a+C_c)+2^M(C_r+2C_theta)]` | `PROVED` algebra | S4 Thm 1 |
| `C12_DRIFT` | Leading-drift frontier `eta_k=c/(k+1)` gives `Phi_B(u_N)=Phi_B(h)-(c/A)H_N+O(1)` (exit), equivalent log-slope excess `delta B=cA`; slow forcing `alpha=1` bounded shift `c/A`, `alpha<1` exit | `PROVED` scalar model class | S4 Prop 2-3 |
| `C12_ABEL` | Sharp Abel lemma `|sum eps_j/v_j| <= 2M/v_{N-1}-M/v_0 <= 2M/h`, constant `2M` exact | `PROVED` | S1 §4 |
| `C12_LMIN` | Minimal local lemma family; canonical merge is `L_min++` (lock-free T1/T2; lock only for T3) | `PROVED-CONDITIONAL` sufficiency; `COUNTEREXAMPLE` necessity | S4 §5; merged with S1-S6 |
| `C12_THRESH` | Route thresholds T1-T5, `U_crit`, `V_max`, barrier `h_min=1467` | `NUMERICAL` imported (not re-certified here) | S1 §0; S5 S5; S3 §7 |
| `C12_DAG` | Seed dependency graphs (17/26, 23/25, 37/35, acyclic) | `PROVED` graph | S1 S8; S3 §6; S4 §7; S5 S6; S6 |
| `C12_ERRATA` | Normalization `a_k(0)=0` inconsistent; `2^{1-k}` not `2^{-k}`; `4/h` not `2/h`; uniqueness error `o(N)` not summable; `C_avg` erratum; lock minimality; barrier `417 -> 1467` | `PROVED` / `COUNTEREXAMPLE` model class | S1-S5; this report §3-4 |

## 2. Interface theorem and consumer contract

**Interface theorem (`PROVED`, machine-checked in `checks.py` S8).** Model each accepted result as a node with an AND-list of prerequisites. Let `C12` be the 16 accepted source nodes above and let `Open` be the 22 named open roots. Then:

(i) The directed graph (75 prerequisite edges on 51 nodes) is acyclic (Kahn topological order length 51).
(ii) Plain reachability from `C12` contains no element of `Open`, no `MG_*` node (`MG_E, MG_FVC, MG_BTUN, MG_PRINCIPAL, MG_RESULT_E`), no `BK_*` node (`BK_H2, BK_H1, BK_LIMIT, BK_SDPI, BK_BL, BK_BRIDGE, BK_RESULT_H2`), no `OPEN_O4C`, `OPEN_PRINT`, `OPEN_UVOS`, `OPEN_I1I2`, `OPEN_BEFF`, and no `EX_OPE`.
(iii) Plain reachability contains `EX_MASSGAP_COND`, showing the conditional existence/shooting consumer edge; it is not in the AND-closure from `C12` alone because `EX_MASSGAP_COND` requires `MG_E` and `OPEN_UVOS` (through `EX_EXISTENCE`) in addition to C12 outputs.
(iv) Every C12 output/consumer node has a nonempty open-root cut-set; no node with an open ancestor is labelled `PROVED`.

**Why no mass-gap route/mass-gap routeI edge exists (scope check, not a graph artefact).** mass-gap route is a statement about finite-box partition-function purity/gaps `D_N(h;l0)<=2/137` and equivalent principal-box traces; its quantifier is over all large `N` along the tuned coupling with `l0` existential. C12 is a one-step local expansion of the increment `beta^B_{k+1}` in the coupling coordinate `u_k` and its tail `delta_k`. Even granting every C12 theorem, `u_k` is only the flow parameter; no finite-box spectral gap, flux weight, thermal trace, or all-sector purity bound is produced. Symmetrically mass-gap routeI quantifies over all dyadic coarse-graining steps and all intermediate non-Wilson laws, while C12 is a single-step tail statement. The corpus master maps (`research/CIRCULARITY_REDTEAM.md` §4.1(5)-(6), `research/OS_TRANSFER_GAP.md` §4.3, and the seed DAGs) state the same separation; our graph verifies that none of the accepted C12 nodes was silently given a Wall node as prerequisite in the reverse direction.

**Consumer-ready contract (all conditional rows are `PROVED-CONDITIONAL` on the exact cut-set; actual Wilson remains `OPEN`).**

| Consumer | May consume from C12 | Exact content / constants | Must NOT assume |
|---|---|---|---|
| Constructive existence: Smith Theorem T / exact shooting (`EX_SHOOTING`) | `C12_CONST, C12_M1, C12_M2, C12_A, C12_CBC, C12_WEIGHT, C12_TWOSCALE` -> `OUT_CFN`, `OUT_T1`, `OUT_T2`, `OUT_EXIT`, `OUT_AVG` | Normal form `(NF1')-(NF4)` with `delta_0=R_0-R_*^G in B_r`; `A_L=c_G log L`, `B_L=c_* log L`; `|r_k|<=C_r u_k^{-2}(1+log u_k)^32`; `C_v` sharp or two-scale; T1 forward containment if `B<=B_L`; T2 two-sided window if `B=B_L`; exit if `B>B_L`; averaged bound with corrected `C_avg^corr` | Not exact `(SI+)`, not `B_eff<=B_L`, not `B_eff=B_L`, not the named Smith/Balaban readings, not UV/OS reconstruction |
| Smith `E` + existence -> conditional OS gap (`EX_MASSGAP_COND`) | None directly; only through `EX_EXISTENCE` | `E` gives `m_{l0}>=l0^{-1} log(3425/3416) = 0.0026311958.../l0` conditional on Smith existence; existence/shooting side may consume C12 T1/T2 | Not a C12 proof of `E`, `FVC`, `(B_tun)`, or `(H2)_diag`; C12 is not a cut vertex for `E` (independent root `MG_E`) |
| mass-gap route (`MG_E`, `MG_FVC`, `MG_BTUN`, `MG_PRINCIPAL`) | **Nothing** | No edge in either direction | C12 T1/T2 do not imply any purity/gap/trace bound; do not cite L10/CFN as mass-gap route progress |
| mass-gap routeI (`BK_H2`, `BK_H1`, `BK_LIMIT`, `BK_SDPI`, `BK_BL`, `BK_BRIDGE`) | **Nothing** | No edge either direction; no cross-wall `E <=> (H2)_diag` | C12 moving CFN says nothing about intermediate non-Wilson laws, coherence `R_coh`, hidden holonomy pinning, or SDPI M1-M4 |
| C11 (`OPEN_O4C`, `OPEN_BEFF`) | C12 consumes `(O4c)/(LOC2*)` and `B_eff`; returns only `OUT_AVG` side input | `AVG_COBOUND` at most feeds the weighted averaged sub-target (Opening 29/32); coefficient boundary corrected to `C_avg^corr/U_*` | No C12 result proves/refines O4c/LOC2, computes `B_eff`, or gives a pointwise `B_eff` value |
| C13 (`OPEN_PRINT`, `OPEN_UVOS`) | C12 consumes print readings conditionally; returns nothing to UV-OS | Named readings `(B1)-(B3)(d),(B5'),(F1-lin),(CH2),(O4a),(O4b+),(O4c)/(LOC2*)` readings `(W),(H),(A),(TL)` with uniform-in-`R` embedding | C12 does not discharge print locks or UV/OS transfer; no reverse edge |
| C14 (`OPEN_I1I2`, `EX_OPE`) | **Nothing** | Orthogonal root `(I1),(I2),OPE/Ward/F3`; no C12 edge | Do not route OPE/Ward or reconstruction through L10/CFN |
| Weighted I1 / Opening 29/32 subtarget (`OUT_AVG`) | `C12_ABEL, C12_TRANS, C12_CBC` + erratum | `|sum_{j<N}(c_j(delta_j)-B)/u_j| <= C_avg^corr/U_*`; bounded-primitive special case `2M/h`; saturated sharp `4/h` | Not an unweighted coboundary from weighted summability; not pointwise `(E1)`; use corrected constant |

## 3. New erratum: the averaged-bound constant `C_avg` omits the polylog factor

**Context.** S3 Corollary 2.1(iv) states the averaged bound `|S_N|<=C_avg/U_*`, `S_N=sum_{j<N}(c_j(delta_j)-B)/u_j`, with `C_avg=3C_a+2C_theta/A_L`, under the moving coboundary `a_{j+1}(delta_{j+1})-a_j(delta_j)=c_j(delta_j)-B+theta_j(delta_j)` and `|theta_j(delta)|<=C_theta u_j^{-1}(1+log u_j)^M`. S5 consumer table repeats `C_avg=3C_a+(2/A_L)Lip(a)C_psi` (same object with `C_theta=L_a C_psi`). The algebra below shows the stated constant is valid for the log-free case `M=0` (notably the automatic state coboundary of S6 where `|theta_j^*|<=L_A C_psi/u_j`), but false for general `M>=1` as stated in S5.

**Exact identity.** `c_j-B = (a_{j+1}-a_j) - theta_j`. Summing with weights `1/u_j`:
```
S_N = a_N/u_N - a_0/u_0 + sum_{j<N} a_{j+1}(1/u_j - 1/u_{j+1}) - sum_{j<N} theta_j/u_j.
```
On the tube `u_j>=U_*`, `|a_j|<=C_a`, and the middle telescoping series is at most `C_a(1/u_0-1/u_N)<=C_a/U_*` (no step lower bound needed); endpoint terms are at most `2C_a/U_*`. Hence the `a` contribution is at most `3C_a/U_*`. For the `theta` term, `|theta_j|/u_j <= C_theta u_j^{-2}(1+log u_j)^M =: C_theta f(u_j)`.

**Integral/prefix lemma (`PROVED`).** Define `P_M(t)=sum_{k=0}^M (M!/k!) t^k`. Then `P_M'(t)-P_M(t)=-t^M`, so
```
d/du [ P_M(1+log u)/u ] = -u^{-2}(1+log u)^M = -f(u),
integral_U^infinity f(u) du = P_M(1+log U)/U.
```
With the step margin giving `beta_j in [A/2,3A/2]`, `u_j-u_{j+1}>=A/2`. For `U_*>=max(1,e^{M-1})`, `f` is decreasing on `[U_*,infinity)`, and for any `u_0>=u_N>=U_*`,
```
sum_{j<N} f(u_j) <= f(u_0) + (2/A) integral_{u_N}^{u_0} f(u) du
                 <= (1/U_*^2)(1+log U_*)^M + (2/A) P_M(1+log U_*)/U_*
                 <= (1/U_* + 2/A) P_M(1+log U_*)/U_*.
```
Therefore the sufficient corrected constant is
```
C_avg^corr = 3 C_a + C_theta (2/A_L + 1/U_*) P_M(1+log U_*),
```
with `S_N <= C_avg^corr/U_*`. This is `PROVED` algebra/analysis under the displayed hypotheses (the concrete orbit below is model-class `COUNTEREXAMPLE`, not 4D Wilson).

**Model-class counterexample (`COUNTEREXAMPLE`, checks S6).** Take scalar `E=R`, `F(delta)=lambda delta` (`lambda in (0,1)`), `Psi=0`, `a_k=0`, `B=0`, `A=1`, `C_a=0`, `C_theta=1`, `M=2`, `U_*=100`, and define `theta_j = u_j^{-1}(1+log u_j)^2`, `c_j(delta) = -theta_j` (constant in `delta`). Then:
- the coboundary is exact: `a_{j+1}-a_j = 0 = c_j-B+theta_j`;
- `|theta_j| <= C_theta u_j^{-1}(1+log u_j)^M` holds with equality; `C_c=sup|theta_j|<infinity` on `[100,1000]`;
- the recursion is `u_{j+1}=u_j-1+theta_j/u_j = u_j-1+f(u_j)` (since `A+c_j/u_j=1-theta_j/u_j`), so it is an admissible M1-M2 orbit on the tube;
- the averaged sum is `|S_N| = sum_{j<N} theta_j/u_j = sum f(u_j)`. Starting at `u_0=1000` and stopping at `U_*=100`, the exact float run gives `S=0.366809` (901 steps), while the claimed constant gives `C_avg/U_* = (0+2*1/1)/100 = 0.02` (`S>18*0.02`); the corrected constant gives `P_2(1+log 100)/100 = 44.6283.../100 = 0.446283...`, which bounds the orbit.
Thus `C_avg=3C_a+2C_theta/A_L` is false for `M=2`; at `M=32`, `U_*=10^{29.793447}` (`1+log U_* ~= 69.6`), `log10 P_32(1+log U_*) = 59.222`, `P_32(t)/2 = 8.344e58`. Only for `M=0` is `P_0(t)=1` and the claimed constant valid (up to the endpoint `1/U_*` term absorbed into `C_theta/U_*`).

**Consumer impact.** Any consumer using the averaged bound with the general `theta` bound `C_theta u^{-1}(1+log u)^M` (Opening 29 attractor side node, Opening 32 weighted subtarget, `OUT_AVG`) must replace `C_avg` by `C_avg^corr`. The bounded-primitive Abel bound `2M/h` and the saturated sharp `4/h` (`M` does not appear; exact block-map model) are unaffected. If the consumer uses the S6 automatic state coboundary, `theta_j^*` has `M=0`, so the correction is only `C_theta/U_*` and the original constant is asymptotically right.

## 4. Interface errata and adjudications for consumers

| ID | Item | Verdict | Evidence |
|---|---|---|---|
| B-E1 | S5 `L_min^C17` (L1) and S1 `L_min` require `b_k=A_L` | `ERRATUM` on minimality (not on validity): use S4 Theorem 1 lock-free form with Smith cumulative `|sum_{j<n}(b_j-A_L)|<=E`; retain `b_k=A_L` only for raw T3 | S4 Thm 1, Cor 1; S4 §5 |
| B-E2 | `C_avg=3C_a+2C_theta/A_L` | `ERRATUM`: missing `P_M(1+log U_*)`; corrected `C_avg^corr` above | this report §3; checks S6 |
| B-E3 | S5 uniqueness proof says evaluate at `delta=0` with `Psi_k(0)=0` | harmless restriction: S4 §2.4 handles `Psi_k(0)!=0` by adding `Lip(d)C_psi/u_k`, still `o(N)`; no constant changes | S4 §2.4 |
| B-E4 | Moving-coboundary normalization `a_k(0)=0` | `ERRATUM`: inconsistent with periodic examples (`a_odd(0)=-1/4`); require `sup_k|a_k(0)|<=C_a`; proof unchanged | S1 §2; S4 §2.4; S6 §0 |
| B-E5 | Saturated transient factors `2^{-k}` / `2/h` / minimax convention | corrected to `c_{2,k}=B_L-2^{1-k}`, `4/h` (sum `4(1-2^{-N})<4`), minimax `1` only when including the `k->infinity` limit; finite prefix `k<=2` alone gives `1/2` | S1 §5; S5 §9(5); checks S5 |
| B-E6 | inherited moving-CFN prose calls `O(u^{-1}log^M)` summable | wording erratum: growth is `~(log N)^{M+1}`, hence `o(N)`; uniqueness survives | S4 §2.4 |
| B-E7 | inherited Eq. (3.1) sign of `r_k` | non-load-bearing sign erratum; exact identity is S5 (2.1) / checks S1 | S5 §7(1); checks S1 |
| B-E8 | Inherited barrier `h_min=417` | corrected to `1467` (`S_lo(1466)>1/4`, `S_hi(1467)<1/4`); consumer thresholds use 1467 | S5 §7(4) |
| B-E9 | Two-scale vs sharpened `C_v` | both valid but different hypotheses/constants: S4 `C_v` has `K=A+2E+C_c+C_r U_*^{-2}(1+log U_*)^M`, `Delta=E+C_a`, `U_*>=max(1,2Delta,4(A+E+C_a),4(|B|/A+Delta),3A)`; S5 sharp `C_v` has `U_*>=max(3A,4C_a,1)` and step margin `A-C_c/U_*-C_r U_*^{-2}(1+log U_*)^M>=A/2`; do not mix them | S4 Thm 1; S5 Thm 1; checks S1 |

## 5. Complete cut-set of missing hypotheses (every named root)

No consumer row is an actual-Wilson theorem until every root below is discharged; `checks.py` prints the exact cut-set per target.

| Root ID | Missing hypothesis (exact content / constant) | Source / campaign |
|---|---|---|
| `OPEN_O4C` | Actual-Wilson `(O4c)/(LOC2*)` uniformly in `R` on `R_*^G+B_r`: `(O4a),(O4b+)` on `(A1)-(A3)`, `(O4c)` via `(LOC2*)` readings `(W),(H),(A),(TL)`, plus `E`-norm embedding; `(F2)` unused | C11-L1/L2; S1 §1; S5 §1; S6 DAG |
| `OPEN_PRINT` | Line-level primary-text locks for Balaban/Smith: `(B1)-(B3)(d)`, `(B5')`, `(F1-lin)`, `(CH2)`, `(OC)`, and print verification of Prop 4.15/Thm 4.24/Lemma 3.3-3.5 | C13-L3/L5; S1-S6 |
| `OPEN_READINGS` | Composite named readings and embedding above; actual Wilson `(SI)` `G_k,b_k,L_k` lock, `b_k=A_L` | S1 §1; S5 §1 |
| `OPEN_STEP` | One-step expansion `beta^B_{k+1}=A_L+c_k(delta_k)/u_k+r_k` with `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`, `M=32`; Smith Prop 4.15 gives only `O(u_k^{-1}(1+(1/2)log u_k)^{20})`, ratio to target `10^{65.6}` at `u=10^{100}, M=32` | S1-S6 `(L1)`; S1 §0.7; S5 S5 |
| `OPEN_TAIL` | Tail dynamics `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `F_k(0)=0`, `Lip(F_k)<=rho<1` in a fixed Banach norm (not spectral radius), `sup||Psi_k||<=C_psi/u_k`, `delta_0=R_0-R_*^G in B_r` (`r>||R_*^G||_*` for pure Wilson `R_0=0`), `rho r+C_psi/U_*<=r` | S1-S6 `(L2)`; S4 §5 |
| `OPEN_HET` | Actual-Wilson heterogeneity: one of `(H0)` exact `(SI+)` `c_{2,k}==c_2`; `(H1)` tube-uniform `sup_R|c_{2,k}-c_2|<=C_0 u_k^{-1}(1+log u_k)^M`; `(H2)` bounded moving coboundary `(MC)` with coefficient `B`, `sup|a_k|<=C_a`, `Lip(a_k)<=L_a`, `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M`; `(H3)` weighted summability `sup_N|sum eps_k/u_k|<=M` (coarse T1/T2 only); or scalar bounded partial sums `sup_N|sum_{k<N}(b_k^0-B_1)|<=M`, `B_1=lim (1/N)sum b_k^0` with `b_k^0=c_{2,k}^0(R_*^G)` | S3 Thm 3; S5 Thm 3; S6 Thm A |
| `OPEN_AUTOCHECK` | Alternative to heterogeneity: line-check that the pure-background functional is one autonomous step (no explicit `k`), giving `c_{2,k}==c_2`; currently only `PROVED-CONDITIONAL` on this check | S2 Thm 3 |
| `OPEN_BEFF` | Actual-Wilson coefficient matching `B<=B_L` for T1 or `B=B_L` for T2 (`B_eff=c_2(R_*^G)` uncomputed; `B_eff=B_L` for pure Wilson is a conjecture); exact `B_eff` computation (pinned Balaban determinant) | C11-L4/L6; S1-S6 `(L4)` |
| `OPEN_TRANS` | Transient clause `(T)`: `c_k(F^k delta_0)=B` for all `k>=0` (or centering `delta_0=0`) for raw physical `(E1)`; generic scalar analytic transient with nonzero `p(delta)=ell(delta)+Q(delta,delta)` kills `(E1)` for every fixed `B`; saturated model `c_{2,k}=B_L-2^{1-k}` has `B_eff=B_L` but no fixed `B` | S3 Thm 3; S5; S6 §2 |
| `OPEN_RAW_LOCK` | Raw coordinate lock `b_k==A_L` (and infinite-volume increments `beta^B`, not finite-torus moments) needed for T3 in physical `u`; not needed for T1/T2 in normal form `v` | S4 §2-3; S5 §5 |
| `MG_E` | Smith `E`: `D_N(h;l0)<=2/137` for all `N>=K`; independent open root; C12 supplies no edge | mass-gap route master map; `research/OS_TRANSFER_GAP.md` §5 |
| `MG_FVC` | FVC on dyadic `2^j l0`, `j>=12`; equivalent to `E` up to dyadic shift | mass-gap route master map |
| `MG_BTUN` | Pinned `(B_tun)`/`(B*)`/principal-box one-box trace; equivalent restatement, open | mass-gap route master map |
| `MG_PRINCIPAL` | Principal-box spectral convergence `(P)/(CTL)_s/(FV-LIM)`; `X_cont(s)<=1/8192` conditional | mass-gap route master map |
| `BK_H2` | `(H2)_diag` for every dyadic step `j=1..k` including intermediate non-Wilson laws `mu^(j)`, uniform `C_A`, summable `C_B` | mass-gap routeI master map; `research/CIRCULARITY_REDTEAM.md` §2 |
| `BK_H1` | Initial `BP(n_0,1/2)` tower input | mass-gap routeI master map |
| `BK_LIMIT` | Def.-44 diagonal limit, existence, nontriviality `H!=C Omega`, bounded `Z`, AC regularity | mass-gap routeI master map |
| `BK_SDPI` | SDPI `(M1)-(M4)`, coherence `R_coh<=C n'^2` (dead for raw Wilson at `n'^3`), hidden-holonomy pinning, `(GC*)/(CD-W)` | mass-gap routeI master map; `NEXTGEN_OPENINGS_V2.md` §2 |
| `BK_BL` | `(BL)` (open at every `beta_W>0`), `(X_avg)`, `(BP_f)` (only strong-coupling `|beta_W|<64/357`), `(SC)` | mass-gap routeI master map |
| `BK_BRIDGE` | Wall bridges `SC-W` (`E=>H2`) and `FT-W` (`H2=>E`): neither proved; pure-link Z2/separators only | mass-gap routeI master map; earlier bridge audits |
| `OPEN_UVOS` | UV/OS transfer, `(E_pm)`, continuum construction, Balaban L9/L10 locks | C13-L1/L3/L7 |
| `OPEN_I1I2` | Weighted `(I1)`/`(I2)`, exact OPE `d_C<=5` subtraction, Ward/F3, scalar Wightman reconstruction | C14-L1..L4 |

Additional structural conditions that are not independent roots but must be carried: fixed odd block factor `L>=13` (no all-`L` uniformity since `A_L,B_L->0` as `L->infinity` and `E` depends on `L`); fixed `M=32`; `U_*` above the route threshold (`log10 U_* = 29.793447` at `L=13`, `30.032242` at `L=3`, `NUMERICAL`); domain `delta_0 in B_r` (not `R_0 in B_r`); finite-torus depth/T6 uniformity remain open; increments are Smith infinite-volume numbers.

## 6. mass-gap route / mass-gap routeI / existence reachability verdict

- **mass-gap route (`E/FVC/(B_tun)/(B_*)` principal box):** `OPEN`, **no C12 edge**. The only relevant interface is that `EX_MASSGAP_COND` combines `EX_EXISTENCE` (which conditionally consumes C12 T1/T2 through `EX_SHOOTING`) with the independent root `MG_E`. Thus C12 is an existence-side input, not a mass-gap input. Any claim that T1/T2 or the moving-CFN theorem bounds `D_N(h;l0)`, a finite-box gap, a flux weight, or `X_cont(s)` is a scope error.
- **mass-gap routeI (`(H2)_diag/BP_loc/SDPI/BL/X_avg`):** `OPEN`, **no C12 edge in either direction**. `(H2)_diag` quantifies over intermediate non-Wilson coarse laws; C12's scalar reduction concerns one-step `b_k=c_{2,k}(R_*^G)` on a single Smith tail chart. `R_coh<=C n'^2` is dead for raw Wilson (`R_coh ~ n'^3`), and generic positivity/RP/coarse-law proofs are obstructed; none of this is changed by C12. No cross-wall `E <=> (H2)_diag` is proved (`research/CIRCULARITY_REDTEAM.md`; `research/OS_TRANSFER_GAP.md` §4.3).
- **Constructive existence:** the only consumer that can take C12 outputs. Conditional on the named Smith/Balaban readings, `OPEN_STEP`, `OPEN_TAIL`, `OPEN_HET`, `OPEN_BEFF`, it receives T1/T2/T3/AVG and the normal-form coordinate; it still needs `OPEN_UVOS` and `OPEN_I1I2` independently for a continuum Wightman/OS theory. Existence alone never yields `E` or `(H2)`; the Clay problem remains `OPEN`.

## 7. Reproducible checks

Run `python3 checks.py > checks.log` in the slot directory, pure Python 3 stdlib, deterministic, no file reads; final line `SUMMARY PASS=68 FAIL=0` (all sections S0-S8 pass; see `checks.log`):
- **S0:** exact `c_*/c_G^2=51/121`, `B_L/A_L=17/(11 pi^2)`, `c_G,c_*,A_L(L),B_L(L)` values.
- **S1:** exact moving-CFN identity on four signed rational tuples; sharp `C_v=478/675 < 317/100` inherited at the normalized test.
- **S2:** exact two-scale lock-free identity over `Q` with alternating bounded primitive `E=1/10`; `eta` cancels; `alpha` bounded.
- **S3:** periodic moving coboundary at both parities (`a_odd(0)=-1/4`), normalized gap `1/4`, minimax `1/4`.
- **S4:** sharp Abel extremal sequences attain `2M/v_{N-1}-M/v_0` exactly with partial sums in `[-M,M]`.
- **S5:** exact `sum_{k<N}2^{1-k}=4(1-2^{-N})`; minimax `1` including the `k->infinity` limit; fixed-theta Gaussian sum `(1/2)(1-2^{-N})`.
- **S6:** `P_M'(t)-P_M(t)=-t^M` exact for `M=0..6`; `log10 P_32(1+log U_*) > 50`; explicit admissible `M=2` orbit exceeds the claimed `C_avg` bound by `>10x` while respecting `C_avg^corr`; `P_0=1`.
- **S7:** `P=1.468013597` (`L=3`), `1.179302013` (`L=13`) for `U_*=5,h=50`.
- **S8:** graph acyclicity; reachability/closure; no path to any open root, mass-gap route node, mass-gap routeI node, C11/C13/C14 root, or OPE; conditional mass-gap path present; nonempty exact cut-sets; label gate; source provenance.

## 8. Credits and scope statement

External inputs are unchanged from the seed corpus: Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo `24094979` (CC-BY-4.0; unrefereed; conditional, Hypothesis 10.16 open); Balaban 1982/1984-88 RG papers (DOIs in the seeds); `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit, no mass gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification context only); Alpoge-Sussman (no licence; cite only); da Silva Jr Zenodo `25508176` (MIT); lower-dimensional comparators as listed in the seeds. No external source is used as an input to a 4D Wilson claim. All actual 4D SU(2) Wilson targets remain `OPEN`; all `PROVED` statements here are exact algebra, finite graph certificates, or model-class counterexamples.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
