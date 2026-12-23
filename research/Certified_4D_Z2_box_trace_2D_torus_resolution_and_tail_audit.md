# report REPORT - Opening 3: Fixed-box trace at crossover (B3 Breach-Constructive/Adversarial)

**Slot:** report (B3 Breach-Constructive/Adversarial, Opening 3) · **Wave:** report · **Date:** 2026-12-23
**Labels used strictly:** `PROVED` (complete exact proof/arithmetic here), `PROVED-CONDITIONAL` (named hypothesis), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Finite 4D Z2 lattice gauge testbed results are labelled `TOY` where 4D SU(2) Wilson physics could be confused; no actual 4D SU(2) Wilson theorem or mass-gap claim is made.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson fixed-box trace `X_N(s) <= 1/8192` at the crossover remains `OPEN`.** No finite box/truncation in this slot (or in the report Opening-2 deliverables) proves or disproves it. **Finite-box truncation ceiling (decided, `PROVED` conditional on earlier working reports numbers and `PROVED` structurally):** the obstruction at crossover is the fixed spatial box itself, not character-truncation error. On the exact 4D `(1,1,1)` slice, the certified/audited `X(1)` is `0.03896` at `beta=0.05` and `0.490` at `beta=0.5`, i.e. `303x-4014x` above `c=1/8192`; the report truncation-radius half-width is only `1.7e-5` at `beta=0.05, N=4`. No fixed `(1,1,1)` box or fixed rank cutoff can reach the crossover; the principal sequence needs growing boxes and the still-missing uniform-in-`N` input `(U1)/(U2)`.

2. **NEW exact rational-interval certificates for the 4D Z2 `(2x2x2)` principal-box testbed (dim `2^17=131072`)** (`PROVED` exact finite arithmetic; `TOY` gauge model). Using exact integer FWHT construction of `C=prod_p(1+t S_p)` at rational `t=p/q=tanh(beta/2)`, exact rational `Tr(T)` and an **exact positive-integer power-iteration Collatz-Wielandt bracket** for `lambda_max(M)` (`M=diag(kappa)C^2 ~ T`), I certify:
   - `t=1/10` (`beta=0.200670695462`): `X(1) in [0.6249991446761247, 0.6249991446761849]`, width `<=6.1e-14`;
   - `t=13/60` (`beta=0.440311839438`, at the 4D Z2 transition): `X(1) in [2.995237879193065, 2.995237879194517]`, width `<=1.5e-12`;
   - `t=4/11` (`beta=0.762140052047`): `X(1) in [2.182038349260263, 2.182038349266360]`, width `<=6.1e-12`;
   - `t=1/2` (`beta=1.098612288668`, deconfined): `X(1) in [2.085314314020539, 2.085314314047103]`, width `<=2.7e-11`.
   **Rigorous sign-change bracket for the finite-box passing-window threshold (`PROVED` finite matrix; `TOY`):**
   `t=1/630`, `beta=0.003174605841`: `X(1) in [1.209457960685e-4, 1.209458087664e-4] < c=1.220703125e-4`;
   `t=1/625`, `beta=0.003200002731`: `X(1) in [1.228888086098e-4, 1.228888217189e-4] > c`.
   By continuity of the simple Perron eigenvalue of a positive matrix, `X(1)=c` has a root `beta*_1 in (0.003174605841, 0.003200002731)`, matching report's double-precision `0.003189328909`. This upgrades the strongest 4D-geometry finite-box trace testbed from `NUMERICAL` to certified intervals and gives its first rigorous threshold bracket.

3. **Independent resolution of the report 2D SU(2) exact-torus formula conflict (`PROVED`).** The exact 2D Wilson torus partition function is `Z_n = e^{-beta n^2} sum_m (2 I_{m+1}(beta)/beta)^{n^2} = e^{-beta n^2} sum_m (a_m/(m+1))^{n^2}` with `a_m=2(m+1)I_{m+1}/beta` (`report/062/064`), **not** `sum_m a_m^{n^2}` (an earlier working report). Independent proofs here: (i) `n=1` direct commutator integral and Schur orthogonality give the closed form `Z_1^raw=(e^beta - I_0(beta))/beta`; (ii) exact power series `Z_1^exact = 1+beta/4+beta^2/6+5beta^3/192+...` versus report's `1+beta/2+beta^2/4+...`; (iii) 70-digit evaluation at `beta=0.5,1,2` (e.g. `beta=1`, `n=2`: exact `1.637747939` versus alt `1.719554145`, relative gap `5.0%`). report reconciliation item #1 is resolved in favour of `report/062/064`; an earlier working report's `sum a_m^{n^2}` is not the Wilson torus (its `n=1` free energy already differs at order `beta`).

4. **Adversarial audit of report's combined 4D `(1,1,1)` intervals and tail theorem.**
   - **Caveat/erratum (`PROVED` from the CSVs):** report pads report's floating truncated matrices by `2e-11`, but report's own documented quadrature-order differences (`rel_theta` up to `4.49e-3` at `beta=0.5, N=4`) are `8-10^4` times larger. Thus the printed widths are conditional on exact truncated entries and are **not** unconditional enclosures of the documented floating matrices. However all report values lie inside the report brackets, every declared width exceeds the documented quadrature `delta theta` by at least `7.8x` (`>=7.8` for all reported rows), and all lower endpoints exceed `c` by at least `303.9x`; the qualitative finite-box conclusion is robust.
   - **Discharged implicit hypothesis (`PROVED`):** report's combined script replaces the unnormalized `lambda_max(B)` by `1`; this requires `lambda_max(B)>=1`, which follows here from Jensen: `lambda_max(T)>=<1,T1>=int K dg >= exp(beta*int sum cos)=exp(3 beta/2)>1` since `int chi_1([U,V])=1/2`. Hence using `1` is conservative for both endpoints.
   - **Tail-constant ceiling (`PROVED` in the norm-only class):** the factor `e^{3 beta}` in `||T-PTP||<=e^{3 beta}(2 c_0^{3/2} eta_N+eta_N^2)` and in `Tr(T-PTP)<=e^{3 beta}Tr(DQ_N)` cannot be improved by any argument using only `0<=K<=e^{3 beta}I`. A two-state block with `D=diag(1,eta^2)`, `K=e^{3 beta}|u><u|`, `u=(1,eta)/sqrt(1+eta^2)` gives `||T-B||/delta_N -> 1` as `eta->0`; `K=e^{3 beta}P_Q` gives exact saturation `Tr(T-B)=e^{3 beta}Tr(DQ_N)`. Any improvement must exploit Wilson-specific factorization/averaging of `K` or locality, not positivity/norm bounds.
   - **Truncation is not an upper bound and not monotone (`PROVED` abstract; `NUMERICAL` example):** a positive 3-state `T=D^{1/2}KD^{1/2}` example has `X_2=0.20717 > X_3=0.11036`, so `log(Tr R_N/lambda_max R_N)` can decrease when adding a state. No truncated trace alone certifies `X<=c` without an explicit tail/positivity certificate.

5. **External adaptation status (`OPEN`/NO-BEARING):** report's verified survey confirms no external result supplies a 4D fixed-box trace bound at crossover. The purity-bootstrap lineage (an external public claim Haldane gap Sept 24 2026; Grover arXiv:2611.07400; rStation #2/#4 - AI-generated, no explicit licence, cite only; George Zenodo 23227070 CC-BY-4.0; da Silva Jr Zenodo 25508176 MIT) and Francescato's 3D SU(2) certified seeds (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, unrefereed) remain adjacent/claimed only and are not used as 4D inputs or 4D conclusions here. No hypothesis weakening of their finite-size purity criteria is attempted or claimed without exact seeds.

---

## 1. Inherited state and target

Opening 3 target: compute or certify the fixed-box spectral trace `X_N(s)=log Tr R_{N,s}^{T_N}` at the crossover for 4D SU(2) Wilson theory, with exact/certified 4D `1^3` slice, 2+1D Z2 and 3D gauge testbeds, explicit truncation/tail certificates, and a decision on the finite-box truncation ceiling.

- **Exact finite-`N` criterion (earlier working reports, `QUOTE`/`PROVED`):** with `a_N=1/N`, tuned `beta_N`, spatial side `2Ns`, time `T_N=Ns`, normalised transfer eigenvalues `1=r_0>=r_1>=...` and `E_j=-N log r_j`,
  `X_N(s)<=c=1/8192  <=>  sum_{j>=1} e^{-(T_N/N)E_j}<=delta:=e^c-1=1.2207776338377108e-4`.
- **report `PROVED` tail theorem on 4D `(1,1,1)` slice:** `c_n(beta)=2 I_{n+1}(beta)/beta`, `D=diag(prod_i c_{n_i})`, `T=D^{1/2}KD^{1/2}`, `K=omega([U,V])omega([V,W])omega([W,U])`, `|omega|<=e^beta`, `||K||<=e^{3 beta}`; with `eta_N=sqrt(c_{N+1} c_0^2)`, `delta_N=e^{3 beta}(2 c_0^{3/2} eta_N+eta_N^2)`, `Tr(T-P_NTP_N)<=e^{3 beta}Tr(DQ_N)`, `Tr T^t - Tr B^t <= t ||T||^{t-1} e^{3 beta} Tr(DQ_N)`. State dimensions `15,99,421,1359` for `N=1..4` verified independently (earlier working reports).
- **report exact 4D Z2 `2x2x2` testbed:** cycle space dim `2^17=131072`, eight homology sectors of dim `16384`, `T=C diag(kappa) C`, `C=prod_{p}(1+tanh(beta/2)S_p)`, `kappa(m)=tanh(beta)^{|m|}`, `M=diag(kappa)C^2=C^{-1}TC`. report evaluated it in double precision and gave exact rational traces on small tori; its C code normalises `dval` by `max_j N_j(t)` (an overall scale that cancels from `X`).
- **report 2+1D Z2 certified data and 2D thresholds** are accepted with the audit above; report provided independent 2+1D Z2 rational certificates (`2x2,2x3,2x4,3x3`, thresholds). No new 2+1D computation was needed in this slot.

---

## 2. Result A - Certified 4D Z2 `(2x2x2)` principal-box trace and threshold bracket (`PROVED` finite; `TOY` gauge model)

### 2.1 Exact construction (`PROVED`)

For rational `t=p/q=tanh(beta/2)` (`0<p<q`), all objects are exact rationals/integers:

- Cycle-space basis of the spatial `2x2x2` torus has `r=17` non-tree cycles (`16384` states per homology sector `h in Z2^3`).
- `C = prod_{p in 24 plaquettes}(1+t S_p)` has convolution kernel `dval(mask)`; let `arr = q^{24} dval` (integer vector built by `arr' = q arr + p S_f arr` per face). Then
  `q0_int = sum_j arr_j^2 = q^{48} q0(t)`, and `hd_int = FWHT(arr) = q^{24} FWHT(dval)` is the exact integer Fourier multiplier `prod_p(q+p chi_p(k))`.
- Exact (unnormalised) trace identity from `T=C diag(kappa)C`:
  `Tr(T) = q0(t) sum_m kappa(m) = q0(t) sum_{k=0}^{24} C_k u^k`, `u=tanh(beta)=2pq/(p^2+q^2)`, `C_k=#{m: |m|=k}` (`C_k` integer histogram). Hence
  `Tr(T) = q0_int * sum_k C_k (2pq)^k S^{24-k} / (q^{48} S^{24})`, `S=p^2+q^2`, an exact rational.
- Collatz-Wielandt: `M=diag(kappa) C^2` is entrywise positive on the trivial homology sector `h=0` (every homologically trivial cycle is a sum of plaquettes, so `dval*dval>0` on the sector) and has the same spectrum as `T`. For any positive integer vector `u` supported on `h=0`,
  `min_i (Mu)_i/u_i <= lambda_max(M) <= max_i (Mu)_i/u_i`.
- Exact integer matvec: with `arr` and `hd2=hd_int^2`, `y := FWHT[FWHT(u)*hd2] = n q^{48} C^2 u` (`n=131072`), so for `0<=k_i=|m_i|<=24`:
  `(Mu)_i/u_i ∝ (2pq)^{k_i} S^{24-k_i} y_i/u_i` with common denominator `D0=S^{24} n q^{48}`.
- Implementation: `z2_exact_proto.py` builds the torus and exact trace; `z2_certify.py` computes exact rational trace + exact Collatz bracket using a positive integer vector read from a locally patched copy `z2_ref.c` of report's C solver (`mode vec`, credited). Because double-precision FWHT loses the tiny components of the Perron vector at small `t` (dynamic range `~t^{24}`), `z2_exact_iter.py` performs **exact positive-integer power iteration** of `M` (starting from `u=1` on `h=0`, dividing each iterate by its entrywise gcd). For `t=1/630` the exact Collatz relative width falls from `9.1e+59` (step 1) to `6.4e+15` (2), `1.25e-1` (3), `1.27e-11` (4), giving the certified bracket at step 4.
- Rigorous log enclosures use exact rational `atanh`/`ln 2` series in `z2_certify.py`.

### 2.2 Certified table (`PROVED` finite matrix identities; `TOY` 4D Z2 gauge model)

`c=1/8192=1.220703125e-4`. Intervals are rigorous rational enclosures (printed as decimals; widths shown).

| `t` | `beta=2 atanh(t)` | certified `X(1)` interval | width | `X(1)/c` | report double `X(1)` |
|---:|---:|---|---:|---:|---:|
| `1/10` | `0.200670695462` | `[0.6249991446761247, 0.6249991446761849]` | `6.0e-14` | `5120` | `0.624999144676` (β same) |
| `13/60` | `0.440311839438` | `[2.995237879193065, 2.995237879194517]` | `1.45e-12` | `24537` | `2.996124303` at `beta_c=0.44068679` (consistent with slope `~2.4`) |
| `4/11` | `0.762140052047` | `[2.182038349260263, 2.182038349266360]` | `6.10e-12` | `17875` | - |
| `1/2` | `1.098612288668` | `[2.085314314020539, 2.085314314047103]` | `2.66e-11` | `17082` | - |

Exact `Tr(T)` at `t=1/10` is the rational `2.399951447771...` (unnormalised); report's C code reports `2.397030387956` after normalising `C` by `max_j N_j(t)^2`, and `X=log(Tr/lambda_max)` is scale-invariant, so the two agree (`X=0.624999144676` to 10 digits; `Tr1` ratio equals the normalisation `max^2=1.001218...`).

**Threshold bracket (`PROVED` finite matrix; `TOY`):**

| `t` | `beta` | certified `X(1)` interval | verdict |
|---:|---:|---|---|
| `1/630` | `0.003174605841` | `[1.209457960685e-4, 1.209458087664e-4]` | `X(1)<c` |
| `1/625` | `0.003200002731` | `[1.228888086098e-4, 1.228888217189e-4]` | `X(1)>c` |
| `1/620` | `0.003225809249` | `[1.248790233831e-4, 1.248790369203e-4]` | `X(1)>c` |

Since `T(t)` is a positive matrix analytic in `t in (0,1)` and `lambda_max(T)` is simple by Perron-Frobenius, `X(1)=log(Tr T/lambda_max T)` is continuous; the sign change certifies a root `beta*_1 in (0.003174605841, 0.003200002731)`. Cross-check: report's `beta=0.0032` double `X(1)=1.228885988e-4` differs from the `t=1/625` interval by `2.1e-10`, exactly accounted for by `Delta beta=2.7e-9` times the strong-coupling slope `dX/dbeta ≈ 24 beta = 0.0768`. The certified passing window for this `TOY` is therefore only `0 < beta < beta*_1` (deep strong coupling), a factor `~0.0072` below the 4D Z2 self-dual transition `beta_c=0.44068679` (`beta*_1/beta_c ∈ [0.007204, 0.007262]`). At the transition `X(1) ≈ 2.995` is `24537 c`.

---

## 3. Result B - Independent adjudication of the 2D SU(2) exact torus (`PROVED`)

**Conflict (report §4 item 1, unresolved there).** report wrote `Z_n^(2)=e^{-beta n^2} sum_m a_m^{n^2}` with `a_m=2(m+1)I_{m+1}/beta`; report/062/064 wrote `Z_n^(2)=e^{-beta n^2} sum_m (a_m/(m+1))^{n^2}`. Since `a_m/(m+1)=2I_{m+1}/beta`, the second is `sum_m (2I_{m+1}/beta)^{n^2}`.

**Proof of the exact formula (`PROVED`).**
1. **n=1 direct integral.** With `w_beta(g)=e^{beta cos theta_g}=sum_{m>=0} a_m chi_m(g)`, `a_m=I_m-I_{m+2}=2(m+1)I_{m+1}/beta`, and Schur orthogonality `int chi_m([U,V]) dU dV = 1/(m+1)`:
   `Z_1^raw = sum_m a_m/(m+1) = (2/beta) sum_{m>=0} I_{m+1}(beta) = (e^beta - I_0(beta))/beta`.
   Small-`beta`: `e^beta-I_0 = beta + beta^2/4 + beta^3/6 + 5 beta^4/192+...`, so `Z_1^raw=1+beta/4+beta^2/6+...`. report's `sum_m a_m` has series `1+beta/2+beta^2/4+...` - already refuted at order `beta` (the coefficient is the full one-plaquette integral `int exp(beta cos theta([U,V]))`, which by direct character integration includes the index-loop factor `1/(m+1)`).
2. **General n.** On an `n x n` square torus, character-expanding every plaquette and integrating all `2n^2` links forces all face labels equal (`m_p=m`) by edge orthogonality, and the index-loop contraction equals `d_m^{V-E}=d_m^{-n^2}=(m+1)^{-n^2}` (Euler `V-E=-n^2` for the torus). Hence `Z_n^raw=sum_m (a_m/(m+1))^{n^2}=sum_m (2I_{m+1}/beta)^{n^2}`. The overall `e^{-beta n^2}` from the dual expansion cancels in the defect `D_n=4log Z_n-log Z_{2n}` and in normalised traces.
3. **Exact power series (Fraction, `resolve_2d.py`):**
   `Z_1^exact = 1 + (1/4)beta + (1/6)beta^2 + (5/192)beta^3 + (1/120)beta^4 + (11/11520)beta^5 + ...`;
   `Z_1^alt = 1 + (1/2)beta + (1/4)beta^2 + (1/16)beta^3 + (1/64)beta^4 + (1/384)beta^5 + ...`.
4. **70-digit evaluation (`logs_resolve_2d.txt`):**

| `beta` | `Z_1^exact=(e^beta-I0)/beta` | `Z_1^alt` | `Z_2^exact` | `Z_2^alt` | relative gap `Z_2` |
|---:|---:|---:|---:|---:|---:|
| 0.5 | `1.170475799917609` | `1.321377676132220` | `1.132683863971323` | `1.136664369144565` | `3.51e-3` |
| 1.0 | `1.452215950707037` | `1.831224981744493` | `1.637747939126531` | `1.719554144978481` | `5.00e-2` |
| 2.0 | `2.554735398297292` | `3.870222156973396` | `6.628883101050524` | `10.173831464472057` | `5.35e-1` |

The exact `Z_2(0.5)=1.13268386397` matches report's quoted exact sum `1.13268386`. **Verdict:** `report/062/064` exact formula is correct; an earlier working report's `sum a_m^{n^2}` formula/table is a surrogate, not the 2D SU(2) Wilson torus. (report had already flagged report; this slot supplies the independent referee derivation/integral demanded by report.) This exact 2D formula is the 1+1D SU(2) gauge testbed; it does not imply any 4D statement.

---

## 4. Result C - Adversarial audit of report and truncation/tail ceilings

### 4.1 Quadrature-error vs declared interval widths (`PROVED` from CSVs; emendation to report table labels)

report's `combined_4d_intervals.py` converts report summary doubles into rational intervals with relative padding `2e-11` and then applies the proved tail theorem. But report's own `quadrature_error.csv` reports deterministic quadrature-order differences at production orders:
- `N=4, beta=0.2`: `rel_theta=4.40e-4` (`delta theta=8.3e-5`); declared `X(1)` width `8.71e-4` (`10.5x` larger);
- `N=4, beta=0.3`: `rel_theta=1.25e-3` (`delta theta=3.95e-4`); width `3.29e-3` (`8.3x`);
- `N=4, beta=0.5`: `rel_theta=4.49e-3` (`delta theta=2.92e-3`); width `2.27e-2` (`7.8x`);
- smallest ratio over all matched rows `width / delta_theta >= 7.77` (`logs_audit_w36011.txt`).
So `2e-11` is **not** a quadrature error certificate (it understates the documented error by `10^4-10^8`); the report table must be cited as “conditional on exact truncated matrix entries”, not as an enclosure of the actual report floating matrix. Nevertheless, (i) every report `Z1` value lies inside its report interval, and (ii) every lower endpoint exceeds `c` by at least `303.86x` (`beta=0.05,N=4`: `0.03896168/c=319.2`; minimum across rows `303.86` at `beta=0.05,N=2`), so the finite-box failure `X(1)>c` is robust to quadrature shifts by factors `7-50`; the qualitative conclusion and the `OPEN` verdict are unchanged.

### 4.2 Implicit `lambda_B >= 1` hypothesis in report combined brackets (`PROVED`)

report's script sets the unnormalised truncated top eigenvalue `lambda_B=1` (`lam=(1,1)`) while applying the tail theorem to normalised report `Z_t`. For `lambda_B` the true unnormalised top eigenvalue of `B=P_NTP_N`, replacing `lambda_B` by `1` gives a valid conservative bracket **if** `lambda_B>=1`. Here `T=D^{1/2}KD^{1/2}` and `1` (constant state `(0,0,0)`) is a unit vector, so
`lambda_max(T) >= <1,T1> = int_{SU(2)^3} K(g) dg`
with `K=exp(beta sum_{p=1}^3 cos theta_p)`. By Jensen (`log` concave, `dg` probability),
`int K dg >= exp(beta sum_p int cos theta_p dU dV)`.
For each pair of Haar SU(2) matrices, `int cos theta([U,V]) dU dV = int chi_1([U,V]) = 1/d_1=1/2` (Schur orthogonality; `d_1=2` for `m=1`). Hence `int K dg >= exp(3 beta/2)>1` for all `beta>0` (`1.0779, 1.1618, 1.3499, 1.5683, 2.1170` at `beta=0.05,0.1,0.2,0.3,0.5`). Also `lambda_B>=<1,B1>` and `P_N` keeps the state `(0,0,0)`, so `lambda_B>=1` directly. Thus the report conditional brackets are valid as stated (given exact truncated entries), and the hidden `lambda_B>=1` step is now discharged.

### 4.3 Sharpness ceiling of the `e^{3 beta}` tail constant (`PROVED` in the norm-only class)

The report proof uses only `D` diagonal with `||D^{1/2}Q||=eta_N`, `||D^{1/2}P||=c_0^{3/2}`, and `0<=K<=e^{3 beta}I`. In that class both constants are sharp:
- Choose two-state `D=diag(1,eta^2)` (`c_0=1`, boundary weight `eta_N=eta`), and `K=e^{3 beta}|u><u|` with unit `u=(1,eta)/sqrt(1+eta^2)`. Then `||PTQ||=e^{3 beta} eta/(1+eta^2)`, `QTQ=e^{3 beta} eta^4/(1+eta^2)`, and `||T-PTP||=||PTQ+QTP+QTQ||` satisfies `||T-PTP||/[e^{3 beta}(2eta+eta^2)] -> 1` as `eta->0`; numerically `.495, .49995, .4999998` at `eta=.1,.01,.001` for the `PTQ/(2eta)` share.
- Choose `K=e^{3 beta}P_Q` (zero on the retained block, `e^{3 beta}` on the omitted block): then `Tr(T-PTP)=e^{3 beta}eta^2=e^{3 beta}Tr(DQ)` exactly, saturating the trace tail with equality.
**Consequence:** no norm/positivity argument in this class can improve the `e^{3 beta}` factor (e.g. to `O(1)` or averaged plaquette weight). An improvement must use the Wilson-specific factorised/averaged structure of `K=omega([U,V])omega([V,W])omega([W,U])` (its actual matrix elements / character decay) or locality. This is a proof-architecture ceiling, not a counterexample to the tail theorem (which is true).

### 4.4 Truncation is not an upper bound and not monotone (`PROVED` abstract, `NUMERICAL` example)

For positive `T` and compression `B_N=P_N T P_N`, `Tr B_N` increases with `N` (`T-B>=0`), but `X_N=log(Tr B_N/lambda_max(B_N))` need not. Explicit positive symmetric example from `adversarial_ceilings.py`: `D=diag(1,0.02,0.0004)`, `K` symmetric positive (matrix in log), giving `X_2=0.207174 > X_3=0.110357` (drop `0.0968`). Therefore `X_N<=c` at a finite `N` is not an upper bound for `X_{N+1}` or `X_infty`; a tail/positivity certificate (or exact algebraic renormalisation of the tail) is indispensable. Conversely the report tail theorem gives `X_infty >= X_N - O(delta_N)` only with the proved (sharp) tail radius.

### 4.5 Finite-box truncation ceiling (decision)

1. **On the exact 4D `(1,1,1)` slice (`PROVED` conditional on report exact entries; `NUMERICAL` quadrature evidence):** at every `beta in {0.05,0.1,0.2,0.3,0.5}` the exact-slice `X(1)` is `319.2, 661.6, 1410.8, 2233.7, 4014.4` times `c` (minimum over cutoffs `N=2..4`), monotonically increasing in `beta`. Truncation tail widths are `1.7e-5` at `beta=0.05, N=4` growing to `2.27e-2` at `beta=0.5, N=4`; the report `N=2..4` shift is `O(10^-5-10^-4)`, far smaller than `X-c`. So **the failure is the fixed box, not the truncation**: no finite character cutoff `N` at these `beta` can bring `X(1)` below `c`, and `N` must be increased for precision only.
2. **Fixed lattice box vs crossover (`PROVED`, quoted v4 Thm 10/report Thm 2.2):** for every fixed spatial `T`, `beta->infty` gives `X>=log(1+(1-delta_T)^T)->log 2 > c`. So no fixed lattice box can be used along tuning at all; the box must grow as `T_N=Ns`.
3. **Principal sequence:** `X_N(s)<=c` requires `(U1)` uniform-in-`N` spectral profile at one fixed `s_0` or `(U2)` continuum fixed-box Hamiltonian `(P)` plus trace/spectral inequality (report, `QUOTE`). Neither is proved; the finite 4D Z2 testbed passes only `beta<beta*_1≈0.00317-0.00320` (`0.0072 beta_c`) and the free-gluon/toron obstructions (certified report: `X_free=2.954107801=24200c`; `X_tor(beta_eff=1)=3.125589=25605c`; toron crosses `c` only at `beta_eff<0.0247291`) show that all perturbative/free effective descriptions fail at `beta_eff=O(1)`. The principal crossover box remains `OPEN` for actual 4D SU(2).
4. **What a valid future finite-box certificate must contain:** exact point `(N,s,beta_N)`, aspect, explicit tail/tail-positivity theorem (not `X_N` alone), and either all-`N` uniformity (`U1`) or `(P)+` trace bound (`U2`); otherwise the claim is `OPEN`/`TOY`.

---

## 5. Credit lines and external scope

- **External (surveyed/verified in report; not new inputs here):** Clay Mathematics Institute status Unsolved (fetched 2026-12-23); KITP Yang-Mills Working Group 3rd/4th statements (Nov 9/25 2026); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from 4D Wilson lattice, no unique infinite-volume limit, no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy files); Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 (V-2) and #11 (V-5); `hairer/humanise-yang-mills` CC-BY-4.0 PR #339 free-field control; `scottnarmstrong/yang-mills-informalization` Apache-2.0; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0 (3D abelian Higgs, not 4D YM); `scottnarmstrong/balaban-lean` Apache-2.0; `bharathsrivats/fisher-lorentz-formalization` Apache-2.0; `ColinBundschu/mass-gap` Apache-2.0; `AIdevsmartdata/yang-mills-lean-statement` Apache-2.0.
- **Purity-bootstrap / certified-seed lineage (claimed, adjacent; no 4D input):** an external public claim Haldane gap preprint (Sept 24 2026, `openai/math`); T. Grover arXiv:2611.07400; rStation preprints #2/#4 <https://rstation.ai/problems/yang_mills/papers> (AI-generated; no explicit licence; cite URLs only, no copying); J. G. George Zenodo 23227070 (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0, AI-generated, unrefereed); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Meurice arXiv:2612.06189. Also report's 50-repo/25-paper lead triage: no bearing.
- **Internal sources credited:** report (`the working archive`, exact 4D Z2 transfer construction; copied/patched locally as `z2_ref.c` with `mode vec` to output the floating Perron vector; report's normalising convention cancels in `X`); report (`src/interval_rat.py` conventions, tail theorem and combined tables used read-only/audited); report (`tables/full_spectrum_summary.csv`, `quadrature_error.csv`); report (`TRANSFER_SPECTRUM.md`, `(1,1,1)` construction and early data); report/062/064 (2D exact torus and conflict); report (2D/2+1D Z2 rational certificates); report (reconciliation queue); report external survey.
- **External adaptation warnings:** purity-bootstrap/total-purity recursion (an external public claim Haldane, Grover, rStation #2/#4, George, da Silva) and Francescato certified seeds were examined only at the hypothesis/statement level; their thresholds are not replayed here and are **not** weakened or transplanted to 4D. All are adjacent/claimed, never 4D conclusions.

---

## 6. Files and reproduction

| File | Purpose |
|---|---|
| `REPORT.md` | This report. |
| `z2_exact_proto.py` | Cycle-space torus construction (Python port of report), exact integer `dval_int`, exact rational `Tr(T)`. |
| `z2_ref.c`, `z2_ref` | Local copy of report `z2_4d.c` with added `vec` mode printing the floating Perron vector; compiled and used only as an initial vector for exact Collatz analysis. |
| `z2_certify.py` | Exact rational `Tr(T)`, Collatz-Wielandt bracket from floating vector (adaptive integer quantisation), rigorous rational `log` bounds; certified table at `t=1/10,13/60,4/11,1/2`; outputs `logs_z2_certify.txt`. |
| `z2_exact_iter.py` | Exact positive-integer power iteration of `M=diag(kappa)C^2` on homology sector 0; exact Collatz ratios per step; used because double FWHT cancels tiny Perron components at small `t`. |
| `run_threshold_bracket.py` | Certified `X(1)` intervals and sign-change bracket at `t=1/630, 1/625, 1/620`; outputs `logs_threshold.txt`. |
| `resolve_2d.py` | Exact Fraction power series and 70-digit Decimal resolution of the 2D SU(2) torus formula conflict; outputs `logs_resolve_2d.txt`. |
| `audit_w36011.py` | CSV audit of report combined intervals vs report values and quadrature differences; Jensen `lambda_B>=1` check; outputs `logs_audit_w36011.txt`. |
| `adversarial_ceilings.py` | Sharpness in norm-only class; non-monotone truncation example; Jensen values; outputs `logs_adversarial.txt`. |
| `logs_*.txt` | Captured logs (`logs_z2_certify.txt`, `logs_threshold.txt`, `logs_resolve_2d.txt`, `logs_audit_w36011.txt`, `logs_adversarial.txt`). |
| `diag_vec.py` | Diagnostic for floating Perron-vector dynamic range (`~9.0e-75` at `t=1/630`), documenting why exact integer power iteration was needed. |

**Reproduce:**
```bash
cd [redacted]/yang-mills/the working archive
python3 resolve_2d.py            # ~13 s, writes logs_resolve_2d.txt
python3 audit_w36011.py          # ~7 s
python3 adversarial_ceilings.py  # ~1 s
gcc -O2 -o z2_ref z2_ref.c -lm   # only if z2_ref binary absent
python3 z2_certify.py > logs_z2_certify.txt 2>&1       # ~50 s
python3 run_threshold_bracket.py > logs_threshold.txt 2>&1  # ~150 s
```
Runtimes measured on the campaign host; exact rational endpoints have numerator/denominator sizes of order hundreds of digits (e.g. `t=1/630` final vector max ~900 decimal digits, gcd reduced; Collatz bracket exact).

---

## 7. OPEN items / blockers

1. **Actual 4D SU(2) Wilson fixed-box crossover trace `X_N(s)<=1/8192`:** `OPEN`. No external theorem (report) or internal result closes `(U1)` or `(U2)`.
2. **Unconditional interval certification of the 4D `(1,1,1)` truncated entries:** `OPEN` finite-computation gap (outward-rounded quadrature or exact character expansion of `P_N K P_N`), unchanged from report; quadrature-error understatement in report combined table is flagged above (qualitative conclusion robust, labels conditional).
3. **All-`N` uniform-in-cutoff spectral profile on a fixed principal box / continuum fixed-box Hamiltonian `(P)`:** `OPEN`; required to convert any finite-box certificate into `(B_tun)`/`E`.
4. **Additive truncation lemma for `O(1/n)` `C_B`/`x_*` margins** (Opening 5/R4) remains `OPEN`; our sharpness ceiling shows norm-only tail bounds cannot supply it.
5. **Public submission:** to be filed from `REPORT.md` via `the release process/submit_public.py --wave report --slot report ... --theme principal --src the working archive --dest research/report.md` (integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; never edit `the public repository`). If the script is unavailable this slot ends with a complete private report and pending submission note.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
