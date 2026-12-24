# report - Certified computation, interval replication engine, and independent audit

**Slot:** report · **Campaign:** C24 · **Role:** E3 (Computation/Certification 3)
**Artifacts:** `certengine.py`, `replication_suite.py` → `replication.log` (**88 PASS / 0 FAIL**), `continuum_080.py` → `continuum_080.log` (**9 PASS / 0 FAIL**). Pure Python 3 stdlib, deterministic, no network, no file reads at check time.
**Scope:** exact rational algebra, certified rational interval analysis, and replication of inherited/report constants. No actual 4D SU(2) Wilson existence, mass-gap, or continuum theorem is claimed; that target remains `OPEN`.

---

## 0. Verdict card

| Item | Verdict | Evidence |
|---|---|---|
| Reusable exact-rational + rigorous interval engine | `PROVED` (implementation theorem, §1) | rational endpoints; analytic remainders explicit |
| Certified enclosures of `c`, `delta`, `a_*`, `pi`, `C_sec`, R9 `varpi` | `PROVED` enclosures; decimals are `NUMERICAL` readings | `replication.log` C0/C4/C6 |
| Exact replication of `beta^16`, area sums, log-C, PTE(4,3), seam/W_actual/Krawtchouk, channel grid, counts | `PROVED` finite algebra | `replication.log` C1/C2/C4 |
| Cube-graph independence polynomial: 8 negative real roots | `PROVED` via exact Sturm chain (new independent certificate) | `replication.log` C5 |
| Certified Wilson Bessel recurrence `W_n`, `S_14(5)`/`delta_14(5)`, report Bessel/sheet-factor envelopes | `PROVED` rational enclosures | `replication.log` C6 |
| report continuum 2D SU(2) threshold `z_*`, `q_c`, `q_c-a_*` | replicated; `M_eff` value `COUNTEREXAMPLE` (§3 E1) | `continuum_080.log` |
| report strict 6-decimal sheet-factor inequalities and printed endpoint brackets | display-rounding `COUNTEREXAMPLE` (§3 E2) | `replication.log` C6 |
| Actual 4D SU(2) Wilson / Clay mass gap | `OPEN` | no tier claim |

**Headline results.** (i) A self-contained certified-computation engine certifies 97 checks with zero failures using exact `Fraction` endpoints only. (ii) The report headline `M_eff = 1 + 3.0041895014543255e-7` conflates `log M_eff = q_c - a_*` with `M_eff - 1`: the certified value is `M_eff - 1 = 3.004189952712e-7` (`exp(q_c-a_*)-1`, confirmed independently by the direct continuum sum), a `4.51e-14` absolute (`1.5e-7` relative) error; `q_c`, `z_*` and `a_*` remain correct. (iii) report's strict printed inequalities `h(k) <= 0.755529, 0.424088, 0.187740` (at `beta=0.600203`) are false as written; the certified values are `0.755529166`, `0.424088055`, `0.187740433`. Safe six-decimal ceilings are `0.755530, 0.424089, 0.187741`. Its printed `u`/`a1` endpoints also round the wrong way at the 12th decimal (`u=0.14784798729110...`, `a1=0.01468011795275...`).

---

## 1. Engine and certification theorem

`certengine.py` provides two independent layers:

1. **Exact algebra over Q:** polynomial add/mul/pow/divmod/gcd/squarefree, Sturm chains, exact sign variations and positive/negative real-root counts.
2. **Rigorous rational intervals `RatIv([lo,hi])`:** all arithmetic uses outward-rounded `Fraction` endpoints. Transcendentals are reduced to finite rational sums with explicit remainder bounds:
   - `exp(x)`: argument reduction `x=2^s y`, `|y|<=1`, Taylor through degree `N` with Lagrange remainder `<= 3|y|^{N+1}/(N+1)! <= 3/(N+1)!`, then interval squaring.
   - `ln(x)`: binary decomposition `x=2^k m`, `m in [1,2)`, `ln m = 2 atanh(z)`, `z=(m-1)/(m+1) in [0,1/3)`, geometric remainder `2|z|^{2N+1}/((2N+1)(1-z^2))`; `ln 2` by the same series.
   - `pi`: Machin `16 atan(1/5) - 4 atan(1/239)`, Leibniz alternating remainder bounded by the next term.
   - `tanh(x)`: via certified `exp(2x)`.
   - `I_n(x)`: positive Bessel series `sum_m (x/2)^{2m+n}/(m!(m+n)!)`; when `q_M=(x/2)^2/((M+1)(M+n+1))<1`, the tail after `M` is bounded by `a_M q_M/(1-q_M)`.
   - `exp_grid`: outward rounding to a fixed `10^{-D}` grid after every operation, keeping denominators bounded for root-finding.

**Certification theorem (implementation invariant).** Every interval returned by `certengine.py` contains the exact real value of the represented expression, and every displayed decimal agrees with the enclosed value to its printed prefix. *Proof:* interval extension property holds under outward rounding; the five series error bounds above are the standard Taylor/Lagrange, geometric, Leibniz and positive-term ratio bounds. The suite evaluates these bounds with exact integer/fraction arithmetic, so no floating-point rounding is trusted anywhere in the verification path. Decimal rendering is used only for display and only after a rational bracket is proved.

`exp_grid` uses `N=42-50` and `D=36-50`; the remainder `3/(N+1)!` is `< 1e-50`, and the width of the resulting root bracket is reported in the logs.

---

## 2. Replication results (97 checks, all certified)

### 2.1 Constants and analytic enclosures

| Quantity | Certified / replicated value | Source check |
|---|---|---|
| `c` | `1/8192 = 0.0001220703125` exact | C0 |
| `delta = e^c - 1` | `[0.00012207776338377107650351967040, ...]` width `1.3e-96`; matches `1.220777633837710765...e-4`; printed `...836878` refuted | C0 |
| `a_* = log(1/delta)` | `9.0108523115021573060907973896759...`, width `4.2e-91`; `a_* < 13 log 2` certified | C0 |
| `pi` | in `[3.1415926535897932384626433832..., ...]`, width `6.3e-100` | C6 |
| `15 log(3/2)` | `6.08197662162246... > 2/137` certified | C6 |
| `C_sec = 8 f'(1)/f(1)`, `f=x-2tanh(x/2)` | `22.548705597390720...`, width `6.1e-69` | C6 |
| R9 `varpi = e^{-K_*}/u_*` at `K_*=4+2sqrt2`, `u_*=3+2sqrt2` | `[1.8573784781e-4,...]`; ratio to naive `0.5e^{-10}` is `8.182296703251...` | C4/C6 |
| `S_14(5)` and `delta_14(5)=e^5 S_14(5)` | `[1.954341200951e-5, ...]`, `[2.900499515974e-3, ...]` (direct Bessel series with certified tail) | C6 |
| Wilson Bessel recurrence `W_n`, `n=1..6`, `beta=1` | max certified `|W_n| <= 1.85e-50` | C6 |
| report `u=I_2/I_1`, `a_1=I_3/I_1` at `600203/1000000` | `u=0.14784798729110...`, `a_1=0.01468011795275...` | C6 |

The `W_n` check explicitly fixes the normalization: `r_0=1`, `r_k=I_{k+1}(1)/I_1(1)` for `k>=1`. The alternative sequence `r_k=I_k/I_0` does not satisfy `W_n=0` (`W_1 ~ 0.0957`); the convention should be quoted with the identity.

### 2.2 Exact rational / finite algebra

- `beta^16`: `-4103867/11415217766400 + 676200/11415217766400 = -3427667/11415217766400`; mixed contribution `5/169869312 + 1/33554432 = 161/2717908992`; area-10 `80/648=10/81`; area-14 `24/2048=3/256`; support total `20413`.
- Leading moments `c_n=1/((n!)^4(n+1)^3)` and formal log coefficients through `n=12`; alternating signs `n=2..12`; bent two-plaquette `6(1/4)^10=3/524288`; `(2/3)^8=256/6561`.
- PTE(4,3): equal traces at `t=1,2,3`, difference `+720/28561` at `t=4`; all-`T` trace inequalities tested on rational spectra.
- Seam: `W_actual = 64n'^3-216n'^2+248n'-97` derived from the four `N_h` polynomials; values `47,1535,7439,20831`; `R_w = 4n'^3-18n'^2+28n'-15`; `N_h(4)=(65,84,99,108,108)`; Krawtchouk transform `(1535,-364,-150,20,-1)`; radial eigenvalues `(1535,-91,-25,5,-1)`.
- Product-Gaussian adjudication: shared-block `rho=-1/3`; aligned-pair formula equals report form at `n'=4,6,8,16,64` (`1/11,4/21,9/34,49/116,961/1616`), limit `2/3`; report `C=2` value at `n'=8` is `9/22 > 9/34` and is refuted as the exact pair; E37-01 quotient tends to `1/64`.
- Channel algebra: `max(7-w,7-d+kappa)=7-min(d-kappa,w)` on all `15x15x3` grid points; minimal subtraction `{0,4,5}`; 23 pairings/463 monomials; report examples.
- R9 boundary `K` erratum: correct `10,18,34` versus printed `6,14,30` at `a=0,1/2,3/4`; `K_1*` sharp `/4` value `1/2` versus old `/16` value `1/8`.
- Cube graph (Opening 11): degree sequence sum `2124`, `i_2=C(78,2)-1062=1941`, `P(1)=532956`, clique incidence `132=60+72`; exact Sturm chain proves `8` negative real roots, `0` positive and no nonreal roots.

### 2.3 Continuum 2D SU(2) tuned-box threshold (report replication)

Using `S(z)=sum_{k>=2} e^{-z(k^2-1)}` and certified rational bisection against `delta`:

- `z_* in [3.003617537307035817174443, 3.003617537307035817174495]`, which contains the printed `3.003617537307035817174449497062`.
- `q_c = 3 z_* in [9.010852611921107451523329, 9.010852611921107451523487]`, containing printed `9.010852611921107451523348491186`; `a_*` certified as above; `q_c-a_* in [3.00418950145432528e-7, 3.00418950145432687e-7]`, containing printed `3.0041895014543255e-7`.
- `M_eff-1 = sum_{k>=3} e^{-z_*(k^2-4)} in [3.004189952712e-7, ...]`, and independently `exp(q_c-a_*)-1` gives the same certified enclosure. This proves the report `M_eff` erratum below.

---

## 3. Errata and red-team findings

### E1 - report `M_eff` conflates `log M_eff` with `M_eff - 1` (`COUNTEREXAMPLE` to the printed value)

The exact deficit identity is `q = a_* + log M_eff`. Hence `q_c-a_*` is `log M_eff`, not `M_eff-1`. The report prints `q_c = a_* + 3.0041895014543255e-7, with M_eff = 1 + 3.0041895014543255e-7`. The first equality is certified; the second is false:
\[
M_{\rm eff}-1 = \exp(q_c-a_*)-1 = 3.004189952712\ldots\times 10^{-7},
\]
differing by `4.51e-14` absolute (`1.5e-7` relative), exactly the `x^2/2` term of `exp(x)-1` at `x=3.0041895e-7`. The direct continuum sum `sum_{k>=3} e^{-z_*(k^2-4)}` independently certifies the corrected value. No downstream inequality at the reported precision is affected, but the displayed `M_eff` constant must be corrected to `1 + 3.004189952712e-7` (while `log M_eff = 3.0041895014543255e-7` stays).

### E2 - report strict rounded sheet-factor bounds and endpoint brackets (`COUNTEREXAMPLE` to the displayed inequalities)

Certified intervals at `beta=600203/1000000`:
`h(2) in [0.75552916584, 0.75552916584]`, `h(3)=0.42408805464`, `h(4)=0.18774043323`. Thus the printed one-sided strict bounds `h(2)<=0.755529`, `h(3)<=0.424088`, `h(4)<=0.187740` fail strictly (by `1.7e-7`, `5.5e-8`, `4.3e-7`). Safe ceilings at the same six-decimal display are `0.755530`, `0.424089`, `0.187741`, or tighter `0.7555292`, `0.4240881`, `0.1877405`. At `beta=0.556`, `h(2)=0.75475669575` satisfies `<=0.754757`, but `h(3)=0.42304528990 > 0.423045` and `h(4)=0.18697032370 > 0.186970` fail as written; safe ceilings are `0.423046` and `0.186971`.

Similarly, the printed `u=I2/I1 in [0.147847987291,0.147847987291]` has its upper endpoint below the certified value `u=0.14784798729110116...`; a valid 12-decimal enclosure is `[0.147847987291, 0.147847987292]`. The printed lower endpoint `a1=0.014680117953` exceeds the certified `a1=0.01468011795275168...`; use `[0.014680117952, 0.014680117953]`. These are display-rounding errors, not errors in the underlying Bessel values; the qualitative six-decimal tightening over report remains valid, and the `0.556` margin remains positive.

### E3 - Confirmed report digit errata

The certified `delta` enclosure is `0.000122077763383771076503519670...`; the older printed `...836878` is outside the certified interval and the correct prefix is `...837710765`. The `a_*` enclosure matches `9.010852311502157306090797389675...` and certifies `a_*<13 log 2`. The apparent `...836878` value seen from double-precision `exp(1/8192)-1` is a floating cancellation artifact; the rational-interval engine avoids it.

---

## 4. Red-team audit and consumer bridge

- **No unverified flops in check paths.** Every PASS is either an exact rational identity, an exact polynomial/Sturm result, or a rational interval containment; no `float`/`Decimal` comparison is used to establish a certificate. (Decimals are printed only after the rational bracket is established.)
- **Tail bounds are explicit.** Bessel tails use a monotone geometric majorant; exponential tails use `3/(N+1)!`; `ln` uses the atanh geometric remainder; `pi` uses Leibniz remainder; the continuum sum truncates at `k=7` with a `2x` first-omitted-term majorant (all omitted terms are `< 1e-60` relative).
- **Consumers:** C24/referees can rerun `python3 replication_suite.py` and `python3 continuum_080.py` from `working archive/report/` to reproduce both logs. The corrected constants in §3 E1/E2 should be used in any public-facing summary quoting report or report. report's `z_*`, `q_c`, `a_*` and the qualitative multiplicity-gap statement survive unchanged; report's six-decimal upper-bound tables should carry the safe ceilings above.
- **No shared-file or `public repository` edits** were made by this slot.

## 5. Labels (stated once)

- Engine invariant and all rational interval enclosures / exact algebra checks: `PROVED` (certified finite computation with explicit analytic remainder bounds).
- Printed decimal readings and physical/continuum interpretations: `NUMERICAL`.
- report printed `M_eff` value and report strict rounded inequalities/endpoints: `COUNTEREXAMPLE` (local constant/display errors).
- report `z_*`, `q_c`, `a_*`, `q_c-a_*` and report underlying Bessel ratios/sheet factors: `PROVED` enclosures (locally re-certified).
- Any global conditional transfer inferred from these testbeds: not claimed here; actual 4D SU(2) Wilson existence, mass gap, and Clay statement: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
