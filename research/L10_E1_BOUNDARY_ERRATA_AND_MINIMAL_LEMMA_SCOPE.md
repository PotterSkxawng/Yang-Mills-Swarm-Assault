# Boundary-case red-team audit of literal L10/E1: forcing-frontier calibration errata, finite-threshold correction, and minimal-lemma scope

## Integrator card

- **Exact claims/labels:**
  1. `ERRATUM` (`PROVED`, exact algebra + high-precision illustration): the claimed `O(1)` identity `Phi_{B+cA}(u_N)-Phi_{B+cA}(h)=O(1)` in earlier report Prop. 2 Eq. (3.2) is false for the harmonic-drift orbit. The exact value is `-(c/A)H_N+O(1)-(c/A)log(u_N/h) -> -infinity` on any fixed tube `u_N >= U_* > 0`. Only the leading `log N` slope agrees with a two-loop excess `delta B=cA`, not `O(1)` pinning in `Phi_{B+cA}`.
  2. `ERRATUM` (`PROVED` finite arithmetic): the claim in earlier report Thm 3(a) that `(1+log N)/(log(N/4+e))^2 <= 1` for all `N>=16` is false at `N=16,17` (values `1.039743`, `1.017061`). The exact first integer is `N=18` (`0.995740`); the bound is strictly decreasing for `N>=11` (hence for `N>=18`). `M_2=2+2/A` is unaffected because the two exceptional integers join the finite absorbed set.
  3. `ERRATUM / SCOPE ADJUDICATION` (`PROVED` scalar model + `COUNTEREXAMPLE`): for coarse `(T1)/(T2)` containment/window, the bounded-primitive clause `(L3^Sigma)` of earlier report `L_min^red` and the moving-coboundary clause `(MC)` of earlier report `L_min++` are **not necessary**. Sharp witness: `c_k(0)=B+1/(k+1)`, stationary contraction. No bounded moving coboundary exists for any `B'` even with `theta_k=O(u_k^{-1}(1+log u_k)^M)`, yet the weighted forcing `sum_{k<N}(k+1)^{-1}/u_k` is uniformly bounded, so earlier report Thm 1 gives coarse T1/T2. The harmonic witness is valid only for failure of fixed-coordinate CFN / raw pointwise `(E1)`.
  4. `PROVED` robustness confirmations (abstract model class): normalization erratum `a_k(0)=0` with exact period-2 minimax `1/4` and full state-dependent rational coboundary; sign `-eps_k/u_k`; earlier report Thm 1 exact identity (2.1) and sharpened `C_v=(16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` (`478/675` normalized test); separation of the two saturated models (`4(1-2^{-N})`, minimax `1`, `4/h` versus `1/2`, `1/(2h)`).
- **Scope:** abstract difference-equation/algebra, finite arithmetic, and explicitly stated scalar/periodic model classes only. No actual 4D SU(2) Wilson `(SI+)`, `B_eff`, literal L10/`(E1)`, `L_min` sufficiency, or mass-gap statement is proved or refuted here; all actual-Wilson targets remain `OPEN`. Model-class counterexamples are never actual-Wilson counterexamples.
- **Constants:** `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `B_L/A_L=17/(11 pi^2)`; period-2 `c_even(0)=3/10,c_odd(0)=4/5,B=11/20`, minimax `1/4`; earlier report normalized `C_v=478/675` at `A=2/5,B=1/16,C_c=13/80,C_a=1/10,M=0`; saturated offets `2^{1-k}` (sum `4`, minimax `1`, `4/h`) and `2^{-(k+2)}` (sum `1/2`, `1/(2h)`).
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (pure Python 3 stdlib, deterministic, reads no files; **81 PASS / 0 FAIL**).
- **One-line public summary:** A boundary-case audit identifies two correction-level errata in the forcing/step-homogeneity frontier, pins the true scope of minimal local-lemma clauses with an exact harmonic counterexample, and confirms the remaining normalization, sign, and constant hazards.
- **Opening exploited:** earlier report Prop. 2 Eq. (3.2) and minimality table `L_min++`; earlier report Thm 3(a) finite split and Thm 1 `C_v`; earlier report `L_min^red`; earlier report Thm 1 and erratum; earlier report periodic coboundary example.
- **Ledger item moved:** C12-L5 - two new model-class errata and one minimality-scope erratum proved and checked; normalization/sign/constant robustness confirmed. Proposed live-ledger effect: model-class errata closed, actual-Wilson L5 remains `OPEN`; no change to C12-L1/L2/L4/L6/L7 actual-Wilson status.

## 0. Verdict at a glance

| # | Target/seed claim | Label | Result | Exact witness/evidence |
|---|---|---|---|---|
| E1 | earlier report Prop. 2 Eq. (3.2): `Phi_{B+cA}(u_N)-Phi_{B+cA}(h)=O(1)` | `ERRATUM` / `PROVED` | False; diverges as `-(c/A)log N+O(1)` on any tube | exact identity + checks S5 table |
| E2 | earlier report Thm 3(a): split ratio `<=1` for all `N>=16` | `ERRATUM` / `PROVED` finite | False at `N=16,17`; true first at `N=18` | `1.039743, 1.017061, 0.995740`; checks S6 |
| E3 | earlier report `L_min^red` `(L3^Sigma)` / earlier report `L_min++` `(MC)` necessity for coarse T1/T2 | `ERRATUM` / `COUNTEREXAMPLE` scalar model | Not necessary for coarse T1/T2; only for fixed-CFN/raw `(E1)` | `c_k(0)=B+1/(k+1)`; checks S7 |
| R1 | `a_k(0)=0` normalization erratum | `PROVED` | Confirmed; repaired unnormalized form exact | minimax `1/4`; full periodic rational coboundary; checks S1 |
| R2 | sign of `eps_k` in `e_k` | `PROVED` | Confirmed `-eps_k/u_k`; exact | checks S2 |
| R3 | earlier report Thm 1 `C_v` and identity (2.1) | `PROVED` | Confirmed; normalized value `478/675` | exact Fraction samples; checks S2/S4 |
| R4 | two saturated transient models | `PROVED` | Distinct; constants must not be mixed | `4(1-2^{-N})`, minimax `1`; `1/2-2^{-(N+1)}`; checks S3/S8 |
| R5 | earlier report Eq. (3.1) and numerical calibration residual | `PROVED`/`NUMERICAL` | Unaffected by E1; residual bounded | `R_N=0.012645 -> 0.013573`; checks S5 |

All mathematical content below is model-class/algebraic except where a line is explicitly an actual-Wilson `OPEN` statement.

## 1. E1 - Refutation of the `Phi_{B+cA}` pinning identity (earlier report Prop. 2 Eq. (3.2))

### 1.1 Claim under audit

earlier report §3.1 Proposition 2 considers the tuned forward recursion with `eta_k=c/(k+1)` (`c>0`, `B>=0`, `A>0`)
```
u_{k+1}=u_k-A-eta_k-B/u_k,   u_0=Phi_B^{-1}(Phi_B(h)+N),
Phi_B(u)=u/A-(B/A^2) log u,
```
and proves Eq. (3.1), `Phi_B(u_N)=Phi_B(h)-(c/A)H_N+O_{A,B,c,U_*}(1)` for any tube `u_k>=U_*>0`. It then asserts Eq. (3.2):
```
Phi_{B+cA}(u_N)-Phi_{B+cA}(h) = O(1)   ("asymptotically pinned in the shifted coefficient").
```

### 1.2 Exact refutation

Since `Phi_{B+cA}(u)=Phi_B(u)-(c/A) log u`, identically
```
Phi_{B+cA}(u_N)-Phi_{B+cA}(h)
  = [Phi_B(u_N)-Phi_B(h)] - (c/A) log(u_N/h).
```
Substituting (3.1) gives the exact identity (checked symbolically/Decimal in S5)
```
Phi_{B+cA}(u_N)-Phi_{B+cA}(h)
  = -(c/A)H_N + O(1) - (c/A) log(u_N/h).                    (1.1)
```
On any tube `0<U_*<=u_N` with fixed `h>0`, `log(u_N/h) >= log(U_*/h)` is bounded below independently of `N`. Since `H_N=log N+gamma+O(1/N)`, (1.1) yields
```
Phi_{B+cA}(u_N)-Phi_{B+cA}(h)
  <= -(c/A) log N + O_{A,B,c,h,U_*}(1)  ->  -infinity.     (1.2)
```
Hence the left side of (3.2) cannot be `O(1)` on any fixed tube. The contradiction is independent of constants. What is true is only that the *leading* `log N` coefficient `-(c/A)` matches that of a two-loop excess `delta B=cA`; the shifted-coordinate expression still diverges logarithmically. Equivalently, `(3.1)` says terminal `u_N` drops by `c log N+O(1)` in the large-`u` regime, so it exits every fixed tube; it is not pinned at `h` in either coordinate.

### 1.3 Numerical illustration and survival of (3.1)

`checks.py` S5 solves `Phi_B(u_0)=Phi_B(h)+N` at 60-digit Decimal precision (`A=1/2`, `B=1/5`, `c=1/10`, `h=40`, `delta B=cA=1/20`), runs the exact recursion, and prints `R_N:=Phi_B(u_N)-Phi_B(h)+(c/A)H_N` and `Delta_N:=Phi_{B+cA}(u_N)-Phi_{B+cA}(h)`:

| `N` | `u_N` | `R_N` | `Delta_N` |
|---:|---:|---:|---:|
| 100 | 39.482374779 | 0.012645 | -1.022225 |
| 200 | 39.413020901 | 0.013475 | -1.159175 |
| 500 | 39.320753310 | 0.013773 | -1.341366 |
| 1000 | 39.250739874 | 0.013701 | -1.479611 |
| 2000 | 39.180671439 | 0.013573 | -1.617961 |

`R_N` stays bounded (confirming (3.1)), while `Delta_N` decreases by `-0.5957` from `N=100` to `2000`, matching `-(c/A) log 20 = -0.5991`. This separates the valid part of Prop. 2 ((3.1) and the leading log-slope comparison) from the false Eq. (3.2).

**Corrected statement.** On any fixed tube, `Phi_{B+cA}(u_N)-Phi_{B+cA}(h)=-(c/A)log N+O_{A,B,c,h,U_*}(1)`, not `O(1)`. The harmonic drift and a constant two-loop excess `delta B=cA` have the same leading log-slope in `Phi_B` loss, but the former is not O(1)-pinned in the shifted Fatou coordinate and no constant shift pins it while the orbit stays in a fixed tube.

## 2. E2 - Finite threshold correction in earlier report Thm 3(a)

### 2.1 Claim under audit

In the `alpha=2` split proof of earlier report §4(a), with
```
eps_k^(alpha)=(1+log(k+e))^{-alpha},   R(N):=(1+log N)/(log(N/4+e))^2,
```
the report states: “for `alpha=2` it is `<=1` for all `N>=16` (checked; smaller `N` absorbed)”.

### 2.2 Exact correction

Direct evaluation (S6, `math.log` double precision then exact monotonicity argument) gives:

| `N` | 14 | 15 | 16 | 17 | 18 | 19 | 20 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `R(N)` | 1.089625 | 1.063895 | **1.039743** | **1.017061** | 0.995740 | 0.975676 | 0.956771 |

Thus `R(16)>1` and `R(17)>1`: the printed `N>=16` is false. The first admissible integer is `N=18`. Moreover `R` is strictly decreasing for real `N>=11`: `N>=4e` implies `log(N/4+e)<=log N`, and `N>=4e` gives `N+4e<=2N`, so
```
d/dN R(N) < 0  <=>  log(N/4+e)(N+4e) < 2N(1+log N)
```
is implied by `2N log N < 2N(1+log N)`. Hence `R(N)<=R(18)<1` for every `N>=18` (also verified for integers `18..5000` in S6).

**Impact:** none on the constant `M_2=2+2/A`; the exceptional integers `16,17` simply belong to the finite-`N` absorbed set. The correction is a boundary-case erratum, not a failure of the `alpha>=1` dichotomy.

## 3. E3 - Minimality scope: bounded primitive / moving coboundary is not necessary for coarse T1/T2

### 3.1 Conflicting seed minimality claims

- earlier report §1 `L_min^red` lists `(L3^Sigma)` bounded partial sums as a minimal clause and states “drop `(L3^Sigma)` -> block drift ... or harmonic `b_k=1/(k+1)` (partial sums `H_N->infinity`)”, presenting it as a necessity witness for the sufficiency package (T1/T2/CFN).
- earlier report §5 `L_min++` says every clause is necessary and lists `(L1*)` moving coboundary dropped -> “no fixed-`B` CFN / terminal deviation ~log M_j”.
- earlier report §2 Theorem 1 and §6 already supersede part of this: for fixed coefficient plus step-index forcing `eps_k`, bounded *weighted* forcing `sup_N |sum_{j<N} eps_j(R_j)/u_j|<infinity` (equivalently bounded harmonic convolution on a tube) is the sharp coarse criterion; bounded partial sums is strictly stronger.

### 3.2 Exact counterexample to the necessity claim

Take the scalar model `F(delta)=lambda delta` (`0<lambda<1`), `Psi_k=0`, `c_k(delta)=B+1/(k+1)` (state-independent). Then:

1. **No bounded moving coboundary for any `B'`, even with asymptotic `theta`.** At `delta=0`, a bounded moving primitive `a_k` with coefficient `B'` and tolerance `|theta_k(0)|<=C_theta u_k^{-1}(1+log u_k)^M` requires
   ```
   alpha_{k+1}-alpha_k = B-B'+1/(k+1)+theta_k(0),   alpha_k:=a_k(0).
   ```
   Summing `k=0..N-1`: `alpha_N-alpha_0=(B-B')N+H_N+O((log N)^{M+1})`. If `B'!=B`, the linear term dominates; if `B'=B`, `H_N ~ log N` dominates the polylog error. Both contradict bounded `alpha_k`. For `theta=0` this is already the exact `(C_const)` obstruction.
2. **Bounded weighted forcing / coarse T1-T2 survive.** In the normal-form tube write `u_k >= U_*+A(N-k)` (forward step decreases by at least `A` on the tube). Split at `k=N/2`:
   ```
   sum_{k<N} 1/[(k+1)u_k]
     <= sum_{k<=N/2} 1/u_k + (2/N) sum_{k>N/2} 1/u_k
     <= (log 2)/A + (2/(AN)) (1/A)(1+log(1+AN/(2U_*)))
     <= M_* < infinity,
   ```
   uniformly in `N` (using `sum_{m=a}^b 1/(U_*+Am) <= (1/A)log((U_*+Ab)/(U_*+Aa))`). Hence `f_k=-eps_k/v_k` has bounded partial sums `S_k`; earlier report Theorem 1 applies with `w=v-S` and gives the coarse containment/window/exit conclusions with `C_r'=4C_r(1+log(3/2))^M+2|B|M`. Exact finite samples at `A=2/5,h=40` give `S_10=0.0681, S_50=0.0812, S_200=0.0579` (S7) while `H_4=25/12`, `H_128=5.433>5`.

Therefore `1/(k+1)` in `c_k(0)` is **not** a valid failure witness for coarse T1/T2; it is a valid failure witness for fixed-coordinate CFN and raw fixed-`u` pointwise `(E1)` (where partial sums are the exact criterion). The unrestricted block-drift witness in earlier report remains valid because its weighted sum is unbounded at the ends of its positive blocks; the point is that moving-coboundary/bounded-primitive clauses are sufficient-but-not-categorically-necessary for coarse T1/T2. The final minimal coarse package must include the weighted-forcing/coupling-rate clause of earlier report `L_min^forall`, not only earlier report `L_min^red` or earlier report `L_min++`.

## 4. Robustness confirmations (L5 errata inherited from seeds)

### 4.1 Normalization `a_k(0)=0` erratum is correct

For `c_even(0)=3/10`, `c_odd(0)=4/5`, `F(delta)=lambda delta` (`lambda=1/2`) with state-independent values, `B=11/20` and `a_even=0`, `a_odd=-1/4` solve `a_{k+1}(lambda delta)-a_k(delta)=c_k(0)-B`; `min_B max(|3/10-B|,|4/5-B|)=1/4` is attained at `B=11/20`, so a normalized `a_k(0)=0` with `u->infinity` tolerance `O(u^{-1}log^M)` forces both constants to equal `B`, impossible. The full state-dependent rational period-2 example of earlier report §5.4,
```
c_even(delta)=4/5+delta/3+delta^2/5,  c_odd(delta)=3/10-delta/2-delta^2/7,
a_even(delta)=-delta/9-(92/525)delta^2,  a_odd(delta)=1/4+4delta/9+(52/525)delta^2,
```
is verified exactly at both parities for `delta=0,1/7,-2/5,3/4` in S1 (`a_odd(0)=1/4` for this parity ordering; the reversed ordering has `-1/4`). Thus `sup_k|a_k(0)|<=C_a` (not `a_k(0)=0`) is the correct repaired normalization.

### 4.2 Sign, exact identity, and `C_v` bound

For `v=u` and `u_{k+1}=u_k-A-(B+eps_k)/u_k`, the residual is exactly `e_k=v_{k+1}-v_k+A+B/v_k=-eps_k/u_k`, confirming earlier report's sign erratum (`+` is wrong). For the moving coordinate `v_k=u_k+a_k/u_k`, earlier report's identity (2.1),
```
e_k = -r_k + theta_k/u_{k+1} + (c_k+a_k-B) beta_{k+1}/(u_k u_{k+1}) - B a_k/(u_k^2 v_k),
```
is exact over `Q` on recursion-compatible rational tuples (`beta=A+c/u+r`, `theta=theta_a/u`; S2). With `U_*>=max(3A,4C_a,1)` and the stated step margin, its bound gives
```
C_v=(16/9)[ 2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a ],
```
which evaluates to `478/675` at the report's normalized test `A=2/5,B=1/16,C_c=1/16+1/10,C_a=1/10,C_r=C_theta=0,M=0`; exact sample check gives `|e|=4667/22854200 < 191200/6723027 = C_v/v^2` (S4). The older earlier report constant is larger (`3.17` vs `0.7081` on the same test).

### 4.3 Saturated models and `4/h` versus `1/(2h)`

The block-map transient `c_{2,k}=B_L-2^{1-k}` has exact partial sums `sum_{k<N}2^{1-k}=4(1-2^{-N})<4`, sup-distance over `k>=0` including the limit `k->infinity` equal to `max(|B_L-2-B|,|B_L-B|)` with minimax `1` at `B=B_L-1`, and sharp averaged envelope `4/h`. The fixed-`theta` Gaussian transient `c_{2,k}=B_L-2^{-(k+2)}` has partial sum `1/2-2^{-(N+1)}<1/2` and averaged envelope `1/(2h)`. They are distinct; constants must not be mixed (S3/S8).

## 5. Reproducibility, scope, and proposed ledger move

Run from `[redacted]/yang-mills`:
```
python3 the working archive report/checks.py > the working archive report/checks.log 2>&1
tail -1 the working archive report/checks.log    # SUMMARY PASS=81 FAIL=0
```
Coverage: S1 period-2 normalization/full periodic coboundary (18 checks); S2 exact sign/identity (4); S3 block-map partial sums/minimax (31); S4 sharpened `C_v` exact sample/value (3); S5 Decimal `Phi_{B+cA}` refutation and Eq. (3.1) residual (7); S6 alpha=2 finite threshold and monotonicity (6); S7 harmonic-forcing minimality counterexample (7); S8 Gaussian partial sums and two-saturated separation (5). Exact identities are `Fraction`; S5/S6 displays are `NUMERICAL` sanity for `PROVED` algebra/finite statements.

**Labels.** E1/E2 errors and refutations: `PROVED` algebra / `PROVED` finite arithmetic (`ERRATUM`). E3 no-coboundary proof and weighted bound: `PROVED` / `COUNTEREXAMPLE` scalar model, with the coarse T1/T2 transfer `PROVED-CONDITIONAL` on the inherited barrier/normal-form theorem. Robustness confirmations R1-R4: `PROVED` algebra / exact finite arithmetic. earlier report (3.1) table: `NUMERICAL`. Every actual-4D-SU(2)-Wilson statement (literal L10, `(E1)`, `(SI+)`, moving coboundary for Wilson, `B_eff<=B_L`, `=B_L`, `B_eff` value, bounded primitive for actual `c_2`, transient Gaussian-orbit constancy, mass gap) remains `OPEN`.

**Proposed ledger move for C12-L5.** Add E1-E3 to the C12-L5 errata/minimal-lemma register; retain R1-R4 as confirmed inherited errata. No actual-Wilson claim changes; C12-L2/L3 interfaces: E3 restricts “bounded moving coboundary/bounded primitive” necessity wording to fixed-coordinate CFN and pointwise `(E1)`, while coarse T1/T2 consume earlier report weighted forcing. C12-L4 interface: E1 corrects the log-slope calibration but not the slow-forcing threshold or the earlier report coupling-rate frontier.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
