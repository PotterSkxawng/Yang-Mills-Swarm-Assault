# Exact exponential envelope for the dyadic defect-doubling step: sharpened continuum gap rate and seed threshold

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | 1. `PROVED` (exact real algebra): for the exact scalar envelope of Smith's Lemma 10.75 Step-2/Step-5 induction, `Phi(u) = -log(1 - (e^u - 1)^2/2)`, the greedy four-step tuple `b_0=1, c_k=Phi(b_k s)/s^2, b_{k+1}=2b_k+c_k s` is the global minimum of `C=8c_0+4c_1+2c_2+c_3` over all admissible tuples valid on `[0,s]`; no rational majorant is needed. 2. `PROVED`: `q(s)=s C_exp(s)` is strictly increasing on its domain, with unique root `s_opt_exp` bracketed exactly by `1469226812432777/10^17 < s_opt_exp < 1469226812432778/10^17`. 3. `PROVED` (directed rational arithmetic): at `s_*=2/137`, `680041/10000 < C_exp(2/137) < 6800419/100000` (central value `68.004180688439...`), strictly below the rational-majorant optimum `C_opt_rat=68.182209174104...`, and `q_exp = (2/137)C_exp = 0.992761761875027986...`, so the conditional gap rate improves from `93/(20000 ell_0)=0.00465/ell_0` to `363/(50000 ell_0)=0.00726/ell_0` (exact clean-constant factor `242/155`), with `-log(q_exp)=0.007264561269...`. 4. `PROVED-CONDITIONAL`: substituting the exact tuple in Smith's Lemma 10.75 / Proposition 10.76 yields `delta_{j+1} <= C_exp delta_j^2`, `0<delta_j <= C_exp^{-1} q_exp^{2^j}`, `gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_exp) > 363/(50000 ell_0)`, and trace bound `<= (2/C_exp) q_exp^{2^{j-1}}`, conditional on the unchanged fixed-box seed and the rest of the existence chain. |
| Scope | Exact finite scalar-envelope optimization, real-analytic monotonicity/convexity proof, and rational interval arithmetic for the dyadic defect-doubling step of the conditional constructive-continuum chain. No analytic estimate is proved. Actual 4D SU(2) Wilson existence, UV-OS, continuum measure, clustering/seed `E`, `(I1)`, `(I2)`, uniqueness, mass gap and the Clay problem remain `OPEN`. |
| Constants | `Phi(u)=-log(1-(e^u-1)^2/2)`; exact greedy values at `s_*=2/137`: `b=(1, 2.007407142365863..., 4.045111630003035..., 8.217080427406576...)`, `c=(0.507389252061606..., 2.075368151084666..., 8.689715966934668..., 38.264162133738571...)`; `C_exp(2/137)=68.004180688439417...`; `q_exp=0.992761761875027986...`; `1-q_exp=0.007238238124972014...`; `-log q_exp=0.007264561269590074...`; clean gap constant `363/50000=0.00726`; prior clean constant `93/20000=0.00465`; exact improvement factor `242/155=1.56129...`; rational-majorant `C_opt_rat=68.182209174104400...`; Smith printed `C_*=1708/25=68.32`; thresholds `25/1708=0.01463700... < s_opt_rat=0.014658165750861829... < s_max(printed)->0.014675034486... < s_opt_exp=0.014692268124327772...`. |
| Files | `REPORT.md`; `checks.py` (pure Python 3 standard library, deterministic, no file reads; all pass/fail decisions use exact integers/Fractions with directed outward rounding) -> `checks.log`, **51 PASS / 0 FAIL**. |
| One-line public summary | Using the exact exponential majorant in Smith's dyadic defect-doubling step gives the exact optimal constant `68.00418...`, raises the certified conditional gap rate from `0.00465` to `0.00726` per box side, and lifts the self-consistent seed threshold to `0.014692268...`. |
| Opening exploited | The prior exact optimization of the Smith Lemma 10.75 Step-5 constant (`C_opt_rat=68.1822091741044...`, maximal threshold `0.014658165750861829...`) was explicitly scoped to Smith's rounded rational majorants `e^u-1 <= u(6+u)/(6-2u)` and `-log(1-z) <= z/(1-z)`; it left open whether the exact exponential/log envelope improves the optimum. |
| Ledger item moved | `C13-L7` (seed-to-continuum measure constant step) advances from "exact optimum inside the rounded rational-majorant envelope" to the exact optimum of the underlying Step-2/Step-5 scalar envelope, with a strictly improved certified gap rate (`93/20000 -> 363/50000`) and an elevated sharp self-consistent seed threshold. Consumer: `C13-L1` constructive-continuum constant chain. Actual-Wilson inputs stay `OPEN`. |

---

## 0. Opening -> result -> ledger change

Smith's Lemma 10.75 ("Dyadic doubling of the defect") turns the fixed-box seed `delta_0 = D_N(h;ell_0) <= s_* = 2/137` into the quadratic iteration `delta_{j+1} <= C delta_j^2` and a gap bound `ell_0^{-1} log(1/(C delta_0))`. Its proof has two scalar bounds in Step 2 and Steps 4-5:

1. Step 2 gives, with `x = e^{p}-1` and `x^2 < 2`,
   `p' <= -log(1 - (e^p-1)^2/2)`. This is exact.
2. The printed proof then replaces `e^p-1` by the rational majorant `p rho(p)` (`rho(p)=(1+p/6)/(1-p/3)`) and `-log(1-z)` by `z/(1-z)` to obtain rational constants.

The prior optimization of this Step-5 constant fixed those two majorants and proved `C_opt_rat = 68.182209174104400744...` is minimal inside the rounded envelope, leaving open whether the exact envelope improves it. This report removes both majorants, keeping the exact bound `Phi(u) = -log(1-(e^u-1)^2/2)` of Step 2. Result: the greedy exact tuple is globally optimal in this exact envelope, `C_exp(2/137)=68.004180688439... < C_opt_rat` strictly, the clean certified gap rate improves from `93/20000=0.00465` to `363/50000=0.00726` (factor `242/155`), and the sharp self-consistent seed threshold rises from `0.014658165750861829...` to `0.014692268124327772...`.

Ledger status change: `C13-L7` seed-to-gap constant step moves from the rational-majorant optimum to the exact-envelope optimum with strictly stronger certified gap constant and threshold. The fixed-box seed `E` and all actual-Wilson inputs remain `OPEN`.

---

## 1. Exact scalar envelope and its analytic properties

For `u` in its domain put
`y(u)=e^u-1`, `z(u)=y(u)^2/2`, `Phi(u) = -log(1-z(u)) = sum_{m>=1} z(u)^m/m`, defined for `z(u)<1` (in particular for `0<=u<log(1+sqrt 2)`, and certainly for `0<=u<=1/4`).

**Lemma 1 (`PROVED`).** On `[0,1/4]`: `Phi` is strictly increasing and strictly convex, `Phi(0)=Phi'(0)=0`, and both `Phi(u)/u` and `Phi(u)/u^2` are strictly increasing on `(0,1/4]`.

**Proof.** Expand
`z(u) = ((e^u)^2 - 2e^u + 1)/2 = sum_{n>=2} (2^{n-1}-1) u^n/n!`.
Every Taylor coefficient of `z` is strictly positive. Hence every power `z(u)^m` has nonnegative Taylor coefficients, and `Phi(u)=sum_{m>=1}z(u)^m/m = sum_{n>=2} a_n u^n` has `a_n>=0` for all `n>=2`, with `a_2=1/2>0` and `a_3=1/2>0` (strictly positive coefficients already appear at `n=2,3`). Therefore `Phi'(u)>0` and `Phi''(u)>0` on `(0,1/4]`, giving strict increase and strict convexity with `Phi(0)=Phi'(0)=0`. Next,
`u Phi'(u) - Phi(u) = sum_{n>=2}(n-1)a_n u^n > 0`,
so `d/du (Phi(u)/u) = (u Phi'(u)-Phi(u))/u^2 > 0`; and
`u Phi'(u) - 2 Phi(u) = sum_{n>=2}(n-2)a_n u^n > 0`,
so `d/du (Phi(u)/u^2) = (u Phi'(u)-2Phi(u))/u^3 > 0`. QED.

**Comparison with the rational majorant (`PROVED`).** On `[0,1/4]`, `e^u-1 <= u rho(u)` with `rho(u)=(6+u)/(6-2u)` (Smith Step 4), and `-log(1-z) <= z/(1-z)` for `0<=z<1`; hence `Phi(u) <= Phi_rat(u) := y_rat(u)^2/(2-y_rat(u)^2)` with `y_rat(u)=u rho(u)`. Equality only at `u=0`; the inequality is strict for `u>0`. Consequently the rational-majorant envelope cannot attain the exact optimum below.

---

## 2. Theorem 1: exact global optimality of the greedy tuple (`PROVED`)

Fix `s>0` with `s<=1/4` and consider tuples `(b_0,b_1,b_2,b_3;c_0,c_1,c_2,c_3)` of nonnegative reals with `b_0>=1` that satisfy, for `k=0,1,2,3` and every `delta in [0,s]` (with `Phi(b_k delta)` defined),
`Phi(b_k delta) <= c_k delta^2`, and `b_{k+1} >= 2 b_k + c_k s` for `k=0,1,2`. Put `C = 8c_0+4c_1+2c_2+c_3`.

Define the greedy tuple by
`b_0^* = 1`, `c_k^* = Phi(b_k^* s)/s^2`, `b_{k+1}^* = 2 b_k^* + c_k^* s`, and `C_exp(s)=8c_0^*+4c_1^*+2c_2^*+c_3^*`.

**Theorem 1.** For every admissible tuple, `b_k >= b_k^*` and `c_k >= c_k^*` for `k=0,1,2,3`, and hence `C >= C_exp(s)`. Equality holds iff the tuple is the greedy tuple. The greedy tuple is admissible whenever `b_k^* s < 1/4` for `k<=3` (this is certified below at all thresholds used).

**Proof.** First, for `delta in (0,s]`, Lemma 1 gives `b_k delta <= b_k s` and
`Phi(b_k delta)/delta^2 <= Phi(b_k s)/s^2`
because `u -> Phi(u)/u^2` is strictly increasing on `(0,1/4]`. Letting `delta -> 0+` (or taking `delta=s`) shows that the condition `Phi(b_k delta) <= c_k delta^2` for all `delta in [0,s]` is equivalent to `c_k >= Phi(b_k s)/s^2`. Now induct on `k`. For `k=0`, `b_0 >= 1 = b_0^*` (if `b_0>1`, the strict monotonicity of `Phi(u)/u^2` gives `c_0 = Phi(b_0 s)/s^2 > Phi(s)/s^2 = c_0^*`). If `b_k >= b_k^*`, then `b_k s >= b_k^* s` and monotonicity of `Phi(u)/u^2` gives `c_k >= Phi(b_k s)/s^2 >= Phi(b_k^* s)/s^2 = c_k^*`; then
`b_{k+1} >= 2b_k + c_k s >= 2b_k^* + c_k^* s = b_{k+1}^*`.
The same argument gives `c_3 >= c_3^*`. Weighted summation with positive weights `(8,4,2,1)` yields `C >= C_exp(s)`. The greedy tuple attains equality in each step by construction. QED

**Remark (relation to the printed proof).** Step 2 of Smith's Lemma 10.75 is exactly `p_mu(v+e_mu) <= Phi(p_mu(v))`; Step 3 gives `p_mu <= D(v) <= b_k delta`; the exact induction above therefore proves `D(v_0+1) <= C_exp(s) D(v_0)^2` with no loss beyond the printed Step-2 inequality. In particular `C_exp(s)` is the exact minimum among all four-step scalar-envelope certificates of the printed Step-2/Step-3 type.

---

## 3. Theorem 2: sharp self-consistent threshold (`PROVED`)

Let `u_k(s) = b_k^*(s) s` (so `u_0=s`, `u_{k+1}=2u_k + Phi(u_k)`), on the interval where `u_k(s) <= 1/4`. Then
`q(s) := s C_exp(s) = sum_{k=0}^3 2^{3-k} Phi(u_k(s))/s`.

**Theorem 2.** `q` is continuous and strictly increasing on `(0,s_dom)`, with `q(0+)=0`; hence there is a unique `s_opt_exp>0` with `q(s_opt_exp)=1`, and a scalar-envelope certificate with `q(s)<1` exists at threshold `s` iff `s<s_opt_exp`. Quantitatively,
`1469226812432777/10^17 < s_opt_exp < 1469226812432778/10^17`
(i.e. `s_opt_exp = 0.014692268124327772...`), and the greedy domain condition `b_3^*(s) s < 1/4` holds at the upper endpoint.

**Proof.** `Phi` is strictly increasing (Lemma 1), so each `u_k(s)` is strictly increasing in `s` (induction: `u_{k+1}=2u_k+Phi(u_k)`). Write
`Phi(u_k(s))/s = [Phi(u_k)/u_k] * [u_k/s]`.
The first factor is strictly increasing in `s` because `u -> Phi(u)/u` is strictly increasing and `u_k(s)` is. For `k=0`, `u_0/s=1`. For `k>=1`,
`u_{k+1}/s = (u_k/s) * (2 + Phi(u_k)/u_k)`;
by induction this is a product of positive strictly increasing functions, hence strictly increasing. Every summand of `q(s)` is therefore strictly increasing, and so is `q`. As `s->0+`, `Phi(u)/u -> 0`, so `q(s)->0`; continuity is clear from the rational/exponential closed form. The sign changes at the stated rational endpoints are certified by exact directed interval arithmetic in `checks.py` (C1-C2), as is the domain bound (C7). QED

**Ordering.** `s_opt_exp` is strictly larger than (i) the rational-majorant optimum bracket upper end `14658165750861830/10^18` and (ii) the prior printed-constant admissibility boundary lower bracket `14675034486163920/10^18`; both exact comparisons are in `checks.py` (C3-C4).

---

## 4. Theorem 3: certified values at the printed seed `s_*=2/137` (`PROVED`, directed arithmetic)

Write `s_* = 2/137`. The exact greedy tuple at `s_*` has the certified decimal enclosures
`b_0=1`,
`b_1 = 2.007407142365863...`,
`b_2 = 4.045111630003035...`,
`b_3 = 8.217080427406576...`,
`c_0 = 0.507389252061606...`,
`c_1 = 2.075368151084666...`,
`c_2 = 8.689715966934668...`,
`c_3 = 38.264162133738571...`.
All values are evaluated with outward-rounded fixed-point integer interval arithmetic at `40` decimal digits (exact integers/Fractions; no floating point in any pass/fail decision); each enclosure width is certified `< 10^{-30}` (`checks.py` B1b). The certified inequalities are:
`680041/10000 < C_exp(2/137) < 6800419/100000`, i.e. `68.0041 < C_exp < 68.00419` (central `68.004180688439417...`);
`C_exp < C_opt_rat = 68.182209174104400...`, with `C_opt_rat - C_exp > 0.178`;
`q_exp = (2/137) C_exp < 2*(6800419/100000)/137 < 1 - 7237/10^6`, i.e. `1 - q_exp > 0.007237` (central `1-q_exp=0.007238238124972014...`);
using `-log(1-x) > x + x^2/2` for `0<x<1` with `x=7237/10^6`,
`-log(q_exp) > 7237/10^6 + (7237/10^6)^2/2 > 363/50000 = 0.00726` (central `-log q_exp = 0.007264561269590074...`).
The previous certified clean constant `93/20000=0.00465` is improved by the exact factor
`(363/50000)/(93/20000)=242/155=1.56129...`.

**Corrupted/negative controls.** (i) The fake value `C=68` lies below the certified lower bound and cannot be used as an upper bound. (ii) At one `10^{-17}` grid step above/below the threshold bracket, exact enclosures still give `q>1` / `q<1` respectively, so the bracket is not an artefact of precision. (iii) Replacing the exact `Phi` by the rational majorant reproduces `C_opt_rat > C_exp` exactly (strictly larger), confirming the improvement is real and not a rounding effect.

---

## 5. Corollary: conditional continuum gap-rate and trace constants (`PROVED-CONDITIONAL`)

Assume Smith's standing setting and the fixed-box seed `delta_0 = D_N(h;ell_0) <= s_*=2/137` for all `N>=K` at one admissible side `ell_0` (plus the unchanged analytic inputs of the conditional existence chain). Substituting the greedy exact tuple at `s_*` into the printed Lemma 10.75 / Proposition 10.76 proof (which uses only Step 2, Step 3, the Step-5 inequalities and `C s_*<1`) gives, for every `j>=0` and `N>=K`,
`delta_{j+1} <= C_exp delta_j^2`, `0 < delta_j <= C_exp^{-1} q_exp^{2^j}`,
`gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_exp) > 363/(50000 ell_0)`,
and for `j>=1`, `theta(2^{j-1} ell_0/a_N) <= 2 C_exp^{-1} q_exp^{2^{j-1}}`.
The only inputs are the unchanged seed and the rest of the conditional chain; no actual-Wilson statement is promoted. All actual 4D SU(2) Wilson existence, continuum, clustering/seed `E`, `(I1)`, `(I2)`, Wightman, uniqueness and mass-gap targets remain `OPEN`.

**Scope note on prior constants.** The prior rational-majorant constant `C_opt_rat=68.1822091741044...` remains exact and valid for the rounded-majorant Step-5 envelope (and `C_new=426149/6250`, `C_*=1708/25` remain valid constants). What is superseded is only the unqualified reading of `C_opt_rat` as the optimum of Smith's scalar envelope: removing the two rounding majorants strictly lowers the optimum to `C_exp=68.004180688439...` and lifts the clean gap constant from `0.00465` to `0.00726`.

---

## 6. Reproduction and checks

```
python3 checks.py > checks.log 2>&1
tail -1 checks.log    # TOTAL PASS=51 FAIL=0
```

`checks.py` is pure Python 3 standard library (`fractions`, `decimal`, `math`), deterministic, reads no files. Decisions use exact integers/Fractions; `decimal` is only used to print decimal displays. Sections:
- **A (7 checks + samples):** exact rational `exp` and `-log(1-z)` enclosures, `e^(1/4)<4/3`, positive Taylor coefficients of `z(u)`, pointwise strict comparisons `e^u-1<u rho(u)` and `-log(1-z)<z/(1-z)`, strict monotonicity of `Phi(u)/u^2` on a rational grid via directed enclosures, sample strict convexity.
- **B (20 checks):** exact-envelope constant `C_exp(2/137)` enclosure and width bound, clean rational brackets, comparison with `C_opt_rat`, `C_new`, `C_*`, greedy admissibility, `q_exp` bounds, gap constant `363/50000`, exact improvement factor `242/155`, direct `-log` enclosure.
- **C (10 checks):** exact threshold bracket signs `q(s_lo)<1<q(s_hi)`, ordering versus prior thresholds, domain at `s_hi`, monotonicity grid sanity.
- **D (6 checks):** negative/corruption controls (fake `C=68`, rational-majorant comparison, one-step-outside-bracket sign persistence).

**Label summary.** `PROVED`: Lemmas 1-2, Theorems 1-3, all certified inequalities in `checks.py`. `PROVED-CONDITIONAL`: the dyadic doubling/gap-rate/trace corollary under the unchanged fixed-box seed and conditional existence chain. `OPEN`: the actual-Wilson seed `E`, `(I1)`, `(I2)`, the Remark 4.7 source reading, UV-OS, existence, continuum measure, mass gap and Clay Yang-Mills.

**Credits.** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0; unrefereed preprint) for Lemma 10.75, Proposition 10.76, the printed constant `C_*=1708/25` and the Step-2/Step-5 proof structure. Prior campaign reports are credited for the rational-majorant constant `C_opt_rat`, its bracket, and the `93/20000` clean gap constant. No external code or unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
