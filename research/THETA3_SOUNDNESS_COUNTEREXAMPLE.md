# Exact counterexample to the certified theta3/theta_free interval branch, repaired domain guard, and adjudication of four constant-replay FAIL flags

## Integrator card

- **Exact claims / labels:**
  - `COUNTEREXAMPLE` (finite/certified computation): the certified dyadic-rational interval engine's `theta3_iv` / `theta_free_iv` truncation branch is **unsound as stated** for small `x`. At the exact rational witness `x_w = 1/10000`, `theta3_iv(x_w)` (default `nmax=500`) returns `hi_int/S = 177.24538509029275159088...` with width `938114` units (`3.994e-103`), while an independent exact-integer Taylor lower bound proves `theta3(x_w) >= L = 177.24538509051925919303...` (error `<= 2.731610e-28`). Hence `L - hi_int/S = 2.265076e-10 > 0`: the returned interval excludes the true value. Likewise `theta_free_iv(x_w)` returns `hi_int/S = 2784163.49840365585009...` while `(L^3-1)/2 = 2784163.49841432976937...` (`gap = 1.067392e-5 > 0`). Thus the advertised unconditional soundness of the engine's `theta3`/`theta_free` evaluation is false as written. `PROVED` exact witness (all comparisons are exact integer inequalities).
  - `PROVED` repaired domain guard: for the current `exp_pt` arithmetic, `x.lo >= 1/999` makes the `n=496` tail test succeed (`tail_scaled = 32 <= 32`; at `1/998` it is `25` with margin), because the tail test is monotone in `x.lo`; with that guard (or an explicit post-loop raise if the tail test never fires) the tail is always added and the enclosure argument of Lemma A.5 is valid. At `x=1/1000` the code's computed test is `41 > 32`, so `1/1000` is not sufficient for the current implementation even though the exact tail is below 5 units.
  - `PROVED` (certified computation) audit survival: an independent rerun of the 138-check audit in a fresh working directory gives `SUMMARY: 138 PASS / 0 FAIL`; every `theta3_iv`/`theta_free_iv` argument used by that audit is listed and has minimum `x = 1/40 = 0.025 > 1/999`. All 138 certified constants and brackets survive; none uses the unsound branch.
  - `ERRATUM` / harness adjudication of four previously unexplained constant-replay FAIL flags: three are replay-harness bugs (raw `exp(1/8192)` bracket compared without subtracting `1`; two exact rational identities tested by finite-precision `Decimal` equality instead of exact rationals), and one is a 34th-decimal display over-precision erratum in the certified `x_B` report (`...3369`) whose certified bracket `[9.010852611921107451523348491186336939..., 9.010852611921107451523348491186337016...]` (width `7.704e-35`) and bisection value survive. Corrected 34-decimal rounding of the root begins `...3370`; quote at most 30 decimals (certified width `< 1e-30`). All four constants survive.
- **Scope:** finite-algebra / certified-computation claims about the exact dyadic-rational interval engine and constant ledger only. No claim here is an actual 4D SU(2) Wilson theorem; actual Wilson targets remain `OPEN`.
- **Constants:** `S = 2^360`; `x_w = 1/10000`; `theta3_iv(x_w).lo_int = 416268334484698810430068832114780074330915000491450139241204979114589330307247711064337175280629471247413649628`; `hi_int = 416268334484698810430068832114780074330915000491450139241204979114589330307247711064337175280629471247414587742`; independent `L = 177.24538509051925919303138840527695505411341752079649422955...`; `L - hi/S = 2.265076e-10`; `theta_free` upper `2784163.498403655850095644...` vs true lower `(L^3-1)/2 = 2784163.498414329769379069...`; guard `x.lo >= 1/999` (`tail_scaled(1/999)=32`, `(1/998)=25`, `(1/1000)=41`); `x_B` bracket `[9.010852611921107451523348491186336939350774... , 9.010852611921107451523348491186337016387972...]`.
- **Files:** `CLAIM.md`; `REPORT.md`; `certify.py`; `certify.log` (`PASS=15 FAIL=0 TOTAL=15`, 51.1 s); `w38_393_audit_rerun.out`; `audit.log` and `certificates.json` (fresh 138-check rerun outputs written into this lane directory).
- **One-line public summary:** An exact rational witness shows the certified theta3/theta_free interval engine silently truncates without a tail below `x=1/999`, refuting its unconditional soundness claim; a repaired domain guard preserves all 138 audit constants, and four constant-replay FAIL flags reduce to three harness bugs plus one display-precision erratum.
- **Opening exploited:** the unconditional soundness theorem and 138-check certification of the exact dyadic-rational interval engine (`certlib.py`, `audit.py`), together with an unresolved prior soundness allegation (no report filed) and four unexplained FAILs in an independent constant-replay log (`verify_constants.out`).
- **Ledger item moved:** certified-computation ledger items C23-L1 (exact replay/soundness of the certified engine and constants), C23-L7 (expose unsound/unverifiable artifact), and C23-L6 (erratum): the `theta3_iv`/`theta_free_iv` soundness claim moves from advertised `PROVED`-unconditional to `COUNTEREXAMPLE` outside a certified domain guard `x.lo >= 1/999`, while the 138-check ledger survives intact and the four open FAIL flags are adjudicated.

---

## 1. Opening and exact location of the gap

The upstream exact dyadic-rational interval engine (`certlib.py`, `P = 360`, `S = 2^360`, integer endpoints) states in the replication report that `theta3_iv` / `theta_free_iv` have explicit rational tail/remainder bounds, as part of Theorem A (soundness of the engine). The code is:

- `certlib.py:457-482` `theta3_iv(x, nmax=500)`:
  - `while n < nmax:` (line 465), sum `exp(-x n^2)` terms `n=1..`;
  - only when `n % 8 == 0` (line 472) compute `tail_scaled = ceil(2*ehi*eC_hi/(S - eC_hi))` (line 478);
  - `if tail_scaled <= 32: s_hi += tail_scaled; break` (lines 479-481);
  - if the loop reaches `n = nmax` without a break, it returns `Iv(s_lo, s_hi)` (line 482) **with no tail added and no error raised**.
- `certlib.py:485-487` `theta_free_iv(x) = (theta3_iv(x)^3 - 1)/2` inherits the defect.
- The docstring only requires `x.lo > 0`; there is no domain guard.

Why this is a proof gap: the tail upper bound `2 e^{-x n^2} e^{-x(2n+1)} / (1 - e^{-x(2n+1)})` is valid, but Lemma A.5's statement that "the engine stops when the tail bound is at most 32 endpoint units" silently assumes the stop occurs before `nmax=500`. For sufficiently small `x` the `n=496` test fails (`tail_scaled > 32`), the loop runs to `n=500` and exits without the tail; the omission is then a strictly positive error, not a valid enclosure.

A secondary instance of the same loop shape exists in `audit.py:128-163` (`F2(x, nmax=450)`, tail check only at `m % 8 == 0`, no post-loop raise); its uses are at `x in [8.8, 9.2]` where the tail test fires immediately, so it does not affect any audit result, but it deserves the same post-loop guard.

## 2. Exact-rational counterexample at `x_w = 1/10000`

`certify.py` imports `certlib.py` read-only only to obtain the returned integer endpoints, and computes all refuting bounds independently.

### 2.1 Artifact output

For `x_w = 1/10000 = 1e-4`, `theta3_iv(Iv.rat(F(1,10000)))` returns:

- `lo_int = 416268334484698810430068832114780074330915000491450139241204979114589330307247711064337175280629471247413649628`
- `hi_int = 416268334484698810430068832114780074330915000491450139241204979114589330307247711064337175280629471247414587742`
- `lo/S = hi/S = 177.2453850902927515908815550137763527070080337795985...` (at 50 displayed digits)
- width `hi_int - lo_int = 938114` units, i.e. `3.994e-103`.

### 2.2 Independent exact lower bound

For `q >= 0` and odd `K` with `q < K+2`, the alternating Taylor series `e^{-q} = sum_{k>=0} (-q)^k/k!` satisfies, once `k >= K+1` (ratios `q/(k+1) < 1`), a decreasing alternating tail whose first omitted term `q^{K+1}/(K+1)!` is positive; therefore

`S_K(q) = sum_{k=0}^K (-q)^k/k! <= e^{-q} <= S_K(q) + q^{K+1}/(K+1)!`.

Writing `q_n = n^2/10000 = a_n/b` with `a_n = n^2`, `b = 10000`, all `S_K(q_n)` share the common denominator `D = b^K K!`:

`S_K(q_n) = N_n / D`, `N_n = sum_{k=0}^K (-a_n)^k b^{K-k} (K!/k!)` (exact integers).

With `K = 121` (odd, `q_n <= 27.04 < 123`) and `Nsum = 520` terms,

`theta3(x_w) = 1 + 2 sum_{n>=1} e^{-q_n} >= L := (D + 2 sum_{n=1}^{520} N_n)/D`.

`certify.py` evaluates this in exact integers (`D` has 685 digits, numerator 688 digits) and proves the exact integer inequality

`Lnum*S - hi_int*D > 0`, equivalently `L > hi_int/S`.

Numerically `L = 177.24538509051925919303138840527695505411341752079649...` and `L - hi_int/S = 2.265076e-10`; the summed independent truncation error bound is `<= 2.731610e-28`, over 18 orders smaller than the gap. Hence the artifact's returned interval does **not** contain `theta3(1/10000)`.

### 2.3 `theta_free_iv` refutation

Monotonicity of `z -> (z^3-1)/2` for `z >= 0` and `L <= theta3(x_w)` give

`theta_free(x_w) = (theta3(x_w)^3 - 1)/2 >= (L^3 - 1)/2 = 2784163.498414329769379069...`,

while the artifact returns `theta_free_iv(x_w).hi/S = 2784163.498403655850095644...` (`gap = 1.067392e-5`). Exact integer comparison `(Lnum^3 - D^3)*S - 2*tf_hi*D^3 > 0` passes.

### 2.4 Corruption control (non-vacuity)

Tampering with `hi_int` by `+ceil(S/1e9)` units (`+1e-9`, larger than the `2.265e-10` true gap) makes the exact inequality `L > hi/S` fail, so the checker rejects a value that is only `1e-9` too large; the PASS is not vacuous.

## 3. Repaired domain guard and proof

For current `exp_pt` arithmetic, the `n=496` test at `x` gives (`certify.py` exact replication of the code path):

| `x` | `tail_scaled` at `n=496` | `<= 32`? |
|---|---:|---|
| `1/1000` | 41 | no |
| `1/999` | 32 | yes |
| `1/998` | 25 | yes |
| `1/990` | 4 | yes |

The tail bound is decreasing in `x.lo` and in `n` (reflected by these values); the loop reaches `n=496` whenever no earlier multiple-of-8 test succeeded, so a break at `n=496` is guaranteed if `tail_scaled(496) <= 32`. Therefore:

- **Sufficient guard:** require `x.lo >= 1/999` in `theta3_iv` (recommended `x.lo >= 1/998` for a 25-vs-32 margin); for any interval argument with `x.lo` at or above the guard, the tail is added at `n=496` (or earlier) and the enclosure proof of Lemma A.5 is valid.
- **Defensive repair:** additionally raise `ValueError("theta3 tail not certified")` if the loop exits without a break; this makes the function total-sound on the declared domain `x.lo > 0` by failing closed rather than returning a silent truncation. The same post-loop guard should be added to `F2` in `audit.py`.
- **Scope of the counterexample:** the guard is sufficient, not claimed minimal for exact arithmetic; at `x=1/1000` the exact tail is about `7.95` endpoint units, but `exp_pt` rounding overhead pushes the code-computed test to `41`, so `1/1000` is insufficient for the current implementation. This is why the certified guard is `1/999`, verified on the actual arithmetic.

## 4. Audit survival: all 138 checks remain inside the sound domain

Running the upstream `audit.py` from a fresh lane working directory (so its `audit.log` and `certificates.json` writes stay local) gives:

`=== SUMMARY: 138 PASS / 0 FAIL (234.5s) ===`.

Static and computed sweep of every `theta3_iv` / `theta_free_iv` argument in `audit.py`:

- `audit.py:358`: `theta3_iv(Iv.rat(F(1,4)))` (checks S0.11-S0.12);
- `audit.py:194-197` `omega_crit(beta)` calls `theta_free_iv(1/(4 beta))`; beta table `audit.py:455-458` is `0.21, 0.25, 0.30, 0.40, 0.50, 1, 2, 10`, giving `x = 25/21, 1, 5/6, 5/8, 1/2, 1/4, 1/8, 1/40`;
- `audit.py:470`: `theta_free_iv(1)`.

Every argument is `>= 1/40 = 0.025 > 1/999`; the minimum is `1/40`. Hence every one of the 138 PASS results uses only the sound branch, and every recorded certificate (32 tight brackets in `certificates.json`, including `delta`, `a_*`, `Phi_MAC(c)`, `Phi_*(c)`, `x_crit`, `x_*`, `x_B`, `x_0`, `G_*`, `Omega_crit_*`, `t_0..t_3`) survives. The refutation is of the engine's unconditional theorem as stated, not of any headline constant computed by the audit.

## 5. Adjudication of the four constant-replay FAIL flags

An independent replay log (`verify_constants.out`) reported `SUMMARY: L1_CONSTANTS PASS=71 FAIL=4` on the headline constants. Exact adjudication:

| # | Replay FAIL | Verdict | Exact evidence |
|---|---|---|---|
| 1 | `delta=exp(1/8192)-1 (exact Fraction enclosure)` | **harness bug** | `verify_constants.py:167` computes `exp_bounds(1/8192)` and compares the raw `exp(1/8192) ~ 1.000122077763...` bracket to `delta ~ 1.2207e-4`, omitting `-1`. Using `exp_bounds(1/8192) - 1` with `N=45` gives exact Fraction bracket containing the quoted decimal: `|dlo-c| = 1.33e-46`, `|dhi-c| = 1.33e-46`, tolerance `1e-45`. Constant survives. |
| 2 | `2c-1/4097=1/16781312 exact` | **harness bug** | True in `Q`: `2/8192 - 1/4097 = 1/4096 - 1/4097 = 1/(4096*4097) = 1/16781312`. The replay check `verify_constants.py:190` uses finite-precision `Decimal` equality (`prec=140`), which is false for repeating decimals (`Fraction=True`, `Decimal=False`). Constant survives. |
| 3 | `c-1/8194=1/33562624 exact` | **harness bug** | True in `Q`: `1/8192 - 1/8194 = 2/(8192*8194) = 1/(4096*8194) = 1/33562624`; same `Decimal` equality defect at `verify_constants.py:191` (`Fraction=True`, `Decimal=False`). Constant survives. |
| 4 | `x_B root F(x)=delta` | **display over-precision erratum; root/bracket survive** | The independent bisection value `9.010852611921107451523348491186337003556...` lies inside the certified bracket `x_B in [9.010852611921107451523348491186336939350..., 9.010852611921107451523348491186337016387...]` (width `7.704e-35 < 1e-30`, from the fresh `x_B` certificate). The upstream report's printed 34-decimal string `9.0108526119211074515233484911863369...` (`REPORT.md:82`) lies `3.935077e-35` below the bracket's lower endpoint: it is a 34-digit truncation of a midpoint, not a digit of the root, and exceeds the certified `<1e-30` width. Correct 34-decimal rounding of a root in the bracket begins `...3370`; quote only `9.010852611921107451523348491186...` (<=30 decimals) or the bracket endpoints. Audit check S3.3 (`audit.py:490-491`) uses 24 digits and PASSes. |

Corruption control: changing the exact identity RHS from `1/16781312` to `1/16781312 + 1` is rejected by exact `Fraction` comparison.

## 6. Opening exploited -> result -> ledger status change

- **Opening exploited:** the certified interval engine's unconditional soundness theorem (exact `theta3`/`theta_free` branch), its 138-check audit, the unresolved prior allegation of small-`x` unsoundness, and four unexplained FAIL flags in an independent constant replay.
- **Result:** `COUNTEREXAMPLE` at exact rational `x_w = 1/10000` with exact integer certificates (`theta3_iv` and `theta_free_iv` upper endpoints strictly below independent exact lower bounds); `PROVED` sufficient domain guard `x.lo >= 1/999` plus fail-closed repair; `PROVED` audit survival (`138 PASS / 0 FAIL`, minimum argument `1/40`); three harness bugs plus one display erratum adjudicated, all four constants surviving.
- **Ledger status change:** C23-L1's engine-soundness sub-claim moves from unconditional `PROVED` to `COUNTEREXAMPLE` outside `x.lo >= 1/999`, with the constant ledger (138 checks) remaining certified and unchanged; C23-L7 gained one exposed unsound artifact path with exact witness and line locks; C23-L6 gained one display-precision erratum (`x_B` 34-digit print) and one guard/erratum note for `F2` and `theta3_iv`. Actual 4D SU(2) Wilson targets remain `OPEN`; nothing here is an actual-Wilson theorem.

## 7. Reproducibility

All checks are pure Python 3 standard library, deterministic, no network. From the lane directory:

1. `python3 certify.py` -> writes `certify.log` and prints `=== SUMMARY: PASS=15 FAIL=0 TOTAL=15 (51.1s) ===` (under load; ~51 s).
2. From a fresh working directory, run the upstream `audit.py` with its directory on `PYTHONPATH`; it writes `audit.log` and `certificates.json` into the current (lane) directory and prints `=== SUMMARY: 138 PASS / 0 FAIL (234.5s) ===`.

Files in this lane: `CLAIM.md`, `REPORT.md`, `certify.py`, `certify.log`, `w38_393_audit_rerun.out`, `audit.log`, `certificates.json` (fresh rerun outputs).

## 8. Labels

- `COUNTEREXAMPLE`: unconditional `theta3_iv` / `theta_free_iv` enclosure at `x_w = 1/10000` (and all small `x` where the `n=496` tail test fails); exact witness and exact integer comparisons.
- `PROVED`: exact-integer lower-bound derivation; domain guard `x.lo >= 1/999` (with `1/998` margin) for the current arithmetic; fail-closed repair; 138-check audit confinement to the sound domain; exact rational identities and corrected `delta`/`x_B` certificates.
- `ERRATUM`: upstream 34-digit `x_B` display over-precision; replay harness decimal/`-1` bugs (three constant-replay FAILs are not source errors).
- `OPEN`: all actual 4D SU(2) Wilson statements (mass gap, continuum, Clay); weighted/consumer claims beyond the finite certified computation.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
