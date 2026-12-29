# Campaign C12 Consumer Contract (B2): E, Mass-Gap, and H2 Theorem Statements, Exact Constants, and Overclaim Corrections

## Integrator card

- **Exact claims/labels:**
  - **Consumer AND-OR graph and exact cut-set (`PROVED` graph / exact arithmetic):** 31-node acyclic AND-OR graph (8 C12 source nodes, 13 OPEN cut-set leaves, 10 conditional/consumer nodes). Exact minimal OPEN bundles: `OUT_CFN_MOVING` and `OUT_T0_AVG` 5 leaves; `OUT_T1`/`OUT_T2` 6 leaves (two coefficient branches); `OUT_T3` 8 leaves; `CON_EXIST_SHOOTING` two 7-leaf bundles; `AW_MASSGAP_COND` and `AW_MASSGAP_TARGET` two 9-leaf bundles; `E_TARGET` `{E_GATE}`; `H2_TARGET` `{H2_GATE}`. Deleting any common gap-bundle leaf disconnects the mass-gap target; deleting `UP_RAW_LOCK` does not block coarse containment but blocks T3; deleting `E_GATE` or `UV_OS` blocks mass gap; `E_TARGET`/`H2_TARGET` have zero C12 base ancestry. No C12-only closure satisfies any consumer output.
  - **Consumer-ready statements (`PROVED-CONDITIONAL`; actual 4D SU(2) Wilson `OPEN`):** C12-E-1 (T1 forward containment, lock-free, `B_1 <= B_L`), C12-E-2 (T2 two-sided normal-form window, `B_1 = B_L`), C12-E-3 (literal pointwise `(E1)` iff raw lock `b_k == A_L` AND transient centering `c_k(F^k delta_0) = B_1`), C12-E-4 (averaged bound with corrected `C_avg^corr`). Canonical row-sum exponent is **M=20** (`4a+8`, a=3); M=32 is only the non-row-sum/no-`N_b` fallback, with matching constants.
  - **Mass-gap and H2:** `PROVED` factorization and no-shortcut graph: mass gap consumes C12 T1/T2 only through conditional exact-shooting existence, and additionally requires the independent open leaves `E_GATE` and `UV_OS`; H2 is independent of C12 in both directions and requires `H2_GATE` (`lambda_perp >= lambda_0 > 0` uniformly and summable `log^+ C_B^{min}`). E, mass gap, and H2 remain `OPEN`.
  - **Errata (`PROVED` exact arithmetic / line-locked source verdicts):** eight corrections to exported consumer statements: E-B2-1 `C_avg` omits the polylog factor `P_M(1+log U_*)`; E-B2-2 literal `(E1)` additionally needs the raw leading lock; E-B2-3 fixed-theta Gaussian residual ratio is 23.7468 (M=32)/52.1160 (M=20), not 24.65 (that is the saturated block-map value); E-B2-4 fixed-theta Gaussian minimax radius is 1/8, not 1/4; E-B2-5 M=20 canonical vs M=32 fallback; E-B2-6 `B_1` generally, `B_eff=c_2(R_*^G)=B_1` only in stationary regimes; E-B2-7 mass gap is not isolated from C12's conditional existence half; E-B2-8 `q/C_* = 2/137 = 0.01459854...`, not `0.014560`. A prior unreported draft check suite carried three test-logic failures; all three predicates are repaired here.
- **Scope:** Every actual 4D SU(2) Wilson target - `(SI+)`, bounded moving coboundary, the actual scalar sequence `b_k = c_{2,k}(R_*^G)`, `B_1 <= B_L`/`B_1 = B_L`, transient orbit constancy, literal L10/`(E1)`, Smith `E`, `UV/OS`, H2, mass gap, the Clay problem - remains `OPEN`. All proved results are exact algebra, difference-equation/abstract or model-class theorems, exact arithmetic, or a machine-checked finite graph. No toy, finite-model, conditional, or adjacent-dimension result is presented as a Wilson theorem or counterexample.
- **Constants:** `c_G = 11/(3*pi^2) = 0.3715110066885718...`; `c_* = 17/(3*pi^4) = 0.0581738994432112...`; `gamma_2 = 51/121`; `B_L/A_L = 17/(11*pi^2) = 0.1565872838108856...`; `A_L(3) = 0.408146557323525...`, `B_L(3) = 0.063910560808054...`; `A_L(13) = 0.952906917895741...`, `B_L(13) = 0.149213105997897...`; `C_v` versions in §2; `C_avg^corr = 3C_a + C_theta(2/A_L + 1/U_*) P_M(1+log U_*)`; `P(3) = 1.468013596850379...`, `P(13) = 1.17930201314819...`; `T1(20,L=13) = 10^16.123753`, `T1(20,L=3) = 10^16.372672`, `T1(32,L=13) = 10^29.793447`, `T1(32,L=3) = 10^30.032242`, `T5(20) = 10^39.207346`, `T5(32) = 10^70.895591`; `h_min(M=2,L=13) = 1467`; saturated block-map `c_{2,k} = B_L - 2^{1-k}`, sum `4(1-2^{-N}) < 4`, averaged sharp `4/h`, minimax `1`; fixed-theta Gaussian `c_{2,k} = B_L - 2^{-(k+2)}`, sum `(1/2)(1-2^{-N}) < 1/2`, minimax `1/8`, max deviation from `B_L` `1/4`, averaged `1/(2h)`; E constants `C_* = 1708/25`, `D_* = 2/137`, `q = 3416/3425`, `1-q = 9/3425`, `q/C_* = 2/137`, `log(3425/3416) = 0.002631195787...`, `15 log 2 = 10.3972077...`.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic; **112 PASS / 0 FAIL**), `checks.log`, `contracts.json`.
- **One-line public summary:** Scope-typed consumer contract for the L10/(E1)/(SI+)/CFN chain: consumer-ready conditional E and mass-gap statements with exact constants, an independent H2 gate, exact minimal cut-sets, and eight corrected overclaims.
- **Opening exploited:** the six-report seed corpus (moving-coboundary CFN, weighted forcing/autonomy, moving-coboundary characterization, two-scale lock removal, sharp heterogeneity, scalar reduction), the E/mass-gap/H2 three-gate interface and exact E constants, the M=20 row-sum transfer, the Wall-I/II existence interface, the prior consumer contract, and the scout errata register. The prior contract left an unreported draft with three failing checks and did not propagate the M=20 currency, `C_avg` polylog factor, raw-lock clause, or the E-side constant corrections.
- **Ledger item moved:** **C12-L8** moves to a decided conditional consumer-interface verdict (typed AND-OR graph, exact minimal bundles/cut-set, consumer-ready E/mass-gap/H2 statements and constants, zero C12-only path to any target); **C12-L5** gains eight line-locked overclaim/constant corrections for the exported package. Actual-Wilson ledger items remain `OPEN`.

---

## 0. Delivered results (one screen)

1. **Consumer graph and exact cut-set.** A 31-node AND-OR graph with 8 C12 source nodes, 13 OPEN leaves, and 10 consumer/conditional nodes. It is acyclic (Kahn order 31/31), every conditional/OPEN node has at least one OPEN ancestor, and no C12-only assignment satisfies any output or target. Minimal bundles: `OUT_CFN_MOVING`/`OUT_T0_AVG` = 5 leaves `{UP_READINGS, UP_O4C_LOC2, UP_L1_ONESTEP, UP_L2_CONTRACTION, UP_HET}`; `OUT_T1`/`OUT_T2` = that set plus `UP_BEFF_LE`/`UP_BEFF_EQ` (6); `OUT_T3` = T2 bundle plus `{UP_RAW_LOCK, UP_TRANSIENT}` (8); `CON_EXIST_SHOOTING` = two 7-leaf bundles (T1 or T2 branch plus `UP_PRINT`); `AW_MASSGAP_COND`/`AW_MASSGAP_TARGET` = those plus `{E_GATE, UV_OS}` (9 each); `E_TARGET = {E_GATE}`; `H2_TARGET = {H2_GATE}`.
2. **Consumer-ready E statements.** C12-E-1..C12-E-4 below are `PROVED-CONDITIONAL` on the named open leaves and are not actual-Wilson theorems. Canonical residual exponent is `M=20`; use `C_v^(20)`, `C_h^(20)`, and the M=20 thresholds below. M=32 remains a valid fallback only with all M=32 constants.
3. **Mass gap.** `AW_MASSGAP_TARGET` factors as `CON_EXIST_SHOOTING` AND `E_GATE` AND `UV_OS`; C12 reaches it only through the conditional exact-shooting existence branch (T1 or T2, plus print lock), never through `E_GATE`, `UV_OS`, or a gap bound. `E-GATE => gap` has exact constants `C_* = 1708/25`, `q = 3416/3425`, `1-q = 9/3425`, and gap floor `ell0^{-1} log(3425/3416) = 0.0026311957.../ell0`; the one-cutoff split is `3/274 + 1/274 = 2/137`. The spectator class `D_N = 15 log g` (`g=2`: `15 log 2 = 10.3972... > 2/137` by >700x) shows C12/C11-style bulk outputs do not imply E.
4. **H2.** `H2_TARGET` depends only on `H2_GATE`; C12 has zero edge in either direction. The exact finite-torus criterion is `C_A^{-1}P + C_B^{-1}T_c <= L'` with feasible boundary `C_A >= C_A^{min} = 1/lambda_perp`, `C_B >= C_B^{min}(C_A) = lambda_max(S_H(alpha)^{-1/2} T_c S_H(alpha)^{-1/2})`, `alpha = 1/C_A`, `S_H(alpha) = L'_{HH} - L'_{HV}(L'_{VV} - alpha I)^{-1} L'_{VH}`; along a tower require `sup_j C_A^{min,(j)} < infinity` and `sum_j log^+ C_{B,j}^{min} < infinity`.
5. **Reproducible checks.** `checks.py` (pure stdlib: `fractions`, `decimal`, `math`, `json`, `itertools`, `os`) passes **112 / 0** checks; it recomputes every exported constant/errata, verifies the graph/minimal bundles/deletion cuts, repairs the three draft test-logic failures, and line-locks each source correction.

---

## 1. Opening exploited -> result -> ledger change

**Opening.** The seed corpus established exact abstract/model-class theorems and model-class separators, and the interface reports supplied the E/mass-gap/H2 gates. The prior consumer contract stated T1/T2/T3 and an 8-leaf cut-set, but it carried M=32 as the Smith route, an uncorrected `C_avg`, an incomplete literal-`(E1)` iff clause, misattributed Gaussian constants, and `B_eff = c_2(R_*^G)` under non-stationary clauses. Its successor draft (contract + 77 checks) was never written up and had three failing checks. A row-sum transfer and scout register then established M=20 as canonical and listed several currency corrections that no B2 contract had yet propagated with a passing check suite.

**Result.** A clean, public-safe B2 consumer contract with an acyclic AND-OR graph, exact minimal bundles/cut-set, corrected consumer-ready theorem blocks for E/mass gap/H2, eight numbered overclaim corrections with exact arithmetic and line locks, and a 112/0 check suite.

**Ledger status change.** C12-L8 gains a decided conditional consumer-interface verdict (graph + exact cut-set + E/mass-gap/H2 statements/constants); C12-L5 gains the eight corrections E-B2-1..E-B2-8; all actual-Wilson targets remain `OPEN`.

---

## 2. Constants

### 2.1 Dictionary (exact identities and decimal brackets; checked in S0)

```
c_G = 11/(3*pi^2) = 0.3715110066885718...      c_* = 17/(3*pi^4) = 0.0581738994432112...
gamma_2 = c_*/c_G^2 = 51/121                    B_L/A_L = c_*/c_G = 17/(11*pi^2) = 0.1565872838108856...
A_L = c_G log L,   B_L = c_* log L
L=3:  A_L=0.408146557323525...,  B_L=0.063910560808054...
L=13: A_L=0.952906917895741...,  B_L=0.149213105997897...
```
Exact rational identities: `8 beta_0 = 11/3`, `32 beta_1 = 17/3` (`beta_0=11/24`, `beta_1=17/96`), `beta_1/(2 beta_0^2) = 51/121`. The stale public ratio `17/(22*pi^2)` is exactly factor 2 below `17/(11*pi^2)`.

### 2.2 Moving-CFN remainder constants (three valid explicit versions; not interchangeable)

For `v_k = u_k + alpha_k + a_k(delta_k)/u_k` (two-scale) or `v_k = u_k + a_k(delta_k)/u_k` (stationary leading lock):
```
v_{k+1} = v_k - A - B/v_k + e_k,    |e_k| <= C_v v_k^{-2}(1+log v_k)^M.
```
- **Improved explicit constant (valid under its own margin; improved, not proven optimal):**
  `C_v = (16/9)[2^M(C_r+2C_theta) + 3A(|B|+C_c+C_a) + (4/3)|B|C_a]` for `U_* >= max(3A,4C_a,1)` and step margin `A - C_c/U_* - C_r U_*^{-2}(1+log U_*)^M >= A/2`; `C_theta = L_a C_psi`. At the normalized test tuple `(A,B,C_c,C_a,M)=(2/5,1/16,13/80,1/10,0)` with `C_r=C_theta=0`, it equals `478/675 < 317/100`.
- **Normalization-free moving-CFN constant:** `C_v = 4[6A(|B|+C_c+C_a) + 2|B|C_a + 2^M(C_r+4C_theta)]`, valid for `U_* >= max(4,3A,4C_a)`.
- **Two-scale lock-free constant:** `C_v = 4[2|B|(K+Delta) + 2K(C_a+C_c) + 2^M(C_r+2C_theta)]`, `K = A + 2E + C_c + C_r U_*^{-2}(1+log U_*)^M`, `Delta = E + C_a`, with Smith cumulative primitive `|alpha_k| <= E`.
- **M currency:** `M(a) = 4a + 2 + 6 = 4a + 8`. Row-sum `a = 3` gives canonical **M = 20**; crude `a = 6` gives fallback M = 32. Exact difference `C_v^(32) - C_v^(20) = 4(2^32 - 2^20)(C_r + 4C_theta) > 0` when `C_r + 4C_theta > 0`.
- **Averaged bound (corrected):** `|sum_{j<N}(c_j(delta_j)-B)/u_j| <= C_avg^corr/U_*`,
  `C_avg^corr = 3C_a + C_theta(2/A_L + 1/U_*) P_M(1+log U_*)`, `P_M(t) = sum_{k=0}^M (M!/k!) t^k`.
  The inherited `C_avg = 3C_a + 2C_theta/A_L` is valid only for M=0 (e.g. the automatic state coboundary with `C_theta = L_A C_psi`).
- **Pinning constant:** `P = exp(B/(U_* h) + B/A^2)`; at `U_* = 5, h = 50`: `P(3) = 1.468013596850379...`, `P(13) = 1.17930201314819...`.
- **Transient/saturated models:** saturated block map `c_{2,k}=B_L-2^{1-k}` has sum `4(1-2^{-N}) < 4`, averaged sharp `4/h`, minimax `1` (at `B_L-1`, including the `k -> infinity` limit); fixed-theta Gaussian `c_{2,k}=B_L-2^{-(k+2)}` has sum `(1/2)(1-2^{-N}) < 1/2`, minimax `1/8` (at `B_L-1/8`), max deviation from `B_L` `1/4`, averaged `1/(2h)`. These two models must not be mixed.
- **Transient layer:** `k_*(u_0) = max(0, ceil([log(C_{a,1}u_0) - log C_r - M log(1+log U_*)]/|log rho|))`, `C_{a,1} = ||ell||r/(1-rho) + ||Q||r^2/(1-rho^2)`. At `M=32,u_0=200` and at `M=20,u_0=200`, `k_* = 0`; the prose value 55 is an inherited erratum.
- **Route thresholds (`NUMERICAL` root values; not Wilson dynamical bounds):** T1: `log10 U_* = 29.793447` (M=32,L=13), `30.032242` (M=32,L=3), `16.123753` (M=20,L=13), `16.372672` (M=20,L=3); T5: `70.895591` (M=32), `39.207346` (M=20); barrier `h_min = 1467` at M=2,L=13 (`S_lo(1466)=0.25007386>1/4>S_hi(1467)=0.24997155`).

### 2.3 E and H2 constants (deterministic interface; S0)

```
C_* = 1708/25,   D_* = 2/137,   q = C_* D_* = 3416/3425 < 1,   1-q = 9/3425,
C_*^{-1} = 25/1708,   q/C_* = 2/137 = 0.014598540...,
3/274 + 1/274 = 2/137,   log(3425/3416) = 0.002631195787...,
15 log 2 = 10.397207708... > 2/137 (factor >700).
H2 sample: lambda_perp = 2, C_A^{min} = 1/2, S_H(1/4) = 31/7, C_B^{min} = 21/31.
```

---

## 3. Consumer-ready theorem statements

All statements in this section are **`PROVED-CONDITIONAL`** and apply to actual 4D SU(2) Wilson theory only if every named open input is supplied. None is an unconditional actual-Wilson theorem.

### 3.1 C12-E-1 - Conditional forward containment (T1)

**Hypotheses.** `G=SU(2)`, fixed odd block factor `L >= 13` (L=3 illustrative), `u_k = g_k^{-2} = beta_W`, `u_{k+1}=u_k-beta^B_{k+1}`. Assume:
1. named print/reading inputs: line-level print verification `(UP_PRINT)` of `(B1)-(B3)(d)`, `(B5')`, `(F1-lin)`, `(CH2)`, `(OC)`, Prop. 4.15/Thm 4.24/Lemmas 3.3-3.5, plus composite readings and `E`-norm embedding on `R_*^G + B_r` `(UP_READINGS)`;
2. uniform-in-`R` `(O4a)`, `(O4b+)`, `(O4c)/(LOC2*)` row-sum package `(W),(H),(A),(TL)`, `a=3` `(UP_O4C_LOC2)`;
3. actual-Wilson one-step expansion `(UP_L1_ONESTEP)`: `beta^B_{k+1} = b_k + c_k(delta_k)/u_k + r_k`, `c_k(delta)=c_k(0)+ell_k(delta)+Q_k(delta,delta)`, uniform bounds, `|r_k| <= C_r u_k^{-2}(1+log u_k)^M`, canonical M=20 (or M=32 fallback with matching constants);
4. tail dynamics `(UP_L2_CONTRACTION)`: `delta_0 = R_0 - R_*^G in B_r`, `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `F_k(0)=0`, `Lip(F_k) <= rho < 1` in a fixed Banach norm, `sup ||Psi_k|| <= C_psi/u_k`, tube closure `rho r + C_psi/U_* <= r`;
5. a heterogeneity clause `(UP_HET)`: exact `(SI+)`, tube-uniform `(SI+)_as^M`, bounded un-normalized moving coboundary `(MC)`, or coarse weighted summability/coupling-rate class for T1/T2/AVG only;
6. leading cumulative bound `(L0*)` from Smith's theorem `|sum_{j<n}(b_j-A_L)| <= E < infinity` (automatic from the named readings; replaces the raw lock `b_k == A_L`); `B_1` is the unique bounded-partial-sum mean of `b_k^0 = c_k^0(0)`;
7. coefficient comparison `(UP_BEFF_LE)`: `B_1 <= B_L`.

**Conclusion.** There exist fixed `r,U_*,rho,C_r,C_psi`, bounded `ell,Q`, and an additive primitive bound `E` such that for every admitted history with `u_k >= U_*` and two-loop-tuned initial data `v_0 = Phi_{B_L}^{-1}(Phi_{B_L}(h)+N)` in `v_k = u_k + alpha_k + a_k(delta_k)/u_k` (`|alpha_k| <= E`), one has `u_k >= U_*` for all `0 <= k <= N` and
```
u_N >= h - C_h^dagger - E - C_a/h      uniformly in N.
```
The terminal shift is enlarged additively by `E`; `B_1` is unchanged. **Not implied:** T2, `(E1)`, T3, actual `B_1 <= B_L`, existence, or any Wall-I/Wall-II statement.

### 3.2 C12-E-2 - Conditional two-sided normal-form window (T2)

Under the C12-E-1 package with coefficient match `(UP_BEFF_EQ)` `B_1 = B_L`, in the normal-form coordinate `v`,
```
|v_N - h| <= 2 A_L Delta(h),     |u_N - h| <= 2 A_L Delta(h) + E + C_a/h,
```
independent of `N`, `k`, torus, and tube history (drop `E` in the stationary lock case). **Not implied:** literal pointwise `(E1)` in the physical coordinate `u`, or the transient clause; T2 is a statement in `v`.

### 3.3 C12-E-3 - Literal pointwise `(E1)` iff raw lock AND transient centering

Under the lock-free package of C12-E-2 with `B_1 = B_L = B`, literal fixed-`B` pointwise `(E1)` in physical `u`,
```
beta^B_{k+1} = A_L + B_L/u_k + r_k,    |r_k| <= C_* u_k^{-2}(1+log u_k)^M,
```
holds for all admitted histories **if and only if both**:
```
(UP_RAW_LOCK)   b_k == A_L   (raw leading lock, eta_k == 0);
(T_center)      c_k(F^k delta_0) == B_1   for every fixed k >= 0
                (sufficient: centered delta_0 = 0 or vanishing orbit feedback).
```
Without `(T_center)`, T2 still holds in `v` but literal pointwise `(E1)` fails for every fixed `B`; without the raw lock the nonzero leading residual `eta_k = b_k - A_L` is `O(1)` and cannot be absorbed. Model-class witnesses: saturated block map `(SI+)`, `B_eff = B_L`, `c_{2,k}=B_L-2^{1-k}`, `inf_B sup_k |c_{2,k}-B|=1`; fixed-theta Gaussian `c_{2,k}=B_L-2^{-(k+2)}`, minimax `1/8`, failing at `k=0` with `log10` residual ratio `23.7468` at `u=10^100, M=32` (`52.1160` at M=20). **Consumer rule:** never infer `(E1)` from T1/T2 or from `(SI+)+B_eff=B_L` alone.

### 3.4 C12-E-4 - Averaged bound (corrected constant)

Under C12-E-1 with `(MC)`, `C_theta = L_a C_psi`, and `|theta_j| <= C_theta u_j^{-1}(1+log u_j)^M`,
```
|sum_{j<N}(c_j(delta_j)-B_1)/u_j| <= C_avg^corr/U_*,
C_avg^corr = 3C_a + C_theta(2/A_L + 1/U_*) P_M(1+log U_*),   P_M(t) = sum_{k=0}^M (M!/k!) t^k.
```
This is a history-averaged statement only; it gives no pointwise coefficient value and no proof of `B_1 <= B_L` or `B_1 = B_L`. The Abel bounded-primitive bound `2M/h` and the saturated sharp `4/h` are unaffected (M does not appear).

### 3.5 C12-MG-0 - Mass-gap factorization and no-shortcut statement

`AW_MASSGAP_TARGET` is reached only via `AW_MASSGAP_COND`, whose rules are:
```
AW_MASSGAP_COND    <=  CON_EXIST_SHOOTING  AND  E_GATE  AND  UV_OS
CON_EXIST_SHOOTING <=  (OUT_T1 AND UP_PRINT)  OR  (OUT_T2 AND UP_PRINT)
```
Hence the exact minimal gap bundles are the two 9-leaf sets `B_LE = CFN_LEAVES U {UP_PRINT, UP_BEFF_LE, E_GATE, UV_OS}` and `B_EQ = CFN_LEAVES U {UP_PRINT, UP_BEFF_EQ, E_GATE, UV_OS}`. No C12-only assignment satisfies `AW_MASSGAP_TARGET`; deleting `E_GATE` or `UV_OS` disconnects it; deleting `UP_RAW_LOCK` does not disconnect it (raw lock is needed only for T3).

**E-GATE -> gap (`PROVED` deterministic chain; `E_GATE` `OPEN` for actual Wilson).** Fix `L >= 13`, `ell0 in 2 M_B N`, `K >= 1`, `h >= e^20`, and assume `D_N(h;ell0) <= 2/137` for all `N >= K`. With `C_* = 1708/25`:
```
q = C_* (2/137) = 3416/3425 < 1,   1-q = 9/3425,
delta_0 <= q/C_* = 2/137 = 0.01459854...,   delta_{j+1} <= C_* delta_j^2,   0 < delta_j <= C_*^{-1} q^{2^j},
gap(H_{T^(j)}) >= ell0^{-1} log(1/q) = ell0^{-1} log(3425/3416) = 0.0026311957.../ell0.
```
Equivalently verify the one-cutoff split `D_K <= 3/274` and `C_B exp(-dK) <= 1/274`. The spectator class `Z_N(S)=g exp((S/a_N)^4 f_N(S))` gives `D_N = 15 log g` (`g=2`: `10.3972... > 2/137`), proving no C11/C12-style bulk output implies `E_GATE`. `E_GATE` is independent of C12: `E_TARGET` has minimal bundle `{E_GATE}` and zero C12 base ancestry.

### 3.6 C12-H2-0 - H2 independence and exact gate

`H2_TARGET` has minimal bundle `{H2_GATE}` and zero C12 base ancestry; no C12 node reaches H2 and H2 reaches no C12 node. On the fine/coarse torus pair, H2 with constants `(C_A,C_B)` is `C_A^{-1}P + C_B^{-1}T_c <= L'` (all real gauge-invariant `f`). With `H'=Ran U + V`, `lambda_perp = lambda_min(L'|_V)`, `alpha = 1/C_A in (0,lambda_perp)`:
```
C_A >= C_A^{min} = 1/lambda_perp,
S_H(alpha) = L'_{HH} - L'_{HV}(L'_{VV} - alpha I)^{-1} L'_{VH},
C_B >= C_B^{min}(C_A) = lambda_max(S_H(alpha)^{-1/2} T_c S_H(alpha)^{-1/2}).
```
Along a dyadic tower require `sup_j C_A^{min,(j)} < infinity` and `sum_j log^+ C_{B,j}^{min} < infinity`. Sample `lambda_perp=2, C_A^{min}=1/2, S_H(1/4)=31/7, C_B^{min}=21/31`. **Minimal missing input:** torus-uniform `lambda_perp^{(j)} >= lambda_0 > 0` and summable `log^+ C_{B,j}^{min}` for actual Wilson.

### 3.7 Exact OPEN cut-set leaves (13)

| Leaf | Missing hypothesis (exact content) |
|---|---|
| `UP_PRINT` | Line-level print verification of `(B1)-(B3)(d),(B5'),(F1-lin),(CH2),(OC)`, Prop. 4.15/Thm 4.24/Lemmas 3.3-3.5 |
| `UP_READINGS` | Composite named Smith/Balaban readings and `E`-norm embedding on `R_*^G + B_r` |
| `UP_O4C_LOC2` | Uniform-in-`R` `(O4a),(O4b+)`, row-sum `(O4c)/(LOC2*)` readings `(W),(H),(A),(TL)`, `a=3` -> M=20 |
| `UP_L1_ONESTEP` | Actual-Wilson one-step expansion with `|r_k| <= C_r u_k^{-2}(1+log u_k)^M`, M=20 canonical (M=32 fallback) |
| `UP_L2_CONTRACTION` | Actual-Wilson tail dynamics: fixed-Banach contraction `Lip(F_k) <= rho < 1`, `||Psi_k|| <= C_psi/u_k`, tube closure, `delta_0 in B_r` |
| `UP_HET` | Actual-Wilson heterogeneity: `(SI+)`, tube-uniform `(SI+)_as^M`, bounded un-normalized moving coboundary, or coarse weighted summability for T1/T2/AVG |
| `UP_RAW_LOCK` | Actual-Wilson raw leading lock `b_k == A_L` (needed only for T3) |
| `UP_BEFF_LE` | Actual-Wilson `B_1 <= B_L` (T1 branch) |
| `UP_BEFF_EQ` | Actual-Wilson `B_1 == B_L` (T2 branch) |
| `UP_TRANSIENT` | Actual-Wilson `c_k(F^k delta_0) == B_1` for all `k >= 0`, or centered `delta_0 = 0` |
| `E_GATE` | Smith `E`: `|D_N(h;ell0)| <= 2/137` for all `N >= K` at fixed `ell0` (two-sided; one-sided `D_inf < 2/137` insufficient) |
| `UV_OS` | UV/OS transfer and constructive continuum existence (includes OPE/Ward/reconstruction locks) |
| `H2_GATE` | Torus-uniform `lambda_perp >= lambda_0 > 0` and summable `log^+ C_B^{min}` (or equivalent `C_A,C_B` certificate) |

---

## 4. Overclaim and errata corrections

| ID | Source (line locks) | Defect | Corrected consumer statement | Label |
|---|---|---|---|---|
| E-B2-1 | I4 lines 7, 70, 133; I1 line 92 | `C_avg = 3C_a + 2C_theta/A_L` omits the polylog factor for M>=1 | `C_avg^corr = 3C_a + C_theta(2/A_L + 1/U_*) P_M(1+log U_*)`, `P_M(t)=sum_{k=0}^M (M!/k!) t^k`; old form valid only M=0. Exact identity `P_M'(t)-P_M(t)=-t^M` (`d/du[P_M(1+log u)/u]=-u^{-2}(1+log u)^M`); explicit M=2 orbit gives `S=0.363686` vs old bound `0.02` (>18x), corrected bound `0.897028`. At M=32, `U_*=10^29.793447`, `log10 P_32 = 59.2224` and `P_32/2 = 8.344e58`. | `PROVED` algebra + `COUNTEREXAMPLE` model class |
| E-B2-2 | I4 line 114; S4 line 115 | C12-E-3 stated literal `(E1)` iff `(T_center)` under the lock-free C12-E-2 package | Also require raw lock `b_k == A_L`; literal `(E1)` iff raw lock AND `c_k(F^k delta_0)=B_1`. Lock-free T1/T2 still hold; raw lock remains necessary only for raw pointwise `(E1)`. | `PROVED` / `ERRATUM` |
| E-B2-3 | I4 lines 126, 213; S3 lines 21, 90; S6 lines 53, 66 | Fixed-theta Gaussian residual attributed as `24.65` | Fixed-theta Gaussian `k=0` ratio `log10 = 23.7468` (M=32), `52.1160` (M=20); `24.6499` is the saturated block-map value (gap 2). | `PROVED` exact arithmetic |
| E-B2-4 | I4 lines 72, 213 | Fixed-theta Gaussian "minimax radius 1/4" | `inf_B sup_k |c_{2,k}-B| = 1/8` at `B = B_L-1/8` (including the `k -> infinity` limit 0); `1/4` is only `max_k |c_{2,k}-B_L|`. Saturated block-map minimax remains `1`. | `PROVED` exact arithmetic |
| E-B2-5 | I4 lines 15, 86; I2 line 99; I3 line 29 | M=32 treated as canonical Smith route; mixed constants | Row-sum `a=3` gives `M(a)=4a+8=20` canonical: use `C_v^(20)`, `C_h^(20)`, `T1(20,L=13)=10^16.123753`, `T1(20,L=3)=10^16.372672`, `T5(20)=10^39.207346`. M=32 only non-row-sum/no-`N_b` fallback with matching constants. | `PROVED` / `ERRATUM` |
| E-B2-6 | I4 lines 88-92; S5 lines 48-53 | `B_eff = c_2(R_*^G)` used under general moving-coboundary clause where no stationary `c_2` exists | Use `B_1` (unique bounded-partial-sum mean of `b_k = c_k(0)`) generally; `B_eff = c_2(R_*^G) = B_1` only in stationary `(H0)/(H1)` regimes. | `PROVED` / `ERRATUM` |
| E-B2-7 | I4 line 21; I1 line 17 | "Mass gap has 0 incoming edges" can be read as C12 irrelevant to conditional gap route | No C12-only implication to E/H2/mass gap; C12 T1/T2 feed conditional exact-shooting existence. Gap target = `CON_EXIST_SHOOTING AND E_GATE AND UV_OS`, with `E_GATE` and `UV_OS` independent necessary leaves in every gap bundle. | `PROVED` graph |
| E-B2-8 | I2 line 48 | `delta_0 <= q/C_* = ... = 0.014560...` decimal misprint | `q/C_* = (3416/3425)/(1708/25) = 2/137 = 0.014598540...` exactly. | `PROVED` exact arithmetic |

**Draft check-suite repair (not a mathematical erratum).** A prior unreported draft check suite ended at `PASS=74 FAIL=3 TOTAL=77` with failures at lines 50, 59, 65: (i) `gap_bundles_exact` compared an unordered bundle collection to an ordered list; (ii) `no_c12_leaf_in_E_H2` counted the independent gate leaves `E_GATE`/`H2_GATE` as C12 leaves instead of the `UP_*` leaves; (iii) `all_open_needed_minimal_gap` conjoined `satisfiable_without({"UP_PRINT"})` with its negation. All three predicates are re-evaluated on corrected logic in S6 and pass, with the full corrected suite at **112 PASS / 0 FAIL**.

**Scope corrections already enforced in the statements above.** T3 cannot be inferred from T2 or `(SI+)+B_eff=B_L`; `(SI)` alone, pointwise-at-origin `O(1/u)`, and step-index convergence are insufficient; saturated/alternating/block-drift/slow-forcing/Gaussian examples are model-class counterexamples only; thresholds are `NUMERICAL` envelope roots, not Wilson bounds; external credits supply no actual-Wilson input.

**Source tags used in the errata table (internal references verified by `checks.py` S6).** S1-S6 are the six seed synthesis reports (S1 moving-CFN synthesis; S2 weighted forcing/autonomy; S3 moving-coboundary characterization; S4 two-scale lock removal; S5 sharp heterogeneity hierarchy/consumer DAG; S6 scalar reduction). I1 is the Wall-I/Wall-II existence interface; I2 the E/mass-gap/H2 three-gate interface; I3 the M=20 transfer report; I4 the prior B2 consumer contract. The line numbers are line-locked against those frozen reports and the unreported draft log.

---

## 5. Checks and reproducibility

From the slot directory: `python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic; reads fixed source files only for line-locked S6 audits; writes `contracts.json`). Output ends `SUMMARY PASS=112 FAIL=0 TOTAL=112`.

- **S0 (27 checks):** exact dictionary, `gamma_2=51/121`, `B_L/A_L=17/(11*pi^2)` and stale factor-2 ratio, `A_L/B_L` brackets at L=3,13, improved `C_v=478/675<317/100`, `C_v^(32)-C_v^(20)` exact difference, `M(a)=4a+8`, pinning `P(3),P(13)`, E constants (`q=3416/3425`, `1-q=9/3425`, `3/274+1/274=2/137`, `q/C_*=2/137`, `log(3425/3416)` bracket, spectator `15 log 2`), H2 sample algebra.
- **S1 (2 checks):** exact rational stationary and two-scale moving-CFN residual identities on three signed tuples each.
- **S2 (10 checks):** M=20/M=32 T1 and T5 root brackets (both L=3,13 for T1), strict decrease with M, barrier `h_min=1467` (`S_lo(1466)>1/4>S_hi(1467)`).
- **S3 (13 checks):** Gaussian/saturated/alternating residual ratios and `24.65` attribution; exact partial sums `4(1-2^{-N})<4` and `(1/2)(1-2^{-N})<1/2`; minimax radii `1/8` (Gaussian), `1` (saturated), `1/4` (alternating); `k_*=0` at M=20 and M=32.
- **S4 (6 checks):** `P_M'(t)-P_M(t)=-t^M` exact for M=0..8; `log10 P_32=59.2224`, `P_32/2>10^58`; admissible M=2 orbit `S=0.363686` (900 steps) violates old bound by 18.18x and obeys corrected bound `0.897028`.
- **S5 (31 checks):** graph edges valid, acyclicity (31/31), zero C12-only closure, exact minimal bundles for all 10 consumer nodes, common-leaf and branch deletion cuts, raw lock not needed for gap but required for T3, H2-GATE not on gap route, label gate, OPEN ancestry, E/H2 zero C12 base ancestry.
- **S6 (23 checks):** 18 line-locked source predicates for E-B2-1..E-B2-8, the saturated `24.65` attribution lock, three repaired draft predicates, and the scope target-label gate.

---

## 6. Limits, consumer prohibitions, and credits

1. **No actual-Wilson promotion.** Every actual 4D SU(2) Wilson target in this campaign - `(SI+)`, bounded moving coboundary, actual scalar sequence `b_k = c_{2,k}(R_*^G)`, `B_1 <= B_L`/`B_1 = B_L`, transient orbit constancy, literal L10/`(E1)`, `(L10-NF)`, Smith `E`, H2, UV transfer, mass gap, the Clay problem - remains `OPEN`. Only abstract difference-equation/algebra theorems, exact arithmetic, line-locked source corrections, and model-class counterexamples are unconditional.
2. **E consumers** may cite only C12-E-1..C12-E-4 with all cut-set leaves named; do not cite C12 as proving E, existence, or any mass-gap/H2 input.
3. **Mass-gap consumers** must carry `E_GATE` and `UV_OS` independently in addition to the conditional existence branch; **H2 consumers** must carry `H2_GATE`; no C12 result supplies either gate.
4. **Model-class witnesses** are not 4D Wilson counterexamples, and **numerical thresholds** are not certified Wilson bounds.
5. **Credits (inherited; none closes any target):** Smith Zenodo `24094979` (CC-BY-4.0; unrefereed; Hypothesis 10.16 open); Balaban RG papers; `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit or mass gap); Shoal issues #8/#11 (verification context); Alpoge-Sussman (no licence; cite only); da Silva Jr Zenodo `25508176` (MIT); lower-dimensional comparators as listed in the seed corpus. No unlicensed material was copied; no external source supplies an actual-Wilson L10, `(SI+)`, `B_eff`, mass-gap, E, or H2 input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
