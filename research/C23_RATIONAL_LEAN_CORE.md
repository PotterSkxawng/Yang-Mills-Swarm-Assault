# earlier report - Formalization/Reproducibility 1 (C23): kernel-checked rational/algebraic core for the certification ledger

## Integrator card

- **Exact claims/labels.**
  1. **Kernel-checked rational/algebraic core (`PROVED`, machine-checked).** A fresh Lean 4 module (`import Init` only, no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`) proves 33 theorems and defines 4 objects (37 declarations total) covering the exact rational skeleton of the C23 certification ledger: sharp `/4` vs lossy `/16` threshold at `(n0,a)=(2,0)`, seam row-sum polynomial `W_actual(n)=64n^3-216n^2+248n-97`, exact difference/completing-square identity `W_actual-16R_w=72n^2-200n+143=72(n-25/18)^2+37/9>0`, row table `(47,1535,7439,20831,44783)`, Krawtchouk trace `1535-4*91-6*25+4*5-1=1040=16R_w(4)`, product-Gaussian pair-certificate numerator nonnegativity, aligned ratios `1/11,4/21,9/34` and old `1/9>1/11`, exact `beta^16` split, area-16 sum `15007/4096`, Borel cumulative `-8372560`/area `-8350288`, `(1/16)^4 != 1/16384`, tower calibration `=3`, general `M=0` tower identity, and all four threshold-ladder rational identities plus bridge constants.
  2. **Independent exact replay (`PROVED` computation).** `certify.py` (pure Python 3 stdlib, `fractions.Fraction`, deterministic, no file reads) passes **257/257** checks, including 3 corruption controls that reject tampered area-16 and `beta^16` targets.
  3. **Axiom/sorry audit (`PROVED` audit).** `audit.py` compiles `earlier report.lean` with the pinned `leanprover/lean4:v4.37.0-rc2` binary; all 37 declarations are axiom-audited, with every axiom set a subset of `{propext, Classical.choice, Quot.sound}` or empty; code-level scan finds zero `sorry`/`admit`/`axiom`/`native_decide`/`unsafe`/`opaque`/`implemented_by`/`extern`; scanner self-tests catch code-level `sorry`/`axiom`/`native_decide` and ignore commented prose.
  4. **Statement-fidelity audit (`PROVED` line-locked).** `STATEMENT_FIDELITY.md` maps every formalized statement to its seed line; `audit.py` checks 25 key seed strings against `the working archive report/REPORT.md`, `the working archive report/REPORT.md`, `the working archive report/REPORT.md`. No new source-constant erratum found; this core unifies `T_full`/`W_actual` and `R_cut`/`R_w` notation and records scope limits explicitly.
- **Scope:** exact rational identities, rational inequalities, integer sums, finite calibration arithmetic, and one fresh kernel-checked C23 core. Transcendental constants (`delta=exp(1/8192)-1`, `Phi_MAC`, `Phi_*`, roots), analytic theorems (limits, LP strong duality, continuum transfer), 64-vertex Fano catalogue completeness (owned by the C04 Lean lane), and all actual 4D SU(2) Wilson statements are **NOT** formalized and remain `OPEN`.
- **Constants:** `K1* (2,0)=1/2`, lossy `1/8`; `W_actual(2,4,6,8,10)=(47,1535,7439,20831,44783)`; `R_w(4)=65`, `16R_w(4)=1040`; `beta^16=-3427667/11415217766400=-4103867/11415217766400+161/2717908992`; area-16 `15007/4096`; Borel `-8372560`; `(1/16)^4=1/65536`; tower calibration `3`; `2/137-17/4097=345/33017>0`; `15*(2/2055)=2/137`; CB1 budgets `1/16781312`, `4093/274945015808`.
- **Files:** `earlier report.lean` (37 declarations, 33 theorems), `earlier report.lean`, `axioms.log`, `lean_build.log`, `certify.py`, `certify.log`, `audit.py`, `audit.log`, `STATEMENT_FIDELITY.md`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** A fresh kernel-checked Lean 4 rational/algebraic core (33 theorems, standard axioms only, no `sorry`/`native_decide`) plus independent 257-check exact certificate and line-locked statement-fidelity audit for the C23 certification ledger constants.
- **Opening exploited:** earlier report/earlier report certification ledger (sharp `/4`, seam/Krawtchouk, pair identity, series/Borel ledger, threshold ladder) and earlier report/earlier report rational constants; no report C23 lane had produced a fresh kernel-checked canonical rational/algebraic core for the C23 ledger (earlier report owns the C04 Walsh/LP Lean certificate; earlier report/447/451/452/455 are refutation, fidelity-resolver, finite-testbed, adversarial replay, and consumer-DAG lanes).
- **Ledger item moved:** C23-L2 sub-lane "canonical rational/algebraic core kernel-checked" - **OPEN -> PROVED for this core**; C23-L1 exact replay supporting PASS (257 checks); C23-L3 statement-fidelity supporting PASS (line-locked table); C23-L7 explicitly exposes unformalized/transcendental and actual-Wilson artifacts. Broader C23-L2 across every earlier working reports core and C23-L8 final verdict remain for the Chief; actual Wilson stays `OPEN`.

---

## 1. Opening -> result -> ledger change

| Opening / seed | Result delivered here | Ledger status change |
|---|---|---|
| earlier report/earlier report certify the C23 rational skeleton in prose and Python; earlier report/earlier report formalize C15/C09; earlier report rescues C04 Walsh/LP. No report C23 slot produces a fresh Lean core for the C23 ledger itself. | 33-theorem `import Init` Lean core compiled exit 0; 37 declarations axiom-audited; independent 257-check exact certificate; statement-fidelity table; corruption controls. | C23-L2 canonical-core sub-lane OPEN -> PROVED; C23-L1/C23-L3 supporting PASS; C23-L7 scope/artefact boundary explicit. |

No actual 4D SU(2) Wilson statement is proved, strengthened, or implied. The result is a certification artefact for finite exact algebra only.

## 2. Kernel-checked Lean core (`PROVED`)

`earlier report.lean` imports only `Init`; it builds on the project's pinned Lean 4.37.0-rc2 toolchain with no Mathlib. Compile transcript: `lean_build.log` is empty with exit code 0 (`RC=0`). `audit.py` then appends `#print axioms` for all 37 declarations into `earlier report.lean`, compiles it (exit 0), and writes `axioms.log`.

Theorem groups:

1. **Threshold (`A`).** `K1star`, `K1lossy` definitions; at `(2,0)` exact `1/2` and `1/8`; `K1star=4*K1lossy`; inequality `1/8 != 1/2`, certifying the old `/16` misclassifies the boundary regime.
2. **Seam (`B`).** `Wactual`/`Rw` definitions; symbolic `seam_difference` and `seam_completed_square`; strict positivity for every rational `n` via `rat_sq_nonneg` and `Rat.mul_nonneg`; exact row table; `Rw(4)=65`; `16*Rw(4)=1040`; Krawtchouk weighted sum `1040`; row sum strictly above collapsed trace.
3. **Pair certificate (`C`).** `rat_sq_nonneg`; `pair_certificate_nonneg` for `x,y>=0, c>=1`; aligned ratio evaluations `1/11`, `1/9`, `4/21`, `9/34` and `1/9>1/11` (old `C=2` refuted).
4. **Series/Borel (`D`).** `beta16_split`; `area16_sum`; integer Borel cumulative `-8372560`; area cumulative `-8350288`; `(1/16)^4=1/65536 != 1/16384`.
5. **Tower (`E`).** Calibration `(1+1/2)^1 * (2*2/(2*2-2))=3`; `M=0` recovers `n0/(n0-2K)`.
6. **Threshold ladder/bridge (`F`).** Four ratio identities for arbitrary rational `delta` with `1+delta != 0`; `2/137-17/4097=345/33017>0`; `15*(2/2055)=2/137`; CB1 budgets `1/16781312` and `4093/274945015808`.

Axiom audit result: 37/37 declarations audited; all standard (`propext`, `Classical.choice`, `Quot.sound`) or none; 0 bad. Code scan: 0 banned tokens; scanner controls PASS.

## 3. Independent exact certificate (`PROVED` computation)

`python3 the working archive report/certify.py > the working archive report/certify.log` returns exit 0 and `SUMMARY: PASS=257 FAIL=0 TOTAL=257`. It uses `fractions.Fraction` only, deterministic, reads no files. It independently checks every rational identity/inequality theorem in the Lean core, evaluates the seam identities over a grid of rational `n`, checks pair-certificate nonnegativity over a rational grid, evaluates the four ladder ratios at several `delta`, verifies the Borel/area sums and corruption controls that reject tampered targets.

## 4. Statement fidelity and errata adjudication

`STATEMENT_FIDELITY.md` contains the full row-by-row table (F1-F7). `audit.py` line-locks 21 key seed strings against the three seed reports (`the working archive report/REPORT.md`, `the working archive report/REPORT.md`, `the working archive report/REPORT.md`) and all are found. Scope notes:

- The sharp `/4` claim is formalized only at `(n0,a)=(2,0)` plus the exact 4x ratio; the general analytic closure is not formalized.
- Seam values: the core proves `W_actual(4)=1535` and `16 R_w(4)=1040`; these are distinct objects (row sum vs collapsed trace), and the strict gap `1535>1040` is proved.
- The pair-certificate algebra is formalized in its displayed numerator form (`x,y>=0`, `c>=1`); the capacity/combinatorial passage and product-Gaussian testbed scope are not formalized.
- Transcendentals (`delta`, `Phi_*`, roots) are deliberately outside the Lean core; threshold-ratio identities are proved for arbitrary rational `delta` with `1+delta != 0`, not for a numeric transcendental representative.
- No new source-constant erratum was found. Notational reconciliation: `T_full`/`W_actual` and `R_cut`/`R_w` are the same polynomials; the core uses `Wactual` and `Rw` throughout.
- No toy/finite/model statement is presented as an actual 4D SU(2) Wilson theorem.

## 5. Reproduction

From `[redacted]/yang-mills`:

```sh
[redacted]/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean the working archive report/earlier report.lean
python3 the working archive report/certify.py > the working archive report/certify.log
python3 the working archive report/audit.py > the working archive report/audit.log
```

Expected: Lean core exit 0 with empty log; certify `SUMMARY: PASS=257 FAIL=0`; audit `SUMMARY: PASS=13 FAIL=0` with 37 declarations axiom-audited.

## 6. Remaining OPEN items

- C23-L2 broader coverage: clean-room audit of every earlier working reports candidate core remains with the Chief/audit lanes; this core covers only the listed C23 rational skeleton.
- Actual 4D SU(2) Wilson targets (`X_cont<1/8192`, mass gap, existence, Clay) remain `OPEN`.
- Transcendental certificates and the 64-vertex Fano LP completeness are outside this Lean core (the latter is owned by the C04 Lean lane).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
