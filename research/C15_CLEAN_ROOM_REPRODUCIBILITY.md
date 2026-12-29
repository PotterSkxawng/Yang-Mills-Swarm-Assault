# C15 clean-room reproducibility package: manifest-driven rerun of exact checks and independent certificate

## Summary card

- **Claim / label:** Reproducibility certificate, not a new mathematical theorem. All exact algebraic and positive-partition checks reproduce as `PROVED` certificates; the two-state `C_D^*` bracket is `NUMERICAL`. Actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, and mass gap remain **OPEN**.
- **Scope:** Manifest-pinned clean rerun of 38 exact-check suites (22 inherited clean suites: 1,416 seed checks + 5,397 prior-wave checks; 15 current-wave lane snapshot suites: 6,556 checks; 1 known-failing prior-wave diagnostic: 281 pass / 15 fail) plus an independent from-definitions certificate (114 checks). Host reruns verify determinism, hash integrity, archived-log parity, dependency closure, and negative controls; they do not prove 4D Wilson theorems.
- **Constants:** **13,483 clean PASS / 0 FAIL** = 6,813 inherited + 6,556 current-wave snapshots + 114 independent certificate. All 38 suites and the certificate run twice in fresh isolated temporary directories with byte-identical stdout, expected exit codes, and empty stderr. Negative controls: assertion tamper detected at exit nonzero (228 pass / 1 fail); manifest-pin tamper rejected; certificate inverted equality rejected. Dependency closure: 15 CPython standard-library modules, zero third-party packages, zero external binaries, zero network, zero suite input files. Interpreter CPython 3.9.6 with `-I -S`.
- **One-line public summary:** A pinned one-command clean-room rerun reproduces 13,483 exact checks across seed, prior-wave, current-wave, and independent from-definitions corpora with zero failures, byte-identical deterministic output, verified standard-library-only dependency closure, and documented log and checkpoint errata.
- **Opening exploited:** the C15 exact-check corpus (six seed suites, sixteen prior-wave suites, fifteen current-wave lane suites) and the prior reproducibility package that pinned only the six seed suites; this package extends coverage to the full corpus, adds a known-failing diagnostic, archive-log parity classification, AST dependency/forbidden-API closure, and an independent certificate.
- **Ledger item moved:** C15-L1, C15-L2, C15-L3, C15-L4, C15-L5, C15-L6, C15-L8 reproduction coverage: manifest-pinned independent clean rerun plus independent re-derivation of headline constants; errata recorded; actual-Wilson targets remain OPEN.

## Method

The pure-standard-library runner reads a manifest that pins, per suite: snapshot SHA-256 and byte size, expected exit / PASS / FAIL / stdout SHA-256 / stderr status, AST-extracted standard-library imports, forbidden-API scan, and archived-log parity. Each snapshot is copied alone into a fresh empty temporary directory and executed twice as `python3 -I -S <copy>` under a minimal environment (`LC_ALL=C`, `LANG=C`, `TZ=UTC`, `PYTHONIOENCODING=utf-8`, restricted `PATH`), 300 s per-run timeout. The runner requires byte-identical stdout across the two runs, exact agreement of exit code and counts and stdout hash with the manifest, and empty stderr; it writes fresh clean stdout logs and compares them byte-for-byte with archived logs. It also runs the independent certificate the same way and executes three negative controls.

Snapshots are time-pinned byte copies of suite sources; verification never executes live mutable sources. Live-source or archive-log drift is recorded informationally and does not affect the pinned snapshot verdict.

## Results

| Corpus | Suites | PASS | FAIL | Exit | Determinism |
|---|---:|---:|---:|---|---|
| Seed exact checks | 6 | 1,416 | 0 | 0 | two of two runs byte-identical each |
| Prior-wave C15 checks | 16 | 5,397 | 0 | 0 | two of two runs byte-identical each |
| Current-wave lane snapshots | 15 | 6,556 | 0 | 0 | two of two runs byte-identical each |
| Independent certificate | 1 | 114 | 0 | 0 | two of two runs byte-identical |
| **Clean total** | **38** | **13,483** | **0** | **0** | **all deterministic** |
| Known-failing diagnostic (not clean) | 1 | 281 | 15 | 1 | failure reproduced byte-identically |

The full verification run exits 0 with `VERDICT: PASS`.

### Archived-log parity and errata

- 33 of 38 archived suite logs matched clean output byte-for-byte in the verification run; 34 of 38 at manifest-pin time.
- Two prior-wave chief logs are clean output plus footer lines only (two footer lines in one, one footer line in the other).
- One seed log is stale/concatenated (50 differing lines), re-confirming the earlier erratum; the current pinned script clean-reruns 72 PASS / 0 FAIL, exit 0.
- One current-wave chief log (265 checks) was stale at pin time (127 differing lines; archived log recorded an older failing run) while its pinned script clean-reruns 265 PASS / 0 FAIL, exit 0. Its clean log was regenerated.
- One prior-wave chief diagnostic (296 checks) deterministically fails 15 checks: PASS=281, FAIL=15, exit 1, byte-identical across two runs. The 15 failing checks are three zeta brackets, one cross-weight growth check, three positive-tower violation checks, three endpoint growth checks, one root bracket, two coexistence UPT-ratio checks, and two pressure-erratum checks. Claims from that checkpoint are not certified by that script; prior/current-wave checks are unaffected.
- During verification, two live current-wave archive logs and one live current-wave source changed after snapshotting; these are recorded as hash/source drift while the pinned snapshots remain clean and deterministic (396 PASS / 0 FAIL for the drifted source snapshot).

## Independent from-definitions certificate (114 checks)

Written from scratch without importing or copying prior check scripts; exact rational Taylor and alternating-series bounds with explicit geometric tails certify every rational inequality (Decimal is used only for the labeled numerical two-state bracket):

- **A (28):** finite-horizon envelope identity, closed form and maximum for q=2,3 and horizons J=0..7; power tables q=2: (17,18,20,24)/(1/15,1/14,1/12,1/8), q=3: (82,84,90,108)/(1/80,1/78,1/72,1/54); p=4 resonance; round trip 17/15; two-box coefficient 16+1=17.
- **B (13):** harmonic `H_{2^r} >= 1+r/2` for r=1..8 (`H_2=3/2`, `H_4=25/12`); exact zeta brackets via even eta partial sums at N=200: `zeta(2)/16` in `(0.10280,0.10282)` with certified interval `(0.102806824, 0.102809918)`, `zeta(3)/16` in `(0.0751,0.0752)`, `zeta(4)/16` in `(0.06764,0.06765)`, and monotonic decrease.
- **C (17):** positive non-uniformity tower K=1..8 (`S_K=3^K`, `J_K=K+1`, `eps=1/(K+2)`): `16 rho_j - rho_{j+1} = delta_j`, positivity, residual ratio exactly 1/16, defect ratio `1/(K+2)`; every `(R_p)` for p=0..3 violated with strict growth; `79/50 < log_2 3 < 8/5` from `3^50` versus `2^79, 2^80`; log violations for b=1,2,3 at K=10 with lower ratio `(16.8)^b/16 > 1`.
- **D (7):** `log 2` in `(0.693147,0.693148)` via atanh series; `D=log 2 > 2/137`; threshold `c > 2/2055`; literal `(R_0)=>E` failure witness (`rho=0`, `D=log 2`); one-sided cutoff witness `D=-3/137 < 2/137` with `|D|>2/137`; two-box `2/137 - 17/4097 > 0`; `17*(2/2329)=2/137`.
- **E (15):** `cosh 1` and `R = 1 - log cosh 1` in `(0.566219,0.566220)`; coexistence constants `C_p^min = 3^{(4-p)K} > 1` for p<4 and UPT ratio `3^{4K}` growth; refuting weight `w(2^j 3^k)=3^{4k}8^j` with exact `K_j = (1/16) sum 2^{-m} = 1/8` partial-sum identity and tower ratio 1; two-state algebra `F_r = F0 + 2x_r` (not `F0 + x_r`) and `G_r = g(x_r S^4)` verified to more than 60 digits; numerical `C_D^*` at `y*=0.3008181520898991` equals `11.324910344148...`, inside `(11.32490,11.32492)`, exceeding both neighbours `y* +/- 1e-6`.
- **F (11):** exact restricted-flat phase boundary: `x0=2/2055`, rational Taylor bounds on `e^{x0}-1` place `1027 < q < 1028`; alternating log bounds give `15 log(1028/1027) > 2/137 > 15 log(1029/1028)`; exact rational margin brackets capture `1.15229e-9` (fail) and `1.41929e-5` (hold).
- **G (14):** CB1 `eps_c` at `x=1/8192` in `(1.4902980e-8,1.4902981e-8)`; `1/4097 < g(x) < 1/4096`; slack `g(x)-1/4097` in `(4.4687e-8,4.4688e-8)`; budget identities `2/8192-1/4097 = 1/16781312` and `2/8192-3/8192^2-1/4097 = 4093/274945015808`; `R*4097 > 2319`; prime-coordinate CB0 separator K=1..12 (`D=0` on the finite box list, unit increment at `5^K`) plus the contradiction table `17 C0 5^{-4K} < 1`.
- **H (8):** for p>4, `sup P_j/a_j = 1/(2^{p-4}-1)` at p=5,6,8; critical sums `1/80, 1/26, 1/8, 1/2`; adjacent factor `81/80`.
- **Z (1 control):** inverted equality `F(1/16)=F(1/15)` rejected.

## Exact dependency list

- Interpreter: CPython 3.9.6 recorded; requires CPython >= 3.8, standard library only; flags `-I -S`.
- Standard-library closure (15 modules, AST-extracted and verified): `ast`, `collections`, `decimal`, `fractions`, `hashlib`, `itertools`, `json`, `math`, `os`, `random`, `re`, `shutil`, `subprocess`, `sys`, `tempfile`.
  - Runner: `ast`, `hashlib`, `json`, `os`, `re`, `shutil`, `subprocess`, `sys`, `tempfile`.
  - Certificate: `decimal`, `fractions`, `sys`.
  - Pinned suites: `collections`, `decimal`, `fractions`, `itertools`, `json`, `math`, `os`, `random`, `sys` (`random` only with fixed seed `random.Random(287)`; `os`/`json` only for write-only temporary DAG output in one suite).
- External packages, binaries, network, input data files: none.
- Write scope: package directory only; suite executions write only in fresh temporary directories that are deleted.

## Scope statement

All reproduced and certified statements are abstract positive-partition or weighted-sequence operator-theory statements. No actual 4D SU(2) Wilson estimate, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, or mass gap claim is proved or reproved here; those targets remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
