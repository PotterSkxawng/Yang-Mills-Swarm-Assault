# Three-consumer bridge for the sharp SDPI Gram chain: Wall-I / Wall-II / constructive-existence DAG and the Theorem 101 rate-budget frontier

## Integrator card

- **Exact claims / labels.**
  1. **Theorem 101 sharp-rate budget frontier - `PROVED` algebra + certified rational brackets (`NUMERICAL` decimals).** For the level-dependent Theorem 101 construction at the Corollary 166 input `BP(n0,1/2)`, the uniform rate `R(K0,K1)=1/U(K0,K1)` (recurrence `U_0=2`, `U_j` the larger root of `U^2-[u0+U_{j-1}a_j(1+c_j)]U+U_{j-1}a_j u0=0`) is nonincreasing in `(K0,K1)`; the feasible budget set `{R>=varpi_target}` is downward closed. Exact first-order exchange: `log R(tK0,tK1)=-log 2-[2K0/n0+2K1/((1-2^{-p})n0^p)]t+O(t^2)`, i.e. `-(2K0/n0+4K1/n0)t` for `p=1` and `-(2K0/n0+8K1/(3n0^2))t` for `p=2` (repairs the `p=2` exchange erratum). Closed-form sufficient budget `R >= (1/2)exp(-2K0/n0-L_p(K1))` with `L_1=4K1/(n0-K1)`, `L_2=8K1/(3(n0^2-K1))`. Certified brackets are supplied for maximal `K1` at `K0=0` at targets `0.31108,0.25,0.15,0.10,0.05` and for maximal `K0` at fixed `K1` at target `0.31108`, both leakage branches.
  2. **Three-consumer DAG - `PROVED` algebra + `PROVED-CONDITIONAL` consumer chains.** A machine-checked acyclic 27-node graph maps the exact coherence/fibre-margin interface and SDPI Gram algebra to (i) the diagonal Wall-II gap with the sharp Theorem 101 rate `R` and repaired Theorem A′/B2 constants, (ii) the literal Corollary 102 existing-limit consumer restricted to its correct input cap `varpi0`, and (iii) a constructive-existence interface (`Def44` limit + nontriviality from any independent source). Wall-I `E`, FVC and `B^o` are excluded from every Wall-II closure; Wall-I `E` has no SDPI ancestor; the SDPI Gram chain produces no existence or regularity input; no conditional/algebra node produces an open root (certified Kahn/rank/closure/sink/open-leaf checks).
  3. **Bridge repair and cross-campaign interface - `PROVED`.** The prior consumer-bridge `varpi0` gap is repaired by freezing certified tables on the actually supplied Corollary 166 value `varpi0=1/2` and citing the accepted arbitrary-`varpi0` theorem for other supplies. Exact interface constants: `K1=a0*C3/2` (`p=1`, from `R_coh<=C3 n'^3`), `K1=a0*C2/4` (`p=2`, from `R_coh<=C2 n'^2`), `K1=a0*K_W/4` (`p=2`, from `W<=K_W`), single-edge `K1=1/16` (`p=2`, top-step/trial scale only); the fibre-margin lower bound is in the wrong direction for the M3 margin (`alpha_D<=alpha_SDPI`).
  4. **Missing-hypothesis ledger - `OPEN` for actual 4D SU(2) Wilson.** Every root input `(M1)-(M4)`, all-tori `(H1)`, the `varpi0=1/2` supply condition, and Def. 44 diagonal-limit existence/nontriviality/`Z`/AC regularity is named with its exact inequality and quantifier; none is closed here.
- **Scope.** Exact Hilbert-block algebra, exact rational interval certificates, and conditional propagation only. No actual-Wilson estimate, no Wall-I/Smith `E` implication, no continuum existence, mass gap, or Clay claim is proved. No toy or model computation is promoted to Wilson.
- **Constants.** `C_B*(n)=(1+K0/n)(1+r K1/(n-K1))`, `C_B**(n)=(1+K0/n)(1+r K1/(n^2-K1))`, `r=u/m`, `u=u0+m`, `u0=1+a`; `R=1/U`; `m_*^{Cor102}=16 varpi/(625 e^2 ell)`, `m_*^{imp}=varpi/(16 e^2 ell)=(625/256)m_*^{Cor102}`; benchmark hierarchy `Phi_max=0.0632457319... < R=0.1166251783... < 1/6 < 1/U_1=0.2192235936...`.
- **Files.** `REPORT.md` (this report, public-safe), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (**73 PASS / 0 FAIL**).
- **One-line public summary.** An exact, certified three-consumer bridge from the sharp SDPI Gram/Theorem 101 chain to the Wall-II gap, literal Corollary 102 and constructive-existence routes, with corrected exchange/exchange constants, certified rate-budget brackets, and every missing Wilson hypothesis named.
- **Opening exploited.** Accepted prior and current sharp SDPI results: level-dependent Theorem 101 recurrence and sharp rate `1/U`; sharp cross-leakage, Gram closure, exact-product and finite-horizon optimizers; hostile-audit quantifier repair `varpi0=1/2` and sharp-constant class separation; arbitrary-input-rate optimizer and corrected DAG; consumer-card/overclaim register; independent replication. Result: repaired three-consumer DAG, Theorem 101 rate-budget frontier, exact interface/instance constants, missing-input ledger. Ledger change: the consumer bridge to the coherence/fibre-margin/coarse-form/existence interfaces and exact missing Wilson estimates moves from a single-`Gamma` `Phi_max`-only frontier with an uncorrected `p=2` exchange and an unqualified `varpi0` to a `PROVED-CONDITIONAL` three-consumer bridge with the sharper Theorem 101 rate frontier, the corrected `varpi0=1/2` side condition, corrected `p=2` constants, and all actual-Wilson roots explicitly `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** This report closes no Wilson estimate and no continuum target. It supplies (i) the exact consumer DAG across the Wall-I, Wall-II and constructive-existence routes, (ii) the certified rate-budget frontier for the sharp accepted Theorem 101 consumer rate `1/U`, and (iii) the exact cross-campaign interface constants and missing-hypothesis table.
2. **The sharp consumer rate is the level-dependent Theorem 101 rate `R=1/U`, not the literal Corollary 102 value `Phi_max`.** At the benchmark `(K0,K1,n0,a,p)=(0,1,2,0,1)`, `R=1/U=0.1166251783...` (certified in `(0.116625178318827,0.116625178319362)`) versus `Phi_max=0.0632457319...`. The literal Corollary 102 rate is retained as a separate consumer class with its own sharp constant and input-cap formula.
3. **The Theorem 101 `K1` budget is strictly larger than the prior single-`Gamma` frontier.** At `K0=0`, `a=0`, `n0=2`, target `varpi_target=0.31108` (the rational strengthening of the Smith-match threshold `varpi_S in (0.3110721267,0.3110728703)` for the repaired `1/(16e^2 ell)` constant):
   - `p=1`: maximal `K1 in [0.29522261,0.29522266]` for `R` versus `[0.23664310,0.23664312]` for `Phi_max`;
   - `p=2`: maximal `K1 in [0.89155476,0.89155481]` for `R` versus `[0.70614261,0.70614263]` for `Phi_max`.
   Lower endpoints are certified feasible (`R_lo>=target`); upper endpoints are certified infeasible (`R_hi<target`). Certifying `R(0,0.23664312)>0.31108` and `R(0,0.70614263)>0.31108` proves the two frontiers are strictly separated.
4. **Closed-form budget and corrected exchange.** At `a=0`, `R >= (1/2)exp(-2K0/n0-L_p(K1))`, with `L_1=4K1/(n0-K1)`, `L_2=8K1/(3(n0^2-K1))`. The `p=2` first-order exchange is `2K0/n0+8K1/(3n0^2)` (not `2K0/n0+4K1/n0`); the `p=1` exchange `2K0/n0+4K1/n0` was already correct.
5. **The `varpi0` gap is closed by scoping, not by an unproved inequality.** The prior bridge used `min(1/2,1/u)/Gamma` without assuming `varpi0>=1/2`. Counterexamples remain: at zero cost, `varpi0=1/4` gives actual rate `1/4<1/2` (old formula overstates), and `varpi0=1` with `u=3/2` gives `2/3>1/2` (old formula understates). The certified tables here are explicitly for the Corollary 166 input `varpi0=1/2`; any other existence source must use the accepted arbitrary-`varpi0` optimizer with `U_0=1/varpi0` for Theorem 101 and the appropriate cap for literal Corollary 102.
6. **No Wall-I/Smith `E` implication in either direction.** The Wall-II closure contains the coherence/fibre-margin interface inputs, `(M1)-(M4)`, `(H1)` rate supply, `Def44`, nontriviality and regularity, and excludes Wall-I `E`, FVC and `B^o`. Wall-I `E` has no SDPI ancestor. Constructive existence is fed only by an independent existence source plus `Def44` and nontriviality; it is not supplied by the SDPI Gram chain and does not require Smith `E`.
7. **Checks.** `checks.py` -> `checks.log`: **73 PASS / 0 FAIL**, pure Python 3 standard library, deterministic, no file reads. Every sign, bracket endpoint, derivative identity, DAG edge and closure is checked in exact rational arithmetic; Decimal is used only for root-finding guesses and display, and every displayed bracket is re-verified as a rational interval.

---

## 1. Accepted inputs consumed

The bridge consumes, without re-proving, the accepted exact results:

- **Sharp cross-leakage and Gram closure.** For positive block `T=[[A,C],[C*,D]]`, `S=A-CD^{-1}C*>0`, `D_A=D-C^*A^{-1}C>0`, `alpha=||D_A^{-1}||`, `beta0=||A^{-1/2}B_cA^{-1/2}||`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`: `delta^2<=alpha*beta*kappa`, `beta<=beta0/(1-kappa)`; under `alpha<=u0=1+a`, `beta0<=1+K0/n`, `kappa<=K1/n` (or `K1/n^2`) the closure constants are `C_B*(n)=(1+K0/n)(1+(u/m)K1/(n-K1))` (`p=1`) and `C_B**(n)=(1+K0/n)(1+(u/m)K1/(n^2-K1))` (`p=2`), sharp on scalar blocks. Here `u=u0+m`, `m>0`, and the margin hypothesis is `alpha<=u0` (equivalently `alpha<=u-m`), not `alpha<=u0-m`.
- **Exact optimizer / thresholds.** Infinite-horizon exact product optimizer at `varpi0=1/2`: benchmark `Phi_max=0.06324573187...`, `K_1^{*,ex} in (0.59417,0.59418)`, `p=2` threshold `K_1** in (2.0834,2.0835)`, `n^{-2}` benchmark `Phi_inf=0.2539024355...`. Finite-horizon single-`Gamma` optimizer: `Phi_k*` decreasing to `Phi_max`, thresholds `K_1^{(k)} downarrow K_1^{*,ex}`, `k=1` exact rate `1/6`.
- **Level-dependent Theorem 101 optimum.** Under `BP(n0,1/2)` and level-uniform `(M1)-(M3)` with `n0^p>K1`, the optimal rate over `C_{A,j}` is `1/U_k` at horizon `k` and `R=1/U` uniformly, where `U_0=2` and `U_j` is the larger root of
  `U_j^2-[u0+U_{j-1}a_j(1+c_j)]U_j+U_{j-1}a_j u0=0`, `a_j=1+K0/n_{j-1}`, `c_j=K1/(n_{j-1}^p-K1)`, `n_{j-1}=2^{j-1}n0`.
  At `varpi0=1/2` the benchmark values are `1/U=0.1166251783...` (`p=1`) and `1/U=0.2952739208...` (`p=2`); `k=1` gives `1/U_1=(5-sqrt17)/4=0.2192235936...` (`p=1`).
- **Arbitrary-input-rate theorem and corrected DAG.** For general formal `varpi0>0`, the literal Corollary 102 optimizer is `m**=max(1/varpi0-u0,m_root)`, with saturation threshold `varpi0*=1/(u0+m_root)` and rate `min(varpi0,1/(u0+m**))/Gamma`; the Theorem 101 recurrence starts at `U_0=1/varpi0`. This report specializes certified numbers to the supplied Corollary 166 value `varpi0=1/2` and names the dependency for any other supply.
- **Audit errata and scope.** Quantifier repair (`varpi` requires the correct cap); sharp-constant classes are not conflated (`Phi_max` literal single-`Gamma`, `1/U` level-dependent Theorem 101, `1/6` finite `k=1`); `m_*^{imp}` is repaired Theorem A′/B2, not literal Corollary 102; `n0^p>K1` is required for the recurrence domain (early levels are not absorbed from `(M1)-(M3)` alone); repaired Theorem A′/B2 needs Def. 44 existence, nontriviality and `Z`/AC regularity.

---

## 2. Theorem 101 sharp-rate budget frontier

### 2.1 Monotonicity (`PROVED`)

**Theorem 1.** Fix `a>=0`, `p in {1,2}`, `n0^p>K1>=0`, `K0>=0`, and let `R(K0,K1)=1/U(K0,K1)` be the uniform rate from the recurrence above with `U_0=2`. Then `R` is nonincreasing in `K0` and in `K1`; for every `varpi_target>0` the feasible set `F={ (K0,K1): K0>=0, 0<=K1<n0^p, R(K0,K1)>=varpi_target }` is downward closed.

*Proof.* Write `h_j(u;a,c)=a(1+c u/(u-u0))/u` on `(u0,infinity)`; it is strictly decreasing in `u`, strictly increasing in `a>=1` and `c>=0`. Its inverse `g_j(v;a,c)=h_j^{-1}(1/v)` is increasing in `v`, `a` and `c`. Since `a_j=1+K0/n_{j-1}` increases in `K0` and `c_j=K1/(n_{j-1}^p-K1)` increases in `K1` on the domain, induction gives `U_j` nondecreasing in `(K0,K1)` for every `j`; the limit `U` is nondecreasing, so `R=1/U` is nonincreasing and `F` is downward closed. ∎

Consequently every budget statement is certified by two endpoint inequalities: a lower endpoint `K_lo` is feasible iff `R_lo(K_lo)>=varpi_target`, and an upper endpoint `K_hi` is infeasible iff `R_hi(K_hi)<varpi_target`, where `[R_lo,R_hi]` is the exact rational interval of `R` derived below.

### 2.2 Exact rational interval certificate for `R`

For rational parameters `(K0,K1,n0,a,p)`, start with `[L_1,H_1]` enclosing `U_1`, then propagate: if `U_{j-1} in [L,H]`, then `U_j=g_j(1/U_{j-1}) in [g_j(1/L),g_j(1/H)]` because `g_j` is decreasing. Each inverse value is bracketed by exact rational bisection on the strictly monotone `h_j`. For the tail, `U=U_J prod_{j>J} B_j(U_j)` with `B_j(U_j)=a_j(1+r_j c_j)`, `r_j=U_j/(U_j-u0)`. Since `U_j>=U_1>=L_1`, `r_j<=L_1/(L_1-u0)=:r_max`. For `j>=2`, `K1<=n0^p<=n_{j-1}^p/2`, so `c_j<=2K1/n_{j-1}^p`. With `A=K0/n0`, `B=2 r_max K1/n0^p`, `q_j=2^{-(j-1)}`:
`B_j(U_j) <= (1+A q_j)(1+B q_j^p) <= 1+A q_j+B q_j^p+AB q_j^{p+1}`.
Summing `log B_j(U_j)<=B_j(U_j)-1` over `j>J` gives an explicit rational `S` with `sum x_j=S` (geometric sums); for `S<1`, `U <= U_J exp(S) <= U_J/(1-S)`. Hence `R_lo=(1-S)/H_J <= R <= 1/L_J=R_hi`. All bracket endpoints in this report are verified with `J=48`, 44 bisection bits per inverse, and exact rational `S`.

### 2.3 First-order exchange and closed-form sufficient budget (`PROVED`)

**Theorem 2 (corrected exchange).** At `a=0` (`u0=1`), for fixed `K0,K1>=0` and `t downarrow 0`,
`log R(tK0,tK1) = -log 2 - t [2K0/n0 + 2K1/((1-2^{-p})n0^p)] + O(t^2)`.
Thus `p=1`: coefficient `2K0/n0+4K1/n0`; `p=2`: coefficient `2K0/n0+8K1/(3n0^2)`.

*Proof.* Write `U_j(t)=2+t d_j+O(t^2)`, `a_j=1+tK0/n_{j-1}`, `c_j=tK1/n_{j-1}^p+O(t^2)`. Differentiating the recurrence polynomial at `(U_j,U_{j-1},a,c)=(2,2,1,0)` gives `d_j-d_{j-1}=2K0/n_{j-1}+4K1/n_{j-1}^p`, `d_0=0`. Hence
`d_j=2K0 sum_{i=1}^j 1/n_{i-1}+4K1 sum_{i=1}^j 1/n_{i-1}^p`
and the two sums converge to `2/n0` and `1/((1-2^{-p})n0^p)`, so `U=2+t[4K0/n0+4K1/((1-2^{-p})n0^p)]+O(t^2)`. Taking `-log U` and dividing by `2` gives the stated coefficient. ∎

The exact finite-`J` derivative identity `d_J=2K0 sum_{j=0}^{J-1}1/(n0 2^j)+4K1 sum_{j=0}^{J-1}1/(n0^p 2^{pj})` is verified in exact rational arithmetic, and a high-precision finite difference at `n0=2` gives `-1.000000` for the `K0` slope and `-0.666667=-2/3` for the `p=2, K1` slope.

**Theorem 3 (closed-form sufficient budget).** At `a=0`, for every `K0>=0` and `0<=K1<n0^p`,
`R >= (1/2) exp(-2K0/n0 - L_p(K1))`, `L_1=4K1/(n0-K1)`, `L_2=8K1/(3(n0^2-K1))`.
Hence target `varpi_target` is achieved whenever `2K0/n0+L_p(K1) <= log(1/(2 varpi_target))`.

*Proof.* From `U_j/U_{j-1}=B_j(U_j)` and `U_0=2`, `U=2 prod_{j>=1} B_j(U_j)`. Since `U_j>=2` and `u0=1`, `r_j=U_j/(U_j-1)=1+1/(U_j-1)<=2`, so `B_j(U_j)<=a_j(1+2c_j)=(1+K0/n_{j-1})(1+2K1/(n_{j-1}^p-K1))`. Therefore `log U <= log 2 + sum_{j>=1}[log(1+K0/n_{j-1})+log(1+2K1/(n_{j-1}^p-K1))]`. The first sum is at most `2K0/n0`. For `j>=2`, `n_{j-1}^p-K1 >= 2^{p(j-1)}(n0^p-K1)`, so the second sum is at most `2K1/(n0^p-K1) sum_{l>=0}2^{-pl}`, equal to `4K1/(n0-K1)` (`p=1`) and `(8/3)K1/(n0^2-K1)` (`p=2`). Exponentiating gives the claim. ∎

### 2.4 Certified Theorem 101 rate-budget tables (`PROVED` brackets; decimals `NUMERICAL`)

All tables use `n0=2`, `a=0`, `K0=0` for `K1` budgets and target `0.31108` for `K0` budgets. Each bracket is `[lo,hi]` with `lo` certified feasible and `hi` certified infeasible by exact interval arithmetic. Width is `5e-8`.

**Table 2.1 - maximal `K1` at `K0=0`.**

| `varpi_target` | `p=1` (`K1/n`) | `p=2` (`K1/n^2`) |
|---:|---|---|
| `0.31108` | `[0.29522261, 0.29522266]` | `[0.89155476, 0.89155481]` |
| `0.25` | `[0.45424770, 0.45424775]` | `[1.34341493, 1.34341498]` |
| `0.15` | `[0.82865065, 0.82865070]` | `[2.27670603, 2.27670608]` |
| `0.10` | `[1.09770159, 1.09770164]` | `[2.82521259, 2.82521264]` |
| `0.05` | `[1.46031565, 1.46031570]` | `[3.40935702, 3.40935707]` |

**Table 2.2 - maximal `K0` at fixed `K1`, target `0.31108`.**

| fixed `K1` | `p=1` (`K1/n`) | `p=2` (`K1/n^2`) |
|---:|---|---|
| `1/16` | `[0.39912162, 0.39912167]` | `[0.47381607, 0.47381612]` |
| `1/4` | `[0.07478110, 0.07478115]` | `[0.36011845, 0.36011850]` |
| `1/2` | infeasible at `K0=0` (`R<=0.23504748`) | `[0.21544774, 0.21544779]` |
| `1` | infeasible at `K0=0` (`R<=0.11662518`) | infeasible at `K0=0` (`R<=0.29527392`) |

**Certified point brackets for `R=1/U` (`n0=2,a=0`).**

| `(K0,K1,p)` | certified `R` interval (`NUMERICAL` display) |
|---|---|
| `(0,1,1)` | `[0.116625178318827, 0.116625178319362]` |
| `(0,1,2)` | `[0.295273920815342, 0.295273920816056]` |
| `(0,1/2,1)` | `[0.235047477760512, 0.235047477761525]` |
| `(0,1/4,2)` | `[0.430138626404, 0.430138626405]` |
| `(0,1/2,2)` | `[0.376973131770, 0.376973131771]` |
| `(0,1/16,2)` | `[0.480203315993, 0.480203315995]` |
| `(1,1/16,2)` | `(0.2034667442, 0.2034667444)` |
| `(1,1,1)` | `(0.0533070760, 0.0533070762)` |
| `(1,1,2)` | `[0.132035892702, 0.132035892703]` |
| `(0,5/2,2)` | `[0.129130193735, 0.129130193736]` |

Finite horizon `k=1`, `p=1`, benchmark: `1/U_1=(5-sqrt17)/4=0.2192235936...`, certified in `(0.2192235935,0.2192235936)`. The accepted `n^{-2}` finite `k=1` value is `1/U_1=1/3` exactly.

---

## 3. Three-consumer DAG and non-circularity certificate

The 27-node DAG is certified in `checks.py` section F. Node classes:

- **Coherence/fibre-margin interface roots:** `IFACE_coh_n3`, `IFACE_coh_n2`, `IFACE_W`, `IFACE_AD`;
- **SDPI algebra/interface:** `SDPI_ALG` (block lemma, closure, optimizers, Theorem 101 recurrence, with no ancestor), `SDPI_IFACE` (interface lemmas);
- **open Wilson roots:** `M1`, `M2`, `M3`, `M4`, `H1_alltori`, `H1_diag_cor166`, `H1_rate_half`, `Def44_limit`, `Nontriviality`, `Regularity_ZAC`, `Extern_Existence_Source`;
- **conditional propagation:** `SDPI_T101_COND`, `SDPI_COR102_COND`, `WallII_BP_R`, `WallII_BP_Cor102`;
- **consumers/sinks:** `WallII_Gap_Sharp`, `WallII_Gap_Cor102`, `Constructive_Existence`, plus isolated excluded nodes `WallI_SmithE`, `FVC`, `B0`.

Edges:
- `SDPI_IFACE <- {IFACE_coh_n3,IFACE_coh_n2,IFACE_W,IFACE_AD}`; `M2 <- {SDPI_IFACE}`;
- `H1_rate_half <- {H1_alltori, H1_diag_cor166}` (explicit `varpi0=1/2` supply node);
- `SDPI_T101_COND <- {SDPI_ALG,H1_rate_half,M1,M2,M3,M4}`;
- `SDPI_COR102_COND <- {SDPI_ALG,H1_rate_half,M1,M2,M3,M4}`;
- `WallII_BP_R <- {SDPI_T101_COND}`; `WallII_BP_Cor102 <- {SDPI_COR102_COND}`;
- `WallII_Gap_Sharp <- {WallII_BP_R,Def44_limit,Nontriviality,Regularity_ZAC}`;
- `WallII_Gap_Cor102 <- {WallII_BP_Cor102,Def44_limit,Nontriviality,Regularity_ZAC}`;
- `Extern_Existence_Source -> Def44_limit`;
- `Constructive_Existence <- {Def44_limit,Nontriviality}`.

Certified facts (`checks.py` F1-F11):
1. Kahn's algorithm visits all 27 nodes and every edge strictly increases the listed rank; the graph is acyclic.
2. The closure of `WallII_Gap_Sharp` contains `SDPI_ALG,SDPI_IFACE,M1,M2,M3,M4,H1_diag_cor166,Def44_limit,Nontriviality,Regularity_ZAC,SDPI_T101_COND,WallII_BP_R`, and excludes `WallI_SmithE,FVC,B0`.
3. The literal Corollary 102 closure contains `SDPI_COR102_COND,WallII_BP_Cor102` and excludes `WallI_SmithE,FVC,B0`.
4. `WallI_SmithE` has no SDPI ancestor; conversely no SDPI output implies it.
5. `Constructive_Existence` has ancestor closure exactly `{Extern_Existence_Source,Def44_limit,Nontriviality}`, excluding `WallI_SmithE,FVC,B0`; the SDPI Gram chain is not an existence source.
6. No path from `{SDPI_ALG,SDPI_T101_COND,SDPI_COR102_COND,WallII_BP_R,WallII_BP_Cor102,WallII_Gap_Sharp,WallII_Gap_Cor102}` reaches any open root `{M1,M2,M3,M4,H1_alltori,H1_diag_cor166,H1_rate_half,Def44_limit,Nontriviality,Regularity_ZAC,Extern_Existence_Source}`.
7. `SDPI_ALG` has empty ancestor set and the two rate branches do not cross-feed.

**Consumer statement (`PROVED-CONDITIONAL`).** Suppose on every legal torus and tuning, rung by rung, the open inputs hold uniformly: `BP(n0,1/2)` from either all-tori `(H1)` or the restricted diagonal Corollary 166 window; `(M1)` `beta0_j<=1+K0/n_{j-1}`; `(M2)` `kappa_j<=K1/n_{j-1}` (`p=1`) or `K1/n_{j-1}^2` (`p=2`); `(M3)` `alpha_j<=u0=1+a` with `u=u0+m`, `m>0`; `(M4)` the same constants on every intermediate non-Wilson law `mu^{(j)}` and along `beta_k->infinity`; and `n0^p>K1`. Then:
- **Sharp Wall-II branch:** `BP(n_k,R)` for every `k` with `R=1/U(K0,K1)>0`; together with `Def44` diagonal-limit existence, nontriviality `H!=C*Omega`, and uniform `Z`/AC regularity, repaired Theorem A′/B2 gives the continuum gap `m_*^{imp}=R/(16 e^2 ell)` (and literal Corollary 102 gives `m_*^{Cor102}=16R/(625e^2ell)=(256/625)m_*^{imp}`).
- **Literal Corollary 102 branch:** `BP(n_k,varpi)` with `varpi=min(varpi0,1/C_A)/Gamma`; at `varpi0=1/2` the optimal rate is `Phi_max=0.0632457319...` (or `Phi_k*` at finite horizon); with `Def44+nontriviality+regularity` the same repaired gap formulas apply at rate `Phi_max`, and the literal ceiling `8/(625e^2ell)` remains below the Smith direct-chain reference.
- **Constructive-existence branch:** any independent source of a `Def44` diagonal limit plus nontriviality supplies `Constructive_Existence`; the SDPI bridge can then be applied unchanged if the same `(M1)-(M4)` and `(H1)` supply holds. the SDPI Gram chain supplies no existence input.

---

## 4. Cross-campaign interface map and exact instances

All interface inequalities are exact algebra (`PROVED`):

1. **Coherence to leakage.** With `n'=2n` and `R_coh` the coherence numerator, `kappa<=alpha_D R_coh/n'^4`.
   - `R_coh<=C3 n'^3` and `alpha_D<=a0` imply `kappa<=a0 C3/(2n)`, i.e. `p=1` with `K1=a0 C3/2`.
   - `R_coh<=C2 n'^2` and `alpha_D<=a0` imply `kappa<=a0 C2/(4n^2)`, i.e. `p=2` with `K1=a0 C2/4`.
2. **Weighted coherence.** `W<=K_W` and `alpha_D<=a0` imply `kappa<=a0 K_W/(4n^2)` (`p=2`, `K1=a0 K_W/4`), and since `n>=2`, also `p=1` with `K1=a0 K_W/8`.
3. **Single-edge trial scale.** `kappa<=1/(4n+1)^2<=1/(16n^2)` (`p=2`, `K1=1/16`), top-step/trial scale only.
4. **Fibre margin is not M3.** `S_V=D-C^*A^{-1}C<=D` gives `alpha_D<=alpha_SDPI`; exact witness `A=1,C=1,D=2` gives `alpha_D=1/2<1=alpha_SDPI`. The M3 margin `alpha<=u0` must come from a coarse/Schur estimate independently.

**Worked cross-campaign instances (`varpi0=1/2`, `n0=2,a=0`, `R=1/U`, `ell=2`; decimals `NUMERICAL` from certified brackets).**

| Coherence/fibre-margin input | `K1` | branch | certified `R` | `m_*^{imp}` (`ell=2`) | `m_*^{Cor102}` (`ell=2`) |
|---|---:|---|---:|---:|---:|
| `R_coh<=n'^3`, `a0=1` | `1/2` | `p=1` | `0.2350474778` | `9.94069e-4` | `4.07171e-4` |
| `R_coh<=n'^3`, `a0=2` | `1` | `p=1` | `0.1166251783` | `4.93234e-4` | `2.02029e-4` |
| `R_coh<=n'^2`, `a0=1` | `1/4` | `p=2` | `0.4301386264` | `1.81915e-3` | `7.45126e-4` |
| `W<=1`, `a0=2` | `1/2` | `p=2` | `0.3769731318` | `1.59431e-3` | `6.53027e-4` |
| single-edge `K1=1/16`, `K0=0` | `1/16` | `p=2` | `0.4802033160` | `2.03089e-3` | `8.31852e-4` |
| single-edge hypothetical `K0=1` | `1/16` | `p=2` | `0.2034667443` | `8.60507e-4` | `3.52464e-4` |
| `K0=1,K1=1` | `1` | `p=1` | `0.0533070761` | `2.25448e-4` | `9.23434e-5` |
| `K1=1` benchmark `p=2` | `1` | `p=2` | `0.2952739208` | `1.24878e-3` | `5.11501e-4` |
| `K1=2.5` `p=2` | `5/2` | `p=2` | `0.1291301937` | `5.46121e-4` | `2.23691e-4` |

For every row, `m_*^{imp}/m_*^{Cor102}=625/256`; gap lower/upper bounds in `checks.py` use `e in [27182818/10^7, 27182819/10^7]` and the certified `R` interval, e.g. benchmark `p=1` gives `m_*^{Cor102} in (2.02028e-4,2.02030e-4)` and `m_*^{imp} in (4.93234e-4,4.93235e-4)`. All rows are conditional consumer numbers, not Wilson estimates.

---

## 5. Bridge repairs and inherited errata

1. **Input-rate side condition (`COUNTEREXAMPLE` to the old unqualified bridge; repaired).** The prior bridge wrote `varpi=min(varpi0,1/u*)/prod C_B >= Phi_max`. At zero cost `(K0,K1)=(0,0)`, `Gamma=1`: for `varpi0=1/4`, `u=2` gives actual rate `min(1/4,1/2)=1/4`, below the old claimed `1/2`; for `varpi0=1`, `u=3/2` gives `min(1,2/3)=2/3>1/2`. The tables here are explicitly the `varpi0=1/2` Corollary 166 case. Other supplies use the arbitrary-`varpi0` theorem (`m**=max(1/varpi0-u0,m_root)` for literal Corollary 102; `U_0=1/varpi0` for Theorem 101).
2. **`p=2` first-order exchange (`ERRATUM` repaired).** The prior bridge stated `-(2K0+4K1)/n0` for both branches. The correct `p=2` coefficient is `-(2K0/n0+8K1/(3n0^2))`; at `n0=2`, the `K1` slope is `-2/3`, not `-2`, because `sum_l 1/n_l^2=4/(3n0^2)`. The `p=1` formula was correct.
3. **General-block identity (`wording erratum` carried).** `beta=beta0/(1-kappa)` is an equality on scalar/rank-one blocks; in general only `beta<=beta0/(1-kappa)` holds (`beta=2<8/3` on a rational `4x4` block). All closure proofs use `<=`.
4. **Sharp-constant classes.** `Phi_max` is sharp for the literal single-`Gamma`, level-uniform-`C_A` Corollary 102 class at `varpi0=1/2`; `1/U` is sharp for the scale-resolved level-dependent Theorem 101 class; `1/6` is the finite `k=1` single-`Gamma` value. They must not be cited interchangeably.
5. **Attribution and domain.** `m_*^{imp}=varpi/(16e^2ell)` is repaired Theorem A′/B2 with separate Def. 44/nontriviality/regularity hypotheses, not literal Corollary 102. The margin hypothesis is `alpha<=u0` (equivalently `alpha<=u-m`), never `alpha<=u0-m`. The recurrence domain requires `n0^p>K1`; early levels where `n^p<=K1` cannot be absorbed from `(M1)-(M3)` alone.
6. **Ceiling scope.** The literal ceiling `8/(625e^2ell) < log(3425/3416)/ell` holds under the scoped `varpi<=1/2`/`C_A>=2` normalization; matching the Smith direct-chain reference with literal Corollary 102 requires `varpi>=0.759455>1/2`, impossible in that normalization. The repaired constant `1/(16e^2ell)` needs `varpi>=0.311072...<1/2`, feasible in principle but not supplied by actual Wilson.

---

## 6. Missing-hypothesis ledger (all actual-Wilson roots `OPEN`)

| Root | Exact required statement | Quantifier | Status / what would supply it |
|---|---|---|---|
| `(M1)` | `beta0_j=||A_j^{-1/2}B_{c,j}A_j^{-1/2}||<=1+K0/n_{j-1}` | all `k`, legal tori `L in L_k`, rungs `j=1..k`, all intermediate laws `mu^{(j)}`, uniformly along tuning; fixed `K0` | `OPEN`; exact `K0=0` only at `beta_W=0`; trials give lower bounds, top-step `O(beta_W)` does not decay in `n`. Wilson coarse-form estimate needed. |
| `(M2)` | `kappa_j<=K1/n_{j-1}` (`p=1`) or `K1/n_{j-1}^2` (`p=2`) | same all-rung/all-torus quantifier; fixed `K1`, `n0^p>K1` | `OPEN`; supplied conditionally from the coherence and fibre-margin bounds via `K1=a0 C3/2`, `a0 C2/4`, `a0 K_W/4`; single-edge `1/16` is top-step only. v7 shell `O(beta_W^2)` is not summable in `n`. |
| `(M3)` | `alpha_j<=u0=1+a` with `u=u0+m`, `m>0` (fixed margin) | all-rung/all-torus quantifier; fixed `a>=0,m>0` | `OPEN`; top-step strong-coupling `alpha<=1+O(beta_W)` only; no-margin `C_A^0=1` needs unproved `alpha<=1-c/n`, `c<1`, blocked by `n/(n+1)>1-1/n`. The fibre margin is in the wrong direction. |
| `(M4)` | uniformity of `(M1)-(M3)` on every intermediate non-Wilson law `mu^{(j)}_{k,L}` and along `beta_k->infinity` | all `j<k`, `L`, tuning; constants independent of `k,L,j` | `OPEN`; top-step Wilson bounds do not iterate; intermediate laws are non-Wilson already at low order. |
| `H1_rate_half` / `(H1)` | `BP(n0,varpi0)` with `varpi0=1/2` (or another fixed `varpi0>0` with the appropriate arbitrary-rate optimizer) | all legal tori `L in L_k`; or restricted diagonal Corollary 166 window `k>=12`, `0<=beta_k<=k+2`, even `2n0+4<=L_{0,k}<=exp(2^k/(17k))`, straight-path maps, which supplies `varpi0=1/2` | all-tori `OPEN`; diagonal restricted route supplied. Do not conflate `H1_diag_cor166` with all-tori `(H1)`; any supply with `varpi0!=1/2` must invoke the general-rate optimizer and changes `U_0`. |
| `Def44_limit` | existence of a Def. 44 diagonal continuum limit for the chosen smeared observables/tower | along chosen tower/subsequence | `OPEN`; can be vacuous/trivial without it; supplied by any independent constructive existence source, not by the SDPI Gram chain and not implied by Smith `E`. |
| `Nontriviality` | `H != C*Omega` for the limit | same tower/subsequence | `OPEN`; constructive-existence interface requires it separately. |
| `Regularity_ZAC` | uniform `Z_k` bound (Theorem A′) or AC regularity (Theorem B2) for the chosen observable class | all `k` | `OPEN` for canonical smeared fields; automatic only for special observable classes. |
| `WallI_SmithE` | Wall-I/Smith `E` (and FVC, `B^o`) | external route | independent root; not produced by the SDPI Gram chain and not needed on the Wall-II/constructive routes. `WallII` closure excludes it. |

Additional caveats: the coherence/fibre-margin inputs feeding `(M2)` must hold on the same all-intermediate-law quantifier as `(M4)`; a top-step Wilson coherence bound would stop at the first non-Wilson rung. Any actual-Wilson theorem must also state `n0^p>K1` or supply the early-level bound; otherwise the recurrence/closure is outside its domain.

---

## 7. What does not follow; scope audit

- **No actual-Wilson estimate is proved or refuted here.** All `K1`, `R`, `Phi_max` and gap numbers are conditional on the named open roots; the single-edge `K1=1/16` and `K0=1` rows are trial/top-step calibration, not all-`f` bounds.
- **No Wall-I/Smith `E` implication.** The SDPI Gram chain produces `BP`/gap on the diagonal Wall-II route; it neither implies nor consumes Smith `E`, FVC or `B^o`.
- **No existence or regularity from the SDPI chain.** `Constructive_Existence` needs an external `Def44` source plus nontriviality; `Regularity_ZAC` is a separate open input for the continuum gap.
- **No literal Corollary 102 ceiling upgrade.** The literal ceiling remains below the Smith reference; only the repaired Theorem A′/B2 constant can match it, and only for `varpi>=0.311072...`, which no actual Wilson theorem supplies.
- **No toy-to-Wilson leak.** Scalar extremizers, finite-horizon testbeds, character/Gaussian model identities and top-step trial scales are labelled algebra/model/testbed only.

---

## 8. Files, reproducibility, credit, labels

- `REPORT.md` - this report (public-safe; no slot IDs, private paths, or internal tool names).
- `checks.py` - pure Python 3 standard library, deterministic, reads no files; `python3 checks.py > checks.log 2>&1` -> **73 PASS / 0 FAIL**. Sections: A (inherited block/interface constants and corrected exchange identity); B (certified Theorem 101 rate brackets and hierarchy); C (certified rate-budget tables, infeasible endpoints, strict separation from the single-`Gamma` frontier); D (closed-form budget sanity); E (`varpi0` counterexamples and `varpi0=1/2` bridge scope); F (27-node DAG acyclicity/rank/closure/sink/open-leaf certificate); G (gap arithmetic, Smith-match threshold, ceiling and hierarchy checks).
- `checks.log` - captured run.
- Credit: no external papers, repositories or unlicensed material were used or copied; all proofs and exact computations are original pure-stdlib work. Accepted prior sharp SDPI results (block algebra, sharp closure, exact and finite-horizon product optimizers, level-dependent Theorem 101 recurrence, arbitrary-rate optimizer, corrected DAG and audit errata, replication) are consumed by citation through the campaign record; no files copied.
- Labels: `PROVED` - Theorems 1-3, interface lemmas, exact rational identities/brackets and DAG certificate; `PROVED-CONDITIONAL` - Wall-II, literal Corollary 102 and constructive-existence consumer chains on the named inputs; `NUMERICAL` - decimal displays of certified rational brackets; `COUNTEREXAMPLE`/`ERRATUM` - input-rate and `p=2` exchange repairs and carried wording errata; `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, Def. 44 existence/nontriviality, `Z`/AC regularity, mass gap, existence, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
