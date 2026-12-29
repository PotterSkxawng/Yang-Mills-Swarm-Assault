# Campaign C16 clean-room reproducibility package: manifest-pinned rerun of exact checks and independent certificate

## Summary card

- **Claim / label:** Reproducibility package and exact arithmetic certificate, not a new mathematical theorem. All pinned exact finite/model-class checks reproduce with 0 FAIL; actual 4D SU(2) Wilson targets remain open.
- **Scope:** Manifest-pinned clean-room double rerun of the bounded-spectrum Gaussian all-chaos barrier arithmetic, bounded-density `a/b` barrier, exact tilted-parity finite testbeds, smooth non-Gaussian covariance witness, parity/degenerate boundaries, hidden-mode checks, and 4D torus Wilson-mixture combinatorics. Host reruns verify determinism, hash integrity, archived-log parity, dependency closure, and negative controls; they do not prove 4D Wilson theorems.
- **Constants:** **25 pinned suites, 2006 PASS / 0 FAIL** (13 seed suites: 847 PASS; 12 current-wave snapshot suites: 1159 PASS) plus an independent from-definitions certificate **33 PASS / 0 FAIL**. Every suite and the certificate run twice in fresh isolated temporary directories with byte-identical stdout, expected exit codes, and empty stderr. Negative controls: assertion tamper detected (exit 1, 23 PASS / 8 FAIL); manifest-pin tamper rejected. Dependency closure: 16 CPython standard-library modules, zero third-party packages, zero external binaries, zero network. Interpreter CPython 3.9.6 with `-I -S`.
- **Key exact constants:** `c_G=11/(3pi^2)=0.371511006689...`; UV-wing slope `1-(3/2)c_G ln 2=0.613732289750...`; Gaussian sharpness `N/(3N-2)=1/3+2/[3(3N-2)]` (`2/5,4/11,8/23,16/47,512/1535`); exact tilted-parity `a/b=(1-eps)/(1+eps)` and `lambda_1=1-eps`; smooth counterexample `(3eps^2+eps^4)/(1+eps^2) = 13/20, 301/10100, 30001/100010000`; Wilson-mixture sharpened bound `4n(n+1)^3/L^4` with `a_x=6n^2(n+1)^2` and `k=12` value `549957165057/144115188075855872 < 1/8192`.
- **One-line public summary:** A pinned one-command clean-room rerun reproduces 25 campaign exact-check suites and an independent 33-check certificate with zero failures, byte-identical deterministic output, verified standard-library-only dependency closure, and documented inherited-constant and snapshot findings.
- **Opening exploited:** the campaign exact-check corpus (seed exact-check suites and current-wave lane check scripts present at packaging time, snapshot-pinned by SHA-256), extending the earlier single-process reproducibility pass to isolated double reruns, AST dependency/forbidden-API closure, archive-log parity, negative controls, and an independent from-definitions certificate.
- **Ledger item moved:** cross-cutting reproducibility coverage for the campaign's model-class and finite-testbed exact checks; no actual-Wilson leaf changes status.

## Method

The pure-standard-library runner reads a manifest that pins, per suite: snapshot SHA-256 and byte size, expected exit / PASS / FAIL / stdout SHA-256 / stderr status, AST-extracted standard-library imports, forbidden-API scan, and archived-log parity. Each snapshot is copied alone into a fresh empty temporary directory and executed twice as `python3 -I -S <copy>` under a minimal environment (`LC_ALL=C`, `LANG=C`, `TZ=UTC`, `PYTHONIOENCODING=utf-8`, restricted `PATH`). The runner requires byte-identical stdout across the two runs, exact agreement of exit code and counts and stdout hash with the manifest, and empty stderr; it writes fresh clean stdout logs and compares them byte-for-byte with archived logs. It also runs the independent certificate the same way and executes two negative controls (assertion tamper and manifest-pin tamper).

Snapshots are time-pinned byte copies of suite sources; verification never executes live mutable sources. Live-source drift is recorded informationally and does not affect the pinned snapshot verdict. A hash-pinned inventory of all current-wave campaign files present at packaging time is stored in the manifest, and scripts not clean at the snapshot are listed with hashes and reasons rather than counted as passing.

## Results

| Corpus | Suites | PASS | FAIL | Exit | Determinism |
|---|---:|---:|---:|---|---|
| Seed exact checks | 13 | 847 | 0 | 0 | two of two runs byte-identical each |
| Current-wave snapshot suites | 12 | 1159 | 0 | 0 | two of two runs byte-identical each |
| Independent certificate | 1 | 33 | 0 | 0 | two of two runs byte-identical |
| **Clean total** | **25** | **2006** | **0** | **0** | **all deterministic** |

The full verification run exits 0 with `VERDICT: PASS`.

### Archived-log parity and findings

- 24 of 25 archived suite logs match clean output byte-for-byte; the remaining archived log is the clean stdout prefix plus a single `EXIT:0` footer line (classified `clean_prefix_plus_footer`, not a discrepancy).
- **Inherited-constant erratum recorded:** the seed Gaussian check script labels the two-site quadratic `X_0X_1-1` ratio as `3/5` using `Var=5, E=3`. That `3` is the single-anchor conditional variance `E[X_1^2]*K = 2*(3/2)=3`; with the campaign convention `E_n(f)=n^{-4} sum_x E Var(f|X_{V_x^c})` for `n=1` on the two-site model, the correct value is `E_1=6` and `E_1/Var=6/5`. The script's own assertion only tests `quad >= 1/3`, so the pinned suite passes and the all-chaos barrier constant `m/M=1/3` is unaffected; the printed label should be read as single-anchor `3/5`, not `E_1/Var`.
- **Snapshot audit:** 13 campaign check scripts present at packaging time are hash-pinned but excluded from the clean double-run corpus: seven for runtime budget (including one ~190 s heavy enumeration already pinned by the prior reproducibility pass, one certificate verifier needing a pinned auxiliary JSON, and five moderate-runtime scripts whose headline constants are re-derived by the independent certificate), and six that were not clean at the snapshot (in-progress or no numeric summary). Live-wave scripts that became clean during packaging were pinned in the final manifest; later edits are detected as live drift.
- **Dependency scan:** one suite uses a single literal `__import__('functools')` standard-library import (whitelisted and recorded as a dynamic import); zero other dynamic imports, forbidden file reads, network, or subprocess calls occur in pinned suites or the certificate.

## Independent from-definitions certificate (33 checks)

Written from scratch without importing or copying prior check scripts; exact rational arithmetic with Decimal used only for certified UV-wing arithmetic:

- **UV-wing arithmetic (8):** `c_G`, slope, legality for even `k=12..60` with `n_0=2`, `d=floor sqrt(n_k L_k)`, `delta_k=2+k*slope` at `k=12,20,40,60`, ordering `1/9<1/8<9/56`.
- **Gaussian all-chaos barrier (8):** tensor-power scalar lemma `1_{q>=1} >= q/k` for `k<=8`; sharpness `N/(3N-2)` exact fractions; two-site Gaussian `C=[[2,1],[1,2]]`: `K=3/2`, linear `E_1/Var=1/2`, quadratic `X_0X_1-1` `Var=5`, per-anchor `E=3`, two-anchor `E_1=6`, `E_1/Var=6/5`, common mode `Y^2-6` `Var=72`, `E_1=63`, ratio `7/8`.
- **Boundary counterexamples (3):** even-parity uniform `N=4,6` (`Cov=I`, exterior-determined, `E_1(X_0)=0<Var=1`); degenerate Gaussian `m=0` (`Z^2-1`, `Var=2`, `E_1=0`).
- **Bounded-density / tilted parity (8):** exact Walsh-basis matrices for `N=2` tilted parity `eps=1/2,3/4` (`a/b=(1-eps)/(1+eps)`, `Q=(1-eps^2)diag(1,1,2)`, `Q-(1-eps)C` PSD, witness `x_1+x_2` achieves `lambda_1=1-eps`); `N=3` mixed tilt both signs (`a/b=1/23`, PSD); `N=4` parity tilt singleton `Q-(1/3)C` PSD; `a=0` parity boundary `lambda_1=0`.
- **Smooth non-Gaussian witness (3):** `X=Y+eps N(0,eps^2 I)`, covariance `(1+eps^2)I_3`, `E_1/Var=(3eps^2+eps^4)/(1+eps^2)` = `13/20, 301/10100, 30001/100010000`, decreasing to 0; hidden parity mode pairwise independence and exterior determination.
- **4D torus Wilson-mixture combinatorics (3):** direct enumeration confirms `a_x=6n^2(n+1)^2` for `(L,n)=(3,1),(3,2),(4,1),(4,2)`; `4n(n+1)^3 < 128 n^4` for `n=1..8`; UV-wing `k=12` value `549957165057/144115188075855872 < 1/8192`.

## Exact dependency list

- Interpreter: CPython 3.9.6 recorded; requires CPython >= 3.8, standard library only; flags `-I -S`.
- Standard-library closure (16 modules, AST-extracted and verified): `ast`, `collections`, `decimal`, `fractions`, `functools`, `hashlib`, `itertools`, `json`, `math`, `os`, `random`, `re`, `shutil`, `subprocess`, `sys`, `tempfile`.
  - Runner: `ast`, `hashlib`, `json`, `os`, `re`, `shutil`, `subprocess`, `sys`, `tempfile`.
  - Certificate: `decimal`, `fractions`, `itertools`, `sys`.
  - Pinned suites: `collections`, `decimal`, `fractions`, `functools` (one literal dynamic import), `itertools`, `json`, `math`, `os`, `random`, `re`, `sys`.
- External packages, binaries, network, input data files: none.
- Write scope: package directory only; suite executions write only in fresh temporary directories that are deleted.
- Package files: `manifest.json` (full SHA-256 pins and dependency closure), `rerun.py`, `certify.py`, `DEPENDENCIES.md`, `snapshots/`, `logs/`, `RERUN.log`, `results.json`.

## Scope statement

All reproduced and certified statements are model-class, finite-testbed, or exact arithmetic statements for the campaign barriers (bounded-spectrum Gaussian all-chaos barrier, bounded-density `a/b` barrier, tilted-parity finite testbeds, smooth non-Gaussian covariance witness, parity/degenerate boundaries, hidden modes, Wilson-mixture torus combinatorics). No actual 4D SU(2) Wilson estimate, `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, `E`, or mass gap claim is proved or reproved here; those targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
