# Boundary-case and counterexample audit of the step-homogeneity/sign/normalization errata and minimal local lemmas

## Integrator card

- **Exact claims / labels.**
  1. **Normalization repair certified and sharp (`PROVED`, abstract/model class):** the `a_k(0)=0` normalization is inconsistent with the alternating exact coboundary (`a_odd(0)=-1/4`, minimax gap `1/4`), while replacing it by `sup_k sup|a_k|<=C_a<|inf` makes the moving CFN theorem valid. The boundedness of `a_k` itself is sharp: an unbounded sublinear primitive `a_k(delta)=floor(sqrt(k))` with exact scalar coboundary `c_k(delta)-B=alpha_{k+1}-alpha_k` breaks any uniform `C_v` at terminal step (`e_N~alpha_N A/h^2`, exact rational example `e_N>1298*C_v/v_N^2` for `C_v=50`, `N=10^6`).
  2. **Sign/index erratum confirmed (`PROVED`, exact algebra):** the exact moving residual identity is `e_k=-r_k+theta_k/u_{k+1}+(c_k+a_k-B)beta_{k+1}/(u_k u_{k+1})-B a_k/(u_k^2 v_k)`. The printed earlier report (3.1) expression differs from the exact identity by exactly `2r_k` (all index/cross-term differences cancel identically), so the erratum is sign-only and bounds are unchanged. Positive step-index forcing enters as `-eps_k/u_k` (drift direction unchanged in absolute value).
  3. **`o(N)` uniqueness boundary (`PROVED` asymptotic / `NUMERICAL` threshold):** the error is non-summable but `o(N)`; at `M=32` the effective dominance threshold is `N ~ 10^{73.55}` (`z=(M+1)ln z`, `z=169.36`), so `error/N ~ 10^{30.11}` at `N=10^6` and `<1` only beyond that astronomical depth. Vanishing of `theta` is essential: if `|theta_k|<=C_theta` (constant) replaced the `u^{-1}(1+log u)^M` bound, any `B` would solve `c=0, a=0, theta=B`.
  4. **Lock-free / rate frontiers confirmed at equality (`PROVED` algebra / `NUMERICAL`):** two-scale identity (2.2) exact on signed rational tuples; `b_k=A_L+eta_k` with `eta_k=(-1)^k/10` has bounded primitive but fails raw `(E1)` at fixed step (log10 residual ratio `23.35` at `u=10^100, M=32`); rate threshold `alpha=1,beta=32` is exactly absorbed, `alpha=1,beta=33` fails by `1+ln u=231.26`; `alpha=1/2,beta=0` passes at `u=10^100` (log10 ratio `-25.65`) but fails beyond `log10 u=165.12`; step-index `2^{-10}` fails with log10 ratio `21.34`. `C_v` variants exact: `478/675 < 317/100`.
  5. **Transient/saturated boundary (`PROVED` model class / `NUMERICAL`):** block model gives `c_{2,k}=B_L-2^{1-k}`, sum `4(1-2^{-N})<4`, minimax `1`; Gaussian model gives `c_{2,k}=B_L-2^{-(k+2)}`, sum `1/2`; generalized linear stationary saturated model `c_2(R)=B_L+gamma(R-R_*)`, `delta_{k+1}=delta_k/2`, has transient sum `2|gamma delta_0|` arbitrarily large. Hence `2^{1-k}` and `4/h` are sharp for the normalized block model only, **not universal** across saturated models. `k_*=0` at `M=32,u_0=200` is robust for normalized constants (`C_{a,1}u_0/C_r <= (1+ln U_*)^32`; with `U_*=2` this allows `C_{a,1}/C_r <= 10^{5.02}`), while `M=0` gives `k_*>0` (51-55 depending on `rho`).
     - **Erratum (non-load-bearing, arithmetic):** the finite-prefix minimax of `{2,1,1/2}` is `3/4`, not `1/2`; `1/2` is the `k<=1` prefix (`{2,1}`).
     - **Barrier boundary:** `h_min=1467` is certified independently. Tighter certified brackets are `S(1466) in [0.2500801,0.2500996]` and `S(1467) in [0.2499459,0.2499653]`; the quoted `S_lo(1466)=0.25007386` and `S_hi(1467)=0.24997155` are valid conservative bracket endpoints, not point values.
  6. **Minimal-lemma boundary findings (`ERRATUM`/`COUNTEREXAMPLE` model class; `CLARIFICATION`):**
     - **Transient clause in `L_min^red` is under-stated.** The printed clause `delta_0=0 or c_2^0(R_*^G-L^k R_*^G)=B_1` is the pure-Wilson/linear specialization and does not cover arbitrary admitted `delta_0 in B_r`. Sharp counterexample: `R_*=0`, `F(delta)=delta/2`, `c_2^0(R)=R`, `B_1=0`; the printed clause holds identically, yet for admitted `delta_0=1` the orbit has `c_k(delta_k)=2^{-k} != 0` and raw `(E1)` fails (log10 residual ratio `24.05` at `k=1,u=10^100,M=32`). Corrected clause: `delta_0=0 or c_2^0(R_*^G+F^{circ k}delta_0)=B_1` for the actual `delta_0` (with `F_k` time-dependent: `c_k^0(F_{k-1}circ...circ F_0 delta_0)=B_1`).
     - **Jordan-tail drop-`(L2)` witness only proves dimension-uniform blow-up, not fixed-`M` failure.** For `F=[[1/2,1],[0,1/2]]`, `Lip(F)=1.2071>1` in Euclidean norm yet `a(delta)=-2 delta_1-4 delta_2` is an exact bounded moving coboundary for `c(delta)=delta_1` (`a(F delta)-a(delta)=c(delta)`), and the CFN error on a 6-step rational orbit is `O(u^{-2})` with `max|e_k|v_k^2=2.51`. The witness proves `C_a` grows like `(1-lambda)^{-M}` (no `M`-uniform constant), not logical failure at fixed `M`. Uniform contraction in a fixed Banach norm remains required for dimension/infinite-dimensional uniformity.
     - **`p>=1` generation threshold sharp:** `p=1/2` residual/target ratio is `10^{14.75}>1` at `u=10^200`, `p=1` is critical and absorbed; domain `R_0 in B_r` vs `delta_0 in B_r` counterexample `R_*=-4/5, R_0=9/10, r=1` confirmed (`|delta_0|=17/10>1`).
     - After replacing the `(T)` clause by its general-orbit form, `L_min++`, `L_min^mov`, `L_min^red` agree; `L_min^mov` (fixed `F`) is the special case `F_k===F`.
- **Scope:** all unconditional results are exact abstract difference-equation/algebra theorems or explicit finite-dimensional/scalar/local-Gaussian model-class counterexamples. **No actual 4D SU(2) Wilson statement is proved or refuted:** literal L10, `(E1)`, `(SI+)`, bounded moving coboundary for actual Wilson, `B_eff<=B_L`/`=B_L`, transient centering, named Smith/Balaban readings, and mass gap remain `OPEN`.
- **Constants:** `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `A_L(13)=0.9529069178957411`, `B_L(13)=0.1492131059978967`; `C_v` normalized test `478/675` vs inherited `317/100`; barrier `h_min=1467`; rate crossover `log10 u=165.12` (`alpha=1/2`); uniqueness threshold `log10 N=73.55` (`M=32`); minimax `1`; finite prefix `k<=2`: `3/4`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (82 PASS / 0 FAIL), `CLAIM.md`.
- **One-line public summary:** Boundary-case audit of the step-homogeneity/sign/normalization errata and minimal local lemmas: exact confirmations, one under-stated transient clause, a scoped Jordan-tail witness, an arithmetic prefix erratum, and sharpness certificates for bounded normalization and model-specific transient constants; actual Wilson status unchanged (OPEN).
- **Opening exploited -> result -> ledger status change:** exploited the report C12 adjudication of C12-L5 (`PROVED/ERRATA`; unified `L_min++`/`L_min^mov`/`L_min^red`) -> produced a reproducible boundary/counterexample audit of every erratum and minimal-lemma clause -> **C12-L5 refined from `PROVED/ERRATA` to `PROVED/ERRATA + boundary addendum`**: 3 corrections (under-stated `(T)` clause in `L_min^red`; Jordan-tail witness scope; finite-prefix minimax arithmetic) and 2 sharpness certificates (bounded `a_k` cannot be relaxed; `4/h`/`2^{1-k}` are model-normalization-specific, not universal). No actual-Wilson item moved.

---

## 1. Opening and source line-lock

The adjudicated C12-L5 package (report C12 `LEDGER.md`/`DOSSIER.md`) records six errata and unifies three minimal local lemmas. The present audit attacks the *repaired* statements at their boundaries and tests whether each necessity/sufficiency clause is correctly scoped. Sources line-locked:

| Item | Source | Adjudicated content | This audit |
|---|---|---|---|
| Normalization `a_k(0)` | earlier report §0.2/§2; earlier report §2.4; earlier report §7.1; earlier report §0/§1 | Replace `a_k(0)=0` by `sup_k|a_k(0)|<=C_a`; alternating witness `a_odd(0)=-1/4` | Confirmed exact; added sharpness: unbounded sublinear `a_k` breaks uniform `C_v` |
| Residual sign | earlier report §3.2 (3.1); earlier report §2 (2.1)/§7.1 | `-r_k+theta_k/u_{k+1}`, bounds unchanged | Confirmed; printed-minus-exact is exactly `2r_k`; index/cross terms cancel exactly |
| Uniqueness | earlier report; earlier report §2.4; earlier report §2 | Error not summable but `o(N)`; `B` still unique | Confirmed; effective depth `~10^{73.55}` at `M=32`; constant `theta` breaks uniqueness |
| One-loop lock | earlier report Thm 1/§5; earlier report Cor. 2.2; earlier report | `b_k=A_L` non-minimal for T1/T2, only raw `(E1)` | Confirmed; exact two-scale identity; raw residual boundary rechecked |
| Barrier/offsets/minimax | earlier report §6; earlier report §7.5; earlier report | `h_min=1467`; `2^{1-k}`, `4/h`; minimax `1`; tube uniformity | Barrier and minimax confirmed; prefix `k<=2` erratum `3/4`; `4/h` and `2^{1-k}` model-specific, not universal |
| `C_v` variants | earlier report §0/§2; earlier report Thm 1 | `478/675 < 317/100`; two-scale valid | Confirmed exact plus boundary log-comparability margin |
| Minimal lemmas | earlier report §0.7; earlier report §5; earlier report §1; earlier report §1 | `L_min++`/`L_min^mov`/`L_min^red`; every clause necessary in model classes | `(T)` under-stated for arbitrary `delta_0`; Jordan witness scoped to dimension uniformity; `p=1` generation critical; domain clause sharp |

All labels below: `PROVED` = exact algebra/asymptotic proof here; `NUMERICAL` = finite Decimal/Fraction display, not gauge evidence; `COUNTEREXAMPLE` = explicit model-class construction only; `ERRATUM`; `CLARIFICATION`; `OPEN`.

---

## 2. Normalization repair: exactness and sharp boundedness

### 2.1 Alternating rescue and impossibility of `a_k(0)=0`

Take `lambda=1/2`, `c_k(delta)=b_k+delta/4` with `b_even=3/10`, `b_odd=4/5`, `B=11/20`, and

```
a_even(delta) = -delta/2,        a_odd(delta) = -1/4 - delta/2.
```

Exact Fraction checks at `delta in {1/7,-3/5,0}` verify `a_{k+1}(lambda delta)-a_k(delta)=c_k(delta)-B` at both parities. `a_odd(0)=-1/4 != 0`. For any real `B`, `max(|3/10-B|,|4/5-B|) >= (4/5-3/10)/2 = 1/4`; hence if `a_k(0)=0` and `F(0)=0`, the coboundary at `delta=0` forces `|b_k-B|<=C_theta u_k^{-1}(1+log u_k)^M -> 0`, impossible. The repair `sup_k|a_k(0)|<=C_a` is therefore necessary and sufficient for the periodic rescue, and Theorem M1's algebra never uses `a_k(0)=0`.

### 2.2 Sharpness: boundedness of `a_k` cannot be weakened to sublinear growth

**Proposition (PROVED, model class).** Fix `A>0,B>=0,h>0`, `F(delta)=delta/2`, `Psi_k=0`, `r_k=0`. Let `alpha_k` be nonnegative with `alpha_0=0`, `alpha_k` nondecreasing and unbounded, `eta_k:=alpha_{k+1}-alpha_k` bounded, and set `a_k(delta)=alpha_k`, `c_k(delta)=B+eta_k`. Then the exact coboundary `a_{k+1}(F delta)-a_k(delta)=c_k(delta)-B` holds and `theta_k=0`, but along a tuned depth-`N` orbit ending at `u_N=h` the CFN error at step `N` is

```
e_N = B(1/v_N - 1/u_{N+1}) + alpha_{N+1}(1/u_{N+1}-1/h),
u_{N+1}=h-A-(B+eta_N)/h,  v_N=h+alpha_N/h,
```

so `e_N ~ alpha_N A/h^2` while the theorem's remainder target at `v_N` is `O(C_v/v_N^2)`; for any fixed `C_v` and unbounded `alpha_N`, the ratio eventually exceeds `C_v`. **Exact certificate:** `alpha_k=floor(sqrt(k))`, `A=1/2`, `B=1/10`, `h=10`, `N=10^6`, `C_v=50`, `M=0` gives `e_N=5.3644`, target `C_v/v_N^2=0.004132`, ratio `1298.2`. Thus `sup_k|a_k|<=C_a` is sharp; even a slowly growing unbounded primitive destroys the uniform-in-depth normal-form constant (and `v_N-u_N=alpha_N/u_N` leaves the fixed tube chart at terminal step).

---

## 3. Residual sign and uniqueness boundary

### 3.1 Exact identity and the `2r_k` discrepancy

With `beta_{k+1}=A+c_k/u_k+r_k`, `u_{k+1}=u_k-beta_{k+1}`, `a_{k+1}=a_k+c_k-B+theta_k`, `v_k=u_k+a_k/u_k`, direct substitution gives

```
e_k := v_{k+1}-v_k+A+B/v_k
    = -r_k + theta_k/u_{k+1} + (c_k+a_k-B) beta_{k+1}/(u_k u_{k+1}) - B a_k/(u_k^2 v_k).
```

Exact Fraction verification on four signed tuple families confirms this identity. For the stationary case `theta_k=Delta a_k` (where `a(δ_{k+1})-a(Fδ_k)=Delta a_k`), earlier report (3.1) prints `r_k+Delta a_k/u_k+a_{k+1}beta/(u_k u_{k+1})-B a_k/(u_k^2 v_k)`. Using `a_{k+1}=a_k+c_k-B+Delta a_k` and `1/u_k-1/u_{k+1}=-beta/(u_k u_{k+1})`, the `Delta a_k` terms cancel identically, so the printed expression minus the exact expression equals exactly `2r_k`; the erratum is precisely a sign slip, all bounds unchanged. The same algebra shows a state-independent defect `eps_k` contributes `-eps_k/u_k` (positive `eps_k` lowers `v`, consistent with `B_eff>B_L` exit).

### 3.2 Uniqueness: non-summable, `o(N)`, and quantitatively invisible

Two bounded moving coboundaries with coefficients `B,B'` give `d_N(0)-d_0(0)=N(B-B')+O(sum_{k<N} u_k^{-1}(1+log u_k)^M)`. Along the exact-shooting band `u_k>=h+A(N-k)/2`, the error is `O((log N)^{M+1})`, not summable. At `M=32` the crossover where the error stops dominating `N` solves `z=(M+1)ln z` (`z=ln N`): `z=169.3561`, `log10 N=73.55`. At `N=10^6`, `error/N~10^{30.11}>>1`; at `N=e^{200}`, `error/N~10^{-12.44}<1`. Thus any finite-depth numerical check below `~10^{73}` cannot certify `B` uniqueness, although the asymptotic `o(N)` proof is valid.

**Sharpness of vanishing `theta`:** if `|theta_k|<=C_theta` were allowed (constant tolerance), then `c_k=0`, `a_k=0`, `theta_k=B` would satisfy the coboundary `a_{k+1}-a_k=c_k-B+theta_k` for every real `B`; uniqueness fails. The `u^{-1}(1+log u)^M -> 0` decay in `theta` is therefore essential.

---

## 4. Lock-free two-scale identity and rate/forcing boundaries

**Two-scale identity:** with `alpha_{k+1}-alpha_k=eta_k`, `b_k=A+eta_k`, `v_k=u_k+alpha_k+a_k/u_k`,

```
e_k = B(1/v_k-1/u_{k+1}) + (a_k+c_k)(1/u_{k+1}-1/u_k) + theta_k/u_{k+1} - r_k,
```

verified exactly on four signed rational tuples. Thus bounded `eta_k` primitive is removed by the straight shift `alpha_k`; `b_k=A_L` is not needed for T1/T2. Raw `(E1)` fails for any fixed nonzero `eta_k` at a fixed step because `|eta_k|u_k/(1+log u_k)^M -> inf`: for `eta_k=(-1)^k/10`, log10 residual ratio is `23.3489` at `u=10^{100},M=32` (`eta=0.05` gives `23.0478`). Harmonic `eta_k=1/(k+1)` has `H_128=5.43315>4` (unbounded primitive).

**Rate frontier:** writing the ratio of `(b_k-B)/u_k` to the target `u_k^{-2}(1+log u_k)^M` as `u^{1-alpha}(1+log u)^{beta-M}`:

- `alpha=1,beta=32`: ratio `=1` exactly (absorbed, `C_r' = C_r + C`).
- `alpha=1,beta=33`: ratio `=1+ln u=231.259` at `u=10^{100}` (fails).
- `alpha=1/2,beta=0`: log10 ratio `= -25.6511` at `u=10^{100}` (passes numerically there) but crossover `z=64 ln z` gives `log10 u=165.12`, and at `u=10^{200}` log10 ratio `=+14.75>0` (fails eventually).
- `alpha=0` step-index `2^{-10}`: log10 ratio `=21.3386` at `u=10^{100},M=32` (fails at every fixed step).

**`C_v` variants:** at `A=2/5, B=1/16, C_c=13/80, C_a=1/10, C_r=C_theta=0, M=0`, the sharpened constant is `C_v=(16/9)[3A(|B|+C_c+C_a)+(4/3)|B|C_a]=478/675` and the inherited constant is `4[6A(|B|+C_c+C_a)+2|B|C_a]=317/100`; exact ordering `478/675<317/100` confirmed. On the boundary `v=3u/4`, `1+ln u <= 2(1+ln v)` holds with minimum margin `0.4246` for `u>=1` (used for the `2^M` log factor).

---

## 5. Transient/saturated boundary

1. **Block model:** `R_{k+1}=R_k/2+1`, `R_0=0`, `R_*=2`, `c_2(R)=B_L-2+R`. Exact `c_{2,k}=B_L-2^{1-k}` (`B_L-2,B_L-1,B_L-1/2,B_L-1/4,...`); exact partial sum `sum_{k<N}2^{1-k}=4(1-2^{-N})<4` (at `N=25`, `4-4/2^25`); `inf_B sup_{k>=0}|c_{2,k}-B|=1` (attained `B=B_L-1`, using `max(|2-c|,|c|)>=1`).
2. **Gaussian model:** fixed `theta=B_L-3/10,N=1/4,s=1/20,R_*=1` gives `c_2(R)=B_L-1/4+R/4`, `R_0=0`, `R_k=1-2^{-k}`, `c_{2,k}=B_L-2^{-(k+2)}`, sum `1/2(1-2^{-N})<1/2`. Both models have exact `(SI+)`, `B_eff=B_L`, and fail raw `(E1)` for every fixed `B`.
3. **Non-universality of `4/h` and `2^{1-k}`:** the generalized stationary linear saturated family `c_2(R)=B_L+gamma(R-R_*)`, `delta_{k+1}=delta_k/2` has `c_{2,k}=B_L+gamma delta_0 2^{-k}` and unweighted transient sum `2|gamma delta_0|`, which is `200` for `gamma=100, delta_0=-1` (arbitrarily large). Thus `4/h` and offset `2^{1-k}` are sharp for the normalized block model only; the Gaussian model has `1/(2h)` and `2^{-(k+2)}`. No universal finite averaged constant holds without normalization of `c_2` and initial gap.
4. **Prefix minimax erratum:** for `{2,1}`, minimax `=1/2`; for `{2,1,1/2}` (prefix `k<=2`), minimax `=(2-1/2)/2=3/4`, not `1/2`. Full `k>=0` minimax remains `1`.
5. **`k_*` boundary:** `k_*(32,200,C_{a,1},C_r,2,0.9)=0`; `k_*(0,...)=51` (positive, consistent with the inherited `M=0` run). At `M=32`, `k_*=0` holds whenever `C_{a,1}u_0/C_r <= (1+ln U_*)^32`; with `U_*=2,u_0=200` this allows `C_{a,1}/C_r <= 10^{5.02}`, far beyond normalized constants.
6. **Barrier:** with `d=A_L(13)/4=0.23822673`, `f(v)=v^{-2}(1+ln v)^2` and `S(h)=f(h/2)+sum_{m>=1}f(h+dm)`, exact partial sums plus integral tail bounds `(1/d) int_x^inf f <= tail <= (1/d) int_x^inf f + f(x)` give certified brackets `S(1466) in [0.2500801,0.2500996]` and `S(1467) in [0.2499459,0.2499653]`. Hence `S(1466)>1/4>S(1467)` and `h_min=1467` is confirmed. The previously quoted `S_lo(1466)=0.25007386` and `S_hi(1467)=0.24997155` lie outside the true brackets but are valid conservative lower/upper bounds, respectively; they are not point values.

---

## 6. Minimal-lemma boundary counterexamples

### 6.1 Under-stated transient clause `(T)` in `L_min^red`

`L_min^red` labels its transient clause as: `delta_0=0 or c_2^0(R_*^G-L^k R_*^G)=B_1` for raw physical `(E1)`. This formula is the pure-Wilson (`R_0=0`) and linear-orbit specialization; it does not test the actual initial tail `delta_0 in B_r`.

**Sharp counterexample (`COUNTEREXAMPLE`, model class):** take `E=R`, `R_*=0`, `F(delta)=delta/2` (contraction `rho=1/2`, so `L=2` in `R_*+L^k delta_0`), `c_2^0(R)=R` (i.e. `b_k^0=c_2^0(0)=0`, `ell=1`, `Q=0`), `B_1=0`, `r_k=0`. Then `(L1^0)`, `(L2)`, and `(L3^Sigma)` (with `M=0`) hold. The printed clause evaluates `c_2^0(R_*-L^k R_*)=c_2^0(0)=0=B_1` for all `k`, so it is satisfied. But for admitted `delta_0=1` (`R_0=1`), `delta_k=2^{-k}` and `c_k(delta_k)=2^{-k} != 0=B_1`; at fixed `k=1` the raw `(E1)` residual ratio is `(1/2)u/(1+log u)^32`, log10 `=24.05` at `u=10^{100}` and diverges along shooting. Hence printed `(T)` does **not** imply raw physical `(E1)` for arbitrary admitted `delta_0`. For nonlinear `F` the orbit `R_*+F^{circ k}delta_0` is not `R_*-L^k R_*` either (illustration: `F(delta)=delta/2+delta^2/8`, `delta_0=1/2`, `F^3(delta_0)=41923233/536870912 != 0`).

**Corrected clause:** `(T)` must read: `delta_0=0`, or `c_2^0(R_*^G+F^{circ k}delta_0)=B_1` for all `k>=0` and the actual admitted `delta_0` (for time-dependent `F_k`: `c_k^0(F_{k-1}circ...circ F_0 delta_0)=B_1`). Only for pure Wilson `R_0=0` and linear `F(delta)=L^{-1}delta` does this reduce to `c_2^0(R_*^G-L^k R_*^G)=B_1`. The unified package in the report dossier (`c_k(F^k delta_0)=B`) already has the correct general form; the printed `L_min^red` line should be read through that correction.

### 6.2 Jordan-tail witness: dimension-uniform failure only

For fixed `M=2`, `F(delta_1,delta_2)=(delta_1/2+delta_2, delta_2/2)` has operator norm `1.2071>1` (not a contraction in Euclidean norm), yet with `c(delta)=delta_1`, `a(delta)=-2delta_1-4delta_2` satisfies `a(F delta)-a(delta)=c(delta)` exactly on rational test points. Taking `B=0,A=1/2,theta=0,r=0`, the exact CFN error on a 6-step rational orbit from `delta_0=(1,1),u_0=10` obeys `max|e_k|v_k^2=2.5099` (`max|e_k|=0.03191`). Hence the fixed-`M=2` Jordan tail still admits a bounded moving coboundary and CFN normal form; what fails is an `M`-uniform constant (`sup|a|=2((1-lambda)^{-M}-1)`, matching earlier report: `510` at `M=8`). The `L_min^red` minimality line "drop contraction -> Jordan tail lambda I+N_8 (Lip=1.5>1)" should therefore be scoped as **failure of dimension-uniform (or fixed-Banach-norm) contraction**, not failure of the CFN conclusion for a fixed finite-dimensional tail. Uniform contraction remains necessary for the infinite-dimensional/block-uniform application.

### 6.3 Other clauses

- **`p>=1` generation is sharp:** `p=1/2` gives `theta_k/u_{k+1}` of order `u^{-(p+1)}=u^{-3/2}`, ratio to target `u^{1-p}/log^M=u^{1/2}/log^32`, log10 `=+14.75>1` at `u=10^{200}`; `p=1` gives ratio `1/log^M<=1` (absorbed). Exact model `F(delta)=lambda delta`, `Psi_k(delta)=C_psi/u_k^p`.
- **Domain clause sharp:** `r=1`, `R_*=-4/5`, `R_0=9/10` have `|R_*|,|R_0|<=r` but `|delta_0|=17/10>r`, so `R_0 in B_r` does not imply `delta_0 in B_r`.
- **Agreement:** with the corrected general `(T)`, `L_min++`, `L_min^mov`, `L_min^red` have the same sufficiency content; `L_min^mov`'s fixed `F` is the special case `F_k===F` of `L_min++`/`L_min^red`.

---

## 7. Reproducibility and files

From the repository root, pure Python 3 stdlib, deterministic, no file reads:

```
python3 the working archive report/checks.py > the working archive report/checks.log 2>&1
tail -1 the working archive report/checks.log    # SUMMARY PASS=82 FAIL=0 TOTAL=82
```

Coverage: S0 constants/exact identities; S1 alternating normalization, exact residual identity and `2r_k` discrepancy, sublinear-unbounded sharpness; S2 uniqueness threshold and constant-`theta` uniqueness failure; S3 two-scale exact identity, raw residual ratios, harmonic sum, rate boundary/crossover, `C_v` ordering and log-comparability boundary; S4 block/Gaussian/generalized saturated models, minimax and prefix arithmetic, `k_*` boundary, certified barrier brackets; S5 `(T)` clause counterexample, nonlinear orbit, Jordan coboundary/CFN, `p=1/2` generation, domain boundary; S6 summary. Finite Decimal/Fraction displays are `NUMERICAL` sanity/boundary values; the exact Fraction identities and algebraic inequalities are `PROVED`.

**Limits and red flags.** All counterexamples are model-class constructions, never 4D SU(2) Wilson counterexamples. No actual-Wilson `(SI+)`, moving coboundary, `B_eff<=B_L`/`=B_L`, transient centering, literal L10/`(E1)`, Smith/Balaban reading, or mass-gap claim is made. The `4/h` and `2^{1-k}` constants are sharp only in their normalized block model; do not export them universally. The uniqueness `o(N)` proof is mathematically valid but numerically untestable below depth `~10^{73}` at `M=32`; do not claim finite-depth confirmation of `B` uniqueness. No external material is used as a proof input; source citations are internal reports of the corpus listed in §1, and the external credit/scope position is unchanged from those reports.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
