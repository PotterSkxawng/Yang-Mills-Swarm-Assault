# SDPI Gram rational upgrades in Lean 4

**Status:** all 55 new theorems compile and depend only on standard Lean axioms
`[propext, Classical.choice, Quot.sound]`. **Scope label:** `PROVED` for the exact
rational scalar algebra below; **no actual-Wilson estimate is formalized**
(the source misses remain `OPEN` as before).

- `lean/YM/W36D/SDPIGramUpgrades.lean` - new Lean 4 module
  (55 theorems, 8 defs, imports only `YM.W32D.SDPIGram`; no `sorry`/`axiom`/`native_decide`).
- `REPORT.md` - this report.
- `checks.py`, `checks.log` - pure-stdlib exact `Fraction` + static-hygiene checks (ALL PASS).
- `build.sh`, `gen_axioms.py`, `compile.log`, `axioms.log` - reproducible local build
  (copies read-only base `SDPIGram.lean` into `leanbuild/`; no shared edits).

---

## 1. What was upgraded, and how it coordinates with report

The existing `lean/YM/W32D/SDPIGram.lean` (1146 lines, `import Init` only) is imported
**unchanged**. The new module
- re-opens `YM.W32D.Block2` to add `alphaD`, `gramCB`, `triangleCB` and 12 theorems,
- defines namespace `YM.W36D` with the remaining 43 theorems and rational certificates.

Compilation was done without Mathlib oleans: the local build compiles the base file
with `lean` (core only), then compiles the new module with `LEAN_PATH=.` and prints
`#print axioms` for all 55 theorems.

## 2. Formalized upgrades (exact rational `Block2` scalar model)

Existing `Block2.mk A C D` with `S=A-C^2/D`, `alpha=A/(D S)`, `beta0=Bc/A`,
`kappa=C^2/(A D)`, `beta=Bc/S`, `deltaSq=Bc C^2/(D^2 S^2)`.

### 2.1 Sharpened cross/leakage identity and resolvent/scalar threshold
- `Block2.alphaD = 1/D`.
- `deltaSq_eq_sharp`: `deltaSq = alphaD * beta0 * kappa / (1 - kappa)^2` (PROVED).
- `sharp_eq_alpha_beta_kappa`: same expression equals `alpha * beta * kappa`.
- `sharp_le_old`: sharpened bound ≤ report's `alpha*beta*kappa/(1-kappa)` (strictly
  looser by `1/(1-kappa)` in scalar; exact equality tests below).
- `deltaSq_ge_of_beta0_ge`: if `0 ≤ c0 ≤ beta0` and `D ≤ tau`, then
  `(c0/tau) kappa ≤ deltaSq` (report Lemma 2 lower equivalence).
- `deltaSq_le_alpha_beta`: endpoint bound `deltaSq ≤ alpha * beta`.

### 2.2 report / report exact scalar Schur frontier and conditional positive theorem
- `gramCB B Bc CA = beta + deltaSq/(CA - alpha)`,
  `triangleCB B Bc CA = beta/(1 - alpha/CA)`.
- `gramPSD_iff_gramCB`: for `alpha < CA`, `0 < CB`,
  `gramPSD Bc CA CB ↔ gramCB Bc CA ≤ CB` - the full scalar Gram threshold.
- `gramCB_le_of_margin` and `conditional_H2_constants`: if
  `alpha ≤ CA0 - m`, `beta ≤ 1 + K1/n`, `deltaSq ≤ m K2/n`
  with `m,n>0`, then `gramCB(CA0) ≤ 1+(K1+K2)/n` and
  `gramPSD Bc CA0 (1+(K1+K2)/n)` (report (0.12)-(0.13) constants).
- `gramCB_le_triangle`, `gramPSD_of_triangle`: Gram bound ≤ triangle bound and
  the triangle criterion suffices for Gram.
- `deltaSq_le_of_gram_CB` (report (1.3)): under Gram at `(CA0,CB)`, `beta ≥ 1`,
  `CB ≤ 1+K/n`, one has `deltaSq ≤ (CA0-alpha) K/n`; `gramCB_antitone`:
  frontier is nonincreasing in `CA`.

### 2.3 Exact rational certificates (independent `Fraction` re-check in `checks.py`)
- `(5,1,3), Bc=2, CA=1`: `calibration_gramCB = 4/9` (with existing report values).
- report scalar family `x=1/4`: `sxBlock = (4/3, 2/3, 4/3), Bc=1` has
  `alpha=1, beta=1, kappa=1/4, alphaD=3/4, beta0=3/4, deltaSq=1/4`;
  `sx_sharp_eq = 1/4`; `sx_old_loose : 1/4 < 1/3` (old bound loose).
- report counterexample `ceBlock = (3/10, 1/5, 4/5), Bc=1/4`:
  `alpha=3/2, beta=1, deltaSq=1/4, kappa=1/6, beta0=5/6, S=1/4`;
  `ce_gram_threshold : Gram(CA=2, CB) ↔ 3/2 ≤ CB`; at `CB=3/2` true, at `CB=1` false.
  This records the failure of `deltaSq = O(m/n)` from scalar endpoint/resolvent data.
- RP Gaussian constant sector (`rho=1/16`, `Bc=1/31`): exact
  `alpha=47/2, alphaD=1472/77, beta=77/62, beta0=1472/1457, kappa=675/3619,
  deltaSq=675/124`; `rp_sharp_rhs_1_16` confirms equality in the sharpened bound;
  `rp_old_bound_1_16 = 2442825/365056 > 675/124` (old bound loses factor `1/(1-kappa)`).

## 3. Additional formalized scalar upgrades

- **report relative perturbation** (`relative_perturbation_ratio`,
  `relative_perturbation_bounds`): scalar form of `alpha ≤ (alpha0+epsA)/(1-epsT)`,
  `beta ≤ (beta0+epsB)/(1-epsT)` and product bound under
  `(1-epsT)T0 ≤ T`, `P ≤ (alpha0+epsA)T0`, `TB ≤ (beta0+epsB)T0`.
- **report X_avg sandwich** (`xavg_ratio_sandwich`):
  `S ≤ A` and `S ≤ eps A` imply `S/A ≤ eps` and `S/A ≤ 1`
  (scalar content of `||S||/||A|| ≤ eps_X`).
- **report no-bypass arithmetic** (`noBypass_factor_eq`, `noBypass_factor_le_256`,
  `noBypass_factor_ge_16`, `xavg_to_BL_minimal`):
  exact `(2n'+8)^4/n' = (2+8/n')^4 n'^3`, `256` upper / `16` lower factor bounds
  for `n' ≥ 4` / `n' > 0`, and scalar `S ≤ (B/n')A, A ≤ (2n'+8)^4 ⇒
  S ≤ 256 B n'^3`. (`xavg_layer_bound` gives scalar report (0.2)
  `S ≤ (CL^2 q^2 Csec/((1-rho)n')) A`.)
- **report exact seam counts** (`seam_T_count`, `seam_C_count`,
  `seam_interior_count`, `seam_cut_ratio`, `seam_cut_ratio_fine`,
  `offset_class_count`): `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`,
  `|I|=4n^3(n-1)`, `|C|/|T|=1/n=2/n'`, and `2^4=16` offset classes.

## 4. Verification summary

- Compile: `lean -o ... SDPIGramUpgrades.lean` exit 0, zero warnings in new file.
- Axioms: `axioms.log`, 55/55 declarations
  `[propext, Classical.choice, Quot.sound]` only.
- Independent Python checks: `checks.log`, all exact `Fraction` certificate,
  300 random Block2 identity/threshold/order tests, 200 conditional-H2 tests,
  200 relative-perturbation tests, no-bypass/layer random tests, seam counts,
  forbidden-token scan, and axiom-log check pass.
- **Honest limitation:** this is formalization of deterministic scalar/rational
  algebra and exact finite certificates. It does not formalize Hilbert-space
  operator inequalities, measure-theoretic SU(2) Wilson estimates, or any open
  input `(M1)-(M4)` / weak-coupling tower bound; those remain `OPEN`.

## 5. Public submission

Submitted via `submit_public.py` (theme `block`):
`research/SDPIGRAM_LEAN_UPGRADES.md` + `lean/YM/report/SDPIGramUpgrades.lean`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
