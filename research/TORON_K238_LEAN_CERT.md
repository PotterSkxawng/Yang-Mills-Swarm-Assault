# earlier report - Kernel-checked rational core and independent certificate for the K=238 toron Ritz/threshold result

## Integrator card

- **Exact claims / labels:** `PROVED` (kernel-checked finite rational/natural-number core, Lean 4 Init-only, zero `sorry`, zero custom `axiom`, zero `native_decide`): the exact arithmetic chain of the accepted earlier report K=238 two-sided certificate (210 even `G_{<=4}` + 28 odd `det(V)G_{<=2}` states, degree <=4, reduced constant-mode local-chart model) at both `a=21/20` and `a=1`:
  - exact rational `delta = exp(1/8192)-1` Taylor bracket `122077763/10^12 < delta < 122077764/10^12` and exact fractions matching `cert238_a21_20.json` / `cert238_a1.json`;
  - per-cluster scaled-Taylor `exp(-y)` lower/upper provenance for all 43 excited clusters in 8 configurations (beta=1 two-sided and all-beta threshold lower/upper, both shapes), executed by Lean predicate `evalConfig`;
  - exact rational endpoint bounds: `a=21/20` beta=1 `B238_lb/delta_ub > 694.443767`, `B238_ub/delta_lb < 694.444115`; `a=1` beta=1 `> 692.795200` and `< 692.795547`; `a=21/20` threshold `B_lb/delta_ub > 1` at `beta=441/5000=0.0882`, `B_ub/delta_lb < 1` at `beta=1763/20000=0.08815`; `a=1` threshold `>1` at `beta=353/4000=0.08825`, `<1` at `beta=441/5000=0.0882`; exact integer cube comparisons `X^3 >= 1/beta` (failure side) and `X^3 <= 1/beta` (non-failure sheet);
  - rational exp-upper certificates proving `Omega_allow(1) > 6.543111` (`a=21/20`) and `> 6.540734` (`a=1`).
  - `CERTIFIED` (machine-checkable replay): exact integer block matrices exported (`blocks_a21_20.json` 228736 bytes, `blocks_a1.json`), all 44 clusters x 2 endpoints x per-block inertia witnesses independently replayed by `check_cert.py` using exact `Fraction` symmetric elimination (no seed code imported), S positive definite in every block, plus four corruption-rejection tests.
  - `ERRATUM` (statement fidelity, non-load-bearing): earlier report REPORT prints the `a=21/20` beta=1 upper ratio endpoint as `694.444114`; the exact certified upper ratio is `694.444114323959... > 694.444114`. The printed value is 6-dp rounding of the ratio, not a valid strict rational upper endpoint. Repaired bound: `< 694.444115`, kernel-checked. All headline constants, Omega brackets and thresholds survive.
- **Scope:** reduced constant-mode SO(3)-invariant toron Hamiltonian `H_cl(beta)=-(1/(4beta))Delta_V+beta W(V)`, local chart, finite Ritz/arithmetic certificate only. The analytic steps (odd/even alternating Taylor remainder, repeated squaring, Rayleigh-Ritz, exact scaling `H_cl(beta)=beta^{-1/3}H_cl(1)` and monotonicity in beta, min-max added-potential theorem) are stated in Section 2 and are not formalized in Lean. Compact-quotient analytic transfer, nonperturbative one-loop/nonzero-mode determinants, actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, flux/twist sectors, mass gap and Clay remain `OPEN`.
- **Constants:** `Q=10^50`, `DEN=10^7`; `delta_lb=507779836029234464933563051/4159478531998877723661057392640`, `delta_ub=299496671767418955169254424488619/2453326989829450063458870227097354240`; totals in Section 1; `Omega` exact rational log bracket `6.543111190021` (`a=21/20`) and `6.540734429226` (`a=1`).
- **Files:** `CLAIM.md`; `REPORT.md`; `earlier report.lean` (559 lines, 959137 bytes) + `lean.log`; `gen_lean.py`; `build_cert.py` -> `build_cert.log` (992 PASS / 0 FAIL); `blocks_a21_20.json`, `blocks_a1.json`, `certificate.json`; `check_cert.py` -> `check_cert.log`; `audit_fidelity.py` -> `fidelity.log` (31 PASS / 0 FAIL); exploratory `bench.py`, `inspect_seed.py`.
- **One-line public summary:** Independent machine-checkable certificate and Lean-kernel-checked rational core for all 238 K=238 Ritz interval brackets, the two-sided all-beta threshold, Omega allowance, and exact endpoint arithmetic of the constant-mode toron effective-potential model, with explicit axiom/scope audit and one rounding erratum in the prior report.
- **Opening exploited:** Accepted earlier report K=238 two-sided certificate (`cert238_a21_20.json`, `cert238_a1.json`, `checks.log` 37 PASS/0 FAIL) and its exact rational inertia/exp/Taylor utilities; earlier report K=210 even-only a=1 Lean core as the initial pattern; earlier report/earlier report/earlier report Wishart/Ritz lineage.
- **Ledger item moved:** C03-L1 rigorous Ritz/interval certification K>=210 degree<=4 exact rational inertia/Sylvester certificates - formalization/reproducibility sub-target extended from K=210 even-only a=1 (earlier report) to the accepted K=238 full two-sided a=21/20 and a=1 certificate with all-cluster inertia witnesses and 8-configuration Lean-kernel exp/ratio/threshold/Omega core; C03-L8 statement-fidelity audit updated with one repaired endpoint. Actual-Wilson transfer remains `OPEN`.

---

## 1. What is kernel-checked in Lean (`earlier report.lean`)

`earlier report.lean` imports only `Init`, uses no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe`/`implemented_by`. It compiles cleanly in pinned `leanprover/lean4:v4.37.0-rc2` (17 s, exit 0) and `lean.log` prints the axiom dependencies of every declaration:

- `delta_lower_eq`, `delta_upper_eq`, `delta_lower_1e12`, `delta_upper_1e12` depend only on `[propext, Classical.choice, Quot.sound]` (standard `Rat`/`grind` axioms) and prove the exact Taylor fractions and `122077763/10^12 < delta < 122077764/10^12`.
- Every `eval_<config>` theorem, every `ratio_<config>` theorem, every `cube_<config>` theorem, and all four `omega_*` theorems **do not depend on any axioms** (kernel `decide`, pure natural-number arithmetic).

The executable certificate structure is:
```
structure ExpCert where mult upper k snum sden l0 chain final : ...
def verifyChain (upper) : List Nat -> Nat -> Option Nat   -- one-sided squaring chain
def checkOne (c) : Bool := sden>0 && one-sided Taylor floor/ceiling && chain length=k && verifyChain...=final
def evalConfig (cs) : Option Nat := if cs.all checkOne then some (sum mult*final) else none
```
For each of 8 configurations, `eval_<config> : evalConfig certs_<config> = some TOTAL` is proved by `decide`; this kernel-reduces all 43 cluster certificates in that configuration and returns the weighted sum `TOTAL`:

| config | shape / X | mode | TOTAL | exact ratio check |
|---|---|---|---:|---|
| `a21_beta1_lb` | a=21/20, X=1 | lower | 8477614188361123868573708282440749439305573970056 | `> 694443767/10^6` |
| `a21_beta1_ub` | a=21/20, X=1 | upper | 8477618427169277751085804694113108277046856575410 | `< 694444115/10^6` |
| `a21_thr_lb` | a=21/20, beta=441/5000, X=224653/100000 | lower | 12215557742315083269033808425845855636603469119 | `> 1`; `224653^3*441 >= 100000^3*5000` |
| `a21_thr_ub` | a=21/20, beta=1763/20000, X=112347/50000 | upper | 12190773246668813457408106741376632391191837709 | `< 1`; `112347^3*1763 <= 50000^3*20000` |
| `a1_beta1_lb` | a=1, X=1 | lower | 8457488853358111620259215087437847279500994945455 | `> 692795200/10^6` |
| `a1_beta1_ub` | a=1, X=1 | upper | 8457493082103595485597892687467596817157286187118 | `< 692795547/10^6` |
| `a1_thr_lb` | a=1, beta=353/4000, X=22461/10000 | lower | 12227598653716225945495519550737004160912130528 | `> 1`; `22461^3*353 >= 10000^3*4000` |
| `a1_thr_ub` | a=1, beta=441/5000, X=56163/25000 | upper | 12202185865535166876167623688077128550485630174 | `< 1`; `56163^3*441 <= 25000^3*441` |

Each `ratio_<config>` theorem is the exact cross-multiplied rational comparison against `deltaUbNum/Den` (lower mode) or `deltaLbNum/Den` (upper mode). Exact totals: `a21_beta1_lb` ratio `694.443767102`, `a21_beta1_ub` `694.444114324`, `a1_beta1_lb` `692.795200283`, `a1_beta1_ub` `692.795546681`, `a21_thr_lb` `1.000637413704`, `a21_thr_ub` `0.998607191741`, `a1_thr_lb` `1.001623744963`, `a1_thr_ub` `0.999542056417`.

For `Omega`, `omega_a21_exp_lt` proves the rational Taylor upper bound for `exp(6543111/1000000)` is `< 694443767/10^6`, and `omega_a21_log_gt` proves directly `expUbNum * deltaUbNum * Q < TOTAL_a21_lb * deltaUbDen * expUbDen`; hence `log(B238_lb/delta_ub) > 6.543111`. Similarly `omega_a1_exp_lt`/`omega_a1_log_gt` prove `> 6.540734`. The exact rational atanh log bracket in `fidelity.log` is `(6.543111190021, 6.543111190021)` and `(6.540734429226, 6.540734429226)`, inside the reported `(6.543111,6.543112)` and `(6.540734,6.540735)`.

## 2. Analytic layer (stated, not inside Lean)

The finite inequalities are the complete arithmetic core; the analytic transfer to the toron model is exactly as in earlier report and is not silently upgraded:

1. **Alternating Taylor bounds.** For `0<z<=1`, odd `N=101` partial sum of `exp(-z)` is a strict lower bound; even `N=100` partial sum is a strict upper bound. `y=2^k z` and repeated floor/ceiling squaring of `L/Q` preserve lower/upper bounds: `L0*sden <= Q*snum` (lower) or `Q*snum <= L0*sden` (upper) and one-sided `L_{j+1}Q <= L_j^2` / `L_{j+1}Q >= L_j^2`.
2. **Ritz/Rayleigh-Ritz.** For trial space `P(G)e^{-a Tr G}` (even `G_{<=4}`, dim 210) plus `det(V)P(G)e^{-a Tr G}` (odd `G_{<=2}`, dim 28), exact Wishart/Vandermonde blocks `S,H` with rational entries `S_int/DS,H_int/DH` yield Ritz eigenvalues `lambda_j`; exact inertia `n_-(H - mu S)` at rational endpoints brackets every cluster two-sidedly (`n_-(lo)=start`, `n_-(hi)=start+mult`). `B_K(beta)=sum_{j>=1} exp(-beta^{-1/3} lambda_j(1;a)) <= theta(H_cl(beta))`; `B_K(beta) > delta` certifies failure of `(B°)` in the reduced constant-mode model.
3. **All-beta endpoint monotonicity.** `V=beta^{-1/3}X` gives `lambda_j(beta;a(beta))=beta^{-1/3}lambda_j(1;a0)`, `a(beta)=beta^{2/3}a0`. For rational `X` with `X^3 >= 1/beta` (lower endpoint) the upper-hi exponential sum is monotone, so one endpoint check at `beta_+` certifies every `beta>=beta_+`; symmetrically `X^3 <= 1/beta` certifies `B_238 < delta` for all `0<beta<=beta_-`. This is non-failure of the Ritz criterion, **not** `theta_cl<delta`.
4. **Min-max.** For bounded SO(3)-invariant `U` with oscillation `Omega`, `theta(H_cl+U) >= e^{-Omega}B_K`; hence `Omega<6.543111` cannot lift `(B°)` at `beta=1` in the reduced model (covers one-loop `2.066494`, minimal noncommuting/`V_nz` extension `3.374904`, `sqrt(3)pi=5.441398`).

## 3. Machine-checkable certificate and independent replay

`build_cert.py` rebuilds the exact `S,H,DS,DH` blocks for `a=21/20` and `a=1` from the read-only earlier report Wishart engine, exports them to `blocks_a21_20.json`/`blocks_a1.json`, and independently checks symmetry, `S>0`, every cluster endpoint with `Fraction` inertia, all 8 x 43 scaled-Taylor certificates, both log brackets, and all rational comparisons: **992 PASS / 0 FAIL**.

`check_cert.py` is self-contained: it reads only `certificate.json` and the two `blocks_*.json` files (does **not** import the earlier report engine or build script). It verifies file SHA-256, block dimensions (`even` dims sorted `[2,2,8,10,24,28,36,50,50]` = 210; `odd` dim 28), symmetry, positive definiteness, every per-block endpoint inertia witness, cluster partition/order, every Taylor partial-sum/floor/ceil/chain recomputation and sum, every ratio and cube inequality, the delta bracket and Omega exp-upper certificates, and four corruption tests (mutated final, mutated chain, mutated inertia witness, mutated total) that must fail. See `check_cert.log`.

## 4. Errata, statement-fidelity and prior-work audit

- **earlier report REPORT rounding erratum (non-load-bearing):** line 7 and Theorem 1.1 say `B_238(1)/delta in (694.443767, 694.444114)` at `a=21/20`; exact certified upper ratio is `694.444114323959 > 694.444114`. The value printed by `%.6f` is a rounded display, not a strict rational upper bound. Correct rational statement: `694.443767 < ratio < 694.444115` (the upper fact is kernel-checked in `ratio_a21_beta1_ub`). No other headline constant, Omega bracket, threshold or scope verdict changes.
- **Display-rounding notes (not errors):** `a21_thr_lb` exact `1.000637413704` prints `1.000637414`; `a21_thr_ub` exact `0.998607191741` prints `0.998607192`; `a1_thr_lb` exact `1.001623744963` prints `1.001623745`; `a1_thr_ub` exact `0.999542056417` prints `0.999542056`. The exact claims proved are strict `>1`/`<1`, not equality to the rounded display.
- **earlier report audit:** current on-disk earlier report result is valid (self-audit PASS, clean `lean.log`, no `sorryAx`); earlier report strictly extends it from K=210 even-only `a=1` to the accepted K=238 two-sided `a=21/20` and `a=1` certificate with full odd/even clusters, all-beta threshold sheets, and Omega lower bounds.
- **Scope fidelity:** no actual-Wilson upgrade; `CLAIM.md` and this report state actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, compact transfer and mass gap remain `OPEN`. The Lean file has no `sorry`/`admit`/`axiom` declaration/`native_decide` in stripped code; `lean.log` has zero errors, zero `sorryAx`, and axiom dependencies subset `{propext, Classical.choice, Quot.sound}` only for the four `Rat` delta lemmas.

## 5. Reproduce

```sh
cd the working archive report
python3 build_cert.py > build_cert.log        # pure stdlib, ~3 min, writes blocks/certificate/Lean data
python3 gen_lean.py                            # writes earlier report.lean
[redacted]/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean earlier report.lean > lean.log
python3 check_cert.py > check_cert.log        # independent replay + corruption tests, ~3 min
python3 audit_fidelity.py > fidelity.log      # statement fidelity + token/axiom/scope audit
```

## 6. Credits and external sources

Internal lineage: earlier report `lib/{engine,blocks,certlib,inertia_fast}.py`, `cert238_a21_20.json`, `cert238_a1.json`, `checks.py/.log`, `REPORT.md`; earlier report/earlier report/earlier report exact Wishart/Ritz and scaling lineage; earlier report Init-only Lean rational-core pattern. No external unlicensed material used or copied. External context unchanged: Clay CMI status unsolved; no actual 4D weak-coupling holonomy input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
