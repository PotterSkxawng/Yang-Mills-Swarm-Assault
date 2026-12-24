# Formal Core and Statement Audit for the C15 Dilation-Defect / Positive-Tower Seed Corpus

## Integrator card

- **Exact claims/labels.**
  1. **Kernel-checked rational/algebraic core (`PROVED`/`CERTIFIED`, machine-checked):** 32 Lean 4 theorems, imports only `Init`, no `sorry`/custom `axiom`/`native_decide`, covering the exact rational constants `1/(16-2^p)`, `16+2^p`, `p=4` resonance, `17/15`, `17`, `2/2329`, the two-box margin `2/137-17/4097>0`, both `(CB1)` budgets (`1/16781312`, `4093/274945015808`), the transfer-window table, the linear identities `16c-c=15c` and `16ρ_j-ρ_{j+1}=δ`, and the exact `1027/1028` phase-boundary inequalities (`e^{2/2055}-1<1/1027`, `1/1028<2/2055`, `log(1+1/1027)>2/2055`, `log(1+1/1028)<2/2055`, `log(1+1/1026)>1/1026-1/(2·1026²)>2/2055`, cyclic counts `1028≤1027^4`, `1029≤1028^4`, and the `α=0.9999` derivative certificate).
  2. **Certified analytic brackets (`CERTIFIED`, exact rational interval arithmetic, no floats):** pure-stdlib certificates for `ln2∈(0.693,0.694)`, `ln2>2/137`, `ζ(2)/16∈(0.10280,0.10282)`, `ζ(3)/16∈(0.0751,0.0752)`, `ζ(4)/16∈(0.06764,0.06765)`, `R=1-log cosh 1=Δ=ln2-ln(1+e^{-2})∈(0.566219,0.566220)`, `g(16)=ln(1+e^{-32})∈(1.266e-14,1.267e-14)`, `J_exact=16Δ-ln2+g(16)∈(8.36635,8.36637)`, `Δ/(1/4097)>2000`, and exact tower identities for `K=1..8`.
  3. **Statement-fidelity findings (`PROVED` corrections/qualifications, not refutations of the main conclusions):**
     - **F1-E1 (defect-envelope dichotomy, `C15-L3`):** for nonnegative `ε`, the seed's `H(ε)=sup_j Σ_m ε_{j+m}` equals `Σ_m ε_m` (attained at `j=0`); the seed's clause "`Σ_mε_{j+m}<∞` for each `j` but `sup_j=∞`" is empty, and when `H(ε)=∞` the displayed extremal residual is `+∞`, not a canonical residual. Also no canonical residual (`ρ_j/S_j^4→0`) can have `sup_j|ρ_j|/S_j^4=∞`. Corrected statement: `H(ε)<∞` gives uniform norm `H(ε)/q^4`; `H(ε)=∞` gives uniform unboundedness over the admissible class via finite-horizon extremals `δ^{(J)}` with `ρ^{(J)}_0/S_0^4=(1/q^4)Σ_{m=0}^Jε_m↑∞`; Theorem 2(2) is restated for a sequence of canonical residuals.
     - **F1-E2 (log-envelope level bound, `C15-L1`):** the "exact residual bound" at level `j` for `ε_j=(j+1)^{-b}` is `(C_D/16)(j+1)^{-(b-1)}h(j+1)S_j^4`, not `(C_D/16)h(j+1)S_j^4`; the printed bound is valid but non-sharp, its claimed limit `1/(b-1)` is wrong (actual normalized residual decays like `(j+1)^{-(b-1)}/(b-1)→0`), and the exact norm at `j=0`, `ζ(b)/16`, is unchanged.
     - **F1-E3 (integer sides, `C15-L4`):** the coexistence/positive-tower templates that use `j≤0` along `2^j3^k` involve non-integer sides; the already-supplied odd-anchor integer-side repair is the version accepted, and the formal core is integer-side (`j≥0`) only.
     - **F1-E4 (`C_D^*` scope, `C15-L4`):** formula and `c`-monotonicity are `PROVED`; the value `C_D^*=11.324910344148…` and `y_*=0.300818…` are `NUMERICAL` only (70-digit Decimal bisection), not rational-interval certified, and are not formalized here.
     - **F1-E5 (wording, `C15-L5`):** the prime `q` in the finite-box `(CB0)` separation is automatically odd because `B` is nonempty; "odd prime" should be stated explicitly. No mathematical error.
  4. **Inherited erratum confirmed (`CERTIFIED`):** the two-state defect limit is `J_exact=16Δ-ln2+g(16)`, not `J`; `g(16)>0` is certified.
- **Scope:** exact rational/algebraic/finite arithmetic and certified rational brackets only. No analytic limits, zeta/log/exp theorem, `C_D^*` maximum, general positive-tower classification, finite-box separation proof, or actual 4D SU(2) Wilson statement (`(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap) is formalized or claimed. All actual-Wilson targets remain `OPEN`.
- **Constants:** `1/15,1/14,1/12,1/8`; `17,18,20,24`; `17/15`; `2/137`; `2/2055`; `2/2329`; `2/137-17/4097=345/33017`; `1/16781312`; `4093/274945015808`; `29/10,39/20,49/30,59/40`; `1/40`; `1027/1028`; `ζ(2..4)/16` brackets; `Δ∈(0.566219,0.566220)`; `g(16)∈(1.266e-14,1.267e-14)`.
- **Files:** `earlier report.lean`, `earlier report.lean`, `axioms.log`, `lean_build.log`, `cert.py`, `cert.log`, `STATEMENT_FIDELITY.md`, `CLAIM.md`, `REPORT.md`. `cert.py` is pure Python 3 stdlib (`fractions` only), deterministic, reads no files: **60 PASS / 0 FAIL**.
- **One-line public summary:** A machine-checked rational/algebraic core and certified series-bracket audit of the dilation-defect, positive-tower, two-box, and 1027/1028 phase-boundary seed results, with after-the-fact corrections to two seed statements.
- **Opening exploited:** the stated C15 seed corpus (earlier report, earlier report, earlier report, earlier report, earlier report, earlier report) and its exact-check suites, focusing on the strongest rational/algebraic core and statement fidelity (distinct from the clean-rerun manifest lane and the adversarial replication lane).
- **Ledger items moved:** `C15-L3` (defect-envelope/tower dichotomy: corrected statement and kernel-checked tower step), `C15-L1` (exact constants and log-envelope erratum), `C15-L4` (integer-side qualification and numerical-only `C_D^*`), `C15-L5`/`C15-L6` (kernel-checked budget and 1027/1028 rational core), `C15-L7` (constant-family defect identity); `C15-L2`/`C15-L8` bridge rational cores checked, actual-Wilson inputs remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger change

The C15 seed corpus states many exact constants and sharp rational/algebraic claims alongside its analytic theorems. No prior slot had formalized the rational core or audited statement fidelity against a proof assistant. This report:

- **exploits** the seed corpus (earlier report Thms 1-3/Props 2-4; earlier report §2; earlier report §§1-2; earlier report Thms 2-4; earlier report §1; earlier report §5 table);
- **produces** a 32-theorem Lean 4 Init-only core (`earlier report.lean`), a 60-check exact rational certificate (`cert.py`), an axiom/sorry audit (`earlier report.lean` -> `axioms.log`), and a line-locked statement-fidelity audit (`STATEMENT_FIDELITY.md`);
- **changes ledger status:** seed statements in C15-L3/L1 are qualified/corrected (`F1-E1`, `F1-E2`); C15-L4/L5 are scope-qualified (`F1-E3`, `F1-E4`, `F1-E5`); C15-L1/L3/L4/L5/L6/L7 rational cores are now machine-checked (`PROVED`/`CERTIFIED`); actual-Wilson `C15-L1`/`L2`/`L5`/`L8` remain `OPEN`.

---

## 2. Machine-checked Lean core (`PROVED`, kernel only)

`earlier report.lean` imports only `Init` (no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`). All 32 declarations are printed by `earlier report.lean`; `axioms.log` shows only the standard kernel axioms (`propext`, `Classical.choice`, `Quot.sound`). See `lean_build.log` for the compile transcript.

Groups of checked declarations:

1. **Bridge/operator constants** (`bridge_threshold`, `bridge_margin`, `p0..p3_inverse`, `p0..p3_forward`, `p4_resonance`, `round_trip`, `two_box_constant`, `two_box_admissible`, `two_box_margin`, `cb1_budget_first`, `cb1_budget_second`, `cb1_budget_positive`, `s_max_one..four`, `window_gap`, `cyclic_counts`): exact rational equalities/inequalities and integer counts (`decide`).
2. **Universal linear identities** (`constant_family_defect`, `inverse_recursion`): symbolically proved for arbitrary rational parameters. Higher-degree tower identities are checked in exact rational arithmetic for `K=1..8` in `cert.py` §4; the universal polynomial forms are not separately formalized.
3. **Phase boundary `1027/1028`** (`exp_upper_lt_inv1027`, `exp_lower_gt_inv1028`, `d1027_fail`, `d1028_hold`, `d1026_fail`, `endpoint_derivative_negative`): restated and independently kernel-rechecked rational Taylor/alternating-log certificates, with `d1026_fail` added.

## 3. Certified rational enclosures (`CERTIFIED`, pure stdlib)

`cert.py` uses `fractions.Fraction` interval arithmetic with explicit series tails (atanh series for `ln`, Taylor with geometric majorant for `exp`, alternating-series partial sums for `ln(1+u)` and `η(s)`). No floats or Decimal. Run:

```sh
python3 cert.py > cert.log        # SUMMARY: PASS=60 FAIL=0
```

Highlights: `ln2∈(0.693,0.694)`, `ζ(2)/16∈(0.10280,0.10282)`, `ζ(3)/16∈(0.0751,0.0752)`, `ζ(4)/16∈(0.06764,0.06765)`, `R=1-logcosh1` and `Δ=ln2-ln(1+e^{-2})` both in `(0.566219,0.566220)` with overlapping intervals, `g(16)∈(1.266e-14,1.267e-14)`, `J_exact∈(8.36635,8.36637)`, `e^-32∈(1.26e-14,1.27e-14)`, exact tower identities for `K=1..8`, `H(ε^{(K)})=1`, residual ratio `1/16`, violation of `(R_p)` for `p=0..3` and of the log bound at `K=10` using certified `2^158<3^100` (`log2 3>158/100`), and the constant-family boundary `c=2/2055`.

## 4. Statement-fidelity audit (`STATEMENT_FIDELITY.md`)

Full line-locked table and proofs of the corrections are in `STATEMENT_FIDELITY.md`. Summary:

- **F1-E1 (`C15-L3`, correction).** `H(ε)=Σ_m ε_m` for nonnegative `ε`; the seed's "finite each `j` but `sup_j=∞`" case is empty, and its `H=∞` witness is not a finite/canonical residual. Corrected: `H<∞` gives uniform bound `H/q^4`; `H=∞` gives unbounded finite-horizon extremals `ρ^{(J)}_0/S_0^4=(1/q^4)Σ_{m≤J}ε_m↑∞`; no single canonical residual has unbounded normalized ratio. Theorem 2(1) survives; 2(2) restated over a sequence.
- **F1-E2 (`C15-L1`, erratum).** Exact level-`j` bound from the seed's own Theorem 1 is `(C_D/16)(j+1)^{-(b-1)}h(j+1)S_j^4`; the printed `h(j+1)` bound is valid but not exact and its stated limit `1/(b-1)` is wrong. `j=0` norm `ζ(b)/16` unchanged.
- **F1-E3 (`C15-L4`, qualification).** Non-integer `2^j3^k` (`j<0`) sides in the coexistence tower; integer-side odd-anchor repair is the accepted version; formal core restricted to `j≥0`.
- **F1-E4 (`C15-L4`, scope).** `C_D^*` value/`y_*` are `NUMERICAL` (Decimal bisection), not certified/formalized; formula and monotonicity remain `PROVED`.
- **F1-E5 (`C15-L5`, wording).** `q` in finite-box `(CB0)` separation is automatically odd; state it.
- **Confirmed erratum.** `J_exact=J+g(16)` with certified `g(16)>0`.

## 5. Files and reproducibility

- `earlier report.lean` - 32 kernel-checked theorems, `import Init` only.
- `earlier report.lean` - `#print axioms` for every declaration; output `axioms.log`.
- `lean_build.log` - compile transcript.
- `cert.py` / `cert.log` - pure-stdlib exact certificate, 60 PASS / 0 FAIL.
- `STATEMENT_FIDELITY.md` - formalization map and F1-E1..E5 audit with line locks.
- `CLAIM.md` - lane claim (filed first).

Public submission: `the release process/submit_public.py --wave report --slot earlier report` with this report, `cert.py`/`cert.log`, `STATEMENT_FIDELITY.md`, and the Lean core/audit files.

**Final label ledger.** `PROVED` (machine-checked rational/algebraic core): all 32 Lean declarations and the exact rational identities; `CERTIFIED`: all 60 `cert.py` brackets/tower identities; `PROVED` statement corrections: F1-E1 corrected dichotomy, F1-E2 corrected bound; `ERRATUM`/qualification: F1-E2 (seed displayed bound), F1-E3 (integer-side repair), F1-E4 (NUMERICAL value), F1-E5 (wording); `OPEN`: actual 4D SU(2) Wilson `(R_p)`, log defect `b>1`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
