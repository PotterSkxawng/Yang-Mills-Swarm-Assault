# Independent clean rerun and hash-pinned dependency manifest for the weighted-OPE / channel / density-floor / reconstruction finite core

## Integrator card

- **Exact claims / labels.**
  1. **Independent clean rerun package (PROVED, exact finite/kinematic).** A self-contained pure-Python-3-standard-library script (`verify_core.py`, no upstream import, no file read) re-derives from scratch **87/87 exact checks (PASS 87, FAIL 0)** covering the entire finite/kinematic layer of the campaign:
     - 384-element signed-permutation group generated from scratch; exact characters and Hom tables for dimensions `4,6,20,21,36,45,60,84,120,210,500,590,780`;
     - weight-4/5/6 selection and multiplicity reconciliation: order zero `Hom(R4 x V4, V6big)=0`, `Hom(R4 x V4, V6)=0`, `Hom(R4 x V4, V5)=53`; ambient `1373`, bosonic quotient `1048`, physical dictionary `889` at `m=1` (`36+632+705 = 36+632+380 = 36+473+380`), kernel reconciliation `1373-889=484=159+325` and `780-500=280=90+190`;
     - exact rank `15` of the 16 differentiated-Bianchi relations in the 60-dimensional weight-4 letter space, giving `dim J4=45` and a direct B4-action quotient trace equal to `h3*h1-h4` on all 384 elements;
     - explicit weight-6 witnesses: scalar `C6(F0)=6` invariant under all 384 B4 elements, and `partial_1^2 <F01,F01> = 2` on `A0=(x1^2/2)e3`;
     - exact raw-factor identity `raw(m=1,w=6,d=6)=raw(m=0,w=7,d=6)=a^{-1}L(1-a)/(L-1)`, exact channel closed forms on a 1,260-point rational grid, weighted quarter-`kappa` grids at `L=16,81`, `sigma(w,d;kappa,theta)`, adaptive cutoff `m_min=floor(4+kappa)+1`, unique minimal subtraction `{0,4,5}` (connected `{4,5}`), finite-part poles exactly at `(d_C,k)=(5,1),(7,0)`, and a rational `pi^2` interval;
     - finite-volume exact plaquette count `N_P=6 n'^2(n'+1)^2`, exhaustive N=2 subset bound, density exponents `E_cube=12 n'^2(n'+1)^2 <= E_gen=48 n'^4 <= E_old=768 n'^4`, and coarse-block `n'=2n` comparison;
     - weighted conditional-expectation norm table, sharp `m=k^2` finite-`q` counterexample, `L^p` floor feasibility, floor purity, tower-martingale `q<=p`, `CP>=2^{-(N-j)}`, martingale identity `E[q_{0,N}]=kappa_N`, balanced `M`-ary and uneven 3-child checks, cap-1 impossibility, scale-adaptive `kappa(m)=1-1/m` failure, finite-anomaly tolerance;
     - minimax `U_2(1)=(101-14 sqrt7)/108` in exact `Q(sqrt7)` arithmetic and strict bracket `(9/16,19/32)`, `V` iterates `3/4, 39/64, 8463/16384`, literal absolute-budget counterexample `X=1,w=1`, induction `V(4/(n+4))<=4/(n+5)`, excess-factor counterexample `5/4>1`, and `sum_{n=0}^4 81^n=43,584,805`;
     - exact seed/log constants `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`, rational atanh bracket `26311/10^7 < log(3425/3416) < 26312/10^7`, `m_imp/m_*=625/256`, and `q_n=(2+1/n)^4` bounds;
     - base 21-node and augmented 26-node consumer DAG acyclicity and non-reachability (`I1`/`OPE` not ancestors of reconstruction, no backward edge into `I2`, `I1_EXT` enters reconstruction only through `CHANNEL_IB->I2`);
     - frame contact space `dim Hom_{B4}(Lambda^2,End(V19))=10=3+5+1+1`, with `End(A)=2`, `End(W)=3`, `End(V19)=5`, `Hom(A,W)=0`, and the canonical-orbit gap `10-3=7`.
  2. **Pinned sandboxed rerun (PROVED, exact replication, 14/14 targets).** Fourteen seed checkers are copied into an ephemeral directory inside this package and executed with `python3 -I -B`, with SHA-256 hashes recorded before and after; every one of the 14 targets reproduces its claimed exact PASS/FAIL total (`98/0`, `2413/0`, `11908/0`, `781/0`, `106/0`, all-asserted-checks, `25/0`, `254/0`, `66/0`, `126/0`, `62/0`, `90/0`, `44/0`, `41/0`). The one long-running (~6 min) probabilistic modular-rank seed script is excluded from the default suite by default and is cited only as a hash-pinned claim source; the rational-matrix dictionary checker (~99 s) is included with a raised timeout.
  3. **Manifest and dependency audit (PROVED, exact file hashes).** `build_manifest.py` emits an internal manifest with exact relative paths, SHA-256 hashes, Python/platform, commands, stdlib import audit, parsed upstream claimed totals, and missing-artifact list (zero missing, zero non-stdlib imports), plus a sanitized public manifest with SHA-256 dependency pins and no private paths or slot identifiers.
  4. **PROVED-CONDITIONAL / OPEN (unchanged scope).** The conditional chain `(I1_ext)+(OPE_ext)+{0,4,5} subtraction+floor(kappa<1) => (IB_eta) => Ward/F3 => [with H] scalar E1/reconstruction` is conditional on named open Wilson inputs. No actual 4D SU(2) Wilson `(I1)`, density/operator floor, exact coincident subtraction, `(I2)`, `E`, Ward/F3, frame `E1`, scalar Wightman reconstruction, or mass gap is proved or refuted here; all remain **OPEN**.
- **Scope:** finite representation theory, exact rational/algebraic channel and finite-volume arithmetic, finite/abstract probability/tower/norm models, and source-locked DAG checks. The physical weight-6 dictionary count `889` is the `B4`-equivariant value (character/rank-decided layer); continuous `O(4)` refinement is not claimed. No toy, finite, or conditional result is presented as an actual-Wilson proof.
- **Constants:** `dim L2=6`, `dim D1=20`, `dim V4=21`, `dim V5=120`, `dim DF84=84`, `dim Q=36`, `dim J4=45`, `dim C3=20`, `dim Sym^2D1=210`, `dim V6big=780`, `dim V6bos=590`, `dim V6=500`; ambient/bosonic/physical `m=1` multiplicities `1373/1048/889`; order-zero `0/0/53`; rank `15` of `16`; `C6(F0)=6`; subtraction `{0,4,5}` dim `142` / connected `{4,5}` dim `141`; `sigma=1`, `kappa<1`; poles `{5,7}`; `N_P=6n'^2(n'+1)^2`, density exponents `12/48/768`; `U_2=(101-14 sqrt7)/108`; `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`; frame contact `10=3+5+1+1`, gap `7`.
- **Files (public package):** `research/WEIGHTED_OPE_CLEAN_RERUN.md` (this report); `research/checks/weighted_ope_verify_core.py` (runnable clean-room script); `research/checks/weighted_ope_manifest.json` (hash-pinned dependency manifest). Internal review copies also include the clean log, pinned-rerun JSON, and exact-path manifest.
- **One-line public summary:** an independent pure-stdlib clean-room rerun reproduces 87/87 exact finite/kinematic checks of the weighted-OPE, weight-6 multiplicity, subtraction, density-floor, minimax, seed and frame-contact core, with a hash-pinned dependency manifest and sandboxed seed-rerun confirmation, while every actual-Wilson analytic input remains open.
- **Opening exploited:** the campaign's finite/kinematic certificates existed as a scattered collection of seed reports and scripts, while earlier clean-rerun reproducibility claims left no landed artifact. This package closes that reproducibility gap by re-deriving all headline constants in fresh code, pinning every cited input by SHA-256, and re-executing the fast seed checkers in isolation.
- **Ledger items moved:** C14-L1..C14-L8 verification support. Primary movement: C14-L2 (weight-6 selection and `1373/1048/889` reconciliation, rank-15 quotient), C14-L3 (exact channel/subtraction theorem, `sigma=1`, `kappa<1`, minimal `{0,4,5}`), C14-L1/L5/L6/L7 (finite-volume density exponent, weighted norms, tower-martingale, separators, minimax/seed), C14-L4/L8 (frame contact gap and acyclic consumer DAG). Actual-Wilson statuses remain **OPEN**.

---

## 1. Opening -> result -> ledger change

- **Opening.** Seed waves produced exact finite/kinematic results across separate scripts (B4 characters, weight-6 multiplicity reconciliation, channel sums, finite-volume plaquette count, weighted norms/towers, minimax correction, DAG and frame-contact checks). The earlier reproducibility lanes recorded only claims and no artifact, so there was no single independent clean rerun of the current campaign record.
- **Result.** `verify_core.py` (87/87 PASS, 0 FAIL, pure stdlib, deterministic, no file reads) independently re-derives the full finite/kinematic layer. `run_pinned.py` copies 14 fast seed checkers into a temporary sandbox inside the package, runs them with `python3 -I -B`, and confirms every claimed PASS/FAIL total. `build_manifest.py` produces exact SHA-256 pins for 56 read-only cited inputs (zero missing) and confirms the package imports only Python stdlib modules. All independent checks agree with the accepted campaign constants; no new mathematical erratum is found.
- **Ledger change.** C14-L2/L3 verification support moves from scattered seed certificates to one clean-room, hash-pinned, one-command audit; C14-L1/L4/L5/L6/L7/L8 finite/kinematic and conditional statements are regression-covered. Actual-Wilson analytic hypotheses are unchanged and remain OPEN.

## 2. Independent clean-room verification (`verify_core.py`)

Run from the repository root (or from any directory with the public copy):

```
python3 verify_core.py > verify_core.log 2>&1
```

The script imports only `itertools`, `math`, `sys`, `fractions`; it uses exact integers and `Fraction` in every predicate and no floating-point pass/fail comparison. Sections and check counts:

| Section | Content | Checks |
|---|---|---:|
| A | B4 group generation, characters, dimensions, Hom tables (`1373/1048/889`, order-zero `0/0/53`, V5/Q rows, sector splits, kernel reconciliation) | 16 |
| B | Differentiated-Bianchi relation rank 15, B4-invariant relation space, quotient character `h3*h1-h4` on all 384 elements | 5 |
| C | Explicit `C6=6` B4 invariance and `partial_1^2<F01,F01>=2` witness; actual first-order lower bound | 4 |
| D | Raw-factor identity, 1,260-point closed forms, weighted quarter-`kappa` grids, `sigma`, subtraction lattice, adaptive cutoff, poles, spherical moments, Machin `pi^2` interval, denominator positivity | 13 |
| E | Exact plaquette enumeration N=2,3,4, exhaustive N=2 subset bound, exponent table/comparisons, worst-case action saturation | 7 |
| F | Weighted norm table, `m=k^2` counterexample, `L^p` feasibility, floor purity, tower-martingale bounds/identities, balanced/uneven splits, cap-1, scale-adaptive failure/anomaly | 12 |
| G | Exact `Q(sqrt7)` minimax `U_2`, bracket, `V` iterates/induction, universal-bound counterexample, excess-factor counterexample, sum identity | 10 |
| H | Seed constants, rational atanh log bracket, mass-gap ratio and `q_n` bounds | 6 |
| I | Base 21-node and augmented 26-node DAG acyclicity/non-reachability | 6 |
| J | Frame subspace characters `F0/A/W/V19`, End/Hom dimensions, contact space `10=3+5+1+1`, gap `7` | 8 |
| **Total** | | **87 PASS / 0 FAIL** |

## 3. Pinned sandboxed rerun (`run_pinned.py`)

`run_pinned.py` reads each cited seed checker and reference log read-only, records their SHA-256 hashes, copies the checker to an ephemeral sandbox prefix inside this package, and runs it with `python3 -I -B` with a timeout. It parses the exact summary line and compares to the pinned expected total; the upstream directory is never written. The suite covers 14 seed checkers and **14/14 targets matched**: exact counts reproduced are `98/0`, `2413/0`, `11908/0`, `781/0`, `106/0`, all-asserted-checks, `25/0`, `254/0`, `66/0`, `126/0`, `62/0`, `90/0`, `44/0`, `41/0`. The long-running (~6 min) probabilistic modular-rank seed checker is excluded from the default suite (`--include-long` opt-in) and remains a hash-pinned claim source only.

## 4. Manifest and dependency audit (`build_manifest.py`)

- **Internal manifest** (`RUN_MANIFEST.json`): exact relative paths, byte sizes and SHA-256 for package files and 56 read-only cited reports/scripts/logs/certificate/campaign ledgers; Python version/platform; exact commands; parsed upstream claimed totals; `missing_artifacts` (zero); `nonstdlib_imports` (empty).
- **Public manifest** (`weighted_ope_manifest.json`): same SHA-256 pins and runtime/stdlib dependency declaration with private paths and slot identifiers removed.
- **Dependency list:** runtime is Python 3 standard library only; package script imports are `fractions` (clean-room script) plus `ast, hashlib, json, os, platform, re, sys` (manifest builder) and `hashlib, json, os, re, shutil, subprocess, sys, tempfile` (pinned rerun). No third-party package, network access, or upstream code import/read is used by the clean-room script.
- **Inherited-claim coverage:** the 56 read-only inputs pin the seed reports/scripts/logs for the B4 character/weight-6 computations, channel/subtraction and endpoint analyses, weighted-norm/floor/separator and minimax results, finite-volume plaquette and density bounds, frame-contact theorem, reconciliation, and campaign ledgers.

## 5. Reproducibility notes, scope, and remaining open items

- **Determinism:** `verify_core.py` is deterministic across repeated runs and reads no files. `run_pinned.py` copies scripts to an internal temp directory and cleans it; no seed artifact is modified.
- **Mismatches:** none. The independent checks reproduce every named exact constant and table entry; no erratum is raised by this package.
- **Scope caveats:** the physical dictionary multiplicity `889` is the exact `B4`-equivariant count on the rank-15/quotient character layer certified here; it is not an `O(4)`-only count and not an actual-Wilson OPE coefficient statement. Finite-volume density bounds are exact finite-volume/kinematic statements, not an actual-Wilson RG floor. The `X=1,w=1`, `m=k^2`, cap-1, `kappa(m)=1-1/m`, excess-factor and `19/32` items are exact finite/abstract/kinematic counterexamples or counterexample values, never 4D Wilson counterexamples.
- **OPEN (actual 4D SU(2) Wilson):** `(I1)`/weighted density/operator-representative floor with finite `kappa<1`; `(H-OPE-ext)` and exact coincident subtraction of `d_C<=5` in the Wilson OPE; dynamical removal/subtraction of the first-order `d_C=6` channel beyond `B4` symmetry; `(I2)` on the Wilson trajectory; `E`/Hypothesis 10.16; actual Ward/F3, scalar `E1` and scalar Wightman reconstruction; frame `E1` extra two-frame `(SD)`, Ward-on-frame-list, `(AN)` conditions; sharp-time/spatial-coincidence contacts; mass gap and the Clay problem.

## 6. Credits and licences

Internal seed inputs are cited read-only in the internal manifest and pinned by SHA-256. External statement-fidelity context only (no proof input, no copied unlicensed material): Smith, "Yang-Mills mass gap" manuscript, Zenodo `24094979` (CC-BY-4.0); public existence/comparator packages and lower-dimensional works as listed in the seed reports, with unlicensed items cited only. No public repository file was edited by this package; review/commit/push belongs to the permanent integrator.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
