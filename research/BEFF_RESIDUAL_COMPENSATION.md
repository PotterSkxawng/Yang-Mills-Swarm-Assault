# earlier report - Proof/Breach 4: Exact residual logic, compensation counterexamples, and the pinned cancellation locus for B_eff = B_L

## Integrator card

- **Exact claims/labels:**
  1. **Corrected residual logic (`PROVED`, exact algebra).** Under the conditional bundle (O4-cubic/localized Lipschitz c_2, TAIL with (A-cap) or (A-W), (SI+)), let `Delta0 := c_2^0 - B_L` and `Delta_fb := L(V_inf) + Q(V_inf,V_inf)`. Then `B_eff - B_L = Delta0 + Delta_fb`; hence `B_eff = B_L` iff the single scalar equation `Delta0 + Delta_fb = 0` holds, and `B_eff <= B_L` iff `Delta0 + Delta_fb <= 0`. The inherited displayed equivalence "`B_eff = B_L` iff (R1) and (R3)" is false as an equivalence: `(R1) and (R3)` is sufficient but not necessary. If (R1) is independently known, equality is equivalent to (R3); if (R3) is independently known, it is equivalent to (R1). Neither individual clause is implied by equality. (`earlier report`, proposed correction to the accepted seed statement.)
  2. **Compensation counterexample in the exact analytic RG class (`COUNTEREXAMPLE` in the stated model class; exact rational/symbolic arithmetic).** For `u' = u - A - (B_0 + ell R)/u`, `R' = lambda R + mu`, `c_2(R) = B_0 + ell R`, with `lambda=1/2, mu=1/50, ell=5/8`, one has `R_*=1/25`, `ell R_*=1/40`, `B_eff(B_0)=B_0+1/40`. At `B_0 = B_L - 1/40`, `B_eff = B_L` while `Delta0=-1/40 != 0` and `Delta_fb=+1/40 != 0`: both (R1) and (R3) fail while equality holds. A second exact witness has both linear and quadratic feedback nonzero: `M=0, R_G=1, V_inf=1, B_0=B_L-3/8, ell=1/4, Q=1/8`. The full truth table of (R1, R3) versus equality/residual sign is realized exactly (all six rows). In particular, (R1) alone with positive feedback `ell R_*=+1/40` gives `B_eff = B_L + 1/40 > B_L`, so pure-Wilson matching alone is not sufficient and can even force the wrong side in this class.
  3. **Pinned single-plaquette + Gaussian-determinant cancellation locus (`PROVED` exact rational algebra and interval IVT in the pinned finite/local testbed; `COUNTEREXAMPLE` model class).** With the exact `m^2=1` one-plaquette SU(2) Wilson coefficients `c_2(tau)=1507/6144-(167/384)tau+(1/8)tau^2` and the pinned `2x2` Gaussian-determinant cascade `F=[[1/2,1/8],[1/8,1/4]]`, `||F||_inf=5/8<1`, `ell((I-F)^{-1})=400/529`, `tau_*=ell(R_*)=400g/529`, the equation `c_2(tau_*)=B_L(13)` has exactly two real solutions, both positive:
     `tau_1 in (0,1/4)`, `tau_1 = 0.2370469982449097939541155...`,
     `tau_2 in (1,7/2)`, `tau_2 = 3.2421196684217568727125511...`,
     exact formula `tau_pm = 167/96 +/- 4 sqrt(D)`, `D=(167/384)^2 - (1/2)(1507/6144 - B_L(13)) > 0`.
     At both roots `c_2^pure=1507/6144 > B_L(13)` (so (R1) fails) and the feedback `ell(R_*)+Q(R_*,R_*)=c_2(tau_*)-c_2^pure = B_L-c_2^pure = -0.0960668419... < 0` is nonzero (so (R3) fails), while `B_eff = B_L` exactly. Both roots map to positive `g_i=529 tau_i/400` and the same contraction `||F||_inf=5/8<1`. This lifts the compensation counterexample from the abstract affine class to the pinned exact single-plaquette coefficients plus pinned Gaussian-determinant determinant functional.
  4. **Minimal missing lemma for C11-L4 (`PROVED` logic/synthesis; actual-Wilson evaluation `OPEN`).** After correcting the equality criterion, the equality branch has a single scalar missing lemma, not two independent zero lemmas: **(M0)** `Delta0 + Delta_fb = 0`. For forward containment the single inequality is **(M<=)** `Delta0 + Delta_fb <= 0`. A split into `(R1): Delta0=0` and `(R3): Delta_fb=0` is equivalent only after adding one of (R1), (R3) independently; neither is structurally forced and neither is necessary for equality. For history independence, `(SI+)` plus capacity contraction or weighted-Dini decay gives the history-uniform `O_h(1)` shooting residual; total contraction `sum c_j = infinity` controls only the logarithmic slope/ratio, not the `O_h(1)` constant (CE-2). Hence the actual-Wilson residuals are: actual `(SI+)`, actual tail capacity contraction or weighted Dini (with no visible `+1`/Jordan mode), and the one scalar matching identity (M0) (or (M<=)). Pure-Wilson matching (R1) alone is insufficient in the model class.
- **Scope:** exact algebra, finite-dimensional/local model testbeds, and conditional/implication logic only. No actual 4D SU(2) Wilson theorem, no mass-gap or Clay claim; all actual-Wilson C11-L4 targets remain `OPEN`.
- **Constants:** `B_L(13)=0.1492131059978967...` certified in `(149/1000, 3/20)`; `c_2^pure=1507/6144`; `L=-167/384`; `Q=1/8`; `c_2(1/4)=887/6144`; `c_2(1)=-397/6144`; `c_2(7/2)=521/2048`; `||F||_inf=5/8`; `ell((I-F)^{-1})=400/529`; roots `tau_1=0.2370469982449098...`, `tau_2=3.242119668421757...`; vertex `tau_v=167/96`, minimum `c_2(tau_v)=-9805/73728`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=47 FAIL=0 TOTAL=47` expected; pure stdlib, exact Fractions and certified rational intervals).
- **One-line public summary:** The exact residual `B_eff-B_L=(c_2^0-B_L)+L(V_inf)+Q(V_inf,V_inf)` is a single scalar equation, not a conjunction of two independent zeroes; exact compensation witnesses, including two pinned single-plaquette/Gaussian-determinant cancellation points, refute the displayed "iff (R1)&(R3)" and isolate the minimal missing lemma.
- **Opening exploited:** exact residual decomposition and conditional master chain from the prior existence-side campaign; CE-1/CE-2 infinite-dimensional obstruction, total-contraction frontier, and `(SI+)` attribution erratum; exact single-plaquette SU(2) coefficients and the pinned `2x2` Gaussian-determinant straddle (`887/6144 < 149/1000 < B_L(13) < 3/20 < 521/2048`).
- **Ledger item moved:** C11-L4 equality/residual logic corrected (`earlier report`); exact compensation theorem and pinned cancellation locus; minimal missing lemma isolated. Ledger status change: residual algebra corrected `PROVED`; compensation and pinned locus `PROVED`/`COUNTEREXAMPLE` in the stated model classes; actual-Wilson equality/containment/history independence remain `OPEN`.

---

## 1. Setting and inherited conditional bundle

For fixed odd block factor `L >= 13`, `G=SU(2)`, pinned normalization `u=1/g^2 = 4x`, use the two-term exact-shooting split and the conditional master theorem already assembled in the prior existence-side campaign:

- `(O4c)` / localized Lipschitz `c_2^loc`: `|c_2^loc(V)-c_2^loc(V')| <= C_L ||V-V'||`, with the 23-pairing Wick form
  ```
  c_2^loc(V) = c_2^0 + L(V) + Q(V,V),   c_2^0 := c_2^loc(0),
  ```
  where `L` is linear and `Q` symmetric bilinear (23 pairings / 463 monomials / row-sum constants are inherited, not reproved here).
- TAIL bundle: `V_{j+1}=M_0 V_j + R_G + E_j(V_j,g_j)`, `||E_j|| <= C_g g_j^2(1+||V_j||)`, with either capacity contraction `exists a>=1, 0<rho<1: ||M_0^a|| <= rho` or weighted Dini decay (A-W).
- Step homogeneity `(SI+)` (or `(SI+_as)`).
- Then `V_inf=(I-M_0)^{-1}R_G` exists, `B_eff := c_2^inf = c_2^loc(V_inf)` is depth-, step-, torus-, and history-independent, and the exact residual decomposition is
  ```
  B_eff - B_L = (c_2^0 - B_L) + L(V_inf) + Q(V_inf,V_inf).        (1.1)
  ```
  Define
  ```
  Delta0 := c_2^0 - B_L,        Delta_fb := L(V_inf) + Q(V_inf,V_inf).
  ```

The ledger clauses are **(R1)** `c_2^0 = B_L` (pure-Wilson two-loop matching), **(R2)** existence of `V_inf` and `L,Q` (controlled by TAIL), and **(R3)** `L(V_inf)+Q(V_inf,V_inf)=0` (feedback cancellation).

---

## 2. Corrected residual logic: erratum earlier report (`PROVED` algebra)

### 2.1 Exact criterion

From (1.1), over the real numbers,
```
B_eff = B_L   iff   Delta0 + Delta_fb = 0,                        (2.1)
B_eff <= B_L  iff   Delta0 + Delta_fb <= 0.                       (2.2)
```
This is a tautology from (1.1), but it has a real logical consequence: the conjunction `(R1) and (R3)` means `Delta0=0 and Delta_fb=0`, which implies (2.1) but is strictly stronger than (2.1). The seed statement "Hence `B_eff=B_L` iff (R1) and (R3)" (and the campaign-dossier paraphrase "equality iff (R1)&(R3)") is false as an equivalence unless one of (R1), (R3) is independently assumed or proved.

**Corrected splitting lemma.**
- `(R1) and (R3) ==> (2.1)`; the converse fails.
- `(R1) and (2.1) ==> (R3)`; `(R3) and (2.1) ==> (R1)`.
- The correct exact statement of equality is just (2.1): the single scalar *compensation* condition.
- The inequality statement (2.2) in the seed was already correct and needs no repair.

### 2.2 Why this is not a cosmetic point

If one treats C11-L4 as "prove (R1) and prove (R3)", one may discard a valid proof of `B_eff=B_L` in which the pure-Wilson mismatch is nonzero and is exactly cancelled by the tail feedback, or a valid proof of containment in which both terms have opposite signs and the feedback dominates. Section 3 gives exact affine witnesses, and Section 4 shows the cancellation locus is actually attained at two positive parameter values in the pinned single-plaquette + Gaussian-determinant testbed. Thus "both zero" is a stronger *sufficient* split, not a necessary condition, and the minimal missing lemma is the single identity (M0), not a pair of independent zero identities.

---

## 3. Compensation counterexamples and the full (R1,R3) truth table

### 3.1 Exact affine family (`COUNTEREXAMPLE` in the analytic RG/model class)

Use the exact analytic class of the seed non-implication proposition:
```
u' = u - A - (B_0 + ell R)/u,     R' = lambda R + mu,     c_2(R) = B_0 + ell R,
lambda=1/2,   mu=1/50,   ell=5/8.
```
Then `R_* = mu/(1-lambda) = 1/25`, `ell R_* = 1/40`, and
```
B_eff(B_0) = B_0 + 1/40.
```
All quantities are exact rationals except the external target `B_L(13)`, which can be treated symbolically in `Q(B_L)`; the certified bracket `149/1000 < B_L(13) < 3/20` fixes every sign comparison below.

- **Compensation point:** set `B_0^* := B_L - 1/40`. Then `B_eff(B_0^*)=B_L` identically in `Q(B_L)`, while
  `Delta0 = B_0^* - B_L = -1/40 != 0` and `Delta_fb = ell R_* = +1/40 != 0`.
  Thus (R1) fails, (R3) fails, and equality holds. This is a direct `COUNTEREXAMPLE` to the displayed equivalence "`B_eff=B_L` iff (R1)&(R3)".
- **Containment below:** `B_0=1/10` gives `B_eff=1/8 < 149/1000 < B_L`, with `Delta0=1/10-B_L<0` (certified because `1/10<149/1000<B_L`) and `Delta_fb=+1/40>0`. The residual is negative because the pure mismatch dominates; both clauses (R1),(R3) fail.
- **Containment above:** `B_0=1/5` gives `B_eff=9/40 > 3/20 > B_L`, with `Delta0=1/5-B_L>0` and `Delta_fb=+1/40>0`; both fail and the sign is the sum.
- **Pure-Wilson matching alone overshoots:** impose (R1) by taking `B_0=B_L`. Then `B_eff=B_L+1/40>B_L`. So even granting the pure-Wilson two-loop matching (R1), the positive feedback `1/40` forces the wrong side in this class; one still needs control of `Delta_fb` (here proving `Delta_fb=0` or `Delta_fb<=0`).

### 3.2 Full truth table of (R1,R3) versus equality

All rows are exact algebraic identities in `Q(B_L)` and satisfy the structural/analytic/contraction hypotheses of the model class (contraction `|lambda|=1/2<1`, quadratic `c_2^loc` where shown, uniform bounds, holomorphy). For rows with `M=0, R_G=1`, `V_inf=1`; for `M=0, R_G=0`, `V_inf=0`.

| Row | Model / data | `Delta0` | `Delta_fb` | (R1) | (R3) | `B_eff-B_L` |
|---|---|---|---:|---|---|---|
| TT | `M=0,R_G=1,B_0=B_L,ell=1,Q=-1` | `0` | `0` | true | true | `0` (equality) |
| TF | affine `B_0=B_L,ell=5/8,mu=1/50` | `0` | `+1/40` | true | false | `+1/40 > 0` |
| FT | `M=0,R_G=0,B_0=1/10` | `1/10-B_L < 0` | `0` | false | true | `1/10-B_L < 0` |
| FF-eq | affine `B_0=B_L-1/40,ell=5/8,mu=1/50` | `-1/40` | `+1/40` | false | false | `0` (equality) |
| FF-eq-Q | `M=0,R_G=1,B_0=B_L-3/8,ell=1/4,Q=1/8` | `-3/8` | `+3/8` | false | false | `0` (equality) |
| FF-ineq | affine `B_0=1/5,ell=5/8,mu=1/50` | `1/5-B_L > 0` | `+1/40` | false | false | `> 0` |

The table proves:
1. `(R1)&(R3)` is sufficient but not necessary (row FF-eq, FF-eq-Q).
2. (R1) alone is not sufficient for equality and not sufficient for containment (row TF).
3. (R3) alone is not sufficient for equality (row FT).
4. Equality can occur with both clauses false (rows FF-eq, FF-eq-Q); the unique condition is the sum in (2.1).
5. Both Q=0 and genuinely quadratic Q!=0 compensation occur exactly.

---

## 4. Pinned single-plaquette + Gaussian-determinant cancellation locus

### 4.1 Inherited exact local model

The exact `m^2=1` one-plaquette SU(2) Wilson tail model gives
```
c_2^pure = 1507/6144,   L_q = -167/384,   Q_q = 1/8,
c_2(tau) = 1507/6144 - (167/384) tau + (1/8) tau^2.
```
In the pinned `2x2` Gaussian-determinant cascade of the prior testbed,
```
F = [[1/2, 1/8], [1/8, 1/4]],   ||F||_inf = 5/8 < 1,
ell(R) = (1/2) Tr(K^{-1} R) = (6R_11 - 2R_12 + 4R_22)/23,
ell((I-F)^{-1}) = 400/529,   tau_* = ell(R_*) = 400g/529,
```
and `B_eff(g)=c_2(400g/529)`. The exact rational straddle
`B_eff(g_1)=887/6144 < 149/1000 < B_L(13) < 3/20 < 521/2048=B_eff(g_2)` was already certified at `g_1=529/1600` (`tau_*=1/4`) and `g_2=3703/800` (`tau_*=7/2`). What was not noticed is the exact equality locus between these two points.

### 4.2 Exactly two compensation points (`PROVED` exact rational interval IVT)

Let `p(tau) := c_2(tau) - B_L(13) = (1/8) tau^2 - (167/384) tau + (1507/6144 - B_L(13))`. It is a convex quadratic `Q_q=1/8>0`. Exact certified evaluations:
```
p(0)   = 1507/6144 - B_L > 3/20 - 3/20 = 0       (since 1507/6144 > 3/20),
p(1/4) = 887/6144 - B_L  < 149/1000 - 149/1000 = 0 (since 887/6144 < 149/1000),
p(1)   = -397/6144 - B_L < 0,
p(7/2) = 521/2048 - B_L  > 3/20 - 3/20 = 0      (since 521/2048 > 3/20).
```
Hence there is a root `tau_1 in (0,1/4)` and a root `tau_2 in (1,7/2)`. Exact bisection with certified rational interval arithmetic for `B_L(13)` gives
```
tau_1 = 0.2370469982449097939541155... in (0, 1/4),
tau_2 = 3.2421196684217568727125511... in (1, 7/2),
```
and the quadratic formula gives the exact closed form
```
tau_pm = 167/96 +/- 4 sqrt(D),
D = (167/384)^2 - (1/2)(1507/6144 - B_L(13)) > 0
  = 0.14110096489130946... .
```
The vertex is `tau_v=167/96=1.7395833...` with minimum
`c_2(tau_v)=1507/6144 - L_q^2/(4Q_q) = -9805/73728 < 0 < B_L(13)`.
Since `c_2(0)>B_L`, `c_2(tau_v)<B_L`, `c_2(7/2)>B_L`, and the parabola is strictly decreasing on `[-infinity,tau_v]` and increasing on `[tau_v,infinity]`, these are the **only** two real roots, both positive. Both lie in the negative-feedback region `0<tau<167/48` where `L_q tau + Q_q tau^2 < 0`.

At each root `tau_i`:
```
B_eff = c_2(tau_i) = B_L(13)   (equality),
Delta0 = c_2^pure - B_L = +0.0960668419187699... > 0   ((R1) fails),
Delta_fb = L_q tau_i + Q_q tau_i^2 = c_2(tau_i)-c_2^pure = B_L - c_2^pure = -0.0960668419187699... != 0   ((R3) fails),
Delta0 + Delta_fb = 0.
```
The corresponding determinant-cascade parameters `g_i = 529 tau_i/400 > 0` satisfy `g_1 in (0, 529/1600)`, `g_2 in (529/400, 3703/800)`, and both keep the contraction factor `||F||_inf=5/8<1` (independent of `g`). Thus in this pinned local-Wilson + Gaussian-determinant model class, equality holds at two exact positive parameter values while (R1) and (R3) both fail; "iff (R1)&(R3)" is refuted inside the same pinned testbed used for the earlier straddle. This remains a finite/local model statement and is not a 4D Balaban/Wilson counterexample or proof.

---

## 5. Minimal missing lemma and history-independence hierarchy

### 5.1 Minimal missing lemma theorem for the equality/containment branch

**Theorem (minimal missing lemma).** Assume the conditional bundle (O4c)/(localized Lipschitz `c_2^loc`), TAIL with (A-cap) or (A-W), and `(SI+)`, so `V_inf` and (1.1) exist. For the actual-Wilson target:
- `B_eff = B_L` is equivalent to the single scalar matching lemma **(M0)** `Delta0 + Delta_fb = 0`.
- `B_eff <= B_L` is equivalent to the single scalar inequality lemma **(M<=)** `Delta0 + Delta_fb <= 0`.
- A proof of `(R1) and (R3)` proves (M0), but a proof of (M0) does not yield (R1) or (R3) separately. The split `(R1) and (R3)` is equivalent to (M0) only when augmented by an independent proof of (R1) or an independent proof of (R3). In particular, (R1) alone does not imply (M<=): the affine model with `B_0=B_L` and positive feedback has `B_eff=B_L+1/40>B_L`.

*Proof.* Immediate from (1.1) and the exact witnesses of Sections 3-4; the logical implication chain is `(R1)&(R3) => M0 <=> [ (R1)&(M0)<=>(R3) ]`, and the pinned cancellation roots show neither (R1) nor (R3) follows from M0. QED.

**Consequence for the actual-Wilson C11-L4 residual list.** The open leaves are not "prove R1 and prove R3" as two separate zero targets. They are:
1. **Existence/regularity of the actual tail:** `V_inf=(I-M_0)^{-1}R_G` and localized `L,Q` for actual Wilson (with `(O4c)`/Lipschitz `c_2^loc`; inherited conditional).
2. **Actual `(SI+)` step homogeneity** (or an adequate `(SI+_as)` control); `(SI+)` alone does not imply history independence without a tail contraction/weighted-Dini input.
3. **Actual tail capacity contraction or weighted-Dini rate** for the strong `O_h(1)`/history-uniform shooting residual; total contraction is sufficient only for the logarithmic slope (see 5.2).
4. **The single scalar matching lemma (M0) or (M<=)** for the actual Wilson coefficients: evaluate/bound `c_2^0-B_L` and `L(V_inf)+Q(V_inf,V_inf)` together, not as two independent zero conditions. In particular, proving pure-Wilson matching (R1) alone is not sufficient; the feedback must be controlled (its sign and size relative to `Delta0`), and compensation cannot be excluded without it. If a two-clause split is desired, one must independently prove one of (R1),(R3) first and then prove the other under (M0).

### 5.2 Three history-independence levels (synthesis, inherited + exact separations)

The word "history independence" in C11-L4 hides three distinct statements:
- **H1 (pointwise coefficient limit):** `c_2^loc(V_j) -> c_2^loc(V_inf)` along each history. This holds under TAIL with (A-cap)/(A-W) and localized Lipschitz `c_2^loc`.
- **H2 (logarithmic slope/ratio independence):** the weighted average `(A_L/log N) sum_{j<N} c_2^{(N)}(j)/u_j -> B_eff` has the same limit for all histories. Under `(SI+)`, the total-contraction criterion `sum_j c_j = infinity` is sufficient for this logarithmic-slope independence, without any rate assumption; `sum c_j < infinity` leaves a history-dependent slope in the observable class. Total contraction does **not** give a history-uniform `O_h(1)` shooting constant.
- **H3 (strong history-uniform `O_h(1)` shooting residual):** `sum_{j<N}(c_2^{(N)}(j)-B_eff)/u_j = O_h(1)` uniformly in the history ball (needed for the two-sided normal-form window at `B_eff=B_L` and forward containment). This requires capacity contraction `||M_0^a||<=rho<1` or a weighted-Dini decay rate; spectral exclusion of eigenvalue `1` is insufficient in infinite dimension (repaired CE-1 and CE-2), and `(SI+)` alone is insufficient (CE-2 is step-homogeneous with fixed linear `L` yet history-dependent). CE-2 even has `B_eff=B_L` and `c_2(j)->B_L` pointwise while the weighted residual diverges `+Theta(log N/log log N)`.

Thus the "history independence" part of C11-L4 has minimal missing hypothesis: actual `(SI+)` plus capacity contraction/weighted-Dini (or a direct weighted-summability bound on `c_2(j)-c_2^inf`), not `(SI+)` alone and not spectral exclusion of `+1`. The "actual-Wilson `B_eff=B_L`" part has the single minimal missing scalar lemma (M0) (or inequality (M<=)), not a conjunction of independent (R1),(R3) zero lemmas.

---

## 6. Reproducibility, labels, and limits

**Checks.** From the working directory run `python3 checks.py` (pure Python 3 stdlib, exact `Fraction` and rational interval arithmetic; deterministic; no file or network reads); output is `checks.log`. The script checks:
- certified rational intervals for `pi`, `log 13`, `c_G`, `c_*`, `A_L(13)`, `B_L(13)`, including `149/1000 < B_L(13) < 3/20` and `0.058173 < c_* < 0.058174`;
- the affine compensation identities in `Q(B_L)`: `R_*=1/25`, `ell R_*=1/40`, `B_0^*=B_L-1/40`, `B_eff=B_L`, `Delta0=-1/40`, `Delta_fb=+1/40`;
- the six-row truth table of (R1,R3) versus equality/sign, including the Q=0 and Q!=0 compensation rows and the (R1)-only overshoot row;
- the pinned `2x2` testbed: `K^{-1}K=I`, `||F||_inf=5/8`, `(I-F)^{-1}`, `ell((I-F)^{-1})=400/529`, `tau_*(g_1)=1/4`, `tau_*(g_2)=7/2`, `c_2(1/4)=887/6144`, `c_2(1)=-397/6144`, `c_2(7/2)=521/2048`, vertex `167/96`, minimum `-9805/73728`, positive discriminant, exact rational bisection brackets for both roots, and the straddle;
- the pinned cancellation logic: both roots in `(0,167/48)`, `c_2^pure>B_L`, feedback nonzero and equal to `B_L-c_2^pure`, sum zero.

**Labels (once, exact).** The corrected residual criterion (2.1)-(2.2), the splitting lemma, the minimal-missing-lemma implication logic, and all exact rational/interval algebra are `PROVED`. The affine and pinned compensation constructions are `COUNTEREXAMPLE` to the displayed "iff (R1)&(R3)" in the explicitly stated analytic/finite-local model classes; they are not counterexamples to actual 4D SU(2) Wilson. The pinned root locus is `PROVED` exact rational algebra and certified IVT in that finite/local testbed. The history-independence hierarchy is inherited `PROVED`/`COUNTEREXAMPLE` in the scalar/abstract `l^2` classes. All actual-Wilson targets (`c_2^inf=B_L`, `B_eff=B_L` or `<=B_L`, strong history independence, actual `(SI+)`, actual `V_inf`, `(O4c)` unconditional, mass gap, Clay) remain `OPEN`.

**Opening -> result -> ledger change.** Opening: the exact residual `B_eff-B_L=(c_2^0-B_L)+L(V_inf)+Q(V_inf,V_inf)`, its displayed "iff (R1)&(R3)" claim, and the pinned single-plaquette + `2x2` determinant straddle. Result: corrected single scalar compensation criterion (`earlier report`), exact affine compensation counterexamples and full truth table, and two exact positive cancellation roots in the pinned testbed where both (R1),(R3) fail. Ledger change for C11-L4: residual equality condition corrected from a false conjunction to the single scalar identity (M0); (R1)&(R3) reclassified as a sufficient split; exact compensation locus added; minimal missing lemma isolated; actual-Wilson status unchanged (`OPEN`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
