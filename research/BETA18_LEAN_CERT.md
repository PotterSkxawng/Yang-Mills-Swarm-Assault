# report (C23 E1): Independent exact-arithmetic audit and kernel-checked Lean certificates for the beta^18 coarse-activity coefficient and Borel ledger

**Slot:** report (Campaign C23: Lean formalization, statement fidelity, verification CI; Computation/Certification E1).
**Artifacts:** `certify_exact.py` -> `logs/certify_exact.log` (47 PASS / 0 FAIL), `series_audit.csv`, `series_audit.json`; `W38C23_Beta18Kernel.lean` + `logs/lean_beta18_kernel.log`, `logs/lean_beta18_axiom_audit.log`; `W38C23_SeriesCore.lean` + `logs/lean_compile.log`, `logs/lean_axiom_audit.log`; `gen_lean_core.py`; `audit_ci.py` -> `logs/audit_ci.log` (40 PASS / 0 FAIL), `ci_audit.json`.

**Scope:** exact finite rational arithmetic for the one-step coarse-plaquette character series and its Borel t=2 leading-log ledger, plus kernel-checked Lean rational identities. No statement here is an actual 4D SU(2) Wilson mass-gap, existence, or Clay-problem result.

## 0. Results

1. **Independent exact recomputation of the complete beta^18 coefficient (`PROVED`, finite exact arithmetic; 47/0).**
   `certify_exact.py` uses only Python 3 stdlib `fractions.Fraction` and a different series path from the report implementation: Bessel power series in `z=beta/2` via `A_k(z)=sum_m z^(2m)/(m!(m+k)!)` and `t_n(beta)=(n+1) z^n A_{n+1}/A_1`, with no imports from the report code. It reproduces every inherited coefficient beta^4..beta^16 and confirms
   - `[beta^18] E_c1 = -5694677477/547930452787200`;
   - exact decomposition `all-half = -5675871557/547930452787200`, `mixed cost-16 = -5597/163074539520 = -5597*3360/547930452787200`;
   - cost-16 mixed `= 161/2717908992 = 161*4200/11415217766400`, summing with `-4103867/11415217766400` to the inherited beta^16 value `-3427667/11415217766400`;
   - Borel t=2 leading-log numerators through cost 18: `16, 512, 13440, 14784, 637952, 7683584, 23662656, 11520, 10752`, cumulative `32035216/pi` (cost <=16 cumulative `8372560/pi`, increment `23662656`).
   Reading the report orbit tables (`amps_orbit16.csv`, `amps_orbit18.csv`) recovers all area sums `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`, the area-18 support-by-amplitude distribution `128(-1/262144)+32(1/524288)+26880(1/131072)+73696(1/32768)+880(1/16384)=41081/16384`, and `101616` area-18 supports. Mutation tests (changed amplitude, changed mixed coefficient) move the beta^18 value as required.

2. **Kernel-computed beta^18 Lean certificate (`PROVED`, Lean 4 kernel; axiom-audited).**
   `W38C23_Beta18Kernel.lean` (namespace `YM.W38C23Beta18`, 179 lines, `import Init` only) extends the report Q-pair/Bessel-inversion series engine from cut degree 18 (beta^16) to cut degree 19 (beta^18): `CUT=19`, `t=2I_2/I_1`, `t1=3I_3/I_1`, `t32=4I_4/I_1`, all-half amplitudes through area 18 (`41081/16384 * t^18`), and both mixed cost-16 products. The single kernel `decide` theorem `Efull_eq_table : Efull = EfullTable` certifies the full table through beta^18, including `Efull_coeff_18 : sget Efull 18 = Q.mk (-5694677477) 547930452787200` and the combined `Efull_coeff_4_18`. Compile exit 0 (37 s, log empty); `#print axioms` reports only `[propext, Classical.choice]` for all three theorems. No `sorry`, custom `axiom`, `native_decide`, or Mathlib; the only option is the declared `maxRecDepth 100000`.

3. **Kernel-checked convolution/assembly certificate (`PROVED`, Lean 4 kernel).**
   `W38C23_SeriesCore.lean` (namespace `YM.W38C23`, 530 lines, 103 theorems, `import Init`) independently certifies the same finite arithmetic through explicit rational sums via `simp` + `grind`: 26 Bessel-ratio coefficient identities `B1 * T_n = (n+1) B_{n+1}` (n=1,2,3) through beta^18, 70 convolution-power identities for all-half powers (`P4,P8,P10,P12,P14,P16,P18`), mixed products (`M1=t^4*t1^6`, `M2=t^13*t32`), the final assembled identity `beta18_exact`, the half/mixed decomposition, the area-18 weighted distribution, and the Borel integer sums (`borel_cost18_exact = 32035216`, `borel_cost16_exact = 8372560`). Compile exit 0 (41 s); all 14 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`.

4. **Verification/CI gate (`PROVED` static checks; 40/0).**
   `audit_ci.py` checks both Lean modules (imports, banned-token stripping, theorem counts/names, SHA-256, compile/axiom logs), the exact-audit JSON, and the public Lean tree read-only: **101 `.lean` files, exactly 3 code `sorry`s in 2 files** (`ChallengeV02/YMChallengeV02.lean:625`, `report/Target.lean:57,75`), 0 custom `axiom` declarations and 0 other banned code tokens. Three in-memory corruption tests (injected custom `axiom`, missing target theorem, changed target number via hash) are all detected.

5. **Statement-fidelity flags for public docs (audit flags, not new math).**
   - `docs/FORMALIZATION.md` line 27 states unqualified that "The source files avoid `sorry`"; this is false without the declared-placeholder exception for the 3 target `sorry`s in 2 files. The module map also omits the existing `W37_377` group.
   - Public `README.md` research-report badge/count lags the live `research/*.md` count (snapshot: badge 189, actual 190; counts move as the integrator lands reports); use a generated count in CI rather than a static badge.
   - The public `W37_377/Core.lean` `/16` margin threshold is the old lossy constant; `/4` is sharp (already formalized in earlier working reports). Flagged for deprecation/supersede note.

## 1. Relation to parallel C23 work

report kernel-computes the series through beta^16 (`CUT=18`) with a Q-pair engine; report extends that exact engine to beta^18 (`CUT=19`), adds the area-18 amplitude term absent from the beta^16 table, and independently reproduces the entire arithmetic by a separate stdlib path. report/382/391/389/387 cover the sharp `/4` optimizer, pair/coherence algebra, tower closure, Wick core, and CI; report/390 cover external replay and public-doc errata. This report adds the missing kernel-computed beta^18 coefficient and the independent 47-check exact audit referenced as the beta^18 companion.

## 2. Reproducibility

```sh
python3 the working archive
python3 the working archive     # regenerates W38C23_SeriesCore.lean
python3 the working archive
cd lean && lake env lean ../the working archive
cd lean && lake env lean ../the working archive
```

All code is pure Python 3 stdlib / self-contained Lean 4 (`import Init`). Inputs read read-only: report orbit tables and report internal engine (attribution; the beta^18 extension and certificates are new). External credits unchanged from the report external survey; no external artifact is a proof input.

**Labels (final):** independent beta^18/Borel exact audit, area-amplitude sums and distribution, mutation checks, CI static checks: `PROVED` (finite exact arithmetic); kernel-computed beta^18 table and convolution certificate: `PROVED` (Lean 4 kernel, axiom-audited); statement-fidelity doc flags: audit flags; actual 4D SU(2) Wilson beta^18 physical interpretation beyond the inherited amplitude inputs, all-area Borel cancellation, mass gap, and Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
