# Exact optimum for the dyadic defect-doubling constant, sharp seed threshold, and improved certified gap rate

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | 1. `PROVED` (exact rational algebra and optimization): for Smith's Lemma 10.75 scalar envelope, the minimum of `C = 8c_0 + 4c_1 + 2c_2 + c_3` over all admissible four-step tuples at seed threshold `s` is attained by the greedy tuple `b_k = phi^k(s)/s`, `c_k = g(phi^k(s))/s^2`, where `y(u) = u(6+u)/(6-2u)`, `g(u) = y(u)^2/(2-y(u)^2)`, `phi(u) = 2u+g(u)`; hence `C_opt(s) = sum_{k=0}^3 2^(3-k) g(phi^k(s))/s^2`. This turns a prior numerical optimality diagnostic into a proved exact minimum. 2. `PROVED`: `q(s) = s C_opt(s)` is strictly increasing on the domain; its unique root `q(s_opt) = 1` satisfies the exact rational bracket `14658165750861829/10^18 < s_opt < 14658165750861830/10^18`, i.e. `s_opt = 0.014658165750861829...`; a scalar-envelope certificate exists at threshold `s` iff `s < s_opt`. 3. `PROVED` (exact rational, at the printed seed `s_* = 2/137`): `C_opt(2/137)` is an exact rational with 1449-digit numerator and 1447-digit denominator (decimal `68.18220917410440074478...`), strictly below the prior rational constant `426149/6250` by more than `1/1000`; `q_opt = (2/137) C_opt(2/137) = 0.9953607178701372371501...`, `1-q_opt = 0.0046392821298627628498... > 463/100000`. 4. `PROVED`: `-log q_opt > x + x^2/2` with `x = 1-q_opt > 463/100000` yields the certified uniform gap rate `m >= ell_0^{-1} log(1/q_opt) > 29/(6250 ell_0) = 0.00464/ell_0`, improving the prior clean bound `23/(5000 ell_0)` by the exact factor `116/115`; an exact orbit/trace table is certified for `j = 0..5`. 5. `PROVED` (comparison table): Smith's printed constants give iteration threshold exactly `25/1708 = 0.0146370023...` (`C_* s = 1` there, all Step-5 inequalities still valid); the rounded decimal constants `426149/6250` are admissible only up to a certified bracket around `0.014598854972509335` (a `3.15e-7` window above `2/137`), while the optimized envelope reaches `s_opt = 0.014658165750861829...`. |
| Scope | Exact finite algebra, monotone optimization, rational bracketing, and reproducible pure-stdlib checks for the conditional dyadic defect-doubling step (Smith Lemma 10.75 / Proposition 10.76) of the constructive continuum chain. No analytic input is proved. Actual 4D SU(2) Wilson seed `E` (`D_N(h;ell_0) <= 2/137`), `(I1)`, `(I2)`, the Remark 4.7 source reading, UV-OS, existence and mass gap remain `OPEN`. |
| Constants | `y(u)=u(6+u)/(6-2u)`, `g(u)=y(u)^2/(2-y(u)^2)`, `phi(u)=2u+g(u)`; `C_opt(2/137)=P/Q` (1449/1447 digits) `= 68.18220917410440074478...`; `C_new=426149/6250`, `C_*=1708/25`; `q_opt=0.9953607178701372371501...`; `1-q_opt=0.0046392821298627628498...`; gap bound `29/6250 = 0.00464 > 23/5000 = 0.0046 > log(3425/3416) ~ 0.0026312`; `s_*=2/137`; `s_opt bracket = [14658165750861829/10^18, 14658165750861830/10^18]`; rounded-constant threshold `sW bracket = [14598854972509335/10^18, 14598854972509336/10^18]`; Smith printed threshold `25/1708`; fixed-constant validity boundary `s_max in (0.014675034486163920, 0.014675034486216393)`. |
| Files | `REPORT.md` (this report); `certify.py` (pure Python 3 standard library, deterministic, no file reads); `certify.log` (53 PASS / 0 FAIL). |
| One-line public summary | Exact optimum of the scalar dyadic defect-doubling certificate at the `2/137` seed, its sharp maximal seed threshold `0.014658165750861829...`, and a certified gap rate `> 29/(6250 ell_0)` improving `23/(5000 ell_0)`. |
| Opening exploited | The prior sharpened dyadic certificate (`C_new = 426149/6250`, `q_new = 426149/428125`, gap `> 23/(5000 ell_0)`) left its optimality as a numerical diagnostic without a proved monotonicity argument, no certified threshold, and no comparison with fixed constants; the fixed-constant boundary `s_max` was computed for Smith's printed constants only. |
| Ledger item moved | `C13-L1` (terminal constructive-continuum step: dyadic defect doubling and certified uniform gap rate) moved from a numerical optimality diagnostic plus a fixed `23/5000` gap constant to a `PROVED` exact optimum, a sharp self-consistent seed threshold with an exact rational bracket, and the strictly stronger gap constant `29/6250`; actual-Wilson UV-OS/existence/mass gap remains `OPEN`. |

---

## 0. Opening -> result -> ledger change

Smith's dyadic doubling lemma (Lemma 10.75 of the existence preprint) turns a fixed-box defect bound `delta_0 = D_N(h;ell_0) <= s_* = 2/137` into a quadratic iteration `delta_{j+1} <= C delta_j^2`, where the constant `C = 8c_0+4c_1+2c_2+c_3` is built from four scalar row constants `(b_k,c_k)` satisfying explicit rational inequalities at threshold `s`. A prior sharpening replaced Smith's printed `C_* = 1708/25` by `C_new = 426149/6250`, obtaining `q_new = 2C_new/137 = 426149/428125` and the certified gap rate `> 23/(5000 ell_0)`. That report recorded the optimal attainable `C` only as a numerical diagnostic (`C_opt ~ 68.1822091741`), asserted monotonicity of `c(b)` without proof, gave no threshold analysis, and did not compare the admissible ranges of the fixed constants.

The present computation settles all three points exactly:

1. It proves that the greedy tuple is the global minimum of `C` over all admissible four-step tuples at every threshold `s`, with an exact closed recursion `phi(u) = 2u + g(u)`.
2. It proves `q(s) = s C_opt(s)` strictly increasing and brackets its unique root `s_opt = 0.014658165750861829...` by exact rationals with proved signs `q(s_lo) < 1 < q(s_hi)`.
3. At `s_* = 2/137` it computes the exact rational `C_opt(2/137)` (1449/1447 digits), improves the certified gap constant from `23/5000` to `29/6250`, and certifies the orbit/trace bounds.

Ledger status change: `C13-L1` terminal dyadic-doubling/gap-rate certificate advances from `NUMERICAL` optimality and fixed `23/5000` to `PROVED` exact optimum, sharp threshold and `29/6250` gap rate. The actual-Wilson input `E` and the analytic UV-OS inputs remain `OPEN`.

---

## 1. Setup: Smith's scalar envelope

Let `rho(u) = (1+u/6)/(1-u/3) = (6+u)/(6-2u)` for `0 <= u < 3`, so `rho(0)=1` and `rho` is increasing and positive. Put

`y(u) = u rho(u) = u(6+u)/(6-2u)`, `g(u) = y(u)^2/(2-y(u)^2)` (defined when `y(u)^2 < 2`), `phi(u) = 2u + g(u)`.

Smith Step 5 uses constants `b_0=1, b_1,b_2,b_3, c_0,c_1,c_2,c_3 > 0` satisfying, at a threshold `s`,

- `b_k s < 1/4` (so `rho(b_k s)` is defined),
- `(b_k s rho(b_k s))^2 < 2`,
- `c_k >= f(b_k,s) := b_k^2 rho(b_k s)^2 / (2 - (b_k s rho(b_k s))^2) = g(b_k s)/s^2` for `k=0,1,2,3`,
- `2 b_k + c_k s <= b_{k+1}` for `k=0,1,2`,

and sets `C = 8 c_0 + 4 c_1 + 2 c_2 + c_3`. When `C s < 1` (or `<= 1` with strict inequality for the gap), iteration of `delta_{j+1} <= C delta_j^2 <= (Cs) delta_j` gives `0 < delta_j <= C^{-1} (Cs)^{2^j}` and `gap >= ell_0^{-1} log(1/(Cs))`; the trace bound gains the prefactor `2/C` at `q = Cs`.

Define the greedy tuple at threshold `s`:

`b_k^*(s) = phi^k(s)/s`, `c_k^*(s) = g(phi^k(s))/s^2` (`phi^0(s)=s`),

and `C_opt(s) = 8 c_0^* + 4 c_1^* + 2 c_2^* + c_3^* = sum_{k=0}^3 2^{3-k} g(phi^k(s))/s^2`, `q(s) = s C_opt(s) = sum_{k=0}^3 2^{3-k} g(phi^k(s))/s`.

## 2. Theorem 1: exact optimality of the greedy tuple (`PROVED`)

**Theorem 1.** Fix `s > 0` and suppose all quantities below lie in the domain `0 < u < 3`, `y(u)^2 < 2`. Let `(b_0=1,b_1,b_2,b_3,c_0,c_1,c_2,c_3)` be any tuple satisfying the four Step-5 conditions at threshold `s`. Then

`b_k >= phi^k(s)/s` and `c_k >= g(phi^k(s))/s^2` for `k=0,1,2,3`, and hence `C >= C_opt(s)`.

Equality is attained by the greedy tuple `(b_k^*, c_k^*)`, provided it satisfies `b_k^* s < 1/4` (which holds for all `s <= s_hi` below, since `phi^3(s_hi) < 1/4`).

**Proof.** All claims are exact rational-function identities, verified symbolically in `certify.py` (A1-A11).

1. `y` is strictly increasing and strictly convex on `[0,3)`. Indeed with `P=u^2+6u`, `Q=6-2u`, `P'Q - P Q' = 36+12u-2u^2 > 0` on `[0,3)` (the quadratic is positive at `u=0` and at `u=3`, hence on the interval), so `y' > 0`; and `(P'Q-PQ')' Q - (P'Q-PQ') Q' = 144 - 24u + 4u^2 = 4(u^2-6u+36)` has discriminant `36-144 = -108 < 0`, so `y'' = 4(u^2-6u+36)/(6-2u)^3 > 0` on `[0,3)`.
2. On `y^2 < 2`, `z(y) = y^2/(2-y^2)` satisfies `z'(y) = 4y/(2-y^2)^2 > 0` and `z''(y) = (8+12y^2)/(2-y^2)^3 > 0`.
3. Therefore `g = z o y` satisfies `g(0)=0` and `g''(u) = z''(y)(y')^2 + z'(y) y'' > 0`; so `g` is strictly increasing and strictly convex, and `h(u) := g(u)/u` is strictly increasing on `(0,u_dom)` (convexity with `g(0)=0` gives `h' = (u g' - g)/u^2 > 0`).
4. Induct on `k`. For `k=0`, `b_0=1=phi^0(s)/s`. If `b_k >= phi^k(s)/s` (write `u_k^* = phi^k(s)`), monotonicity of `f(.,s)` (since `f(b,s)=s^{-2} g(bs)` and `g` is increasing) gives `c_k >= f(b_k,s) >= f(b_k^*,s) = g(u_k^*)/s^2`; then `b_{k+1} >= 2 b_k + c_k s >= 2 b_k^* + c_k^* s = (2 u_k^* + g(u_k^*))/s = phi(u_k^*)/s = phi^{k+1}(s)/s`. This proves the induction; for `c_3` the same lower bound holds. Weighted summation with positive weights `(8,4,2,1)` gives `C >= C_opt(s)`. The greedy tuple achieves equalities in each constraint by construction, and direct substitution verifies all four Step-5 conditions whenever its `b_k^* s < 1/4` and `y(b_k^* s)^2 < 2`. QED

**Remarks.** The proof also holds on the larger natural domain `y(b_k s)^2 < 2` (not just `b_k s < 1/4`), since `y`, `z`, `g` are strictly increasing and `g` strictly convex there. The check script verifies the polynomial derivative identities exactly with integer-polynomial arithmetic and samples the monotonicity of `g(u)/u` and `phi(u)/u = 2 + g(u)/u` on rational grids.

## 3. Theorem 2: sharp self-consistent seed threshold (`PROVED`)

**Theorem 2.** On `(0, s_dom)` (the interval where `phi^k(s)` remains in the domain `y^2 < 2`), `q(s) = s C_opt(s) = sum_{k=0}^3 2^{3-k} g(phi^k(s))/s` is continuous and strictly increasing, with `q(0+) = 0`. Hence there is a unique `s_opt > 0` with `q(s_opt) = 1`, and a scalar-envelope certificate of Smith Lemma 10.75's four-step type exists at threshold `s` if and only if `s < s_opt` (with `s <= s_opt` for the non-strict iteration).

**Proof.** Continuity is immediate from the rational formulas. For `s_1 < s_2`, each `u_k(s) = phi^k(s)` is strictly increasing in `s` (induction: `phi` is strictly increasing). Write

`g(u_k(s))/s = [g(u_k(s))/u_k(s)] * [u_k(s)/s]`.

The first factor is strictly increasing in `s` because `g(u)/u` is strictly increasing and `u_k(s)` is strictly increasing. For `k=0`, `u_0(s)/s = 1`. For `k >= 1`, `u_{k+1}(s)/s = (u_k(s)/s) * (phi(u_k(s))/u_k(s)) = (u_k(s)/s) * (2 + g(u_k(s))/u_k(s))`; a product of positive strictly increasing functions is strictly increasing, so by induction every `u_k(s)/s` is strictly increasing. Therefore every summand, and hence `q(s)` with positive weights, is strictly increasing on `(0,s_dom)`. As `s -> 0+`, `g(u)/u -> 0`, so `q(s) -> 0`. Since `q` is continuous and strictly increasing, it has at most one zero of `q(s)-1`; exact rational signs below show one exists. QED

**Certified bracket and ordering.** Exact `Fraction` bisection on the grid `k/10^18` gives

`14658165750861829/10^18 < s_opt < 14658165750861830/10^18`,

i.e. `s_opt = 0.014658165750861829...`, with exact signs `q(14658165750861829/10^18) < 1 < q(14658165750861830/10^18)`. Both endpoints are verified to satisfy all greedy admissibility constraints (`b_k^* s < 1/4`, `y^2 < 2`, equalities for `c_k` and recursion). The exact ordering is

`2/137 = 0.014598540145985401... < 25/1708 = 0.014637002341920374... < s_opt = 0.014658165750861829... < 1/C_new = 6250/426149 = 0.014666... < s_max = 0.014675034486...`.

**Remark (fixed constants vs optimized envelope).** The numerical value `s_max` from the prior fixed-constant computation is the boundary where the four Step-5 inequalities for Smith's *printed* constants `(b_k,c_k)` fail; it is not the iteration threshold. For Smith's printed constants, all four Step-5 inequalities are verified to hold at `s = 25/1708`, and `C_* s = (1708/25)(25/1708) = 1` there; hence `q = C_* s < 1` exactly for `s < 25/1708`. For the rounded decimal constants giving `C_new = 426149/6250`, exact bisection shows admissibility holds at `sW_lo = 14598854972509335/10^18 = 0.014598854972509335` and fails at `sW_lo + 10^-18` (a window of only `3.15e-7` above `2/137`; `q < 1` still holds there). Re-optimizing the tuple as a function of the threshold raises the admissible envelope threshold to `s_opt = 0.014658165750861829...`, which is `0.00002116...` (`0.1446%`) above Smith's fixed-constant threshold `25/1708` and `0.00005931...` above the rounded-constant admissibility boundary.

## 4. Theorem 3: exact optimum at `2/137` and sharpened gap rate (`PROVED`)

At `s_* = 2/137`, the greedy tuple is

- `b_0 = 1`;
- `b_1 = 2.007407543502719...`, `b_2 = 4.045119167112957...`, `b_3 = 8.21721426549231...`;
- `c_0 = 0.507416729936272...`, `c_1 = 2.075829487364989...`, `c_2 = 8.697851291748075...`, `c_3 = 38.423854801658116...`.

The exact rational optimum is `C_opt(2/137) = P/Q` where `P` has 1449 digits and `Q` has 1447 digits (printed in full in `certify.log`, lines "C_opt numerator/denominator"); its decimal expansion begins

`C_opt(2/137) = 68.18220917410440074478360209987134490241239853881085...`.

Exact `Fraction` comparisons certify:

- `C_opt < 426149/6250 = 68.18384 < 1708/25 = 68.32`, with `426149/6250 - C_opt > 1/1000` (actual `0.0016308258955992552...`);
- `681822/10000 < C_opt < 6818221/100000`;
- `q_opt = (2/137) C_opt = 0.995360717870137237150125578100...` satisfies `0 < q_opt < 426149/428125 = q_new < 1`;
- `1 - q_opt = 0.004639282129862762849874421899... > 463/100000`, whereas the prior constant gives `1 - q_new = 1976/428125 = 0.004615474452554... < 463/100000`.

**Sharpened gap rate.** For `0 < x < 1`, `-log(1-x) = x + x^2/2 + x^3/3 + ... > x + x^2/2`. Taking `x = 1 - q_opt > 463/100000` gives the exact rational bound

`x + x^2/2 > 463/100000 + (463/100000)^2/2 = 0.00464071845 > 29/6250 = 0.00464`.

Therefore `-log q_opt > 29/6250 > 23/5000 > log(3425/3416)`. The elementary upper bound `log(1+y) < y - y^2/2 + y^3/3` at `y = 9/3416` gives `log(3425/3416) < 0.0026311958... < 1/380 < 29/6250`, so the comparison with Smith's original rate is certified without external numerics. The improvement factor of the clean rational gap constant is `(29/6250)/(23/5000) = 116/115 = 1.00869565...`; the actual logarithmic lower bound is `log(1/q_opt) > 0.0046500...` versus `log(1/q_new) > 0.004626...`.

**Consequence for the conditional continuum chain.** Under Smith's seed hypothesis `delta_0 = D_N(h;ell_0) <= 2/137` for all `N >= K` at one admissible side `ell_0`, with the greedy constants `(b_k^*,c_k^*)` at `s_*=2/137` and `C_opt = C_opt(2/137)`, `q_opt = (2/137)C_opt`, every `N >= K` and `j >= 0` satisfy

`delta_{j+1} <= C_opt delta_j^2`, `0 < delta_j <= C_opt^{-1} q_opt^{2^j}`,

`gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_opt) > 29/(6250 ell_0)`,

`theta(2^{j-1} ell_0/a_N) <= (2/C_opt) q_opt^{2^{j-1}}` for `j >= 1`.

This is the same implication as Smith's Proposition 10.76 with the improved constants; the only analytic input (`E`, the bound `D_N(h;ell_0) <= 2/137`) is unchanged and remains `OPEN` for actual 4D SU(2) Wilson.

**Certified orbit table at `s_* = 2/137`.** Each row is a certified floor/ceil rational enclosure (15 decimal places) from `certify.log`; all checks are exact `Fraction` comparisons.

| `i` | `q_opt^(2^i)` | `delta_i` upper bound `q_opt^(2^i)/C_opt` | trace bound `2 q_opt^(2^i)/C_opt` (for `j=i+1`) |
|---:|---|---|---|
| 0 | [0.995360717870137, 0.995360717870138] | [0.014598540145985, 0.014598540145986] | [0.029197080291970, 0.029197080291971] |
| 1 | [0.990742958678954, 0.990742958678955] | [0.014530813399564, 0.014530813399565] | [0.029061626799128, 0.029061626799129] |
| 2 | [0.981571610171929, 0.981571610171930] | [0.014396301059495, 0.014396301059496] | [0.028792602118991, 0.028792602118992] |
| 3 | [0.963482825895514, 0.963482825895515] | [0.014131000411489, 0.014131000411490] | [0.028262000822978, 0.028262000822979] |
| 4 | [0.928299155795605, 0.928299155795606] | [0.013614976209192, 0.013614976209193] | [0.027229952418384, 0.027229952418385] |
| 5 | [0.861739322650834, 0.861739322650835] | [0.012638770921170, 0.012638770921171] | [0.025277541842340, 0.025277541842341] |

Note `delta_0` bound equals `2/137` exactly (`q_opt/C_opt = s_*`), and `delta_i` is strictly decreasing.

## 5. Reproduction and checks

From the package directory:

```
python3 certify.py > certify.log 2>&1
```

The script uses only `fractions.Fraction` from the Python standard library, is deterministic, reads no files, and prints **53 PASS / 0 FAIL** (see attached `certify.log`). Sections:

- **A (11 checks):** exact polynomial derivative identities `y'`, `y''` (with discriminant `-108 < 0`), `z'`, `z''`; `y(1/4)=25/88`, `(25/88)^2 < 2`; monotonicity samples for `g(u)/u` and `phi(u)/u`; exact identity `f(b,s) = g(bs)/s^2`.
- **B (15 checks):** admissible greedy tuple at `2/137`; exact equalities `b_k=phi^k(s)/s`, `c_k=g(phi^k(s))/s^2`; `q_of(s)=s C_opt(s)` consistency; exact rational `C_opt` digit counts and enclosure; `C_opt < C_new < C_*`; `C_new - C_opt > 1/1000`; `q_opt < q_new < 1`; `1-q_opt > 463/100000 > 1-q_new`; gap bound `29/6250`; elementary log bound; old-constant corruption test.
- **C (16 checks):** exact bisection bracket at `10^-18`; admissibility of greedy tuples at both endpoints; exact signs `q(s_lo)<1<q(s_hi)`; ordering `2/137 < 25/1708 < s_lo < s_hi < 1/C_new < s_max`; monotonicity grid; small-`s` sanity; Smith printed constants admissible at `25/1708` with `C_*s=1`; rounded-constant admissibility bracket `[14598854972509335/10^18, 14598854972509336/10^18]`.
- **D (5 checks + table):** squaring consistency `q^(2^(i+1))=(q^(2^i))^2`; `delta_0` bound `=2/137`; strict decrease of delta and trace bounds; positivity; certified table for `i=0..5`.
- **E (5 checks):** rounded tuple admissible with larger `C`; upward perturbation `b_1 -> b_1 + 1/1000` re-optimized stays admissible and strictly increases `C` (by `0.06839...`); greedy tuple at `s_hi` admissible yet violates `q<1`; one-unit outside-bracket sign persistence; `C_new` cannot certify `463/100000` at `s_lo`.

**Corruption/negative controls.** The bounds are not vacuous: `q(14658165750861830/10^18) > 1` certifies that no scalar-envelope tuple exists at `s_hi`; the rounded constant `426149/6250` fails the `463/100000` gap margin and its own admissibility fails immediately above `0.014598854972509337`; perturbing the greedy `b_1` upward increases `C` by `0.0683926...`. The exact border signs at `s_lo`, `s_hi`, `sW_lo`, `sW_hi` are all computed with `Fraction`, with no floating-point decision in any PASS/FAIL.

## 6. Scope, labels, and credits

- `PROVED`: Theorems 1-2 (exact monotone optimization and sharp self-consistent threshold); exact rational `C_opt(2/137)` and `q_opt`; certified gap bound `29/6250`; orbit/trace table; comparison table for printed and rounded constants; all exact `Fraction` checks in `certify.py`.
- `PROVED-CONDITIONAL`: conditional application to Smith's Lemma 10.75 / Proposition 10.76 chain under the unchanged open seed hypothesis `D_N(h;ell_0) <= 2/137` (and the Section 4 UV-OS chain inputs).
- `OPEN`: actual 4D SU(2) Wilson existence, uniqueness, UV-OS, mass gap, the seed bound `E = (D_N <= 2/137)`, `(I1)`, `(I2)`, Remark 4.7 source reading, all-field E1/Wightman, sharp-time fields, contacts, and the Clay problem.

Credits: A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0; unrefereed preprint) for Lemma 10.75, Proposition 10.76 and the printed constants `C_*=1708/25`, `s_*=2/137`, `rho`, `(b_k,c_k)`. No external code or unlicensed material was copied. Prior campaign reports are credited by their mathematical content (sharpened constant `C_new=426149/6250`, fixed-constant boundary `s_max`, and the dyadic seed chain).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
