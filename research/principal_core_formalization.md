# earlier report (Campaign C02, F1) - Kernel-checked rational/finite core for the principal-box limit cluster, with axiom and statement-fidelity audit

## Integrator card

- **Slot / role:** earlier report, Formalization/Reproducibility 1 (F1), Campaign C02.
- **Claims and labels:** Lean 4 kernel-checked finite/rational theorems `PROVED` (see table): all-`L` straight-path block power-trace/coarse-cutoff equivariance and block composition; tightness atom-count bound and UV-tail monotonicity; two-atom power-sum uniqueness; exact PTE(4,3) finite-sampling barrier; exact rational floor step-compatibility, cumulative floor defect, and all-`K` ray criterion; rational threshold certificates (pinning margin, Smith constant identity, finite `log 2` series bound `log 2 > 1/8192`). Seed earlier report audit: `PROVED` Lean claims survive; one statement-fidelity precision flag (odd-`L` parity is not all-`L` sector intertwining).
- **Scope:** finite lists of rational weights, natural-number floor arithmetic, exact rational constants. NOT formalised in Lean: real exponentials, measures/Laplace transforms, Blaschke/Montel analytic propagation, transfer operators, Schatten bounds, 2D gauge counterexamples, floor-correction continuity, or any actual 4D SU(2) Wilson statement. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap: all remain `OPEN`.
- **Constants (rechecked):** `c = 1/8192 = 2^-13`; `C_* D_* = (1708/25)(2/137) = 3416/3425 < 1`; `(32/63)^8/64 < c`; `2/137 > c`; `log 2 > 1/2 > c` via finite partial sums; Decimal sanity: `delta = 1.2207776338377108e-4`, `a_* = 9.010852311502157`, `log 2 = 0.6931471805599453`, `log(3425/3416) = 0.0026311958`.
- **Files:** `earlier report.lean` (414 lines, self-contained, `import Init` only); `CheckAxioms.lean`; `axioms.log`; `lean_compile.log`; `lean_version.log`; `checks.py`; `checks.log` (509262 PASS / 0 FAIL); `run_all.sh`; `CLAIM.md`; this `REPORT.md`.
- **Lean artifact hash:** `earlier report.lean` SHA-256 `59b5eda237f52dd363a8e658c69e904481f346f6ae0a342fd6fc106a647f3406`; toolchain Lean 4.37.0-rc2 (`arm64-apple-darwin24.6.0`, commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`); compile exit 0; 31 `#print axioms` entries, 30 with exactly `[propext, Classical.choice, Quot.sound]`, 1 with none; zero `sorry`, `admit`, `native_decide`, new `axiom`, `unsafe`, `partial`, or `implemented_by`.
- **One-line public summary:** A self-contained Lean 4 rational core verifies the finite spectral block-spin, tightness, PTE finite-sampling, floor-compatibility and threshold-constant skeletons of the principal-box limit campaign, with a full axiom/sorry and statement-fidelity audit; the analytic limit and actual 4D Wilson theory remain open.
- **Opening exploited:** earlier report finite-list `Rat` Lean core; earlier report Thm 1/2/3 and §4-5; earlier report §2-5; earlier report T1-T5 and §4; earlier report Thm AP and C1-C5; earlier report/046 floor compatibility and PTE(4,3).
- **Ledger item moved:** C02-L1 finite-sampling/rank core formalised; C02-L3 all-`L` block power-trace/composition core formalised; C02-L5 rational floor arithmetic formalised; C02-L6/L8 rational threshold constants formalised. Actual-Wilson portions of all items remain `OPEN`.

---

## 1. What was formalised (all `PROVED` in Lean 4)

The self-contained file `earlier report.lean` imports only `Init` and defines finite rational spectra as `List Rat` with `sumPow l m = Σ x_i^m`, plus the rational floor `floorBox p q N = (N*p)/q`.

| Lean theorem | Exact statement | Source / role |
|---|---|---|
| `sumPow_map_pow` | `sumPow (l.map (·^L)) m = sumPow l (L*m)` | all-`L` block-spin power-trace equivariance (seed earlier report §4, earlier report C3) |
| `block_traceAtCutoff` | `sumPow (l.map (·^L)) (M*m) = sumPow l (L*(M*m))` | coarse cutoff `M*m` vs fine cutoff `L*M*m` |
| `blockMap_comp` | `(l.map (·^L)).map (·^M) = l.map (·^(L*M))` | coarse-action composition `B_M B_L = B_{L M}` (earlier report C3) |
| `blockMap_comp_power` | `sumPow ((l.map (·^L)).map (·^M)) p = sumPow l ((L*M)*p)` | composition at power-trace level, all `L,M >= 2` |
| `sumPow_nonneg` | weights `>= 0` imply `sumPow l m >= 0` | basic positivity |
| `sumPow_le_of_le_one` | weights in `[0,1]` and `m <= n` imply `sumPow l n <= sumPow l m` | UV-tail/time monotonicity finite core (cf. earlier report, earlier report) |
| `atom_count_le` | `(∀ x∈l, eta <= x)` and `sumRat l <= C` imply `l.length * eta <= C` | tightness counting bound (cf. earlier report Thm 3.1, earlier report) |
| `two_atom_unique` | equal first two power sums of two rational pairs imply the pairs are permutations | rank-2 Newton/power-sum uniqueness |
| `pteA_weights`, `pteB_weights` | all PTE weights are in `(0,1)` | positivity of the explicit collider |
| `pteA_sum1..3`, `pteB_sum1..3` | both 4-atom spectra give `2`, `18/13`, `14/13` at moments `1,2,3` | exact PTE(4,3) equalities |
| `pte_sum4_diff` | `sumPow pteA 4 - sumPow pteB 4 = 720/28561` | exact fourth-moment separation |
| `pte43_collision` | `(∀ m∈[1,2,3], sumPow pteA m = sumPow pteB m) ∧ sumPow pteA 4 ≠ sumPow pteB 4` | finite-sampling barrier: 3 integer traces do not determine a 4-atom rational spectrum (earlier report Thm 1, earlier report T1) |
| `floor_step_eq_iff` | `floorBox p q (L*N) = L*floorBox p q N ↔ L*((N*p) mod q) < q` | exact single-step floor compatibility (earlier report R5, earlier report Thm 4) |
| `floor_pow_defect` | `floorBox p q (L^K*N) = L^K*floorBox p q N + (L^K*((N*p) mod q))/q` | exact cumulative defect `T_{L^K N} - L^K T_N` |
| `floor_all_K_compat` | for `L >= 2`, `(∀ K, floorBox p q (L^K*N) = L^K*floorBox p q N) ↔ (N*p) mod q = 0` | all-`K` ray compatibility iff `N_0 s ∈ Z` |
| `floor_witness_3_2_7_10` | `floorBox 7 10 6 ≠ 3*floorBox 7 10 2` (`4 ≠ 3`) | seed floor witness `L=3, N=2, s=7/10` |
| `pinning_margin_lt_cStar` | `(32/63)^8/64 < 1/8192` | exact rational pinning margin (earlier report §C2) |
| `CstarDstar_eq`, `CstarDstar_lt_one` | `(1708/25)(2/137) = 3416/3425 < 1`; `cStar_lt_smithDStar : 1/8192 < 2/137` | exact consumer constant identities |
| `log2Partial_one`, `log2Term_nonneg`, `log2Partial_mono`, `log2Partial_ge_half` | finite partial sums of `Σ_{k>=1} 1/(k 2^k)` are nondecreasing and `>= 1/2` for `n >= 1` | rational finite-series certificate for the zero-mode floor |
| `log2_gt_cStar` | `1 <= n` implies `1/8192 < log2Partial n` | exact rational form of `log 2 > c` |

Proof notes: `sumPow_map_pow` uses the rational power law `x^(a*b)=(x^a)^b` (`rat_pow_mul`) by list induction; `blockMap_comp` is list induction plus the same law; `two_atom_unique` derives `ab=cd` then factors `(a-c)(a-d)=0` over `Rat`; `floor_step_eq_iff` uses `Nat.div_add_mod` and `Nat.div_eq_of_lt_le`; `floor_pow_defect` uses `Nat.add_mul_div_left`; `floor_all_K_compat` uses the explicit Archimedean power growth `exists_pow_mul_ge` (`L >= 2` implies `q <= L^q * r` for `r >= 1`) and `Nat.div_pos`; `log2_gt_cStar` is exact rational arithmetic with no real-analysis imports.

## 2. Axiom, sorry, and hygiene audit

- **Command:** `bash run_all.sh` in `the working archive report/` (direct Lean invocation, no Lake build, no Mathlib).
- **Compile:** `earlier report.lean` exit 0; `lean_compile.log` empty (no warnings/errors); `lean_version.log` records Lean 4.37.0-rc2.
- **Axiom output:** `CheckAxioms.lean` emits 31 `#print axioms` lines into `axioms.log`:
  - 30 declarations report exactly `[propext, Classical.choice, Quot.sound]`;
  - `floor_witness_3_2_7_10` reports "does not depend on any axioms";
  - no `sorryAx`, no custom axiom, no `Lean.ofReduceBool` / `native_decide` path.
- **Source hygiene:** `checks.py` §A scans the Lean source for `sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `partial`, `implemented_by`, `extern`, and verifies all 31 required theorem declarations and `import Init` only. All checks pass.
- **Seed earlier report audit (read-only):** SHA-256 `7cad854b946d867eda5635b27051fafce33f086a8cccdb8615f59b18b0bb3fa4`; no `sorry`/`admit`/`native_decide`/axiom declaration; its `axioms.log` has 17 declarations, all standard `[propext, Classical.choice, Quot.sound]`. No erratum found in its algebraic statements. One fidelity precision is recorded below: its `paritySign_odd_mul_left` covers odd `L` only, while earlier report T4 and earlier report C3 establish all-`L` sectorwise equivariance using aligned-plane twist intertwining, which is not formalised in that Lean file (and not in this Init-only core).

## 3. Machine-checkable certificate (`checks.py` -> `checks.log`)

Pure Python 3 stdlib, deterministic; `python3 checks.py` returns exit 0 with **509262 PASS / 0 FAIL** (509257 exact `Fraction`/integer checks after the initial hygiene/constant checks). Sections:

- **A. Source hygiene and required declarations:** 31 theorem names present; no forbidden Lean mechanisms; SHA-256 and line count recorded.
- **B. Axiom logs:** earlier report 31 declarations allowed; seed earlier report 17 declarations allowed; only `{propext, Classical.choice, Quot.sound}`.
- **C. Exact `Fraction` re-verification:**
  - block power-trace identity for `L=2..7`, `m=1..5`, and block composition `L,M=2..5` on a 5-weight rational test spectrum;
  - `sumPow` monotonicity for `1<=m<=n<=7`; `atom_count_le` witnesses `K=1..11`;
  - exhaustive two-atom uniqueness over `{1/10,...,10/10}` (all collisions are permutations);
  - PTE(4,3): positivity, exact sums `2, 18/13, 14/13`, exact difference `720/28561`, inequality at moment 4;
  - floor step criterion and cumulative defect for all `q=1..30`, `p=0..15`, `N=1..20`, `L=1..7`, `K=0..5` (about 470k exact checks); all-`K` ray criterion for `L=2..5` and `K=0..15` (about 614k operations); exact floor witness `T_6=4 != 3T_2=3`;
  - exact threshold arithmetic: `c=2^-13`, `c < 2/137`, `(1708/25)(2/137)=3416/3425<1`, `(32/63)^8/64 < c`, `(32/63)^15/64 < c`, `log2Partial(n) >= 1/2 > c` and monotonicity for `n=1..30`.
- **D. Decimal 70-digit sanity:** `delta=1.2207776338377108e-4`, `a_*=9.010852311502157`, `log 2=0.6931471805599453`, `log(3425/3416)=0.0026311958`; matches the seed constants to displayed precision. This section is sanity only, not a proof certificate; exact interval certificates are owned by the E-lanes.

## 4. Statement-fidelity audit: Lean core versus seed/analytic claims

| Seed claim | What the Lean core proves | Fidelity verdict / missing analytic part |
|---|---|---|
| earlier report/earlier report/earlier report all-`L` straight-path block-spin equivariance | finite-list power-trace identity for every `L>=2`, coarse cutoff identity, and block composition | `PROVED` for the finite spectral trace algebra. Operator-level twist intertwining, Polyakov loops, and centre-sector projection for nonabelian groups (earlier report T4) are NOT in this Init-only file; earlier report's parity lemma is odd-`L` only. |
| earlier report Thm 3.1 tightness exponent, `(U)` propagation; earlier report Thm 2 | finite-list atom count `K*eta <= C`; monotonicity of integer-time sums for weights in `[0,1]` | `PROVED` finite surrogate. No measures, Laplace transforms, Muntz-Szasz, Blaschke/Montel, `t_U`, `h_+`, or real-time convergence are formalised. |
| earlier report Thm 1 / earlier report T1 finite-sampling barrier | exact PTE(4,3) 4-atom collision at moments `1,2,3`, separation `720/28561` at `4`; two-atom uniqueness | `PROVED` for this explicit rational collider and rank 2. General Thue-Morse `m`, rational-time families, rank-`K` Newton for `K>2`, and Blaschke-divergent sufficiency are not formalised. |
| earlier report R5 / earlier report Thm 4 floor compatibility | exact rational `T_{LN}=L T_N iff L{Np/q}<1/L`; cumulative defect; all-`K` ray iff `q|Np`; witness `7/10` | `PROVED` for rational `s=p/q`. Irrational `s` floor tables (exact `isqrt`) are in the E-lane (earlier report); floor-correction continuity (analytic monotone convergence) is not formalised. |
| earlier report C1-C2 consumer constants, zero-mode floor | rational identities: pinning margin `<c`, `C_*D_*=3416/3425<1`, `c<2/137`, finite series `log2Partial>=1/2>c` | `PROVED` exact rational constants and finite `log` lower-bound series. Real `log`, `exp`, `delta=e^c-1`, `a_*=log(1/delta)` are not defined in this Init-only core; the existing Mathlib development `lean/YM/report/FiniteSpectrum.lean` already covers the real finite-`N` threshold dictionary and is not duplicated. |
| earlier report/038/047 actual-Wilson statements, 2D gauge limits | nothing beyond rational finite models | Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` are **not** formalised and remain `OPEN`. 2D U(1)/SU(2)/`Z_q` limit tables and counterexamples are outside the Lean core (analytic/Bessel/Decimal or Python computational lanes). |

## 5. Opening exploited -> result -> ledger status change

- **Opening:** earlier report's Lean rational core and the earlier working reports seed theorem cluster for the principal-box limit; earlier report T1/ earlier report PTE finite-sampling barrier; earlier report/046 floor compatibility; earlier report consumer constants.
- **Result:** new self-contained Lean 4 kernel-checked core with 31 audited theorems (block power-trace/composition, tightness count/monotonicity, two-atom uniqueness, PTE(4,3) exact finite-sampling barrier, exact rational floor step/defect/all-`K` ray criterion and witness, rational threshold constants and finite `log 2` certificate), plus 509262-check deterministic certificate and statement-fidelity audit.
- **Ledger change:**
  - **C02-L1:** finite-sampling/rational obstruction core advanced to `PROVED` (Lean) and audited; actual-Wilson `(CTL)_s` remains `OPEN`.
  - **C02-L3:** all-`L` straight-path power-trace/cutoff/composition core advanced to `PROVED` (Lean); actual-Wilson `(RG-LIM)`/`(FV-LIM)` remain `OPEN`.
  - **C02-L5:** rational floor arithmetic advanced to `PROVED` (Lean); irrational arithmetic and analytic floor-correction continuity remain elsewhere/`OPEN` for actual Wilson.
  - **C02-L6/L8:** rational threshold constants (`c`, pinning margin, `C_*D_*`, finite `log 2` bound) advanced to `PROVED` (Lean); analytic consumer implications stay `PROVED-CONDITIONAL` on `(CTL)_s`/`(FV-LIM)` as in earlier report; actual `(B_tun)`, Smith `E`, mass gap `OPEN`.

## 6. Reproducibility

From `the working archive report/`:

```sh
bash run_all.sh
```

or explicitly:

```sh
LEAN="${LEAN:-$HOME/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean}"
"$LEAN" -o earlier report.olean earlier report.lean > lean_compile.log 2>&1
LEAN_PATH="$PWD" "$LEAN" CheckAxioms.lean > axioms.log 2>&1
python3 checks.py > checks.log 2>&1
```

Expected: Lean exit 0; 31 axiom entries; `SUMMARY: 509262 PASS / 0 FAIL`; `ALL CHECKS PASSED`. Dependencies: Lean 4.37.0-rc2 binary (Init only, no Mathlib/Lake), Python 3 stdlib (`fractions`, `decimal`, `hashlib`, `re`, `os`). All writes confined to `the working archive report/`; seed files read only.

## 7. Credits and scope guard

Internal credits: earlier report (Thm 1-3, §4-5), earlier report (§2-5), earlier report (R5), earlier report (Thm 1, 4), earlier report (T1-T5), earlier report (Thm AP, C1-C5, consumer constants), earlier report (finite rational Lean core and axiom hygiene), earlier report/030/031/038 (adjacent computation/repro lanes; not duplicated). No external data or unlicensed material used. All Lean theorems are finite/rational/algebraic kernels; no toy, finite-model, conditional, or adjacent-dimension result is presented as an actual 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
