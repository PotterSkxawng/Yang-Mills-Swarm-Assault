# earlier report - F2 Reproducibility package: manifest-driven clean rerun of the Campaign C15 exact-check corpus

## Integrator card

- **Claims / labels:** Reproducibility certificate (not a new mathematical theorem). Seed mathematical labels are unchanged: the exact algebraic/positive-partition checks are reproduced `PROVED` certificates; actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, and mass gap remain **OPEN**. New erratum: seed file `the working archive report/checks.log` is not a clean run record (stale concatenated log), though the current script passes.
- **Scope:** exact `Fraction`/`Decimal`/integer checks in six seed scripts `the working archive{324,325,327,329,336,494}/checks.py`; host reruns verify determinism and log integrity, not 4D Wilson theorems.
- **Constants:** 1416 PASS / 0 FAIL total (229, 176, 72, 566, 322, 51); 0 failures, exit 0, empty stderr in all six; two fresh isolated runs byte-identical per suite; 5/6 seed logs byte-identical to clean rerun; 1 stale seed log (`earlier report`, 50 differing lines); tamper control PASS=228 / FAIL=1 as designed.
- **Files:** `manifest.json`, `rerun.py`, `README.md`, `RERUN.log`, `results.json`, `logs/report-{324,325,327,329,336,494}.rerun.log`.
- **One-line public summary:** A pinned, one-command clean-room rerun reproduces all 1,416 exact checks across six seed suites with zero failures and byte-identical deterministic output, and flags one stale concatenated seed log.
- **Opening exploited:** report C20 seed corpus (`campaigns/report/C20/DOSSIER.md`, earlier report/325/327/329/336/494 check scripts and logs), the stated seed for report C15.
- **Ledger item moved:** C15-L1, C15-L2, C15-L3, C15-L4, C15-L5 (reproduction coverage): seed exact-check certificate reproduced independently and deterministically; erratum filed on earlier report log; actual-Wilson targets remain OPEN.

---

## 1. Method

`rerun.py` (pure stdlib) reads `manifest.json`, which pins the SHA-256 and byte
size of every seed `checks.py` and `checks.log`. For each suite it copies the
seed script alone into a fresh temporary directory and runs

```
python3 -I -S <copy>/checks.py
```

with minimal environment (`LC_ALL=C`, `LANG=C`, `TZ=UTC`, `PYTHONIOENCODING=utf-8`,
`PATH=/usr/bin:/bin:/usr/sbin:/sbin`). It records exit code, stdout/stderr,
SHA-256 of stdout, and parsed PASS/FAIL summary; runs each suite a second time
in a new temp dir and requires byte-identical output; compares the clean output
to the pinned seed `checks.log`; and writes the clean stdout to
`logs/<suite>.rerun.log`.

Negative control: in a temporary copy of `earlier report/checks.py` the first scalar
assertion (`check("59/40 = 1.475", F(59, 40) == F(1475, 1000))`) is inverted to
`!=`. A working harness must report exit 1, PASS=228, FAIL=1.

## 2. Exact dependency list

- **Interpreter:** CPython 3 (recorded run: 3.9.6), invoked with `-I -S`
  (isolated mode: ignores environment variables and user site, no site module).
- **Modules (all standard library):** `decimal`, `fractions`, `itertools`,
  `math`, `sys`. Extracted by AST from all six seed scripts and cross-checked
  against manifest `dependencies.stdlib_modules`.
- **External binaries/packages/network/data files:** none. The six seed
  scripts contain no file reads and no subprocess/network calls; `rerun.py`
  copies each script to an empty directory before execution.
- **Write scope:** `the working archive report/` only.

## 3. Results

| Suite | Target claims (ledger) | seed script SHA-256 (prefix) | Clean rerun | Seed log == clean output |
|---|---|---|---|---|
| earlier report | C15-L1/L2/L3 envelope, power/log weights, canonical tower, bridge separations | `292d74ced9d846f6` | PASS=229 FAIL=0, exit 0 | yes (byte-identical) |
| earlier report | C15-L2/L3/L4 coexistence tower, sharp constants, defect/residual algebra | `17dac79a242bd9b0` | PASS=176 FAIL=0, exit 0 | yes |
| earlier report | C15-L1/L3 two-weight inversion, tower collapse, p=0 endpoint, two-box seed | pinned in manifest | PASS=72 FAIL=0, exit 0 | **no - stale log, see §4** |
| earlier report | C15-L4/L5/L6 two-state coexistence, boundary arithmetic `1027/1028`, `C_D^*` | pinned in manifest | PASS=566 FAIL=0, exit 0 | yes |
| earlier report | C15-L3/L4 positive tower non-uniformity, multi-box thresholds | pinned in manifest | PASS=322 FAIL=0, exit 0 | yes |
| earlier report | C15-L5 (CB0/CB1)/UCA bridge arithmetic and certified intervals | pinned in manifest | PASS=51 FAIL=0, exit 0 | yes |

- Total: **1416 PASS / 0 FAIL**; every suite exits 0 with empty stderr.
- **Determinism:** two fresh isolated runs per suite give identical stdout
  hashes; two complete harness runs give byte-identical `RERUN.log` and
  `results.json`.
- **Tamper control:** detected at exit 1, PASS=228, FAIL=1 (expected).
- **Manifest hash:** `945b1975e803ecf71c10ef5adbf12efc42b2bdfa94526afe44a0eae10475a7a0`.

## 4. Erratum: stale seed log `the working archive report/checks.log`

The seed log has 71 lines, not the 69 lines of a clean run:

- lines 1-66: output of an **older** checks.py (messages such as
  `FAIL: D_r(S_r)=1 for anchor r` and `FAIL: forward norm grows when p>q: p=1,q=1`
  no longer exist in the current script), ending `SUMMARY: PASS=57 FAIL=8`;
- line 67: garbled fragment `SS: max zero-reference two-box error = 2/2329`
  (partial overwrite/concatenation artifact);
- lines 68-71: repeated clean tail (`two-box operator norm`, `Delta(1)`,
  `1-logcosh1`) followed by `SUMMARY: PASS=72 FAIL=0`.

The current `the working archive report/checks.py` (hashed in `manifest.json`) reruns in
isolation to **PASS=72 FAIL=0, exit 0**, byte-identical across runs. The
mathematical claims of earlier report are therefore unaffected and its check suite is
clean; only the archived `checks.log` is corrupted. The regenerated clean log
is `logs/earlier report.rerun.log`, reproducible with `python3 the working archive report/rerun.py`.
This is a bookkeeping/evidence-hygiene erratum, not a retraction of any earlier report
claim and not a change to any actual-Wilson OPEN target.

## 5. Ledger status change

- Seed exact-check corpus C15-L1/L2/L3/L4/L5: **reproduced** - manifest-pinned
  independent clean rerun, 1416/1416 PASS, deterministic; earlier report log erratum
  recorded with clean regenerated log.
- Actual 4D SU(2) Wilson targets (C15-L1..L8): **OPEN**, unchanged.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
