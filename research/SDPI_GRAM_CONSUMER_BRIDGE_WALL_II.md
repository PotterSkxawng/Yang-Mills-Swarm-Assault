# Consumer bridge from the sharp SDPI Gram chain to mass-gap routeI: exact constants, rate budgets, and missing Wilson estimates

## Integrator card

- **Exact claims / labels.**
  1. **Consumer DAG and cross-campaign interface map - `PROVED` algebra; `PROVED-CONDITIONAL` mass-gap routeI consumer chain.** A machine-checked acyclic 20-node dependency graph connects the C05 coherence/fibre-margin inputs and the C07 SDPI Gram algebra to the repaired Theorem A′/B2 continuum-gap conclusion; mass-gap route `E`, FVC and `B^o` are absent from the closure and no reverse edge exists from the C07 output back to its inputs.
  2. **Rate-budget frontier for the exact-product closure - `PROVED` algebra + certified rational brackets (`NUMERICAL` decimals).** `Phi_max(K0,K1)` is strictly decreasing in `(K0,K1)`, so every target rate `varpi_target` defines a downward-closed feasible budget region. Certified brackets are supplied for the maximal `K1` at `K0=0` and maximal `K0` at fixed `K1` in both the `n^{-1}` and `n^{-2}` leakage branches, including the rational target `0.31108` that suffices for the repaired A′ constant to match the Smith direct-chain reference, and `0.10`.
  3. **Exact benchmark constants re-checked - `PROVED`.** Scalar block extremizer `77/60`, boundary thresholds `K1^{*,ex}=0.59417379456...` (`p=1`) and `K1^{**}=2.08344886...` (`p=2`), benchmark `Phi_max=0.063245731872...` (`p=1`) and `0.2539024355...` (`p=2`), and gaps `m_*^{imp}=2.674805e-4`, `m_*^{Cor102}=1.095600e-4` at `ell=2`.
  4. **Missing-hypothesis ledger - `OPEN` for actual 4D SU(2) Wilson.** Every root input `(M1)`, `(M2)`, `(M3)`, `(M4)`, `(H1)`, Def. 44 diagonal-limit existence/nontriviality and `Z`/AC regularity is named with its exact inequality and quantifier; none is closed here.
- **Scope.** Exact Hilbert-block / Gram algebra and certified rational arithmetic, plus a conditional mass-gap routeI consumer chain. No actual-Wilson estimate, no mass-gap route or Smith `E` implication, no continuum mass-gap or Clay claim is proved.
- **Constants.** `C_B*(n)=(1+K0/n)(1+r K1/(n-K1))`, `C_B**(n)=(1+K0/n)(1+r K1/(n^2-K1))`, `r=u/m`; `Phi_max=min(1/2,1/u^*)/Gamma_infty(m^*)`; `m_*^{Cor102}=16 varpi/(625 e^2 ell)`, `m_*^{imp}=varpi/(16 e^2 ell)`; interface maps `K1=a0*C/2` (`p=1`, from `R_coh<=C n'^3`), `K1=a0*C2/4` (`p=2`, from `R_coh<=C2 n'^2`), `K1=a0*K_W/4` (`p=2`, from weighted `W<=K_W`); single-edge sector `K1=1/16` (`p=2`).
- **Files.** `REPORT.md` (this report), `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log` (74 PASS / 0 FAIL).
- **One-line public summary.** An exact, certified consumer bridge and rate-budget frontier from the sharp SDPI Gram closure to the mass-gap routeI continuum-gap chain, with every missing Wilson hypothesis and quantifier named.
- **Opening exploited.** Accepted C07/C12 algebra (sharp cross-leakage `delta^2<=alpha*beta*kappa`, sharp Gram closure, exact-product optimizer, `n^{-2}` branch, Cor. 102 propagation), the fibre-margin/coherence bridge to leakage, and the repaired Theorem A′/B2 constants. Result: non-circular consumer DAG, exact interface constants, certified rate budgets, missing-input ledger. Ledger change: bridge item C07-L8 moves from `OPEN` to `PROVED-CONDITIONAL` consumer bridge with explicit `OPEN` Wilson roots; the consumer-DAG half of C07-L4 is delivered as a topological certificate.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** The bridge closes no Wilson estimate. Its content is: (i) an exact, non-circular consumer map with every missing hypothesis and quantifier named; (ii) exact cross-campaign interface constants showing what C05/C06 must deliver to feed C07; (iii) a certified rate-budget frontier showing exactly how small the Wilson constants `(K_0,K_1)` must be for target mass-gap routeI rates.
2. **No edge from C07 to Smith `E`, and none needed on the diagonal mass-gap routeI route.** C07 supplies a conditional `BP(n_k,varpi)` from `(H1)+(M1)-(M4)`; repaired Theorem A′/B2 converts diagonal `BP` plus a Def. 44 diagonal limit, nontriviality and `Z`/AC regularity into the continuum gap. Smith `E` (mass-gap route) is an independent sufficient route to existence; C07 neither implies it nor consumes it. The DAG closure of the continuum-gap node contains `C07_ALG`, `H1`, `M1-M4`, `Def44`, `Reg` and excludes `WallI_E`, `FVC`, `B0` (checks D5-D8).
3. **Cross-campaign interface lemmas (`PROVED`).** With `n'=2n`, `alpha_D=||D^{-1}||`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||` and `R_coh` the coherence numerator:
   - `kappa <= alpha_D R_coh / n'^4` (from `D_coh(g)<=n'^4 A(g)`).
   - `R_coh <= C_3 n'^3` and `alpha_D <= a_0` imply `kappa <= a_0 C_3/(2n)`, i.e. C07 `p=1` leakage with `K_1=a_0 C_3/2`.
   - `R_coh <= C_2 n'^2` and `alpha_D <= a_0` imply `kappa <= a_0 C_2/(4 n^2)`, i.e. C07 `p=2` leakage with `K_1=a_0 C_2/4`.
   - Weighted coherence `W<=K_W` and `alpha_D<=a_0` imply `kappa <= a_0 K_W/(4 n^2)`, i.e. `p=2` with `K_1=a_0 K_W/4` (also valid as `p=1` with `K_1=a_0 K_W/8` for `n>=2`).
   - **Warning (`PROVED`):** `S_V=D-C^*A^{-1}C<=D` gives `alpha_D<=alpha_SDPI`; a fibre margin is a lower bound on the SDPI `C_A` coefficient, not an upper bound. C06 cannot supply the M3 margin `alpha<=u-m`; that remains an independent input.
   - Single-edge sector: `kappa <= 1/(16n^2+8n+1) <= 1/(16n^2)`, i.e. `p=2` with `K_1=1/16` (top-step/trial scale only).
4. **Rate-budget frontier (`PROVED` + certified brackets).** For fixed `(n0,a)` and either branch, `Phi_max(K0,K1)` is strictly decreasing in both `K0` and `K1`. At `n0=2,a=0,K0=0` the certified maximal `K1` for target rate `varpi_target` is:

   | `varpi_target` | `p=1` (`K1/n`) budget | `p=2` (`K1/n^2`) budget |
   |---:|---|---|
   | `0.31108` (Smith-match target `0.3110721...`) | `[0.23664310, 0.23664312]` | `[0.70614261, 0.70614263]` |
   | `0.25` | `[0.34459307, 0.34459309]` | `[1.02208630, 1.02208631]` |
   | `0.15` | `[0.59162705, 0.59162707]` | `[1.71573187, 1.71573188]` |
   | `0.10` | `[0.78522724, 0.78522725]` | `[2.20517338, 2.20517339]` |
   | `0.05` | `[1.10524000, 1.10524001]` | `[2.89329357, 2.89329359]` |

   Lower endpoints are feasible (certified lower bound on `Phi_max`), upper endpoints infeasible (certified upper bound below target). The `p=2` branch buys a factor `~3` larger `K1` budget at low rates (`2.08345/0.59417=3.507` at the boundary switch) and `~2.8x` at target `0.31108`.
5. **Fixed-`K1` budgets for `K0` at `n0=2,a=0` (certified).** For target `0.31108`: `p=2,K1=1/16` gives `K0 in [0.46476988, 0.46476990]`; `p=2,K1=1/4` gives `[0.32374066, 0.32374067]`; `p=1,K1=1/16` gives `[0.37023824, 0.37023825]`; `p=1,K1=1/2` is infeasible even at `K0=0`. For target `0.10`: `K0` budgets are `2.00909315...` (`p=2,K1=1/16`), `1.81405513...` (`p=2,K1=1/4`), `1.87849052...` (`p=1,K1=1/16`), `0.65824443...` (`p=1,K1=1/2`).
6. **Closed-form sufficient budget (`PROVED`).** At `a=0` (`u0=1`, `m=1`, `u=2`, `min=1/2`), for both branches
   \[
   \Phi_{\max}\ge \frac12\exp\!\Bigl(-\frac{2K_0}{n_0}-L_p\Bigr),\qquad
   L_1=\frac{4K_1}{n_0-K_1},\quad L_2=\frac{8K_1}{3(n_0^2-K_1)} .
   \]
   Near `(K0,K1)=0` at `a=0` the boundary branch is exact and `log Phi_max(tK0,tK1)=-log 2 - t(2K0+4K1)/n0 + O(t^2)`: the linear-order exchange rate is `K0+2K1`, so one unit of `K1` costs twice one unit of `K0` in log-rate.
7. **Worked cross-campaign instances (`PROVED-CONDITIONAL`; `n0=2,a=0`).**

   | C05/C06 input | `K1` | branch | regime | `Phi_max` | `m_*^{imp}` (`ell=2`) |
   |---|---:|---|---|---:|---:|
   | `R_coh<=n'^3`, `a0=1` | `1/2` | `p=1` | boundary | `0.1816863120` | `7.6839e-4` |
   | `R_coh<=n'^3`, `a0=2` | `1` | `p=1` | interior | `0.0632457319` | `2.6748e-4` |
   | `R_coh<=n'^2`, `a0=1` | `1/4` | `p=2` | boundary | `0.4231707259` | `1.7897e-3` |
   | `W<=1`, `a0=2` | `1/2` | `p=2` | boundary | `0.3577876510` | `1.5132e-3` |
   | single-edge `K1=1/16`, `K0=0` | `1/16` | `p=2` | boundary | `0.4795934893` | `2.0283e-3` |
   | single-edge `K1=1/16`, hypothetical `K0=1` | `1/16` | `p=2` | boundary | `0.2011522724` | `8.5072e-4` |

   (The `m_*^{imp}` column uses `ell=2`; it is a conditional consumer number, not a Wilson claim.)
8. **Checks.** `checks.py` -> `checks.log`: **74 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no files. Fractions are exact for every certificate; Decimal is used only for exploratory bisection and every final root bracket is re-verified in `Fraction`.

---

## 1. Accepted inputs being consumed (quoted, not re-proved)

From the accepted C07/C12/C14 algebra (read-only seeds):

- **Sharp cross-leakage (`PROVED`).** For positive block `T=[[A,C],[C*,D]]` on `H_c (+) H_v`, `S=A-CD^{-1}C^*>0`, `D_A=D-C^*A^{-1}C>0`, `T_A=diag(0,I_v)`, `T_B=diag(B_c,0)`, with `alpha=||D_A^{-1}||`, `beta=||B_c^{1/2}S^{-1}B_c^{1/2}||`, `beta0=||A^{-1/2}B_cA^{-1/2}||`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `delta^2=||T_A T^{-1}T_B^{1/2}||^2`: `delta^2<=alpha*beta*kappa` and `beta<=beta0/(1-kappa)` (equality on scalar blocks; strict on general blocks).
- **Sharp Gram closure (`PROVED`).** Under `alpha<=u-m` (`u=1+a+m`, `m>0`, `r=u/m>1`), `beta0<=1+K0/n`, `kappa<=K1/n`, `n>K1`:
  `S(2n,n;u,C_B)` holds with `C_B*(n)=(1+K0/n)(1+r K1/(n-K1))`, and this constant is attained exactly by a scalar block.
  If instead `kappa<=K1/n^2`, `n^2>K1`, it holds with `C_B**(n)=(1+K0/n)(1+r K1/(n^2-K1))`.
- **Exact-product optimizer (`PROVED`).** Along dyadic `n_l=2^l n0`, `Gamma_infty(m)=prod_l C_B*(n_l)`, `Phi(m)=min(1/2,1/u)/Gamma_infty(m)`. Boundary `m=1-a` is optimal iff `a<1` and `q(1-a)<=1`, where
  `q(m)=u0 K1 (u0+m)/m * sum_l 1/(m n_l^p + u0 K1)` (with `K1` replaced by `K1` and denominator `n_l^p-K1` in the product; `p=1` or `2`);
  otherwise there is a unique interior root `q(m*)=1`, the global maximizer. Boundary thresholds: `K1^{*,ex}=0.59417379456...` (`p=1,n0=2,a=0`), `K1^{**}=2.08344886...` (`p=2,n0=2,a=0`). Benchmark `(K0,K1,n0,a)=(0,1,2,0)`: `m*=1.400063625...`, `Phi_max=0.0632457319...` (`p=1`); `0.2539024355...` (`p=2`, boundary).
- **Cor. 102 / Theorem A′ constants (`PROVED-CONDITIONAL`).** Under `(H1)` `BP(n0,varpi0)` and `(M1)-(M4)` on every rung/torus/tuning with uniform constants: `BP(n_k,varpi)` with `varpi=min(varpi0,1/u*)/prod_j C_{B,j} >= Phi_max`; with Def. 44 diagonal-limit existence, nontriviality and `Z`/AC regularity, continuum gap `m_*^{Cor102}=16 varpi/(625 e^2 ell)` and repaired `m_*^{imp}=varpi/(16e^2 ell)=(625/256)m_*^{Cor102}`, `ell=n0 a0`.
- **C05/C06 bridge inputs (`QUOTE`/`PROVED` algebra for the inequalities).** From the fibre-margin / weighted-coherence dictionary: `T=L'=n'^{-4}sum_x(I-P'_x)=[[A,C],[C*,D]]`, `D=D_block`, `alpha_D=||D^{-1}||`, `W=n'^2||C^*A^{-1/2}||^2`, `S_V=D-C^*A^{-1}C`, `alpha_SDPI=1/lambda_min(S_V)`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`. Accepted exact relations: `kappa<=alpha_D W/n'^2` and `W<=n'^2 lambda_max(D) kappa<=c0 n'^2 kappa` with `c0=(L/n)^4`; `D_coh(g)<=n'^4 A(g)` and `kappa<=alpha_D R_coh/n'^4`; `S_V<=D` hence `alpha_D<=alpha_SDPI`.

---

## 2. Non-circular consumer DAG (certificate in checks.py section D)

Nodes (`20`): `C05_Rcoh_n3`, `C05_Rcoh_n2`, `C05_W`, `C06_AD`, `C07_ALG`, `C07_IFACE`, `M1`, `M2`, `M3`, `M4`, `H1`, `H1_diag`, `Def44`, `Reg`, `C07_COND`, `WallII_BP`, `WallII_Gap`, `WallI_E`, `FVC`, `B0` (Kahn sort visits all 20).

Edges:
- `C07_IFACE <- {C05_Rcoh_n3, C05_Rcoh_n2, C05_W, C06_AD}` (Section 3 lemmas).
- `M2 <- {C07_IFACE}` (leakage `kappa<=K1/n` or `K1/n^2`).
- `C07_COND <- {C07_ALG, H1, M1, M2, M3, M4}`.
- `WallII_BP <- {C07_COND}` (`BP(n_k,varpi)` via Cor. 102 / Theorem 101).
- `WallII_Gap <- {WallII_BP, Def44, Reg}` (repaired Theorem A′/B2).
- `WallI_E`, `FVC`, `B0`, `H1_diag`, `C05_*`, `C06_AD`, `M1`, `M3`, `M4`, `Def44`, `Reg` have no incoming edges inside this graph (root inputs).
- `C07_ALG` has empty ancestor set: the operator/Gram/product/optimizer algebra depends on no Wilson or measure-side estimate.

Certified facts (checks D5-D9):
- the graph is acyclic (full topological order exists);
- the ancestor closure of `WallII_Gap` contains `C07_ALG, H1, M1, M2, M3, M4, Def44, Reg`;
- the closure contains none of `WallI_E, FVC, B0`;
- `C07_ALG` has no Wilson/measure dependency;
- `H1_diag` is not an ancestor of `H1`: diagonal-torus coarse `BP` (quoted Cor. 166) is not silently promoted to all-tori `(H1)`.

**Consequence (`PROVED-CONDITIONAL`).** If C05 supplies `R_coh<=C_3 n'^3` (or the stronger `C_2 n'^2`, or `W<=K_W`) on *all intermediate tower laws* and C06 supplies `alpha_D<=a_0` there, then M2 holds with the exact constants of Section 3; if additionally M1, M3, M4 and H1 hold with the stated uniformity, then Cor. 102 gives `BP(n_k,varpi=Phi_max)` and the repaired Theorem A′/B2 gives `m_*^{imp}=Phi_max/(16 e^2 ell)` on the diagonal tower, conditional on Def. 44 limit existence, nontriviality, and `Z`/AC regularity.

**Constructive-existence consumers.** A constructive continuum construction (any source of a Def. 44 diagonal limit plus nontriviality and regularity, independent of Smith `E`) can occupy the `Def44+Reg` leaves; the C07 bridge then applies unchanged. C07 itself supplies no existence input, and the DAG has no edge from mass-gap route `E`, FVC, `B^o`, UV-OS, OPE, `CTL`, `O4c`, `L10` or `I1/I2` to any node; conversely no C07 output implies Smith `E`.

---

## 3. Cross-campaign interface lemmas (`PROVED`)

Write the coarse side at a split as `n=n_{j-1}`, fine side `n'=2n`, and let `c0` be bounded (fixed-aspect tower). All inequalities are exact algebra; checks B1-B5 verify rational instances.

**Lemma 1 (coherence to leakage).** If `R_coh<=C_3 n'^3` and `alpha_D<=a_0`, then by `kappa<=alpha_D R_coh/n'^4`,
\[
\kappa\le \alpha_D\,\frac{C_3 n'^3}{n'^4}=\frac{\alpha_D C_3}{n'}=\frac{\alpha_D C_3}{2n}=:\frac{K_1^{(1)}}{n},\qquad K_1^{(1)}=\frac{a_0 C_3}{2}.
\tag{3.1}
\]
If `R_coh<=C_2 n'^2`, then
\[
\kappa\le \frac{\alpha_D C_2}{n'^2}=\frac{\alpha_D C_2}{4n^2}=:\frac{K_1^{(2)}}{n^2},\qquad K_1^{(2)}=\frac{a_0 C_2}{4}.
\tag{3.2}
\]

**Lemma 2 (weighted coherence to leakage).** If `W<=K_W` and `alpha_D<=a_0`, then by `kappa<=alpha_D W/n'^2`,
\[
\kappa\le \frac{a_0 K_W}{4n^2}=:\frac{K_1^{(2)}}{n^2},\qquad K_1^{(2)}=\frac{a_0 K_W}{4};
\tag{3.3}
\]
since `n>=2` implies `1/n^2<=1/(2n)`, the same hypothesis also gives the weaker `p=1` form with `K_1^{(1)}=a_0 K_W/8`.

**Corollary 3 (single-edge trial scale).** The quoted single-edge Hermite sector bound is
`kappa<=1/(16n^2+8n+1)=1/(4n+1)^2<=1/(16n^2)` for every `n>=1`; in the `p=2` branch this is `K_1=1/16`. The implicit `K_0` in the same strong-coupling/trial regime is not known uniformly; `beta0` is known exactly only at `beta_W=0` (`beta0=1`), with trial `O(beta_W^2/n^2)` lower bounds and scale-independent top-step `O(beta_W)` estimates, so no finite `K_0` budget is proved for actual Wilson.

**Lemma 4 (C06 does not supply M3).** `S_V=D-C^*A^{-1}C<=D` implies `lambda_min(S_V)<=lambda_min(D)`, hence `alpha_D<=alpha_SDPI`. Exact scalar witness `A=1,C=1,D=2`: `S_V=1`, `alpha_D=1/2<1=alpha_SDPI` (check B4). Thus a fibre-margin lower bound `lambda_min(D)>=lambda_0` is in the wrong direction for `alpha=||D_A^{-1}||`/`alpha_SDPI`; the M3 bound `alpha<=u-m` (or `u0=1+a`) must come from C08/C02/C03-type coarse-form estimates independently. Conversely, C06's hidden-Z2 model shows a fibre margin is not necessary for M2 either (it can make `alpha_D=infty` while leaving `W,kappa` unchanged).

**Top-step vs all-intermediate.** `(M1)-(M4)` and the C05/C06 inputs are required for every `k`, every legal torus `L in L_k`, every rung `j=1..k`, on the intermediate non-Wilson laws `mu^{(j)}_{k,L}`, uniformly along the tuning. Top-step Wilson bounds (even when quoted at strong coupling) do not supply rung `j<k`.

---

## 4. Exact rate-budget frontier (`PROVED` algebra + certified brackets)

Fix `n0>K1` (branch `p=1`) or `n0^2>K1` (branch `p=2`), `a>=0`, and `K0>=0`. Define `Phi_max(K0,K1)=sup_{m>0} min(1/2,1/(1+a+m))/Gamma_infty(m)`.

**Theorem 5 (monotonicity and feasible region).** For each fixed `m`, every factor `C_B(n_l)` is strictly increasing in `K0` and `K1`; hence `Phi(m)` is strictly decreasing in `K0`,`K1`. Taking the supremum over `m`, `Phi_max` is strictly decreasing in each argument. Therefore for every `varpi_target>0` the feasible set
`F(varpi_target)={(K0,K1): K0>=0, 0<=K1<n0^p, Phi_max(K0,K1)>=varpi_target}` is downward closed; its boundary is the curve `Phi_max(K0,K1)=varpi_target`.
*Proof.* For `K' >= K` coordinatewise with one strict inequality, each `C_B` factor at every level is strictly larger (or `K1=0` vs `K1'>0` with `n_l>K1'`); product is strictly larger, so `Phi(m;K')<Phi(m;K)` for all `m`; hence `sup_m Phi(m;K')<=Phi(m*;K')<Phi(m*;K)=Phi_max(K)` using the optimizer `m*` for `K`. ∎

**Theorem 6 (closed-form sufficient budget at `a=0`).** At `a=0` choose `m=1` (`u=2`, `min=1/2`, `r=2`). Then for every `n0^p>K1` and `K0>=0`,
\[
\Phi_{\max}(K_0,K_1)\ \ge\ \frac12\exp\!\Bigl(-\frac{2K_0}{n_0}-L_p(K_1)\Bigr),\qquad
L_1(K_1)=\frac{4K_1}{n_0-K_1},\quad L_2(K_1)=\frac{8K_1}{3(n_0^2-K_1)}.
\tag{4.1}
\]
Consequently `varpi_target` is achieved whenever `2K0/n0 + L_p(K1) <= log(1/(2 varpi_target))`.
*Proof.* `log Gamma_infty(1)=sum_l [log(1+K0/n_l)+log(1+2K1/(n_l^p-K1))] <= sum_l [K0/n_l + 2K1/(n_l^p-K1)]`. `sum_l K0/n_l = 2K0/n0`. For `l>=0`, `n_l^p-K1 = 2^{pl}(n0^p-K1) + (2^{pl}-1)K1 >= 2^{pl}(n0^p-K1)` (for `p=1`, `2^l n0-K1 = 2^l(n0-K1)+(2^l-1)K1`; for `p=2`, `4^l n0^2-K1 = 4^l(n0^2-K1)+(4^l-1)K1`), so `sum_l 2K1/(n_l^p-K1) <= 2K1/(n0^p-K1) * sum_l 2^{-pl} = 2K1/(n0^p-K1) * (1/(1-2^{-p}))`, equal to `4K1/(n0-K1)` for `p=1` and `(8/3)K1/(n0^2-K1)` for `p=2`. Exponentiating and using `Phi(1)>=...` gives (4.1). ∎

**Proposition 7 (exact first-order exchange rate at `a=0`).** On the boundary neighborhood `K1<=K1^{**}` (`p=1`: `0.59417...`, `p=2`: `2.08345...`), `m*=1` is optimal and
\[
\log\Phi_{\max}(tK_0,tK_1)=-\log 2-\frac{2K_0+4K_1}{n_0}\,t+O(t^2)\qquad(t\downarrow0).
\tag{4.2}
\]
Thus `K0+2K1` is the linear-order budget at fixed `n0`: a unit of `K1` costs twice a unit of `K0` in log-rate. *Proof.* At `m=1`, `log Phi_max(tK0,tK1)=-log2-sum_l[log(1+tK0/n_l)+log(1+2tK1/(n_l^p-K1))]`; differentiate at `t=0`: `-2K0/n0 - 2K1 sum_l 1/(n_l^p-K1)`, and `sum_l 1/(n_l^p-K1)|_{K=0} = sum_l 1/n_l^p = (1/(1-2^{-p}))/n0^p`, giving `-2K0/n0-4K1/n0` for both `p=1,2`. ∎

**Certified root brackets (Table in §0.4-0.5).** The scripts evaluate `Phi_max` at rational `(K0,K1)` with a certified rational bracket: a finite `N=40` rational product times exact `exp` bounds for the tail, and an exact rational bracket for the interior optimizer `q(m_lo)>1>q(m_hi)` (64 bisection steps) with a Lipschitz slack for the max over `[m_lo,m_hi]`. Each table entry is verified by `Phi_lo(K1_lo) >= target` (feasible) and `Phi_hi(K1_hi) < target` (infeasible). The root brackets listed in the Integrator card/§0 are the verified brackets, not floating-point guesses.

**Smith-match target arithmetic.** Repaired Theorem A′ gives `m_*^{imp}=varpi/(16 e^2 ell)`. Matching the Smith direct-chain reference `log(3425/3416)/ell` requires `varpi>=varpi_S:=16 e^2 log(3425/3416)`. With exact rational bounds `e in [27182818/10^7, 27182819/10^7]` and `x-x^2/2 <= log(1+x) <= x-x^2/2+x^3/3` at `x=9/3416`, `checks.py` certifies `varpi_S in [0.3110721267, 0.3110728703]`. Hence the rational target `0.31108` used in the budget table is a slight strengthening of the exact match condition. The literal official Cor. 102 ceiling remains `8/(625 e^2)=0.00173229... < log(3425/3416)=0.00263119...` and cannot reach `varpi_S` since `varpi<=1/2` (check C2).

---

## 5. Benchmark constants and gap arithmetic (`PROVED`/`NUMERICAL`)

All re-checked in `checks.py` section A and D:

- Scalar extremizer `A=9/100, C=1/10, D=10/9, Bc=99/1000`: `S=81/1000`, `alpha=1`, `beta0=11/10`, `kappa=1/10`, `beta=11/9`, `delta^2=11/90`, `delta^2=alpha*beta*kappa`, frontier `77/60=C_B*(10)` at `u=3,m=2,K0=K1=1,n=10` (A1-A5).
- Boundary tests: `q(0.59417)<1<q(0.59418)` (`p=1`), `q(2.0834)<1<q(2.0835)` (`p=2`) (A6-A9). Optimizer bracket: `q(1.4000636)>1>q(1.4000637)` (A10-A11).
- Benchmark `(K0,K1,n0,a)=(0,1,2,0)`: `Phi_max in [0.06324572, 0.06324574]` (`p=1`, interior `m*~1.400063625`); `Phi_max in [0.25390243, 0.25390244]` (`p=2`, boundary `m*=1`) (A12-A14). `G0(1,2) in [2.3842310, 2.3842311]` (A15).
- Gap arithmetic with `ell=2` and `e` bracket: `m_*^{imp} in [2.6748053e-4, 2.6748063e-4]`, `m_*^{Cor102} in [1.0956003e-4, 1.0956007e-4]`, ratio `625/256` (D1-D3).
- `K1=1/2,n0=2,a=0` (`p=1`, boundary): `Phi_max in (0.1816863,0.1816864)`, `m_*^{imp} in [7.6839273e-4, 7.6839278e-4]`, matching the earlier exact-product table row `7.6839e-4` (B7, D4).

---

## 6. Missing-hypothesis ledger (all actual-Wilson roots `OPEN`)

| Root | Exact required statement | Quantifier | Current actual-Wilson status | What would supply it |
|---|---|---|---|---|
| `(M1)` | `beta0_j = ||A_j^{-1/2}B_{c,j}A_j^{-1/2}|| <= 1+K0/n_{j-1}` | all `k,L in L_k`, all `j=1..k`, all intermediate `mu^{(j)}`, uniformly along tuning; `K0` fixed | `OPEN`; exact `K0=0` only at `beta_W=0`; trial `O(beta_W^2/n^2)` lower bounds and top-step `O(beta_W)` scale-independent estimates | Wilson-specific relative coarse-form bound (C08/C02/C03-type) |
| `(M2)` | `kappa_j = ||A_j^{-1/2}C_jD_j^{-1}C_j^*A_j^{-1/2}|| <= K1/n_{j-1}` (or `K1/n_{j-1}^2`) | same; fixed `K1`, `n_{j-1}>K1` (or `n_{j-1}^2>K1`) | `OPEN`; single-edge sector gives `K1=1/16` only in trial/top-step; v7 shell constant gives only `kappa=O(beta_W^2)` independent of `n` | C05 coherence + C06 fibre margin via (3.1)-(3.4), on all intermediate laws |
| `(M3)` | `alpha_j <= u0 = 1+a` (fixed margin) with `u=u0+m`, `m>0` | same; fixed `a,m` | `OPEN`; top-step strong-coupling form `alpha<=1+O(beta_W)` only; no-margin `C_A^0=1` needs unproved `alpha<=1-c/n` (`c<1`) | coarse/Schur estimate (not C06 fibre margin; see Lemma 4) |
| `(M4)` | uniformity of `(M1)-(M3)` on every intermediate non-Wilson law `mu^{(j)}_{k,L}` and along `beta_k->infinity` | all rungs and tuning, constants independent of `k,L,j` | `OPEN`; top-step Wilson bounds do not imply any rung `j<k` | Wilson RG/character chaos control on intermediate laws |
| `(H1)` | coarse `BP(n0,varpi0)` on all tori `L in L_k` (`varpi0>0` fixed) | all `k`, all legal `L`; alternatively diagonal `H1_diag` `BP(n0,1/2)` from quoted Cor. 166 on `2n0+4<=L0,k<=exp(2^k/(17k))`, `0<=beta_k<=k+2` | all-tori `OPEN`; diagonal range quoted supplied | C08 (all-tori) or use diagonal A′ route with `H1_diag` (do not conflate; check D9) |
| `Def44` + nontriviality | existence of a Def. 44 diagonal continuum limit with `H != C*Omega` | diagonal smeared observables along the chosen tower/subsequence | `OPEN`; can be vacuous/trivial without it | any constructive existence source (not C07, not Smith `E` implication) |
| `Reg` | uniform `Z_k` bound (Theorem A′) or AC regularity (Theorem B2) for the chosen observable class | all `k` | `OPEN` for canonical smeared fields; automatic only for special observable classes | renormalization/AC control |

Additional consumer caveat: the C05/C06 hypotheses feeding `(M2)` must hold on the same all-intermediate-law quantifier as `(M4)`. Even if a top-step coherence bound `R_coh<=C n'^3` were proved for Wilson at `j=k`, the chain would stop at the first non-Wilson rung `j<k`.

---

## 7. What does not follow; errata and scope audit

- **No mass-gap route/Smith `E` implication.** The DAG excludes `WallI_E, FVC, B0` from the gap closure; `C07` produces `BP`/gap via the diagonal mass-gap routeI route, not `E`. Conversely Smith `E` does not supply `BP_loc`/diagonal `BP` or `(H2)`.
- **No actual-Wilson estimate.** All `K1` values in §0.7 from C05/C06/ single-edge are conditional on hypotheses not proved for Wilson; `K1=1/16` is a top-step/trial scale only. The budgets quantify what would suffice, not what holds.
- **C06 fibre margin is not M3** (`alpha_D<=alpha_SDPI`; Lemma 4) and is not necessary for M2 (hidden-Z2 model can make `alpha_D=infty` while leaving `W,kappa` unchanged).
- **Coherence exponent matters.** `R_coh<=C_3 n'^3` feeds only the `p=1` branch with `K1=a0*C3/2`; accessing the `p=2` budget `K1=a0*C2/4` requires the stronger `n'^2` coherence or a weighted bound `W<=K_W`. The weaker `n'^3` route at `a0=C3=1` gives `K1=1/2` (`Phi=0.181686`, below `varpi_S=0.31107`); the `p=2` route at `a0=C2=1` gives `K1=1/4` (`Phi=0.423171`, well above `varpi_S`).
- **Literal Cor. 102 vs repaired A′.** Literal Cor. 102 ceiling `8/(625e^2 ell)` is below the Smith direct-chain reference; matching it requires the repaired `1/(16e^2 ell)` constant and `varpi>=varpi_S=0.311072...`. The budget table shows exactly how small `(K0,K1)` must be for that.
- **First-order budget `K0+2K1` is linear-order at `a=0` near zero**, not a global linear bound; the exact frontier is nonlinear and certified by the root brackets.
- **Imported errata unchanged:** earlier report's `beta=beta0/(1-kappa)` is an inequality in general (`<=`, scalar equality only); earlier report's claim that the old `/16` threshold supersedes `/4` is wrong (`/4` remains the sharp general-block leading threshold; `/16` is the old lossy closure); the single-edge intermediate sector typo `1/((n')^2+2n'+1)` is corrected to `1/(2n'+1)^2` with final formula `1/(16n^2+8n+1)` unaffected. These affect wording only, no constant used here.

---

## 8. Files, reproducibility, credit

- `REPORT.md` - this report (public-safe; no slot IDs, private paths, or internal tool names).
- `checks.py` - pure Python 3 stdlib, deterministic, reads no files; `python3 checks.py > checks.log 2>&1`; logged **74 PASS / 0 FAIL**: sections A (constants), B (interface map/instances), C (certified rate-budget roots, closed-form budgets, first-order exchange), D (gap arithmetic + DAG topological/closure certificate).
- `checks.log` - captured run.
- External/context credit (not proof inputs): no external papers, repositories, or unlicensed material were used or copied; all new proofs/arithmetic are original pure-stdlib work. Internal read-only seeds credited via the campaign ledger (sharp cross-leakage/Gram closure/exact-product optimizer, `n^{-2}` branch, fibre-margin/coherence bridge, repaired Theorem A′ constants); no files copied.
- Labels: `PROVED` - interface lemmas (3.1)-(3.4), Lemma 4 witness, budget monotonicity Theorem 5, closed-form sufficient budget Theorem 6, first-order exchange Proposition 7, exact rational checks and DAG certificate; `PROVED-CONDITIONAL` - Cor. 102/repaired Theorem A′ consumer chain on the named inputs; `NUMERICAL` - decimal displays of certified rational brackets; `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, Def. 44 existence/nontriviality, `Z`/AC regularity, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
