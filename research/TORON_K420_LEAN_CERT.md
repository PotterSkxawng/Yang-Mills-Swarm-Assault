# Kernel-checked rational core and independent certificate for the canonical K=420 toron Ritz/threshold result

## Integrator card

- **Exact claims / labels:** `PROVED` (kernel-checked finite rational/natural-number core, Lean 4 Init-only, zero `sorry`, zero custom `axiom`, zero `native_decide`) for the exact arithmetic chain of the canonical K=420 (210 even + 210 odd) degree<=4 constant-mode toron Ritz certificate at shape `a=21/20` (reduced local-chart model, `DEN=10^7`, 72 tight clusters):
  - exact rational `delta = exp(1/8192)-1` Taylor bracket `122077763/10^12 < delta < 122077764/10^12` and exact fractions `507779836029234464933563051/4159478531998877723661057392640 < delta < 299496671767418955169254424488619/2453326989829450063458870227097354240`;
  - per-cluster scaled-Taylor `exp(-y)` lower/upper provenance (binary range reduction, 101-term odd lower / 100-term even upper alternating partial sum, 60-digit floor/ceiling squaring chain) for all 71 excited clusters (419 eigenvalues) in 5 configurations: beta=1 two-sided, all-beta failure lower, all-beta upper-sheet upper, and inherited `441/5000` spot, executed by Lean predicate `evalConfig`;
  - exact rational endpoint bounds: `B420_lb/delta_ub > 697351845804/10^9 = 697.351845804` (exact ratio `697.351845804749...`), `B420_ub/delta_lb < 697351915540/10^9 = 697.351915540` (exact ratio `697.351915539937...`); these imply the 6-dp Theorem 1.2 bracket `697.351845 < B420(1)/delta < 697.351916`;
  - all-beta failure: `B420_lb(X_+)/delta_ub = 1.000061689641... > 1` at `X_+ = 224667/100000`, `beta_+ = 10^15/11340125438148963 = 0.088182446...`, exact cube inequality `X_+^3 >= 1/beta_+` (equality `X_+^3 = 1/beta_+`); all-beta upper sheet: `B420_ub(X_-)/delta_lb = 0.999913217296... < 1` at `X_- = 22467/10000`, `beta_- = 10^12/11340579721563 = 0.088178914...`, exact `X_-^3 <= 1/beta_-`; spot at inherited `beta=441/5000`: `X=224653/100000`, ratio `1.000755903801... > 1`, exact `X^3 >= 1/beta`;
  - Omega_allow(420,1) two-sided rational exp certificate: `exp(654729/100000) < 697351845/10^6 < B420_lb/delta_ub` and `B420_ub/delta_lb < exp(6547291/1000000)`, hence `Omega_allow(420,1) = log(B420(1)/delta) in (654729/100000, 6547291/1000000) = (6.547290, 6.547291)`.
  - `CERTIFIED` (machine-checkable independent replay): 18 exact integer SO(2)-weight blocks exported (`blocks_k420_a21_20.json`, 484443 bytes, sha256 `25320b971fec1455194891f80e0cd82190edfb2a1933977b0c0b6b34d18e3c84`), all 72 clusters x 144 distinct endpoints x 18 blocks exact integer symmetric inertia witnesses replayed by a self-contained checker using its own exact integer elimination (validated against Fraction elimination on small matrices), all S positive definite, `n-(lo)=start`, `n-(hi)=start+mult`, no zero pivots, per-parity increments match cluster composition, plus five corruption-rejection tests.
  - `ERRATUM` (statement fidelity, non-load-bearing display rounding): the seed 9-dp display `B420_lb/delta_ub = 697.351845805` is nearest-rounded up from the exact `697.351845804749...` and is not a strict rational lower bound; the strict certified lower bound is `697351845804/10^9 = 697.351845804` (and the seed Theorem 1.2 outward 6-dp bound `697.351845` is valid). The printed upper 9-dp `697.351915540` is a valid strict upper bound. The printed 9-dp threshold ratios `1.000061690`, `0.999913217`, `1.000755904` are display roundings of exact `1.000061689641...`, `0.999913217296...`, `1.000755903801...`; all strict `>1`/`<1` claims are kernel-checked exactly and unchanged. Also recorded: earlier report's flag on `verify_k420.log` ending 23 PASS / 3 FAIL referred to a stale snapshot; the current on-disk seed log ends `SUMMARY PASS=26 FAIL=0`, so that harness erratum is resolved on disk and is not relied on here.
- **Scope:** reduced constant-mode SO(3)-invariant toron Hamiltonian `H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V)`, `W=e_2(VV^T)`, local flat chart; finite Ritz/arithmetic certificate only. The analytic steps (alternating Taylor remainder, repeated squaring, Rayleigh-Ritz, exact scaling `H_cl(beta)=beta^{-1/3} H_cl(1)` and monotonicity in beta, min-max added-potential comparison) are stated in Section 2 and are not formalized in Lean. Compact-quotient analytic transfer, nonperturbative one-loop/nonzero-mode determinants, actual 4D SU(2) Wilson `(B°)`/`(B_tun)`/`E`, flux/twist sectors, mass gap and Clay remain `OPEN`; nothing here is an actual 4D SU(2) Wilson theorem.
- **Constants:** `Q=10^60`; `DEN=10^7`; `delta` bracket above; `B420_lb/delta_ub = 697.351845804749...`, `B420_ub/delta_lb = 697.351915539937...`; `Omega in (6.547290, 6.547291)`; failure `X_+=224667/100000`, `beta_+=10^15/11340125438148963=0.088182446...`, ratio `1.000061689641...`; sheet `X_-=22467/10000`, `beta_-=10^12/11340579721563=0.088178914...`, ratio `0.999913217296...`; spot `X=224653/100000`, `beta=441/5000`, ratio `1.000755903801...`.
- **Files:** `CLAIM.md`; `REPORT.md`; Lean core (533 lines, 1051185 bytes; submitted publicly as `lean/ToronK420RationalCore.lean`) + `lean.log`; `gen_lean.py`; `matlib.py`; `build_cert.py` -> `build_cert.log` (427 PASS / 0 FAIL, 166.9 s); `blocks_k420_a21_20.json`, `certificate.json` (1128359 bytes); `check_cert.py` -> `check_cert.log` (2028 PASS / 0 FAIL); `audit_fidelity.py` -> `fidelity.log`.
- **One-line public summary:** Lean-kernel-checked rational core and independent exact-inertia/Taylor certificate for all 72 K=420 a=21/20 toron Ritz clusters, the two-sided all-beta threshold bracket [0.088178914, 0.088182446], `Omega_allow(1) in (6.547290, 6.547291)`, an axiom/sorry audit, and one display-rounding fidelity erratum.
- **Opening exploited:** canonical earlier report K=420 a=21/20 two-sided certificate (`cert_k420_a21_20.json`, `clusters_k420_a21_20.json`, all 72 tight clusters, 210 even + 210 odd states) and earlier report clean-room referee; earlier report K=238 Init-only Lean core/certificate as the formalization pattern; earlier report/earlier report/earlier report Wishart/Ritz lineage.
- **Ledger item moved:** C03-L1 rigorous Ritz/interval certification K>=210 degree<=4 across all beta sectors with exact rational inertia/Sylvester certificates - formalization/reproducibility sub-target advanced from the K=238 core to the canonical K=420 leader with 420 eigenvalues / 72 clusters, 18-block inertia witnesses at 144 endpoints, 5-configuration Lean-kernel exp/ratio/cube/Omega core, and statement-fidelity audit; C03-L8 fidelity updated with display-rounding notes; actual-Wilson transfer remains `OPEN`.

---

## 1. What is kernel-checked in Lean (`ToronK420RationalCore.lean`)

The Lean file imports only `Init`, uses no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe`/`implemented_by`. It compiles cleanly in pinned `leanprover/lean4:v4.37.0-rc2` (exit 0) and `lean.log` prints the axiom dependencies of all 20 top-level declarations:

- `delta_lower_eq`, `delta_upper_eq`, `delta_lower_1e12`, `delta_upper_1e12` depend only on `[propext, Classical.choice, Quot.sound]` (standard `Rat`/`grind` axioms) and prove the exact Taylor fractions and `122077763/10^12 < delta < 122077764/10^12`.
- Every `eval_<config>` theorem (5), every `ratio_<config>` theorem (5), every `cube_<config>` theorem (3), and all three `omega_*` theorems **do not depend on any axioms** (kernel `decide`, pure natural-number arithmetic).

Executable certificate structure:
```
structure ExpCert where mult upper k snum sden l0 chain final : ...
def verifyChain (upper) : List Nat -> Nat -> Option Nat   -- one-sided squaring chain
def checkOne (c) : Bool := sden>0 && one-sided Taylor floor/ceiling && chain length=k && verifyChain...=final
def evalConfig (cs) : Option Nat := if cs.all checkOne then some (sum mult*final) else none
```
For each of the 5 configurations, `eval_<config> : evalConfig certs_<config> = some TOTAL` is proved by `decide`; this kernel-reduces all 71 excited-cluster certificates in that configuration and returns the weighted sum `TOTAL`:

| config | mode / X | TOTAL | exact kernel-checked comparison |
|---|---|---:|---|
| `k420_beta1_lb` | lower, X=1 | 85131153627388200081537544346804215030571070013444410541319 | `> 697351845804/10^9 = 697.351845804` (exact ratio `697.351845804749...`) |
| `k420_beta1_ub` | upper, X=1 | 85131162140503988476139877967518335245936277103210836946090 | `< 697351915540/10^9 = 697.351915540` (exact ratio `697.351915539937...`) |
| `k420_fail_lb` | lower, X=224667/100000 | 122085294317167419987092331672503702957113620143862125065 | `> 1` (exact ratio `1.000061689641...`); `224667^3 * 10^15 >= 100000^3 * 11340125438148963` |
| `k420_sheet_ub` | upper, X=22467/10000 | 122067169145393303960452753718371215444292132730639301434 | `< 1` (exact ratio `0.999913217296...`); `22467^3 * 10^12 <= 10000^3 * 11340579721563` |
| `k420_spot_lb` | lower, X=224653/100000 | 122170042429132212081031896837050365453824592919869586682 | `> 1` (exact ratio `1.000755903801...`); `224653^3 * 441 >= 100000^3 * 5000` |

For `Omega`, `omega_lo_exp_lt` proves the rational exp upper bound for `exp(654729/100000)` is `< 697351845/10^6`, and `omega_lo_log_gt` proves `ub * deltaUbNum * Q < TOTAL_lb * deltaUbDen * ubDen`; hence `log(B420_lb/delta_ub) > 6.547290`. `omega_hi_log_lt` proves `TOTAL_ub * deltaLbDen * lbDen < lbNum * deltaLbNum * Q` for the rational Taylor lower bound `lb <= exp(6547291/1000000)`; hence `log(B420_ub/delta_lb) < 6.547291`.

## 2. Analytic layer (stated, not inside Lean)

The finite inequalities are the complete arithmetic core; the analytic transfer to the toron model is exactly as in earlier report and earlier report and is not silently upgraded:

1. **Alternating Taylor bounds.** For `0<z<=1`, odd `N=101` partial sum of `exp(-z)` is a strict lower bound; even `N=100` partial sum is a strict upper bound. `y=2^k z` and repeated floor/ceiling squaring at `Q=10^60` preserve lower/upper bounds.
2. **Ritz/Rayleigh-Ritz.** For the trial space `P(G)e^{-a Tr G}` (even, deg P<=4, dim 210 = `C(10,4)`) plus `det(V)P(G)e^{-a Tr G}` (odd, deg P<=4, dim 210), exact Wishart/Vandermonde blocks `S,H` with rational entries `S_int/DS,H_int/DH` yield Ritz eigenvalues; exact inertia `n_-(H - mu S)` at rational endpoints brackets every cluster two-sidedly. `B_420(beta) = sum_{j>=1} exp(-beta^{-1/3} lambda_j(1;a)) <= theta(H_cl(beta))`; `B_420(beta) > delta` certifies failure of `(B°)` in the reduced constant-mode model.
3. **All-beta endpoint monotonicity.** Under `V=beta^{-1/3}X`, `lambda_j(beta;a beta^{2/3})=beta^{-1/3}lambda_j(1;a)`. For rational `X` with `X^3 >= 1/beta` the lower endpoint check certifies every `beta >= beta_+`; symmetrically `X^3 <= 1/beta` certifies `B_420 < delta` for all `0<beta<=beta_-` (non-failure of the Ritz criterion, **not** `theta_cl<delta`).
4. **Min-max.** For bounded SO(3)-invariant `U` with oscillation `Omega`, `theta(H_cl+U) >= e^{-Omega} B_K`; the certified `Omega_allow(420,1) in (6.547290, 6.547291)` is the relevant allowance in the reduced model.

## 3. Machine-checkable certificate and independent replay

`build_cert.py` rebuilds the 18 exact integer blocks from the read-only seed Wishart/Ritz engine at `a=21/20`, verifies symmetry and `S>0` by exact integer inertia, exports `blocks_k420_a21_20.json`, and independently replays all 72 clusters x 144 endpoints x 18 blocks by its own exact integer symmetric elimination: **427 PASS / 0 FAIL**. It records per-block inertia witnesses `[neg,pos,zero]`, verifies global `n-(lo)=start`, `n-(hi)=start+mult`, zero zero-pivots, and per-parity increments equal each cluster's parity composition (36 even + 36 odd clusters; ground state even mult 1; parity totals 210 + 210).

`check_cert.py` is self-contained: it reads only `certificate.json` and `blocks_k420_a21_20.json` (does not import the seed engine, its inertia code, or `build_cert.py`). It verifies file SHA-256, canonical JSON, block dimensions (`[36,50,50,28,24,10,8,2,2]` per parity, sum 210), symmetry, `S>0`, every per-block endpoint inertia witness for all 144 endpoints, every Taylor partial-sum/floor/ceil/chain recomputation and sum in all 5 configurations, every exact ratio/cube comparison, the delta bracket (7-term exact and independent 8-term), and the two-sided Omega exp certificate: **2028 PASS / 0 FAIL**, including five corruption tests (mutated final, mutated chain, mutated inertia witness, mutated total, tampered block entry) that are all rejected.

## 4. Errata, statement-fidelity, axiom/sorry and scope audit

- **Display-rounding erratum (non-load-bearing):** earlier report prints the beta=1 lower 9-dp value `B420_lb/delta_ub = 697.351845805`; the exact certified ratio is `697.351845804749...`, so the printed value is nearest rounding up and is not a strict rational lower bound. Repaired strict bound: `697351845804/10^9 = 697.351845804` (kernel-checked); the printed Theorem 1.2 outward 6-dp bound `697.351845 < B420(1)/delta < 697.351916` is valid. The printed upper 9-dp `697.351915540` is a valid strict upper bound (exact `697.351915539937...`). No headline constant, Omega bracket, threshold or scope verdict changes.
- **Display notes (not errors):** printed threshold ratios `1.000061690`, `0.999913217`, `1.000755904` differ from exact `1.000061689641...`, `0.999913217296...`, `1.000755903801...` in the last digit by nearest display rounding; the kernel-checked strict inequalities `>1`, `<1`, `>1` are direct exact comparisons, not displays.
- **Harness log provenance:** earlier report flagged the earlier report `verify_k420.log` snapshot ending 23 PASS / 3 FAIL. The current on-disk `verify_k420.log` ends `SUMMARY PASS=26 FAIL=0`; this record is resolved on disk and none of the present checks depend on that log.
- **Axiom/sorry audit:** `earlier report.lean` imports only `Init`; stripped code has no `sorry`/`admit`, no custom `axiom` declaration, no `native_decide`, no `unsafe`/`implemented_by`; `lean.log` has zero errors, zero `sorryAx`, 20 `#print axioms` lines: 4 `Rat` delta lemmas use only `[propext, Classical.choice, Quot.sound]`, 16 arithmetic theorems are axiom-free.
- **Scope fidelity:** every certified inequality is a finite Ritz/trace statement for the reduced flat-chart constant-mode SO(3)-invariant toron Hamiltonian. It is not an actual 4D SU(2) Wilson theorem: `(B°)`/`(B_tun)`/`E`, compact-quotient analytic transfer, principal holonomy reduction, nonzero-mode determinants, flux/twist gaps and the continuum mass gap remain `OPEN`.

## 5. Reproduce

```sh
# from the lane directory; pure Python 3 stdlib + read-only seed engine for block rebuild
python3 build_cert.py > build_cert.log
python3 gen_lean.py
lean ToronK420RationalCore.lean > lean.log
python3 check_cert.py > check_cert.log
python3 audit_fidelity.py > fidelity.log
```

## 6. Credits and external sources

Internal lineage: earlier report `cert_k420_a21_20.json`, `clusters_k420_a21_20.json`, `REPORT.md`, `lib/{engine,inertia_fast,certlib}.py`, `blocks_lib.py`; earlier report clean-room referee report; earlier report K=238 Lean core/certificate pattern; earlier report/earlier report/earlier report/earlier report exact Wishart/Ritz lineage. No external unlicensed material used or copied. External context unchanged: Clay CMI status unsolved; no actual 4D weak-coupling holonomy input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
