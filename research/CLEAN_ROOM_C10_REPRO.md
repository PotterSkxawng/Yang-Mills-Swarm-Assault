# Clean-Room Reproducibility Package for Finite-Group, Cumulant/Wrapping, Truncation, and Lattice-Support Checks

## Integrator card

- **Claims and labels:** `PROVED` (reproducibility certification, clean rerun): seven independent pure-stdlib entries execute from pinned snapshots in fresh temporary directories and reproduce their stated exact results with `730 PASS, 0 FAIL` total, plus one tamper-control check. The independent clean-room certificate (`clean_room.py`) re-derives 41 exact finite/algebraic/interval facts with `PASS=41 FAIL=0`. No new theorem or new counterexample is claimed here; this is a reproducibility and certificate-audit package.
- **Scope:** finite-group models (Q8 and subgroups of SU(2)), exact rational/algebraic sequence and single-polymer inequalities, certified rational-interval bounds for e, log, and pi, 2D SU(2) strip-series leading terms, and finite lattice-support model-class amplitudes. **No actual 4D SU(2) Wilson target is closed:** `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, and the mass gap remain `OPEN`. Finite-model and finite-lattice-support statements are not presented as actual-Wilson proofs.
- **Constants certified:** Q8 dual norm `7/4` (32-vertex distribution `{7/4:12, 3/2:8, 5/4:4, 1:6, 0:2}`), normalized weight-`1/2` norm `7/8`, equal-weight threshold `c* = 4/7` with `sum w^2 = 64/49 > 1`, mean-zero sharp constant `3/2` attained by `phi = (-1,1,-1,0,1)`, tightened rational core `f_+- = 1 +- phi/11` positive with mean `1` and mean L1 difference `3/22`; cumulant/activity values at `a=1` and budget `1/4`: forward `[0.261856923, 0.261856923]`, inverse `[0.262253599, 0.262253599]`, safe thresholds `kappa_max(1) in [0.239163342, 0.239163342] < 1/4`, `theta_max(1) in [0.238848247, 0.238848247] < 1/4`, with `kappa_max(1) > log(5/4) in [0.223143551, 0.223143551]`; wrapping boundary `16(1+1/16)=17`, `17` iff `u <= 1/16`, uniform supremum `32` not attained, same-sign witness `16A`, opposite-sign witness `16(1+u)A`; SU(2) `sign(cos theta)` partial weighted norm `W_K = (2/pi)(1 - 1/(2K+1))`, exact tail `T_K = 2/(pi(2K+1))`, total `2/pi`, with `pi in [3.141592653590, 3.141592653590]`; terminal-landing identities `2*(1/8194) = 1/4097`, `2/8192 - 1/4097 = 1/16781312`, rank-free limit `1/33562624`, quadratic identity `Q(m,K,y) = m y^2 - K(y-1)^2 - K m` and roots; strip leading coefficients `( (2/3)^(n-1) - 1 ) / 2^(2n-1)` and `(1/3^n - 1/3) / 2^(3n-2)`, values `-1/24, -5/288, -19/3456, -65/41472, -211/497664` (spin 1) and `-1/72, -1/432, -13/41472, -5/124416, -121/23887872` (spin 3/2), all negative for `n=2..200`; lattice-support amplitudes `-2^-23 = -1/8388608` (area 24 closed support), `-2^-29` (four area-30 supports), and `-2^-31 = -1/2147483648` (two area-32 pinch supports).
- **Files:** `REPORT.md`, `manifest.json`, `rerun.py`, `clean_room.py`, `checks.log`, `logs/`, and hash-pinned `snapshots/` copies with exact dependency list in `manifest.json`.
- **One-line public summary:** A pinned, pure-stdlib clean-rerun manifest and independent from-definition certificate reproduce 730 exact finite-group, cumulant/wrapping, truncation, terminal-landing, 2D-strip, and finite-lattice-support checks with zero failures and full scope labeling.
- **Opening exploited:** the prior campaign ledger recorded the independent clean-room rerun as pending, with only seed/chief reruns and one unrepaired red-team check-suite; this package supplies the missing manifest, exact dependency and hash table, isolated replay, clean-room re-derivation, and explicit diagnosis of two stale pre-repair assertion defects.
- **Ledger item moved:** C10-L7 (Truncation/tail integration and finite-group/SU(2) exact checks) moves from "clean rerun pending" to **PASS, manifest-backed independent clean rerun** (`730 PASS / 0 FAIL` across 6 pinned snapshots plus independent certificate `41 PASS / 0 FAIL`). C10-L1/L2/L3/L4/L5/L6 receive independent replay/certification support only; their actual-Wilson targets remain `OPEN`.

## What was rerun and how

All work is pure Python 3 standard library, no third-party packages, no network, no imports from sibling code inside the clean-room certificate. The manifest pins every script and input by SHA-256. `rerun.py` verifies hashes, copies each entry and its pinned inputs into a fresh temporary directory, runs with `PYTHONHASHSEED=0`, `PYTHONDONTWRITEBYTECODE=1`, `LC_ALL=C`, `TZ=UTC`, checks exit status, summary line, and required output patterns, and saves stdout to `logs/<id>.log`. Run from the package directory:

```
python3 rerun.py
```

The `checks.log` included here is the exact output of that command on Python 3.9.6.

### Pinned entries and observed results

| Entry | Content | Scope | Pinned script SHA-256 (prefix) | Observed result |
|---|---|---|---|---|
| E1 | Closed lattice spin-network supports: topology, connectivity, exact amplitudes, corruption control | finite lattice-support model class | `7444d604427cb9c6` | `SUMMARY: PASS=42 FAIL=0`; area-24 `-2^-23`, area-30 four supports `-2^-29`, area-32 two pinch supports `-2^-31`; deleting one face opens boundary |
| E2 | Sign-coherent wrapping, sharp cumulant/activity conversion, nonnormal/JSR uniform step control | algebraic sequence, single-polymer, rational matrices | `172c9bf108818b0f` | `SUMMARY: PASS=119 FAIL=0` |
| E3 | Exact finite-subgroup weighted character norms, mean-zero constants, rational counterexample core | Dic_n (n=2..6), 2T, 2O, 2I finite-group model | `e10b28acb0fec70c` | `SUMMARY: PASS=173 FAIL=0` |
| E4 | Sharp conversion thresholds, budget thresholds, SU(2) truncation closed forms | single-polymer algebra, SU(2) class-function truncation | `afb0de31cb3f7297` | `SUMMARY: PASS=75 FAIL=0` |
| E5 | Omega boundary audit, corrected same-budget thresholds, SU(2) weight criterion | Q8/D4/S3/Z3/Z4/Z2 single-site model, SU(2) weight analysis | `f018090e77dfeac9` | `SUMMARY: PASS=155 FAIL=0` |
| E6 | Pure-stdlib finite-table, rational, rank-aware terminal algebra, 2D strip-series certificate | finite Q8/rational core, terminal algebra, 2D strip series | `9f15390c185377af` | `SUMMARY: PASS=125 FAIL=0` |
| CR | Independent from-definition clean-room certificate | finite-group, interval, algebraic, 2D-formula core | `1492fde959a848c1` | `SUMMARY: PASS=41 FAIL=0` |

Total: 42 + 119 + 173 + 75 + 155 + 125 + 41 = **730 PASS, 0 FAIL**. Runner-level checks also PASS: manifest loads, all hashes match, pinned copies complete, tamper control detects a one-byte modification of `clean_room.py`.

### Exact dependency list

- Runtime: Python 3.9.6 standard library only.
- Stdlib modules used by `rerun.py`: `hashlib`, `json`, `os`, `re`, `shutil`, `subprocess`, `sys`, `tempfile`, `time`.
- Stdlib modules used by `clean_room.py`: `fractions`, `itertools`, `sys`.
- Entry scripts: stdlib only as documented in each pinned script; E1 reads exactly three pinned JSON inputs (`min_neg.json`, `closed_negative_supports.json`, `closed_pair_amps.json`) and three pinned local evaluator modules (`quaternion_eval.py`, `spin_eval.py`, `general_eval.py`).
- Third-party dependencies: none (`third_party_dependencies: []` in manifest).
- No sibling code is imported by `clean_room.py`; no file reads are performed by `clean_room.py`.

### Pinned input hashes

| File | SHA-256 |
|---|---|
| Entry E1 script `checks.py` | `7444d604427cb9c6f8572dc90c25585544bfe0ebd44459770f41242d293c6d24` |
| Entry E1 support `quaternion_eval.py` | `8d5f38b7c912c006b3babcc59bc987b39075ff239512aa7509022cab30adc2da` |
| Entry E1 support `spin_eval.py` | `e8b1de80f0485935d68c1980e3e19e71e0c426dbc7048d9b85e9f1ed4e8dd444` |
| Entry E1 support `general_eval.py` | `6c8df3f45a69ad5a337963f5b3dd895c8fe7080be916c93d2424569a9deaf8bc` |
| Entry E2 script `checks.py` | `172c9bf108818b0f8fcb4bbb8c7c73d53424fc325a91b35b4022de6bc9333400` |
| Entry E3 script `checks.py` | `e10b28acb0fec70c37e39e87d2b5a55f305e9ab9d3a0c2cfbef595452fffb01f` |
| Entry E4 script `checks.py` | `afb0de31cb3f72979ec80a4caf46b87b437b1e098fa907cada3021f6515516f8` |
| Entry E5 script `checks.py` | `f018090e77dfeac97ba72d8c286ca2b0b22120b0d59f8062ba4cb66fbb453a67` |
| Entry E6 script `cert.py` | `9f15390c185377aff8d222ccfe22cc660133c9d63833457c97747cfc77fe6b34` |
| Entry E1 input `min_neg.json` | `589fa35d44cdf74731df9c0199db42dbaa7207cf8ee083452607b7b9e1ac1b9e` |
| Entry E1 input `closed_negative_supports.json` | `0122904e20ef973f0260fb462eee4a67b3e73fa7a00de51611d5028fdf47214a` |
| Entry E1 input `closed_pair_amps.json` | `601a9f2e61f56e334ffbe4a928a8fb46615a2e425c5cbfcc883ad19add96e698` |
| `clean_room.py` | `1492fde959a848c1b1f3c29c9e913715a39f918ef6ed51ac7bdfc4e41761c923` |

## Independent clean-room certificate (CR)

`clean_room.py` re-derives from definitions, with no sibling imports and no file reads:

- **A1-A10 (Q8):** explicit unit-quaternion multiplication table, associativity, identity/inverses, conjugacy classes, 5x5 character orthonormality, 32-vertex dual distribution and max `7/4`, class-function max `7/4`, mean-zero vertex max `3/2`, explicit `phi` coefficients `(-1/2,0,1/2,-1/2)`, normalized `7/8`, threshold `4/7` with `sum w^2=64/49`, and tightened rational core `f_+- = 1 +- phi/11` with mean L1 difference `3/22` and character L1 difference `3/11`.
- **B1-B12 (cumulant/wrapping):** rigorous rational-interval exp/log; `e in [2.718281828, 2.718281828]` at printed precision; forward and inverse values bracketed in `(0.261,0.263)`; safe thresholds `kappa_max(1) ~ 0.239163 < 1/4`, `theta_max(1) ~ 0.238848 < 1/4`, `kappa_max(1) > log(5/4) ~ 0.223144`; both witnesses at `1/4` exceed `1/4` (`0.26186`, `0.26225`); wrapping boundary `17`, uniform `32` not attained, same-sign/opposite-sign witnesses; route-table point `(C,c,a)=(1/1000,1,2)` is `(1,1,2,1)` because the 32-route is already valid at `n=1` while the 17-route requires `u=e^{-2} <= 1/16` and starts at `n=2`.
- **C1-C7 (SU(2) truncation):** Machin pi bracket, `2/pi` bracket, term telescoping identity for `k<200`, partial-sum closed form, explicit direct sums for `K=10,100,1000`, exact tail beating the inherited loose bound, and `2/pi < 1`.
- **D1-D4 (terminal landing):** endpoint identities, rank-free limit, slack-threshold equivalence, quadratic identity and `Q<=0` equivalence, regular and degenerate `m=K` root identities.
- **E1-E2 (2D strip):** exact rational values of both leading-residual formulas for `n=2..6` and negativity for `n=2..200`.
- **F1-F4 (corruption/negative controls):** corrupted Q8 vector not `3/2`, corrupted inverse lower bound rejected, corrupted strip sign rejected, corrupted pi bound rejected. A separate runner tamper control rejects a one-byte modification of `clean_room.py`.

## Divergence note and errata

At packaging start, a stale sibling log for entry E2 showed `PASS=117 FAIL=2` from an earlier pre-repair version of its checks; the two failing assertions were test-expression defects, not mathematical failures: (i) the route ordering assertion compared 17-route `ncrit=2` against 32-route `ncrit=1` at `(1/1000,1,2)`, and (ii) a lower decimal bound wrote `262/100 = 2.62` where the true value is `~0.2622536`, so the bound should be `262/1000`. The pinned snapshot for E2 is the repaired script and passes `119 PASS / 0 FAIL`; `clean_room.py` checks B3, B4, B11, and B12 independently confirm both values and the ordering nuance. No numerical or theorem divergence remains in the pinned package.

## Ledger status change and remaining frontier

- **C10-L7:** independent manifest-backed clean rerun now PASS (`730 PASS / 0 FAIL`, including clean-room certificate and tamper control), with exact dependency and SHA-256 table. Supporting cross-checks for C10-L1/L2/L3/L4/L5/L6 replay exact finite/model-class computations.
- **Actual 4D SU(2) Wilson frontier remains OPEN:** weighted actual-Wilson `(CF)_SN` and `(REF)_KP`; actual-Wilson `A_K` and terminal landing `(CB0)/(CB1)`; all-area closed-support sign theorem or minimal closed-negative proof; 4D multi-loop RG coupling closure. Nothing in this package claims those targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
