# Integrator card

- **Exact claims and labels:** Self-contained clean-room rerun bundle for 14 accepted certification cores. Result: **14/14 cores PASS**, **4/4 corruption controls rejected**, harness exit 0. Exact finite-N rational/algebraic cores are `PROVED` (finite algebra; exact rational primal-dual certificates and exact rational witness checks). Certified dyadic-interval audit is `PROVED` (certified rational enclosures; 138 checks). Reduced free-rotor and toy 2+1D Z2 matrix cores are `NUMERICAL` in reduced/toy scope only. Actual 4D SU(2) Wilson continuum statements remain `OPEN`; nothing here is an actual-Wilson proof.
- **Scope:** finite-N positive centre-graded transfer algebra on Z_2^3, exact rational LP/frontier/identifiability certificates, certified rational/interval constants, reduced anisotropic free-rotor theta calculus, and toy 2+1D Z2 transfer matrices. No actual 4D SU(2) Wilson value, gap, twisted ratio, continuum limit, or mass gap is claimed.
- **Constants:** c = 1/8192; delta = e^c - 1 = 1.220777633837710765...e-4; P = delta/(1+delta) = 1.220628622225587...e-4; r_min = 0.999755874275555...; r_1c = 0.999918624758518...; r_23 = 0.999902349710222...; r_13 = 0.999877937137777...; r_all = 0.999860499586031...; K_S in {3/2, 5/4, 1, 7/8} on the 92 spanning subsets and unbounded on the 35 non-spanning subsets; 64 fractional Fano cover vertices in 4 GL(3,2) orbits (1, 7, 28, 28); S3 5 symmetric vertices; S2 31 saturated subsets = 20 bounded + 11 blind; certified interval scale P = 360 bits; 138 certified interval checks.
- **Files:** `RERUN_MANIFEST.json` (pinned manifest), `cleanroom_manifest.py` (runnable harness), `DEPENDENCIES.md` (exact dependency list), `rerun.log` and `rerun_result.json` (records of the runs), `cleanroom/<core-id>/` (14 bundled script closures), `reference/` (copied reference logs used to derive pins).
- **One-line public summary:** A pure-stdlib clean-room harness re-executes 14 exact-algebra and certified-interval cores from SHA-256-pinned isolated copies, passing 14/14 cores with 4/4 corruption controls rejected.
- **Opening exploited:** no single self-contained, tamper-checked clean-room manifest previously covered the accepted flux/twist algebra, identifiability, adversarial audit, exact interval engine, and predecessor computation seeds together with an exact per-core dependency closure. Earlier packages either ran scripts from their original directories or lacked per-file SHA-256 pins and negative controls.
- **Ledger item moved:** C23-L5 (clean-room reproducibility manifests for accepted proof cores) moves from OPEN to closed for all 14 included finite/certified computation cores, with exact pins and 14/14 PASS. C23-L7 (expose unverifiable, missing, or non-deterministic artifacts) gains a clean audit of the included set plus explicit scope flags. C23-L1 gains a supporting deterministic rerun of the exact arithmetic cores. Actual-Wilson ledger rows remain `OPEN`.

---

## 0. Verdict at a glance

1. **Clean-room rerun passed 14/14 cores, 0 FAIL.** Each core was copied with its exact file closure into a fresh temporary working directory, executed with a sanitized deterministic environment and no access to original source directories, and checked against pinned normalized output hashes and markers. The eight cores that report numeric check summaries contribute **775 PASS / 0 FAIL** (49 + 43 + 84 + 63 + 138 + 52 + 301 + 45); the other six cores are pinned by full output hash and pass markers.
2. **Exact dependency closure is explicit.** Runtime is CPython 3.9.6 (requirement >= 3.9), standard library only. Standard-library modules used across the bundle are `cmath`, `collections`, `decimal`, `fractions`, `itertools`, `json`, `math`, `random`, `sys`, `time`. Two bundled local modules, `certlib` and `lp_twist`, are pinned by SHA-256 and copied with their importers. No third-party packages, no network, no external data files.
3. **Corruption controls all reject tampering (4/4).** Mutating an expected hash, appending a print statement to a script copy, perturbing the 1/8192 constant in an independent checker copy, and flipping one byte of a bundled file are each rejected.
4. **No stale constant, broken path, or non-deterministic output was found in the 14 included cores.** Every reference output reproduces byte-for-byte after normalizing only timing fields (`time=...s` and `(...s)`).
5. **Explicit flags.** (i) The two-torus replication seed writes 749 bytes of informational LP-classification diagnostics to stderr while exiting 0 and matching its stdout hash; the manifest records this allowance for that core only. (ii) An 85-digit reduced-model theta numerical audit and a toy 2+1D Z2 transfer-matrix numerical referee scan were not included in the 14-core proof-core manifest because they are slow numerical/toy checks rather than exact proof cores; their scope remains `NUMERICAL` and no proof claim depends on them here. (iii) Actual 4D SU(2) Wilson remains `OPEN`.

## 1. Method and clean-room construction

The bundle contains 14 independent cores. For each core the manifest pins:

- the exact entry point and every bundled file with SHA-256 and byte size;
- the normalized SHA-256 of expected stdout and/or generated files;
- pass markers and, where reported, the check count;
- the exact Python module imports extracted from the bundled source by AST parsing;
- timeout, exit code, and expected stderr policy.

`cleanroom_manifest.py` performs the following per core:

1. Verifies every bundled file hash before execution; a missing or modified file fails immediately.
2. Copies only the listed files into a fresh `tempfile.TemporaryDirectory` and runs `python3 -u <entrypoint>` there with `PYTHONHASHSEED=0`, `TZ=UTC`, `LC_ALL=C`, `PYTHONDONTWRITEBYTECODE=1`.
3. Normalizes only timing fields: `time=<num>s` becomes `time=<T>s`, `(<num>s)` becomes `(<T>s)`, and generated timestamp headers are masked.
4. Compares normalized output SHA-256 against the pinned manifest hash and checks all required markers.
5. Records exit code, duration, hash, and errors in JSON.

Because the harness reads only `cleanroom/` copies, hashes them before every run, and copies them to fresh temporary directories, the rerun is isolated from the original artifact directories. For the record, the 14 per-core jobs were run concurrently as independent isolated harness invocations to avoid host contention; the single-command sequential invocation `python3 cleanroom_manifest.py --manifest RERUN_MANIFEST.json --json-out rerun_result.json` is the supported one-command form and uses the identical code path.

## 2. Core-by-core results

| Core | Label | Reported checks | Status | What is certified |
|---|---|---:|---|---|
| `c04_multidefect_frontier` | PROVED finite-N algebra | 49 | PASS | 64-vertex fractional Fano cover catalogue, 4 GL(3,2) orbits, all 127 subset K_S values, 18 primal-dual tests, boundary/outside sharp kernels, S3/S2 slices, 875x non-uniform gain, reduced free-rotor seed audit |
| `c04_identifiability_catalogue` | PROVED finite-N algebra | 43 | PASS | all-127 subset row-rank/kernel/hyperplane criterion; 3332 reversal witnesses; 2499 positive-twist flux-sector witnesses; dual-vertex counts 1,4,5,13,31,64; ambiguity diameters; non-box witnesses; neutral-spectral collapse |
| `c04_twist_lp_audit` | PROVED finite-N algebra | pinned hash | PASS | independent exact all-127 LP and orbit partition; threshold boundary checks at A = 0, delta/2, 0.9 delta; six-twist erratum witness; explicit neutral-block scaling correction |
| `c04_multidefect_adversarial` | PROVED finite-N algebra | pinned hash | PASS | independent 64-vertex cover enumeration; 36 non-uniform primal-dual tests; true-delta boundary kernels with minimum entry >= 0.124992; symmetry-scope audit |
| `c04_sym_slice_audit` | PROVED finite-N algebra | pinned hash | PASS | 5 S3 symmetric vertices and 14 S2 symmetric vertices; S3/S2 K distributions; blind orbit-unions are unbounded, not dual failures |
| `c04_algebra_referee` | PROVED finite-N algebra | 84 | PASS | independent exact algebra referee: 92 spanning primal/dual certificates and 35 blind sets; shape tables; threshold sharpness; partial-twist nullspaces; free-rotor identities and roots; FVC slack arithmetic |
| `c04_cleanroom_checks` | PROVED algebra / NUMERICAL reduced/toy | 63 | PASS | independent 70-digit constants, Walsh trials, LP and sharp kernels, switching roots, FVC arithmetic, and independent dense 2+1D Z2 transfer matrices |
| `c23_exact_interval_audit` | PROVED certified enclosures | 138 | PASS | exact dyadic interval engine (P = 360 bits), 32 exact endpoint brackets, Phi_MAC vs Phi_* separation, series/Borel ledger, seam/Krawtchouk, R9, collisions, compression tail |
| `c04_lp_seed` | PROVED finite-N algebra | pinned hash | PASS | predecessor exact 127-subset LP classification and orbit table |
| `c04_shape_lp_seed` | PROVED finite-N algebra | pinned hash | PASS | predecessor shape-symmetry saturated LP tables (cubic, rectangular, generic) |
| `c04_aniso_sector_seed` | PROVED identities / NUMERICAL roots | 52 | PASS | predecessor anisotropic sector calculus, exact LP check and switching roots |
| `c04_two_torus_replication` | PROVED identities / NUMERICAL roots | pinned hash | PASS | predecessor independent replication and cubic refinement (informational stderr flagged) |
| `c04_aniso_blindness_fvc` | PROVED identities / NUMERICAL reduced | 301 | PASS | predecessor anisotropic partial-twist blindness, long-axis audit and FVC slack arithmetic |
| `c04_switching_consumer` | PROVED identities / NUMERICAL roots | 45 | PASS | predecessor switching theorem, roots and consumer checks |

All 14 rows are `PASS` in `rerun_result.json`; durations are recorded there for the actual run. Hash pins for every clean-room source file and every expected output are in `RERUN_MANIFEST.json` and `DEPENDENCIES.md`.

## 3. Corruption controls

The harness runs four negative controls and requires every one to reject:

| Control | Mutation | Observed rejection | Verdict |
|---|---|---|---|
| Mutated expected hash | flip one hex digit of the pinned output hash in memory | status FAIL: `hash 6a72ac7408f271e4 != 0a72ac7408f271e4` | PASS |
| Tampered script | append `print('TAMPER-CONTROL')` to a script copy | status FAIL: `hash ef4b90318bc50cfe != 6a72ac7408f271e4` | PASS |
| Perturbed constant | change 1/8192 to 1/8191 in an independent checker copy | status FAIL: exit code 1 and failed constant check | PASS |
| Corrupted file | flip one byte of a bundled script | status FAIL: `hash mismatch: cleanroom/c04_sym_slice_audit/sym_slice_audit.py` | PASS |

## 4. Statement-fidelity audit and flags

1. **Finite-N only.** The Walsh dictionary, 64-vertex cover catalogue, sharp positive kernels, identifiability/ambiguity theorems, and neutral-spectral collapse are exact finite-N algebra on Z_2^3. They do not supply or prove any actual 4D SU(2) Wilson dynamics.
2. **Reduced/toy only.** Free-rotor switching roots, theta values, and 2+1D Z2 transfer-matrix rows are reduced-model or toy-model statements (`NUMERICAL`/`PROVED` identities in that scope only).
3. **Certified interval scope.** The 138-check interval audit certifies rational enclosures for its listed constants and comparators; its 2D SU(2) comparator is not a 4D Wilson result.
4. **Flagged stderr.** `c04_two_torus_replication` writes informational LP diagnostics to stderr with exit 0 and an exact stdout-hash match; no mathematical failure occurs and only this core allows non-empty stderr.
5. **Not in this manifest.** A reduced-model 85-digit theta numerical audit and a toy 2+1D Z2 numerical referee scan were deliberately omitted from the proof-core manifest; they are not exact proof cores and remain bounded to numerical/toy scope.
6. **No actual-Wilson promotion.** All actual 4D SU(2) Wilson principal-box, continuum, mass-gap, and existence targets remain `OPEN`.

## 5. Reproduction contract

From a copy of the bundle directory:

```sh
python3 cleanroom_manifest.py --manifest RERUN_MANIFEST.json --json-out rerun_result.json
```

To rerun one core or just the fast audit core and controls:

```sh
python3 cleanroom_manifest.py --manifest RERUN_MANIFEST.json --only c04_sym_slice_audit --json-out controls.json
```

Expected final line of a full sequential run:

```
CLEANROOM SUMMARY: CORES PASS=14 FAIL=0 | CONTROLS PASS=4 FAIL=0
ALL CLEANROOM CHECKS PASSED
```

The exact dependency list, per-core Python module import sets, pinned clean-room SHA-256 values, and reference-output hashes are in `DEPENDENCIES.md` and `RERUN_MANIFEST.json`.

## 6. Labels

- `PROVED` (finite algebra / certified rational enclosures): exact finite-N flux/twist LP and frontier algebra, identifiability and ambiguity theorems, sharp positive-kernel witnesses for the included finite class, exact rational identities, and the 138 certified interval enclosures.
- `NUMERICAL` (reduced/toy): reduced anisotropic free-rotor constants and roots, toy 2+1D Z2 transfer matrices.
- `OPEN`: all actual 4D SU(2) Wilson continuum statements, mass gap, and existence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
