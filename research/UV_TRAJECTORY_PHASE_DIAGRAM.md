# Unified UV-admissible trajectory phase diagram: sharp terminal-h thresholds, non-step-invariant T2 trajectories, and the minimal missing lemma

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | **C13-L4** (critical exponent `nu > 2`, sharp `n0` criteria, trajectory thresholds, actual-Wilson instantiation). Status change: trajectory algebra is unified into one sharp UV-admissible hierarchy; an inherited `T0` sharpness scope error is corrected; the claim that `T2` membership requires step-invariance is refuted by an exact rational UV-admissible history with alternating `b_j`; actual-Wilson instantiation of the `U0` comparisons, `nu > 2` allowance and `n0` bound at large terminal `h` is proved conditional on the printed Balaban/Smith frontier alone, and the minimal missing lemma for the sharper E-free `T2` threshold is isolated as an increment-window condition rather than `b_j == b`. |
| **Exact claims / labels** | `PROVED` (internal band/DS algebra and exact rational arithmetic): Lemma 1 floor `u_k >= h - rho`; Theorem 2 sharp criteria for classes `U0`, `U0`-uniform, `U1`, `I(c,3/2)` and `T2`; strict class separations and sharpness witnesses; exact `n0` and `nu` bounds; piecewise terminal-`h` thresholds and strict chain. `ERRATUM / REFINEMENT`: the `T0` row `D' gamma^2 <= R1` is not necessary on UV-admissible terminal-`h` histories; fixed-`h` sharp criterion is `D'/(h-rho) <= R1` and class-uniform sharp criterion is `D' G2 <= R1` with `G2 = 1/U`, `U = gamma^{-2} + min(A/2,2E)`. `COUNTEREXAMPLE` (admitted DS1/DS2 trajectory class, not actual Wilson): an explicit UV-admissible `T2` history with `b_0 != b_1`, proving `T2` does not imply step-invariance and `STEP_INV` is not necessary for any `T2` conclusion. `PROVED-CONDITIONAL` (on the printed Balaban/Smith frontier): actual exact-shooting trajectory instantiation at large terminal `h` of all `U0` conclusions without `STEP_INV`. `OPEN`: actual 4D SU(2) Wilson existence, continuum measure, mass gap, the E-free `T2` increment-window condition on the actual trajectory, and the mass-gap clustering input. |
| **Scope** | Exact band-system algebra for admitted coupling histories and the DS1/DS2 inputs of Smith section 4, exact rational witnesses, and conditional actual-Wilson trajectory instantiation. No unconditional actual 4D SU(2) Wilson existence, continuum, mass-gap or Clay claim is made. |
| **Constants** | `D' = 3A/2 + 2E`, `rho = max(0, 2E - A/2)`, `delta = min(A/2, 2E)`, `U = h_1 - rho = gamma^{-2} + delta`, `h_1 = gamma^{-2} + 2E`, `R1(beta) = beta(2+beta)`, `R2(beta) = R1/(1+beta)^2`; at `beta = 1/7`: `R1 = 15/49`, `R2 = 15/64`; `U0` terminal threshold `h >= rho + D'/R1`, equal to `(49/10)A + (98/15)E` if `E <= A/4` and `(22/5)A + (128/15)E` if `E >= A/4`; `U1` threshold `h >= (49/10)A + (98/15)E`; `I(1/4,3/2)` and `T2` threshold `h >= (49/10)A`; `n0 = ceil(8E/A)` or `n0 = 1` on `I(1/4,3/2)`; `C_nu = 2^{nu/2+1}/(A(nu-2))`; SU(2) `c_G = 11/(3pi^2)`, `A = c_G log L`. |
| **Files** | `REPORT.md`, `checks.py`, `checks.log`. Exact checker: `120 PASS / 0 FAIL / 120 total`, pure standard library, deterministic, no file reads. |
| **One-line public summary** | One sharp UV-admissible phase diagram reconciles the fixed-`h`, class-uniform, terminal-floor and step-invariant thresholds; an explicit non-step-invariant `T2` trajectory shows step-invariance is sufficient but not necessary, and the minimal missing input for the E-free threshold is an increment window, not constant `b_j`. |
| **Opening exploited** | Prior trajectory-sharp floor theorem (`u_k >= h - rho` and `D' <= R1(h-rho)`), prior three-class phase diagram, prior class-uniform sharp band criterion `D' G <= R1`, prior repaired fixed-terminal-`h` criterion `D'/(h-rho) <= R1`, prior alternating-step second-moment model `b_j = A +- A/10` with `E = A/10`, and conditional step-invariance closure. |
| **Repro** | `python3 checks.py > checks.log` (expected final line `SUMMARY: 120 PASS / 0 FAIL / 120 total`). |

---

## 0. Opening -> result -> ledger change

Prior work left C13-L4 apparently complete at the trajectory-class level, but with three incompatible threshold statements and an over-strong necessity reading:

1. The three-class phase diagram listed `T0` sharp criterion `D' gamma^2 <= R1`, `T1` sharp criterion `D'/h <= R1`, and `T2` sharp criterion `(3A/2)/h <= R1`, while a separate class-uniform criterion gave `D' G <= R1` with `G = 1/U` and a fixed-terminal-`h` criterion gave `D'/(h-rho) <= R1`. These differ because on UV-admissible histories with `h >= h_1` the automatic floor is `h - rho`, not `gamma^{-2}`.
2. The class `T2` was defined by the increment interval `[A/2, 3A/2]` but described as the "step-invariant interval" and its actual-Wilson membership as requiring `STEP_INV` (`b_j == b == A`). However `STEP_INV` is only one sufficient route to the increment bound.
3. Actual-Wilson instantiation was left as "reduced to named open roots" without noticing that combining the automatic floor `h - rho` with the sharp `G`-criterion gives a conditional instantiation at large terminal `h` that needs no step-invariance at all.

This report resolves all three: it proves the unified sharp hierarchy (Theorem 2), records the exact scope correction to the `T0` row, constructs a UV-admissible `T2` history with nonconstant `b_j`, and isolates the genuinely minimal missing lemma for the sharper E-free threshold.

---

## 1. Setup and notation reconciliation

Let `A = A_L > 0`, `E >= 0` be the one-loop transient of the cumulative bound `|B_n - n A| <= E` (not the mass-gap clustering input), `beta > 0`, and `gamma > 0`. Put

\[
h_1 := \gamma^{-2} + 2E,\qquad D' := 3A/2 + 2E,\qquad
\rho := \max(0, 2E - A/2),\qquad \delta := \min(A/2, 2E).
\]

An admitted coupling history is `g_0,\dots,g_N` with `g_j = u_j^{-1/2}`, `u_j >= gamma^{-2}`, and terminal `u_N = h >= h_1`. Write `B_{j+1} := u_j - u_{j+1}` for the actual increments and `B_n := sum_{j<n} b_j` for the cumulative one-loop sums. The printed DS inputs are

\[
|B_{j+1} - b_j| \le C_1\phi(g_j) \le A/2 \quad (DS1),\qquad
|B_n - nA| \le E \quad (DS2),
\]

and Lemma 4.3 of the Smith preprint gives the window band for every `0 <= m < n <= N`, `t = n-m`:

\[
\tfrac12 A t - 2E \le u_m - u_n \le \tfrac32 A t + 2E,
\qquad u_m \ge \tfrac12\bigl(u_n + A t\bigr). \tag{B}
\]

Set `R1(beta) := beta(2+beta) = (1+beta)^2 - 1`, `R2(beta) := R1/(1+beta)^2`. At `beta = 1/7`, `R1 = 15/49` and `R2 = 15/64`.

**Notation conflict resolved.** One prior report used `G` for the maximum coupling `g_max = (min u_j)^{-1/2}` with criterion `D' G^2 <= R1`; another used `G = (min u_j)^{-1}` with criterion `D' G <= R1`. These are the same quantity squared. Below write `G2 := 1/U` for the squared-coupling envelope so that `D' G2 <= R1` is unambiguous.

**Floor identity.** Since `rho + delta = 2E`,

\[
U := h_1 - \rho = \gamma^{-2} + 2E - \rho = \gamma^{-2} + \delta. \tag{1}
\]

Note `U = gamma^{-2} + min(A/2, 2E) >= gamma^{-2}`.

---

## 2. Unified sharp UV-admissible phase diagram

### Lemma 1 (automatic terminal floor; `PROVED`)

For every band history ending at `h = u_N >= h_1` and every `0 <= k <= N`,

\[
u_k \ge h - \rho. \tag{2}
\]

Consequently every such history also satisfies the class-uniform floor `u_k >= U`. The second assertion is sharp: at `h = h_1` one endpoint attains `h_1 - rho = U`.

**Proof.** For `k = N`, `h >= h_1 >= h_1 - rho`. For `k < N`, apply the lower band on `[k,N]` with `t = N-k >= 1`:

`u_k - h >= A t/2 - 2E >= A/2 - 2E >= -rho`, hence `u_k >= h - rho`. Since `h >= h_1`, `h - rho >= h_1 - rho = U`. QED.

### Theorem 2 (sharp threshold hierarchy; `PROVED`)

All statements below concern admitted band histories ending at `h = u_N >= h_1` and both comparisons

\[
g_n \le (1+\beta)\sqrt{n-m}\, g_m,\qquad g_m \le (1+\beta)g_n \qquad (0\le m<n\le N). \tag{3}
\]

In class definitions, `B_{j+1} = u_j - u_{j+1}` are the actual increments.

| Class | Definition | Sharp criterion for both comparisons (3) | Minimal terminal `h` at `beta = 1/7` | Sharp witness when criterion fails |
|---|---|---|---|---|
| `U0(h)` | Band history ending at fixed `h >= h_1` | `D'/(h-rho) <= R1(beta)` | `h >= rho + D'/R1` | `N=2` if `rho>0`, `N=1` if `rho=0` (below) |
| `U0` uniform | Union over all `h >= h_1` | `D' G2 <= R1(beta)`, `G2 = 1/U` | `h_1 - rho >= D'/R1` | same at `h = h_1` |
| `U1(h)` | `U0(h)` plus terminal floor `u_k >= h` for all `k` | `D'/h <= R1(beta)` | `h >= (49/10)A + (98/15)E` | `N=1`, `u = (h+D', h)` |
| `I(c,3/2)`, `0<=c<=3/2` | `U0(h)` plus `cA <= B_{j+1} <= 3A/2` for all `j` | `(3A/2)/h <= R1(beta)` | `h >= (49/10)A` | `N=1`, `u = (h+3A/2, h)` |
| `T2 := I(1/2,3/2)` | increments in `[A/2, 3A/2]` | `(3A/2)/h <= R1(beta)` | `h >= (49/10)A` | same `N=1` witness |

**Proof of `U0(h)`.** By Lemma 1, `u_n >= h - rho` for every `n`. For `t = n-m`:

\[
\frac{g_n^2}{g_m^2} = \frac{u_m}{u_n} = 1 + \frac{u_m-u_n}{u_n} \le 1 + \frac{D't}{h-\rho}
\le 1 + R1(\beta)t \le (1+\beta)^2 t, \tag{4}
\]

using (B), the criterion and `1 + R1 t <= (1+R1)t = (1+\beta)^2 t` for `t >= 1`. Also (B) gives `u_n - u_m <= rho`, so

\[
\frac{g_m^2}{g_n^2} = \frac{u_n}{u_m} = 1 + \frac{u_n-u_m}{u_m} \le 1 + \frac{\rho}{h-\rho} \le 1 + \frac{D'}{h-\rho} \le 1 + R1 = (1+\beta)^2. \tag{5}
\]

The second comparison alone holds iff `rho/h <= R2(beta)`, equivalently `rho/(h-rho) <= R1(beta)`; when `rho = 0` it is trivial.

**Sharpness of `U0(h)`.** Assuming `D'/(h-rho) > R1`. If `rho > 0`, take `N = 2` and

\[
u_2 = h,\qquad u_1 = h - \rho = h + A/2 - 2E,\qquad u_0 = u_1 + D'.
\]

Then `u_1 >= gamma^{-2} + A/2`, all `u_j >= gamma^{-2}`, and (B) holds on all three pairs: differences are `D'` (upper equality), `-rho = A/2 - 2E` (lower equality), and `D' - rho = 2A` inside `[A-2E, 3A+2E]`. The third display holds since `h >= h_1 >= 4E`. Pair `(0,1)` gives

\[
\frac{u_0}{u_1} = 1 + \frac{D'}{h-\rho} > 1 + R1 = (1+\beta)^2,
\]

so the first comparison fails. If `rho = 0`, take `N = 1`, `u_1 = h`, `u_0 = h + D'`; (B) holds with difference `D'` at upper equality and the same ratio computation fails. This proves necessity and sharpness.

**Proof of `U0` uniform.** Lemma 1 gives `u_k >= h - rho >= h_1 - rho = U` for all histories in the union. Applying (4) with `U` in place of `h-rho` gives sufficiency of `D' G2 = D'/U <= R1`. Necessity is the `U0(h_1)` witness above, since `h_1 - rho = U`.

**Proof of `U1(h)`.** Here `u_m, u_n >= h`, so (4) with `h` in place of `h-rho` gives the first comparison under `D'/h <= R1`; (5) with `u_m >= h` gives the second because `rho <= D'`. Sharpness: `N=1`, `u_1 = h`, `u_0 = h + D'` lies in `U1(h)`, satisfies (B) (`D'` is the upper equality and `u_0 >= (h+A)/2`), and has `u_0/u_1 = 1 + D'/h > (1+\beta)^2` when `D'/h > R1`.

**Proof of `I(c,3/2)`.** Since all increments are at least `cA >= 0`, `u_m >= u_n >= h` for `m < n`; hence the second comparison is trivial (`g_m <= g_n`). Also `u_m - u_n = sum_{j=m}^{n-1} B_{j+1} <= (3A/2)t`, so

\[
\frac{g_n^2}{g_m^2} = 1 + \frac{u_m-u_n}{u_n} \le 1 + \frac{(3A/2)t}{h} \le 1 + R1(\beta)t \le (1+\beta)^2 t
\]

under `(3A/2)/h <= R1`. Sharpness: `N=1`, `u_1 = h`, `u_0 = h + 3A/2` has increment `3A/2` in `[cA,3A/2]` for every `c <= 3A/2` and violates the first comparison when `(3A/2)/h > R1`. Since `T2 = I(1/2,3/2)`, the same proof and witness apply to `T2`.

### Terminal-`h` thresholds at `beta = 1/7`

Write `R1 = 15/49`. For `U0(h)`, `h >= rho + D'/R1`, i.e.

\[
h \ge \begin{cases}
\dfrac{49}{10}A + \dfrac{98}{15}E, & 0 \le E \le A/4,\\[2mm]
\dfrac{22}{5}A + \dfrac{128}{15}E, & E \ge A/4.
\end{cases} \tag{6}
\]

The two branches agree at `E = A/4`, where `D' = 2A`, `rho = 0`, and `h >= (49/15)(2A) = 98A/15 = (22/5 + 128/60)A = (22/5 + 32/15)A = 98A/15`. For `U1(h)`: `h >= D'/R1 = (49/10)A + (98/15)E`. For `I(c,3/2)` and `T2`: `h >= (3A/2)/R1 = (49/10)A`. Thus

\[
h_{U0} \ge h_{U1} \ge h_{T2},\qquad
h_{U0} - h_{U1} = \rho,\qquad
h_{U1} - h_{T2} = \frac{98}{15}E. \tag{7}
\]

Both inequalities are strict when `E > 0` (the first when additionally `rho > 0`), and all three collapse to `h >= (49/10)A` when `E = 0`.

### Strict class inclusions and exact separators

- `U1` is strictly contained in `U0`: the repaired witness `A=1, E=2, beta=1/10, gamma=1/5, h=29`, `u=(31,51/2,29)` lies in `U0` and satisfies `D'/h = 11/58 <= R1 = 21/100`, `rho/h = 7/58 <= R2 = 21/121`, but `u_1 = 51/2 < 29 = h` (not `U1`) and `D'/(h-rho) = 11/51 > 21/100`, so the pair `(0,1)` ratio is `62/51 > 121/100`.
- `I(1/4,3/2)` is strictly contained in `U1`: `A=E=1, gamma=1/2, h=6`, `u=(7,6,6)` lies in `U1` (increments `1,0`, all `u_j >= 6`, band holds) but increment `0 < A/4 = 1/4`, so it is not in `I(1/4,3/2)`.
- `T2` is strictly contained in `I(1/4,3/2)`: `A=E=1, gamma=1/2, h=6`, `u=(25/4,6)` has increment `1/4 in [1/4,3/2]` but not in `[1/2,3/2]`.
- The T2 threshold is strictly weaker than the U1 threshold at the same `h`: at `A=E=1, h=6, beta=1/7`, `D'/h = 7/12 > 15/49` (U1 criterion fails) while `(3A/2)/h = 1/4 <= 15/49` (T2 criterion holds). The `T2` slope-`A/2` history `u=(7,13/2,6)` satisfies all comparisons.
- If `E = 0`, then `rho = delta = 0`, `U = gamma^{-2} = h_1`, `U0 = U1`, and (B) with `t = 1` gives `A/2 <= B_{j+1} <= 3A/2` for every admitted band history; hence `T2` holds automatically and all three thresholds coincide at `h >= (49/10)A`.

### Sharp `n0` and `nu > 2` in the unified classes

- **`nu > 2` survives unchanged (`PROVED`).** Proposition 4.38 uses only (B) and gives, for every admitted history through `n` and every `nu > 2`,

\[
\sum_{j=0}^{n} g_j^\nu \le g_n^\nu + C_\nu g_n^{\nu-2},\qquad
C_\nu = \frac{2^{\nu/2+1}}{A(\nu-2)}. \tag{8}
\]

With envelope `g_n <= (h-rho)^{-1/2}` on `U0` or `g_n <= h^{-1/2}` on `U1`/`I(c,3/2)`, the converted allowance `(g_max^2 + C_nu) g_max^4 <= theta_B` is satisfiable for all sufficiently large `h` because `g_max^2 -> 0`. At `nu = 2` the slope-`A/2` history `u_{N-j} = h + (A/2)j` lies in `T2` (hence `I(1/4,3/2)`), satisfies DS1 with `b_j = A`, `epsilon_j = -A/2` at the DS1 boundary, and DS2 with `B_n = nA`, and has logarithmic divergence of `sum g_j^2` with sharp slope `2/A`. For `nu < 2` the sum diverges like a power. The exponent `kappa = 6` suffices for the uniform algebraic `g_n^{kappa-6}` form, and `kappa >= 7` gives a strictly decaying factor; this is unchanged from prior reports.
- **`n0 = ceil(8E/A)` on `U0`/`U1`.** For `m = N-k >= 1`, (B) gives `u_k - h >= A m/2 - 2E`, which is at least `(A/4)m` for every `m >= 8E/A`. Hence with `n0 = ceil(8E/A)`, `u_k >= h + (A/4)(N-k)` for all `m >= n0`. Sharpness is the clamped extremal in `T1 subset U0`:

\[
u_{N-m} = h + \max(0, A m/2 - 2E)\qquad (0\le m\le N), \tag{9}
\]

which satisfies (B), terminal floor `u_k >= h`, and admittedness when `h >= h_1`. For `A = E = 1`, `gamma = 1/2`, `h = 6`, `N = 10`, this is

\[
u = (9, 17/2, 8, 15/2, 7, 13/2, 6, 6, 6, 6, 6),
\]

with `n0 = 8`: `u_{10-m} - h < (A/4)m` for `m = 1,\dots,7` and equality at `m = 8`. Scaling by `M = 250000000000` and taking `A = E = M`, `h = 6M`, `gamma = 10^{-6}` gives an integer UV-admissible witness with `h = h_1 = 1.5\times 10^{12}`.
- **`n0 = 1` on `I(1/4,3/2)` and `T2`.** Since `B_{j+1} >= A/4`, `u_{N-m} - h >= (A/4)m` for every `m >= 1`; the coefficient `1/4` is sharp (witness increment `A/4`) and no larger coefficient follows in `I(1/4,3/2)`.

---

## 3. Refinements and erratum to the inherited `T0/T1/T2` phase diagram

### 3.1 `T0` sharpness scope erratum

The prior `T0` row stated `D' gamma^2 <= R1(beta)` as the sharp criterion "on admitted band histories". This is correct only for the larger class with unconstrained terminal `u_N` (or with no lower bound `h >= h_1`). On UV-admissible histories ending at `h >= h_1`, the automatic floor `h - rho >= gamma^{-2}` implies:

- `D' gamma^2 <= R1` is **sufficient but not necessary**;
- the sharp fixed-terminal-`h` criterion is `D'/(h-rho) <= R1` (Theorem 2, `U0(h)`);
- the sharp class-uniform criterion over all `h >= h_1` is `D' G2 <= R1`, `G2 = 1/U = gamma^2/(1 + delta gamma^2)`.

Exact rational separator: `A=1, E=2, beta=1/10, gamma=10/51` (`gamma^2 = 100/2601`), `h = h_1 = 3001/100`, `U = 2651/100`, `u = (3201/100, 2651/100, 3001/100)`. Then `D' gamma^2 = 550/2601 > 21/100 = R1` fails the old condition, while `D' G2 = 50/241 <= 21/100` holds and all comparisons hold. The `T1` row `D'/h <= R1` survives as the sharp `U1` criterion, and `T2` row `(3A/2)/h <= R1` survives, but its class must not be identified with step-invariance.

### 3.2 `T2` does not imply step-invariance (`COUNTEREXAMPLE`, DS/band class)

Take `A = 10^{10}`, `E = 10^9`, `gamma = 10^{-6}` (so `gamma^{-2} = 10^{12}` and `gamma < e^{-10}`, certified by `e^{10} < 10^6`), `h = h_1 = 1.002\times 10^{12}`, and

\[
b = \left(\frac{11}{10}A,\frac{9}{10}A\right),\qquad \epsilon = (0,0),\qquad
u = \left(h + \frac{11}{10}A + \frac{9}{10}A,\ h + \frac{9}{10}A,\ h\right).
\]

Exact checks:

- `b_0 != b_1`, so step-invariance `b_j == b` fails.
- `DS1`: `|B_{j+1} - b_j| = 0 <= A/2`.
- `DS2`: `B_0 = 0`, `B_1 = 11A/10` (deviation `+A/10 = E`), `B_2 = 2A` (deviation `0`); extending `b_j = 11A/10` for even `j` and `9A/10` for odd `j`, `|B_n - nA| = E` for odd `n` and `0` for even `n`, so (DS2) holds for every `n`.
- `u_j >= 10^{12} = gamma^{-2}` for all `j`, `u_2 = h = h_1`.
- (B) holds on all pairs: increments `11A/10` and `9A/10` lie in `[A/2 - 2E, 3A/2 + 2E] = [3A/10, 17A/10]`; the two-step difference `2A` lies in `[A - 2E, 3A + 2E] = [8A/10, 32A/10]`; the third display holds since `h >= 4E`.
- Increments `11A/10` and `9A/10` lie in `[A/2, 3A/2] = [A/2, 3A/2]`, so the history is in `T2`.
- `(3A/2)/h = (1.5\times 10^{10})/(1.002\times 10^{12}) <= 15/49`, and all comparisons hold; the `n0 = 1` window bound holds.

This is an admitted DS1/DS2 trajectory in `T2` with nonconstant `b_j`. It does not contradict the conditional implication `STEP_INV => T2` (which uses `b_j == A` to get the stronger interval `[A/2,3A/2]`), but it refutes any reading of `T2` membership as requiring step-invariance and shows `STEP_INV` is not necessary for any `T2` conclusion. The construction is a scaled exact version of the prior alternating-step `b_j = A +- A/10` model (`E = A/10`). Note also that `I(1/4,3/2)` strictly contains `T2` and already gives all the same `(3A/2)/h` comparison, `n0 = 1` and `nu` conclusions, so `I(1/4,3/2)` is a strictly weaker sufficient class than the step-invariant route.

A simple sufficient near-step-invariance condition is: if `|b_j - A|`-type control gives `b_j in [3A/4, A]` for every `j`, then worst-case DS1 (`|epsilon_j| <= A/2`) yields `B_{j+1} in [A/4, 3A/2]`, i.e. membership in `I(1/4,3/2)` without `b_j` constant. With the actual (often much tighter) two-loop bound `|epsilon_j| <= eta_j`, the window is `b_j in [A/4 + eta_j, 3A/2 - eta_j]`, still far weaker than `b_j == A`.

---

## 4. Minimal missing lemma for actual-Wilson instantiation

### 4.1 What is already instantiated conditional on the printed frontier

The exact-shooting trajectory of Smith Proposition 4.17 / Theorem 4.8 exists for every `N >= 1` and every `h >= h_1`, is admitted (`g_j in (0, gamma]`, `u_N = h`), and satisfies (B) and the DS inputs under the printed Balaban/Smith frontier (with the known source-reading qualifications on the large-field input). No step-invariance is needed for either (B) or the following:

**Corollary 3 (conditional actual-Wilson trajectory instantiation at large `h`; `PROVED-CONDITIONAL`).** Fix `L`, `beta in (0,1/7]`, and finite `E` of the one-loop theorem. For every `N >= 1`, any terminal

\[
h \ge \max\left\{h_1,\ \rho + \frac{D'}{R1(\beta)}\right\}
\]

(and large enough that `(g_max^2 + C_nu) g_max^4 <= theta_B` with `g_max^2 <= (h-rho)^{-1}`) has an exact-shooting trajectory satisfying: the floor `u_k >= h - rho`, both comparisons (3), the `nu > 2` power-sum allowance with `C_nu`, and the lower-window bound `u_k >= h + (A/4)(N-k)` for all `N-k >= n0 = ceil(8E/A)`. In particular the `U0` trajectory conclusions of C13-L4 are conditionally instantiated for actual 4D SU(2) Wilson trajectories at large terminal `h` on the printed Balaban/Smith frontier alone, without `STEP_INV`.

This removes the prior impression that actual-Wilson instantiation of C13-L4 needs either a numerical bound on `E` (for `gamma`) or `STEP_INV` (for `T2`). The price is that the terminal `h` threshold depends on `E` and `rho`; the E-free threshold `h >= (49/10)A` is the sharper statement that does require extra input.

### 4.2 Minimal missing lemma for the E-free `T2` threshold (and `n0 = 1`)

Suppose one wants to lower the terminal threshold from `h >= rho + D'/R1` to the E-free value `h >= (3A/2)/R1 = (49/10)A`, together with `n0 = 1`. By Theorem 2, in the class of all admitted band histories this is impossible: the sharp `U0` criterion is necessary and sufficient. The exact extra datum needed is an increment-window (or equivalent cumulative-slope) condition, not `b_j == b`:

\[
(\mathrm{M}_{1/4})\qquad \frac{A}{4} \le B_{j+1} = u_j - u_{j+1} \le \frac{3A}{2}\quad\text{for all }0\le j<N, \tag{10}
\]

equivalently the cumulative pair: terminal floor `u_k >= h` for all `k`, upper slope `u_m - u_n <= (3A/2)(n-m)` for all `m<n`, and lower window `u_{N-m} - h >= (A/4)m` for all `m >= 1`. Any of these implies membership in `I(1/4,3/2)` (pointwise form (10) is sufficient; the cumulative form is the exact minimal form for the two conclusions separately). The sharpness witness `u = (h+3A/2, h)` shows the upper constant `3A/2` cannot be lowered, and the witness `u = (h+A/4, h)` shows the lower constant `A/4` for `n0 = 1` is sharp. `STEP_INV` implies (10) via DS1 (indeed it implies the stronger `[A/2,3A/2]` interval), but the alternating-`b_j` history of section 3.2 shows `STEP_INV` is not necessary. For the actual exact-shooting trajectory, `(\mathrm{M}_{1/4})` is **OPEN**: nothing in the printed DS1/DS2 bounds forces it (the alternating model satisfies DS1/DS2 with nonconstant `b_j`), though a direct per-step estimate on `b_j` near `A` (section 3.2) would suffice.

### 4.3 Minimal missing lemma for the `U1` threshold

If instead one only wants the terminal-floor criterion `D'/h <= R1` (threshold `h >= D'/R1 = (49/10)A + (98/15)E`), the exact extra datum is the terminal floor

\[
(\mathrm{F})\qquad u_k \ge h = u_N\quad\text{for all }0\le k\le N. \tag{11}
\]

It is strictly weaker than `STEP_INV` and strictly weaker than `(\mathrm{M}_{1/4})` in the sense that `I(1/4,3/2) subset U1` and `T1 \ I(1/4,3/2)` is nonempty (witness `u=(7,6,6)`). By (B), `u_{N-m} - h >= A m/2 - 2E`, so `(\mathrm{F})` is automatic for every integer

\[
m \ge m_0 := \left\lceil \frac{4E}{A}\right\rceil,
\]

and only the last `m_F := max(0, m_0 - 1)` steps `m = 1,\dots,m_F` can fail. For example `E/A = 0, 1/8, 1/4, 1/3, 1/2, 1, 2, 5/2` gives `m_F = 0, 0, 0, 1, 1, 3, 7, 9`. Thus the minimal missing lemma for `U1` actual-Wilson instantiation is a finite terminal-tail positivity statement, not full step-invariance.

### 4.4 Frontier summary for C13-L4

1. `U0` comparisons, `nu > 2` allowance, `n0 = ceil(8E/A)` at `h >= rho + D'/R1`: `PROVED-CONDITIONAL` on the printed Balaban/Smith frontier, no `STEP_INV`.
2. `U1` threshold `D'/h <= R1`: `PROVED-CONDITIONAL` on printed frontier plus terminal tail `(\mathrm{F})` on at most `m_F` last steps; `OPEN` for the actual trajectory.
3. E-free `T2` threshold `h >= (49/10)A` and `n0 = 1`: `PROVED` in class `I(1/4,3/2)`, which strictly contains `T2`; `STEP_INV` is sufficient but not necessary; the exact minimal missing lemma is `(\mathrm{M}_{1/4})`, `OPEN` for the actual trajectory.
4. Actual 4D SU(2) Wilson existence, continuum measure, mass gap and Clay remain `OPEN`.

---

## 5. Certification and reproduction

`checks.py` is pure Python 3 standard library, deterministic, uses `fractions.Fraction` throughout, reads no files, and prints `SUMMARY: 120 PASS / 0 FAIL / 120 total`. Sections:

1. Base constants and identities: `R1/R2` at `beta = 1/7, 1/10`, `R1/R2 = (1+beta)^2`, `1+R1 t <= (1+beta)^2 t`, `rho+delta = 2E`, `h_1-rho = gamma^{-2}+delta`, piecewise `U0` threshold and continuity at `E=A/4`.
2. Inherited floor and repaired witnesses: `A=E=2, h=24, u=(28,28,21,24)`; `A=1,E=2,beta=1/10,gamma=1/5,h=29,u=(31,51/2,29)`; `h=30` sufficiency witness; rational-`gamma` class-uniform witness `u=(3201/100,2651/100,3001/100)`.
3. Unified thresholds and strict separations: `U1` sharpness witness, `E=0` equality boundary, `T2` failure witness, `U0 \ U1`, `U1 \ I(1/4,3/2)`, `I(1/4,3/2) \ T2`, threshold chain algebra, `n0 = 1` coefficient sharpness.
4. Alternating-`b_j` `T2` witness: all DS1/DS2, band, admittedness, increment-window, threshold and comparison checks, plus extension of DS2 to `n = 1,\dots,12`.
5. Minimal tail count `m_F = max(0, ceil(4E/A)-1)` across eight `E/A` values.
6. Power sums for `nu = 4,6,8,10`, `kappa = 6,7,8,10` algebra, clamped extremal sharp `n0 = 8` unscaled and scaled to `gamma = 10^{-6}`.
7. SU(2) constants: `11/(3pi^2)` enclosed by rational `pi` bounds in `(0.369,0.372)`, `A=E=1` thresholds `194/15`, `343/30`, `49/10`, large-`h` allowance, exact Taylor bound `e^{10} < 10^6`.
8. Endpoint sanity checks.

File hashes (SHA-256): `checks.py` `c9f9eea613abccaed5d278d85cf1ecf73cd414db980b9e847eac318d44fc9c93`; `checks.log` `2de3f270e1365115e0b7edefaac9b5a88388b0f8602c12700bd06c9cd251456a`.

**Credits.** A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0, including the deposited TeX snapshot used for the inherited band/DS constants; T. Balaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 (publisher OCR extracts, cited only). Prior wave reports are cited by theorem and constant position, not copied.

---

## 6. Final labels

- **`PROVED`**: Lemma 1 floor; Theorem 2 sharp criteria and proofs for `U0(h)`, `U0` uniform, `U1(h)`, `I(c,3/2)`, `T2`; exact threshold formulas (6), chain (7); strict separations; `nu > 2` power-sum bound, `n0` sharpness and `kappa` algebra; all 120 exact rational checks.
- **`ERRATUM / REFINEMENT`**: `T0` row `D' gamma^2 <= R1` not sharp on UV-admissible `h >= h_1`; corrected fixed-`h` and class-uniform criteria.
- **`COUNTEREXAMPLE`** (admitted DS1/DS2 trajectory class only, not actual Wilson): UV-admissible `T2` history with alternating nonconstant `b_j`; proves `T2` does not force step-invariance.
- **`PROVED-CONDITIONAL`** on the printed Balaban/Smith frontier: actual exact-shooting trajectory `U0` conclusions at large `h`, without `STEP_INV`.
- **`OPEN`**: actual 4D SU(2) Wilson existence, continuum, mass gap, Clay; actual trajectory membership in `(\mathrm{F})` and `(\mathrm{M}_{1/4})`; mass-gap clustering input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
